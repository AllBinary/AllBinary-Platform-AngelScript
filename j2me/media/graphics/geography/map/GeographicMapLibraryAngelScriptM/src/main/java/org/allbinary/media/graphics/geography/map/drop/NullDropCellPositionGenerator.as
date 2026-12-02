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
// package org.allbinary.media.graphics.geography.map.drop

class NullDropCellPositionGenerator : BaseDropCellPositionGenerator
{

    NullDropCellPositionGenerator@ jinit_NullDropCellPositionGenerator()
    {
        this.jinit_BaseDropCellPositionGenerator();
        return this;
    }
}

namespace NullDropCellPositionGenerator
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = NullDropCellPositionGenerator().jinit_NullDropCellPositionGenerator();
    }

    NullDropCellPositionGenerator@ jcell_instance;
    NullDropCellPositionGenerator@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(NullDropCellPositionGenerator@ value) property { jclinit(); @jcell_instance = value; }
    

    NullDropCellPositionGenerator@ getInstance()
    {
        return NullDropCellPositionGenerator::instance;
    }
}

