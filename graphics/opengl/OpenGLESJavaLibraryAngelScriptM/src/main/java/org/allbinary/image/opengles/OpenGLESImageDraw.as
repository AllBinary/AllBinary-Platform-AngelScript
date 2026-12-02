/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.image.opengles

class OpenGLESImageDraw : JObjectBase
{

    OpenGLESImageDraw@ jinit_OpenGLESImageDraw()
    {
        return this;
    }
    

    void drawRegion(GL10@ gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
    {
    }
    

    void draw(GL10@ gl, int x, int y, int z)
    {
    }
}

namespace OpenGLESImageDraw
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLESImageDraw().jinit_OpenGLESImageDraw();
    }

    OpenGLESImageDraw@ jcell_instance;
    OpenGLESImageDraw@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLESImageDraw@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLESImageDraw@ getInstance()
    {
        return OpenGLESImageDraw::instance;
    }
}

