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
// package org.allbinary.graphics.opengles.shader

class NullShaderComposite : ShaderComposite
{
    

    NullShaderComposite@ jinit_NullShaderComposite(string requiresOpenGLVersion, Shader@[]@ shaderArray, CompositeShaderUpdater@ compositeShaderUpdater, ShaderInitializer@ shaderInitializer, ModelViewProjection@ modelViewProjection, OpenGLProcessor@ colorOpenGLProcessor, OpenGLProcessor@ vertexOpenGLProcessor, OpenGLProcessor@ disableProgramShaderOpenGLProcessor)
    {
        this.jinit_ShaderComposite(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor);
        @this.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory::getInstance();
        return this;
    }
}

namespace NullShaderComposite
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = NullShaderComposite_j1().jinit_NullShaderComposite_j1(null, OpenGLCapabilities::getInstance().VERSION_2_0, array<Shader@> = {Shader().jinit_Shader(), Shader().jinit_Shader()}, CompositeShaderUpdater::getInstance(), ShaderInitializer::getInstance(), ModelViewProjection::getInstance(), NullOpenGLProcessorFactory::getInstance(), NullOpenGLProcessorFactory::getInstance(), NullOpenGLProcessorFactory::getInstance());
    }

    NullShaderComposite@ jcell_instance;
    NullShaderComposite@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(NullShaderComposite@ value) property { jclinit(); @jcell_instance = value; }
    

    ShaderComposite@ getInstance()
    {
        return NullShaderComposite::instance;
    }
}

class NullShaderComposite_j1 : NullShaderComposite
{
    NullShaderComposite@ jouter;

    NullShaderComposite_j1@ jinit_NullShaderComposite_j1(NullShaderComposite@ jouter, string jsuper1, Shader@[]@ jsuper2, CompositeShaderUpdater@ jsuper3, ShaderInitializer@ jsuper4, ModelViewProjection@ jsuper5, OpenGLProcessor@ jsuper6, OpenGLProcessor@ jsuper7, OpenGLProcessor@ jsuper8)
    {
        @this.jouter = jouter;
        this.jinit_NullShaderComposite(jsuper1, jsuper2, jsuper3, jsuper4, jsuper5, jsuper6, jsuper7, jsuper8);
        return this;
    }


        void init(GL10@ gl)
        {
        }
}

