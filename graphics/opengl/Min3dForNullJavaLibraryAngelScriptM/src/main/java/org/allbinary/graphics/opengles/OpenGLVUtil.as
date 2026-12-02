/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.opengles

class OpenGLVUtil : OpenGLVUtilBase
{

    OpenGLVUtil@ jinit_OpenGLVUtil()
    {
        this.jinit_OpenGLVUtilBase();
        return this;
    }
}

namespace OpenGLVUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLVUtil().jinit_OpenGLVUtil();
    }

    OpenGLVUtil@ jcell_instance;
    OpenGLVUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLVUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLVUtil@ getInstance()
    {
        return OpenGLVUtil::instance;
    }
}

