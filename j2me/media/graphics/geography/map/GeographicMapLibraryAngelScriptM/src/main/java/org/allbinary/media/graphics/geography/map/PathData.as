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
// package org.allbinary.media.graphics.geography.map

class PathData : JObjectBase
{
    int OFFSET;

    // Java field initializers run after the super constructor
    void jfields_PathData()
    {
    this.OFFSET = 400;
    }

    PathData@ jinit_PathData()
    {
        this.jfields_PathData();
        return this;
    }
}

namespace PathData
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = PathData().jinit_PathData();
    }

    PathData@ jcell_instance;
    PathData@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(PathData@ value) property { jclinit(); @jcell_instance = value; }
    

    PathData@ getInstance()
    {
        return PathData::instance;
    }
}

