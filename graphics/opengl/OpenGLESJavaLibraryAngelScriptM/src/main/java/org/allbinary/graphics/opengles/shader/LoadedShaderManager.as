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

class LoadedShaderManager : JObjectBase
{

    LoadedShaderManager@ jinit_LoadedShaderManager()
    {
        return this;
    }
}

namespace LoadedShaderManager
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ShaderManager().jinit_ShaderManager(-1, -1);
    }

    ShaderManager@ jcell_instance;
    ShaderManager@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ShaderManager@ value) property { jclinit(); @jcell_instance = value; }
    

    ShaderManager@ getInstance()
    {
        return LoadedShaderManager::instance;
    }
}

