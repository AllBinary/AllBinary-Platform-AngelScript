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

class SimpleGeographicMapCellPositionFactory : JObjectBase, GeographicMapCellPositionFactoryInterface
{

    SimpleGeographicMapCellPositionFactory@ jinit_SimpleGeographicMapCellPositionFactory()
    {
        return this;
    }
    

    GeographicMapCellPosition@ getInstance(BasicGeographicMap@ geographicMapInterface, int i_column, int i_row, int columns, int rows, int width, int height)
    {
        return GeographicMapCellPosition().jinit_GeographicMapCellPosition(i_column, i_row, columns, rows, width, height);
    }
}

namespace SimpleGeographicMapCellPositionFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION = GeographicMapCellPosition().jinit_GeographicMapCellPosition(-1, -1, -1, -1, -1, -1);
    }

    GeographicMapCellPosition@ jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    GeographicMapCellPosition@ get_NULL_GEOGRAPHIC_MAP_CELL_POSITION() property { jclinit(); return jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION; }
    void set_NULL_GEOGRAPHIC_MAP_CELL_POSITION(GeographicMapCellPosition@ value) property { jclinit(); @jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION = value; }
}

