/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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

class ShapeTypeFactory : JObjectBase
{
    string KEY_LINE;
    string KEY_CIRCLE;
    string KEY_RECTANGLE;
    string KEY_RECT;
    ShapeType@ LINE;
    ShapeType@ CIRCLE;
    ShapeType@ RECTANGLE;

    // Java field initializers run after the super constructor
    void jfields_ShapeTypeFactory()
    {
    this.KEY_LINE = "line";
    this.KEY_CIRCLE = "circle";
    this.KEY_RECTANGLE = "rectangle";
    this.KEY_RECT = "rect";
    
    
    
    }
    

    ShapeTypeFactory@ jinit_ShapeTypeFactory()
    {
        this.jfields_ShapeTypeFactory();
        @this.LINE = ShapeType().jinit_ShapeType(this.KEY_LINE);
        @this.CIRCLE = ShapeType().jinit_ShapeType(this.KEY_CIRCLE);
        @this.RECTANGLE = ShapeType().jinit_ShapeType(this.KEY_RECTANGLE);
        return this;
    }
}

namespace ShapeTypeFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ShapeTypeFactory().jinit_ShapeTypeFactory();
    }

    ShapeTypeFactory@ jcell_instance;
    ShapeTypeFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ShapeTypeFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    ShapeTypeFactory@ getInstance()
    {
        return ShapeTypeFactory::instance;
    }
}

