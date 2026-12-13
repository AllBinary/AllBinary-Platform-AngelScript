// Generated Code Do Not Modify
// package org.allbinary.animation

class PathParser : JObjectBase
{

    PathParser@ jinit_PathParser()
    {
        return this;
    }
}

namespace PathParser
{
    

    string[]@ tokenize(string d)
    {
        BasicArrayList@ tokens = BasicArrayListD().jinit_BasicArrayListD();
        StringBuffer@ sb = StringBuffer().jinit_StringBuffer();
        for (int i = 0; i < int(d.length()); i++) {
            uint16 c = String::charAt(d, i);
            if (c == uint16(' ') || c == uint16(',') || c == uint16('\t') || c == uint16('\n') || c == uint16('\r')) {
                if (sb.length() > 0) {
                    tokens.add(jbox(sb.toString()));
                    sb.setLength(0);
                }
            } else if (c == uint16('M') || c == uint16('m') || c == uint16('L') || c == uint16('l') || c == uint16('V') || c == uint16('v') || c == uint16('C') || c == uint16('c') || c == uint16('Z') || c == uint16('z')) {
                if (sb.length() > 0) {
                    tokens.add(jbox(sb.toString()));
                    sb.setLength(0);
                }
                tokens.add(jbox(jcharToString(c)));
            } else {
                sb.append(c);
            }
        }
        if (sb.length() > 0) {
            tokens.add(jbox(sb.toString()));
        }
        string[]@ res = array<string>(tokens.size());
        jfillStrings(res, tokens.toArray());
        return res;
    }
    

    int parsePath(string d, int[]@ outX, int[]@ outY, int maxPoints)
    {
        string[]@ tokens = PathParser::tokenize(d);
        int[]@ count = array<int> = {0};
        FixedPoint@ fixedPoint = FixedPoint::getInstance();
        int curX = 0;
        int curY = 0;
        int startX = 0;
        int startY = 0;
        int idx = 0;
        while (idx < int(tokens.length())) {
            string tok = tokens[idx++];
            uint16 cmd = String::charAt(tok, 0);
            if (cmd == uint16('M') || cmd == uint16('m')) {
                int x = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                int y = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                if (cmd == uint16('m')) {
                    x += curX;
                    y += curY;
                }
                curX = x;
                curY = y;
                startX = x;
                startY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            } else if (cmd == uint16('L') || cmd == uint16('l')) {
                int x = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                int y = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                if (cmd == uint16('l')) {
                    x += curX;
                    y += curY;
                }
                curX = x;
                curY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            } else if (cmd == uint16('V') || cmd == uint16('v')) {
                int y = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                if (cmd == uint16('v')) {
                    y += curY;
                }
                curY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            } else if (cmd == uint16('C') || cmd == uint16('c')) {
                int x1 = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                int y1 = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                int x2 = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                int y2 = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                int x3 = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                int y3 = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                if (cmd == uint16('c')) {
                    x1 += curX;
                    y1 += curY;
                    x2 += curX;
                    y2 += curY;
                    x3 += curX;
                    y3 += curY;
                }
                PGUtil::getInstance().flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints);
                curX = x3;
                curY = y3;
            } else if (cmd == uint16('Z') || cmd == uint16('z')) {
                curX = startX;
                curY = startY;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            }
            while (idx < int(tokens.length()) && !PathParser::isCommand(tokens[idx])) {
                if (cmd == uint16('M') || cmd == uint16('m') || cmd == uint16('L') || cmd == uint16('l')) {
                    int x = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                    int y = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                    if (cmd == uint16('m') || cmd == uint16('l')) {
                        x += curX;
                        y += curY;
                    }
                    curX = x;
                    curY = y;
                    outX[count[0]] = curX;
                    outY[count[0]] = curY;
                    count[0]++;
                } else if (cmd == uint16('V') || cmd == uint16('v')) {
                    int y = fixedPoint.toFixed(Double::parseDouble(tokens[idx++]));
                    if (cmd == uint16('v')) {
                        y += curY;
                    }
                    curY = y;
                    outX[count[0]] = curX;
                    outY[count[0]] = curY;
                    count[0]++;
                }
            }
        }
        return count[0];
    }
    

    bool isCommand(string tok)
    {
        uint16 c = String::charAt(tok, 0);
        return String::indexOf("MmLlVvCcZz", c) >= 0;
    }
}

