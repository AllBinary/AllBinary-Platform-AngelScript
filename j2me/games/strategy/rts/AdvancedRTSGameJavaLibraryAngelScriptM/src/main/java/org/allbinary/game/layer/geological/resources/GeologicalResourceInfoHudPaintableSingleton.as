/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.geological.resources

class GeologicalResourceInfoHudPaintableSingleton : JObjectBase
{

    GeologicalResourceInfoHudPaintableSingleton@ jinit_GeologicalResourceInfoHudPaintableSingleton()
    {
        return this;
    }
}

namespace GeologicalResourceInfoHudPaintableSingleton
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GeologicalResourceInfoHudPaintable().jinit_GeologicalResourceInfoHudPaintable();
    }

    GeologicalResourceInfoHudPaintable@ jcell_instance;
    GeologicalResourceInfoHudPaintable@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GeologicalResourceInfoHudPaintable@ value) property { jclinit(); @jcell_instance = value; }
    

    GeologicalResourceInfoHudPaintable@ getInstance()
    {
        return GeologicalResourceInfoHudPaintableSingleton::instance;
    }
}

