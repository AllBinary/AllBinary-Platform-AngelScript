#!/usr/bin/env bash

# Builds the AngelScript files the AngelScript converter generated with the ascheck host (AngelScript 2.39.0 engine,
# C:\angelscript_2.39.0\build). AngelScript has no imports: the hand written runtime, the AngelScript sources of the
# dependencies (META-INF/angelscript/src of their jars) and this project are copied to one tree and every file is a
# script section of ONE module, so declarations see each other in any order. This project's sources are written to
# <output>/src for the projects that depend on it.
# A dependency of a dependency that Maven does not add (an optional dependency is not transitive like Java) can be
# missing, so only errors in this project's own files fail the build. A dependency file with an error is left out and the
# module is built again (AngelScript compiles no function body after a declaration error), so every function of this
# project is compiled before the build passes. A class no file defines (an optional dependency of a dependency) is
# reported as "AngelScript missing class: X" and fails the module (AngelScriptPomOptionalDependencyAdder adds the module
# that has it, like ActionScript).
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No AngelScript sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"

# The Java class path order: maven-dependency-plugin unpacks every dependency over the earlier ones, so a same path file of a
# later dependency (TempBase TsUtil.as) replaced the one of an earlier dependency (J2MEOnly TsUtil.as), unlike Java where the
# first class path entry wins. The pom writes the class path (dependency:build-classpath, target/angelscript-classpath.txt);
# the dependency sources are collected from it in order, first one wins.
classpath_file="$(dirname "$object_dir")/angelscript-classpath.txt"
if [ -f "$classpath_file" ]; then
    ordered="$(dirname "$object_dir")/angelscript-ordered"
    rm -rf "$ordered"
    mkdir -p "$ordered/META-INF/angelscript"
    # Last entry first, each one overwriting: the first class path entry wins (Git unzip extracts nothing with a file
    # pattern, so each jar is extracted whole into a temporary folder)
    jar_dir="$(dirname "$object_dir")/angelscript-jar"
    tr ';' '\n' < "$classpath_file" | tr -d '\r' | grep -v '^$' | tac | while IFS= read -r entry; do
        entry_u="$(cygpath -u "$entry")"
        if [ -f "$entry_u" ]; then
            rm -rf "$jar_dir"
            mkdir -p "$jar_dir"
            unzip -o -qq "$entry_u" -d "$jar_dir" > /dev/null 2>&1
            if [ -d "$jar_dir/META-INF/angelscript" ]; then
                cp -R "$jar_dir/META-INF/angelscript/." "$ordered/META-INF/angelscript/"
            fi
        elif [ -d "$entry_u/META-INF/angelscript" ]; then
            cp -R "$entry_u/META-INF/angelscript/." "$ordered/META-INF/angelscript/"
        fi
    done
    dependency_dir="$ordered/META-INF/angelscript"
    echo "AngelScript dependencies in class path order: $(tr ';' '\n' < "$classpath_file" | grep -c .) entries"
fi
tree="$object_dir/tree"
mkdir -p "$output_dir/src" "$tree"
cp -R "$source_dir/." "$output_dir/src/"
cp -R "$runtime_dir/." "$tree/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$tree/"
fi
cp -R "$source_dir/." "$tree/"

# This project's files (relative paths) are the only ones whose errors fail the build
own="$object_dir/own-files.txt"
(cd "$source_dir" && find . -type f -name '*.as' | sed 's|^\./||' | sort) > "$own"
echo "AngelScript files: $(wc -l < "$own")"

# A deep project folder plus a deep package can pass the Windows 260 character path limit, so the build runs in a
# short temporary copy of the tree
short_tree="$(mktemp -d /tmp/angelXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT
cp -R "$tree/." "$short_tree/"
cd "$short_tree" || exit 1
find . -type f -name '*.as' | sed 's|^\./||' | sort > jsections.txt
cp jsections.txt "$object_dir/"

# AngelScript compiles no function body after an error in a declaration, so an error in a dependency file (a class of a
# dependency of a dependency that Maven did not add) would hide every error in the functions of this project. Such
# dependency files are left out and the module is built again until it builds or this project's own files have errors.
round=0
: > "$object_dir/ascheck.log"
# The classes the tree defines, so an optional dependency adder (AngelScriptPomOptionalDependencyAdder) adds only classes no
# file defines
grep -h -o -E '^\s*(shared |abstract |final |external |mixin )*(class|interface|enum|namespace|funcdef [^(]*[ &@]|typedef [^ ;]+) *[A-Za-z0-9_]+' -r --include='*.as' . \
    | sed -E 's/.*[ &@]//' | sort -u > "$object_dir/defined.txt"
missing_classes=""
while :; do
    output="$("$compiler" "${compiler_flags[@]}" @jsections.txt 2>&1 | tr -d '\r')"
    status=$?
    echo "== round $round" >> "$object_dir/ascheck.log"
    echo "$output" >> "$object_dir/ascheck.log"
    # The errors with the INFO line before each (the function being compiled)
    errors="$(echo "$output" | grep -E ' : ERR  ?: ' || true)"
    # A class no file of the tree defines (a class of an optional dependency of a dependency: not transitive like Java)
    # is reported as "AngelScript missing class: X" so AngelScriptPomOptionalDependencyAdder can add the module that has
    # it as a direct optional dependency, and the module fails
    # (a type, a constructor call X() or a static X::f of a class no file defines). Every round: function bodies are
    # compiled only in the round without declaration errors.
    round_missing="$(echo "$errors" | grep -o -E "Identifier '[A-Za-z0-9_]+' is not a data type|No matching symbol '[A-Z][A-Za-z0-9_]*(::[A-Za-z0-9_]+)?'" \
        | sed -E "s/^[^']*'([A-Za-z0-9_]+).*/\1/" | sort -u | grep -v -x -F -f "$object_dir/defined.txt" || true)"
    for class_name in $round_missing; do
        case " $missing_classes " in
            *" $class_name "*) ;;
            *) echo "AngelScript missing class: $class_name"; missing_classes="$missing_classes $class_name";;
        esac
    done
    own_errors="$(echo "$errors" | while IFS= read -r line; do
        [ -z "$line" ] && continue
        section="${line%% (*}"
        while IFS= read -r file; do
            case "$section" in
                */"$file") echo "$line"; break;;
            esac
        done < "$own"
    done)"
    echo "$errors" | head -100
    total="$(echo "$errors" | grep -c ' : ERR' || true)"
    own_total="$(echo "$own_errors" | grep -c ' : ERR' || true)"
    echo "AngelScript errors: $total (this project: $own_total)"
    if [ "$status" -eq 0 ] && echo "$output" | grep -q '^ascheck: build ok'; then
        if [ -n "$missing_classes" ]; then
            echo "AngelScript built without the dependency files that use a missing class: $artifact"
            break
        fi
        echo "AngelScript built: $artifact (dependency files left out: $(wc -l < "$object_dir/left-out.txt" 2>/dev/null || echo 0))"
        exit 0
    fi
    if [ -n "$own_errors" ] || [ "$round" -ge 10 ]; then
        break
    fi
    # The dependency or runtime files with errors are left out
    : > left.txt
    echo "$errors" | while IFS= read -r line; do
        [ -z "$line" ] && continue
        section="${line%% (*}"
        while IFS= read -r file; do
            case "$section" in
                */"$file") echo "$file"; break;;
            esac
        done < jsections.txt
    done | sort -u > left.txt
    if [ ! -s left.txt ]; then
        break
    fi
    cat left.txt >> "$object_dir/left-out.txt"
    echo "AngelScript round $round: left out $(wc -l < left.txt) dependency files with errors: $(tr '\n' ' ' < left.txt)"
    grep -v -x -F -f left.txt jsections.txt > jsections.next
    mv jsections.next jsections.txt
    round=$((round + 1))
done
echo "AngelScript build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
