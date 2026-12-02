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
// package org.allbinary.graphics.opengles

class OpenGLFeatureUtil : JObjectBase
{
    bool anyThreed_OpenGLFeatureUtil;
    

    OpenGLFeatureUtil@ jinit_OpenGLFeatureUtil()
    {
        OpenGLConfiguration@ openGLConfiguration = OpenGLConfiguration::getInstance();
        Features@ features = Features::getInstance();
        OpenGLFeatureFactory@ openGLFeatureFactory = OpenGLFeatureFactory::getInstance();
        this.anyThreed_OpenGLFeatureUtil = openGLConfiguration.isOpenGL() && (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D));
        return this;
    }
    

    bool isAnyThreed()
    {
        return this.anyThreed_OpenGLFeatureUtil;
    }
}

namespace OpenGLFeatureUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLFeatureUtil().jinit_OpenGLFeatureUtil();
    }

    OpenGLFeatureUtil@ jcell_instance;
    OpenGLFeatureUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLFeatureUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLFeatureUtil@ getInstance()
    {
        return OpenGLFeatureUtil::instance;
    }
}

