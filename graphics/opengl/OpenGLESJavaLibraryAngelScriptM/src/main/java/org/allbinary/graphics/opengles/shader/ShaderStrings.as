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

class ShaderStrings : JObjectBase
{
    string NO_PROGRAM_HANDLE;
    string UNIFORM_BLOCK_HANDLE;
    string UNIFORM_HANDLE;
    string UNIFORM_ATTRIBUTE_HANDLE;

    // Java field initializers run after the super constructor
    void jfields_ShaderStrings()
    {
    this.NO_PROGRAM_HANDLE = "No program handle";
    this.UNIFORM_BLOCK_HANDLE = "Uniform Block Handle: ";
    this.UNIFORM_HANDLE = "Uniform Handle: ";
    this.UNIFORM_ATTRIBUTE_HANDLE = "Uniform Attribute Handle: ";
    }

    ShaderStrings@ jinit_ShaderStrings()
    {
        this.jfields_ShaderStrings();
        return this;
    }
}

namespace ShaderStrings
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ShaderStrings().jinit_ShaderStrings();
    }

    ShaderStrings@ jcell_instance;
    ShaderStrings@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ShaderStrings@ value) property { jclinit(); @jcell_instance = value; }
    

    ShaderStrings@ getInstance()
    {
        return ShaderStrings::instance;
    }
}

