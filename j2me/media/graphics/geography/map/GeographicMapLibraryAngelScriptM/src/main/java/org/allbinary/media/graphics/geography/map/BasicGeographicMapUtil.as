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

class BasicGeographicMapUtil : JObjectBase
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_BasicGeographicMapUtil()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    BasicGeographicMapUtil@ jinit_BasicGeographicMapUtil()
    {
        this.jfields_BasicGeographicMapUtil();
        return this;
    }
    

    int getBorderingRow(int direction, GeographicMapCellPosition@ oldGeographicMapCellPosition)
    {
        int LOCATION_CHANGE = 1;
        switch (direction) {
        case 0:
                return oldGeographicMapCellPosition.getRow();
        case 1:
                return oldGeographicMapCellPosition.getRow();
        case 2:
                return oldGeographicMapCellPosition.getRow() + LOCATION_CHANGE;
        case 3:
                return oldGeographicMapCellPosition.getRow() - LOCATION_CHANGE;
        default:
                jthrow(Exception().jinit_Exception("Only Four Directions"));
        }
        return 0;
    }
    

    int getBorderingColumn(int direction, GeographicMapCellPosition@ oldGeographicMapCellPosition)
    {
        int LOCATION_CHANGE = 1;
        switch (direction) {
        case 0:
                return oldGeographicMapCellPosition.getColumn() - LOCATION_CHANGE;
        case 1:
                return oldGeographicMapCellPosition.getColumn() + LOCATION_CHANGE;
        case 2:
                return oldGeographicMapCellPosition.getColumn();
        case 3:
                return oldGeographicMapCellPosition.getColumn();
        default:
                jthrow(Exception().jinit_Exception("Only Four Directions"));
        }
        return 0;
    }
    

    bool isSameCellPosition(GeographicMapCellPosition@ fromGeographicMapCellPosition, GeographicMapCellPosition@ toGeographicMapCellPosition)
    {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        if (fromColumn == goColumn && fromRow == goRow) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    ABLayer@[]@ createAllBinaryTiledLayerArray(BasicGeographicMap@[]@ geographicMapInterfaceArray)
    {
        ABLayer@[]@ tiledLayerArray = array<ABLayer@>(int(geographicMapInterfaceArray.length()));
        return this.getAllBinaryTiledLayerArray(geographicMapInterfaceArray, tiledLayerArray, 0);
    }
    

    ABLayer@[]@ getAllBinaryTiledLayerArray(BasicGeographicMap@[]@ geographicMapInterfaceArray, ABLayer@[]@ tiledLayerArray, int startIndex)
    {
        BasicGeographicMap@ geographicMapInterface;
        int size = int(geographicMapInterfaceArray.length());
        int count = 0;
        for (int index = size + startIndex; --index >= startIndex; ) {
            @geographicMapInterface = geographicMapInterfaceArray[index];
            @tiledLayerArray[count++] = geographicMapInterface.getAllBinaryTiledLayer();
        }
        return tiledLayerArray;
    }
    

    void move(BasicGeographicMap@[]@ geographicMapInterfaceArray, int dx, int dy)
    {
        BasicGeographicMap@ geographicMapInterface;
        int size = int(geographicMapInterfaceArray.length());
        for (int index = size; --index >= 0; ) {
            @geographicMapInterface = geographicMapInterfaceArray[index];
            geographicMapInterface.getAllBinaryTiledLayer().moveDXY(dx, dy);
        }
    }
    

    void setPosition(BasicGeographicMap@[]@ geographicMapInterfaceArray, int x, int y)
    {
        BasicGeographicMap@ geographicMapInterface;
        int size = int(geographicMapInterfaceArray.length());
        for (int index = size; --index >= 0; ) {
            @geographicMapInterface = geographicMapInterfaceArray[index];
            geographicMapInterface.getAllBinaryTiledLayer().setPosition(x, y, geographicMapInterface.getAllBinaryTiledLayer().getZP());
        }
    }
}

namespace BasicGeographicMapUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = BasicGeographicMapUtil().jinit_BasicGeographicMapUtil();
    }

    BasicGeographicMapUtil@ jcell_instance;
    BasicGeographicMapUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(BasicGeographicMapUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    BasicGeographicMapUtil@ getInstance()
    {
        return BasicGeographicMapUtil::instance;
    }
}

