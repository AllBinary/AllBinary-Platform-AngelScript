/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.animation

class SVGAsJSONSimpleLoader : JObjectBase
{
    GraphicsStrings@ graphicsStrings_SVGAsJSONSimpleLoader;
    ShapeTypeFactory@ shapeTypeFactory_SVGAsJSONSimpleLoader;
    string KEY_SVG_SVGAsJSONSimpleLoader;
    string KEY_X1_SVGAsJSONSimpleLoader;
    string KEY_Y1_SVGAsJSONSimpleLoader;
    string KEY_X2_SVGAsJSONSimpleLoader;
    string KEY_Y2_SVGAsJSONSimpleLoader;
    string KEY_CX_SVGAsJSONSimpleLoader;
    string KEY_CY_SVGAsJSONSimpleLoader;
    string KEY_R_SVGAsJSONSimpleLoader;
    string KEY_X_SVGAsJSONSimpleLoader;
    string KEY_Y_SVGAsJSONSimpleLoader;
    string ERROR_PARSE_SVG_JSON_SVGAsJSONSimpleLoader;
    string ERROR_MISSING_KEY_PREFIX_SVGAsJSONSimpleLoader;
    string ERROR_INVALID_NUMBER_PREFIX_SVGAsJSONSimpleLoader;
    string ERROR_EXPECTED_OBJECT_PREFIX_SVGAsJSONSimpleLoader;
    int[]@[]@ EMPTY_POINTS_SVGAsJSONSimpleLoader;
    int[]@ SHAPE_SEPARATOR_SVGAsJSONSimpleLoader;
    int CIRCLE_SEGMENTS_SVGAsJSONSimpleLoader;

    // Java field initializers run after the super constructor
    void jfields_SVGAsJSONSimpleLoader()
    {
    @this.graphicsStrings_SVGAsJSONSimpleLoader = GraphicsStrings::getInstance();
    @this.shapeTypeFactory_SVGAsJSONSimpleLoader = ShapeTypeFactory::getInstance();
    this.KEY_SVG_SVGAsJSONSimpleLoader = "svg";
    this.KEY_X1_SVGAsJSONSimpleLoader = "x1";
    this.KEY_Y1_SVGAsJSONSimpleLoader = "y1";
    this.KEY_X2_SVGAsJSONSimpleLoader = "x2";
    this.KEY_Y2_SVGAsJSONSimpleLoader = "y2";
    this.KEY_CX_SVGAsJSONSimpleLoader = "cx";
    this.KEY_CY_SVGAsJSONSimpleLoader = "cy";
    this.KEY_R_SVGAsJSONSimpleLoader = "r";
    this.KEY_X_SVGAsJSONSimpleLoader = PositionStrings::getInstance().X;
    this.KEY_Y_SVGAsJSONSimpleLoader = PositionStrings::getInstance().Y;
    this.ERROR_PARSE_SVG_JSON_SVGAsJSONSimpleLoader = "Unable to parse SVG JSON";
    this.ERROR_MISSING_KEY_PREFIX_SVGAsJSONSimpleLoader = "Missing key: ";
    this.ERROR_INVALID_NUMBER_PREFIX_SVGAsJSONSimpleLoader = "Invalid number for key: ";
    this.ERROR_EXPECTED_OBJECT_PREFIX_SVGAsJSONSimpleLoader = "Expected object for: ";
    @this.EMPTY_POINTS_SVGAsJSONSimpleLoader = PrimitiveIntUtil::getTwoDimensionalArrayInstance();
    @this.SHAPE_SEPARATOR_SVGAsJSONSimpleLoader = array<int> = {1000, 1000};
    this.CIRCLE_SEGMENTS_SVGAsJSONSimpleLoader = 16;
    }

    SVGAsJSONSimpleLoader@ jinit_SVGAsJSONSimpleLoader()
    {
        this.jfields_SVGAsJSONSimpleLoader();
        return this;
    }
    

    int[]@[]@ load(string svgAsJson)
    {
        if (svgAsJson.isEmpty()) {
            return this.EMPTY_POINTS_SVGAsJSONSimpleLoader;
        }
        try {
            JSONObject@ root = JSONObject().jinit_JSONObject(svgAsJson);
            JObject@ svgValue = root.opt(this.KEY_SVG_SVGAsJSONSimpleLoader);
            JSONObject@ svg = (svgValue is null ? root : this.asObject(svgValue, this.KEY_SVG_SVGAsJSONSimpleLoader));
            BasicArrayList@ pointVector = BasicArrayListD().jinit_BasicArrayListD();
            JObject@[]@ objectArray = svg.keysAsArray();
            int size = int(objectArray.length());
            for (int index = 0; index < size; index++) {
                string key = jstringOf(objectArray[index]);
                JObject@ value = svg.opt(key);
                if ((this.shapeTypeFactory_SVGAsJSONSimpleLoader.KEY_LINE == key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory_SVGAsJSONSimpleLoader.LINE);
                } else if (this.shapeTypeFactory_SVGAsJSONSimpleLoader.equals(jbox(key))) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory_SVGAsJSONSimpleLoader.CIRCLE);
                } else if ((this.shapeTypeFactory_SVGAsJSONSimpleLoader.KEY_RECT == key) || (this.shapeTypeFactory_SVGAsJSONSimpleLoader.KEY_RECTANGLE == key)) {
                    this.addShapes(pointVector, value, this.shapeTypeFactory_SVGAsJSONSimpleLoader.RECTANGLE);
                }
            }
            return this.toPoints(pointVector);
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<JSONException>(jex0) !is null) {
                JSONException@ e = cast<JSONException>(jex0);
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException(this.ERROR_PARSE_SVG_JSON_SVGAsJSONSimpleLoader, e));
            }
            else { jthrow(jex0); }
        }
        return null;
    }
    

    void addShapes(BasicArrayList@ pointVector, JObject@ value, ShapeType@ shapeType)
    {
        if ((cast<JSONArray>(value) !is null)) {
            JSONArray@ array_ = cast<JSONArray>(value);
            int size = array_.length();
            for (int index = 0; index < size; index++) {
                this.addShape(pointVector, array_.opt(index), shapeType);
            }
        } else {
            this.addShape(pointVector, value, shapeType);
        }
    }
    

    void addShape(BasicArrayList@ pointVector, JObject@ value, ShapeType@ shapeType)
    {
        JSONObject@ shape = this.asObject(value, shapeType.getName());
        if (shapeType is this.shapeTypeFactory_SVGAsJSONSimpleLoader.LINE) {
            this.addLine(pointVector, shape);
        } else if (shapeType is this.shapeTypeFactory_SVGAsJSONSimpleLoader.CIRCLE) {
            this.addCircle(pointVector, shape);
        } else {
            this.addRectangle(pointVector, shape);
        }
    }
    

    void addLine(BasicArrayList@ pointVector, JSONObject@ line)
    {
        this.addPoint(pointVector, this.readInt(line, this.KEY_X1_SVGAsJSONSimpleLoader), this.readInt(line, this.KEY_Y1_SVGAsJSONSimpleLoader));
        this.addPoint(pointVector, this.readInt(line, this.KEY_X2_SVGAsJSONSimpleLoader), this.readInt(line, this.KEY_Y2_SVGAsJSONSimpleLoader));
        this.addSeparator(pointVector);
    }
    

    void addCircle(BasicArrayList@ pointVector, JSONObject@ circle)
    {
        int cx = this.readInt(circle, this.KEY_CX_SVGAsJSONSimpleLoader);
        int cy = this.readInt(circle, this.KEY_CY_SVGAsJSONSimpleLoader);
        int radius = this.readInt(circle, this.KEY_R_SVGAsJSONSimpleLoader);
        for (int index = 0; index <= this.CIRCLE_SEGMENTS_SVGAsJSONSimpleLoader; index++) {
            double angle = (Math::PI * 2.0 * double(index)) / double(this.CIRCLE_SEGMENTS_SVGAsJSONSimpleLoader);
            int x = int(Math::round(double(cx) + (Math::cos(angle) * double(radius))));
            int y = int(Math::round(double(cy) + (Math::sin(angle) * double(radius))));
            this.addPoint(pointVector, x, y);
        }
        this.addSeparator(pointVector);
    }
    

    void addRectangle(BasicArrayList@ pointVector, JSONObject@ rectangle)
    {
        int x = this.readInt(rectangle, this.KEY_X_SVGAsJSONSimpleLoader, 0);
        int y = this.readInt(rectangle, this.KEY_Y_SVGAsJSONSimpleLoader, 0);
        int width = this.readInt(rectangle, this.graphicsStrings_SVGAsJSONSimpleLoader.WIDTH);
        int height = this.readInt(rectangle, this.graphicsStrings_SVGAsJSONSimpleLoader.HEIGHT);
        this.addPoint(pointVector, x, y);
        this.addPoint(pointVector, x + width, y);
        this.addPoint(pointVector, x + width, y + height);
        this.addPoint(pointVector, x, y + height);
        this.addPoint(pointVector, x, y);
        this.addSeparator(pointVector);
    }
    

    void addPoint(BasicArrayList@ pointVector, int x, int y)
    {
        pointVector.add(jbox(array<int> = {x, y}));
    }
    

    void addSeparator(BasicArrayList@ pointVector)
    {
        pointVector.add(jbox(array<int> = {this.SHAPE_SEPARATOR_SVGAsJSONSimpleLoader[0], this.SHAPE_SEPARATOR_SVGAsJSONSimpleLoader[1]}));
    }
    

    int readInt(JSONObject@ anyType, string key)
    {
        JObject@ value = anyType.get(key);
        if (value is null) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException(this.ERROR_MISSING_KEY_PREFIX_SVGAsJSONSimpleLoader + key));
        }
        return this.toInt(value, key);
    }
    

    int readInt(JSONObject@ anyType, string key, int defaultValue)
    {
        try {
            if (anyType.has(key)) {
                JObject@ value = anyType.get(key);
                return this.toInt(value, key);
            }
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<Exception>(jex1) !is null) {
                Exception@ e = cast<Exception>(jex1);
            e.printStackTrace();
            }
            else { jthrow(jex1); }
        }
        return defaultValue;
    }
    

    int toInt(JObject@ value, string key)
    {
        if ((cast<Number>(value) !is null)) {
            return int(Math::round((cast<Number>(value)).doubleValue()));
        }
        if ((cast<JString>(value) !is null)) {
            return int(Math::round(Double::parseDouble(jstringOf(value))));
        }
        jthrow(IllegalArgumentException().jinit_IllegalArgumentException(this.ERROR_INVALID_NUMBER_PREFIX_SVGAsJSONSimpleLoader + key));
        return 0;
    }
    

    JSONObject@ asObject(JObject@ value, string name)
    {
        if ((cast<JSONObject>(value) !is null)) {
            return cast<JSONObject>(value);
        }
        jthrow(IllegalArgumentException().jinit_IllegalArgumentException(this.ERROR_EXPECTED_OBJECT_PREFIX_SVGAsJSONSimpleLoader + name));
        return null;
    }
    

    int[]@[]@ toPoints(BasicArrayList@ pointVector)
    {
        if (pointVector.size() == 0) {
            return this.EMPTY_POINTS_SVGAsJSONSimpleLoader;
        }
        int[]@[]@ points = jnewArray2_Int(pointVector.size(), 2);
        for (int index = 0; index < pointVector.size(); index++) {
            int[]@ point = jarrayOf_Int(pointVector.get(index));
            @points[index] = point;
        }
        return points;
    }
}

namespace SVGAsJSONSimpleLoader
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = SVGAsJSONSimpleLoader().jinit_SVGAsJSONSimpleLoader();
    }

    SVGAsJSONSimpleLoader@ jcell_instance;
    SVGAsJSONSimpleLoader@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(SVGAsJSONSimpleLoader@ value) property { jclinit(); @jcell_instance = value; }
    

    SVGAsJSONSimpleLoader@ getInstance()
    {
        return SVGAsJSONSimpleLoader::instance;
    }
    

    void main(string[]@ args)
    {
        string svgAsJson = "{\"svg\": {\n" + "    \"rect\": {\n" + "        \"width\": 20,\n" + "        \"fill\": \"#008c00\",\n" + "        \"height\": 20\n" + "    },\n" + "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" + "    \"width\": 20,\n" + "    \"height\": 20\n" + "}}\n";
        int[]@[]@ points = SVGAsJSONSimpleLoader::getInstance().load(svgAsJson);
        StringMaker@ stringBuilder = StringMaker().jinit_StringMaker();
        int size = int(points.length());
        for (int index = 0; index < size; index++) {
            int size2 = int(points[index].length());
            for (int index2 = 0; index2 < size2; index2++) {
                stringBuilder.appendint(int(points[index][index2]));
                stringBuilder.append(CommonSeps::getInstance().COMMA);
            }
        }
        System::out_println(stringBuilder.toString());
    }
}

