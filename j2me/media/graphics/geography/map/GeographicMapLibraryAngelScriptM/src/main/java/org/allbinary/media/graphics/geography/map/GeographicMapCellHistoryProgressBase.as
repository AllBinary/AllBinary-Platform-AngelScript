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
// package org.allbinary.media.graphics.geography.map

class GeographicMapCellHistoryProgressBase : JObjectBase
{
    

    GeographicMapCellHistoryProgressBase@ jinit_GeographicMapCellHistoryProgressBase()
    {
        return this;
    }
    

    void init()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    bool isAnyProgress()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
}

namespace GeographicMapCellHistoryProgressBase
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GeographicMapCellHistoryProgressBase().jinit_GeographicMapCellHistoryProgressBase();
    }

    GeographicMapCellHistoryProgressBase@ jcell_instance;
    GeographicMapCellHistoryProgressBase@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GeographicMapCellHistoryProgressBase@ value) property { jclinit(); @jcell_instance = value; }
    

    GeographicMapCellHistoryProgressBase@ getInstance()
    {
        return GeographicMapCellHistoryProgressBase::instance;
    }
}

