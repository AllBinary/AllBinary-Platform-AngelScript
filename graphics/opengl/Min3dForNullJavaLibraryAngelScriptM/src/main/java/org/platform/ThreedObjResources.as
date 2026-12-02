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
// package org.platform

class ThreedObjResources : JObjectBase
{
    ABHashtable@ hashtable;

    // Java field initializers run after the super constructor
    void jfields_ThreedObjResources()
    {
    @this.hashtable = StdUtil::getInstance().createHashtable();
    }

    ThreedObjResources@ jinit_ThreedObjResources()
    {
        this.jfields_ThreedObjResources();
        return this;
    }
    

    string get(string resourceName)
    {
        string resourceName2 = jstringOf(this.hashtable.get(jbox(resourceName)));
        if (!resourceName2.isEmpty()) {
            return resourceName2;
        }
        return resourceName;
    }
}

namespace ThreedObjResources
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ThreedObjResources().jinit_ThreedObjResources();
    }

    ThreedObjResources@ jcell_instance;
    ThreedObjResources@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ThreedObjResources@ value) property { jclinit(); @jcell_instance = value; }
    

    ThreedObjResources@ getInstance()
    {
        return ThreedObjResources::instance;
    }
}

