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

class OrthogonalLightingOpenGLProcessorFactory : JObjectBase
{
    OpenGLProcessor@ sceneLightingOrthogonalModeOpenGLProcessor;
    OpenGLProcessor@ sceneLightsOrthogonalModeOpenGLProcessor;

    // Java field initializers run after the super constructor
    void jfields_OrthogonalLightingOpenGLProcessorFactory()
    {
    @this.sceneLightingOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory::getInstance();
    @this.sceneLightsOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory::getInstance();
    }

    OrthogonalLightingOpenGLProcessorFactory@ jinit_OrthogonalLightingOpenGLProcessorFactory()
    {
        this.jfields_OrthogonalLightingOpenGLProcessorFactory();
        return this;
    }
}

namespace OrthogonalLightingOpenGLProcessorFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OrthogonalLightingOpenGLProcessorFactory().jinit_OrthogonalLightingOpenGLProcessorFactory();
    }

    OrthogonalLightingOpenGLProcessorFactory@ jcell_instance;
    OrthogonalLightingOpenGLProcessorFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OrthogonalLightingOpenGLProcessorFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    OrthogonalLightingOpenGLProcessorFactory@ getInstance()
    {
        return OrthogonalLightingOpenGLProcessorFactory::instance;
    }
}

