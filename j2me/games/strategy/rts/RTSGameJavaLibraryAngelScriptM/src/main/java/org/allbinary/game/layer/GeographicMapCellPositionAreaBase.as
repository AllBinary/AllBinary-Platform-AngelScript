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
// package org.allbinary.game.layer

class GeographicMapCellPositionAreaBase : JObjectBase, GeographicMapCellPositionAreaInterface
{

    GeographicMapCellPositionAreaBase@ jinit_GeographicMapCellPositionAreaBase()
    {
        return this;
    }
    

    GeographicMapCellPosition@ getNextSurroundingGeographicMapCellPosition()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicArrayList@ getOccupyingGeographicMapCellPositionList()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicArrayList@ getSurroundingGeographicMapCellPositionList()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void update(BasicGeographicMap@ geographicMapInterface)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
}

namespace GeographicMapCellPositionAreaBase
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = GeographicMapCellPositionAreaBase().jinit_GeographicMapCellPositionAreaBase();
    }

    GeographicMapCellPositionAreaBase@ jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE;
    GeographicMapCellPositionAreaBase@ get_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE() property { jclinit(); return jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE; }
    void set_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE(GeographicMapCellPositionAreaBase@ value) property { jclinit(); @jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = value; }
}

