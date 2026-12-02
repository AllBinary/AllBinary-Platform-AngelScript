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

class CellPositionsUtil : JObjectBase
{
    BasicArrayList@ reusableSingleThreadedSurroundingList_CellPositionsUtil;
    int[]@[]@ surroundArray_CellPositionsUtil;

    // Java field initializers run after the super constructor
    void jfields_CellPositionsUtil()
    {
    @this.reusableSingleThreadedSurroundingList_CellPositionsUtil = BasicArrayListS().jinit_BasicArrayListS(8);
    @this.surroundArray_CellPositionsUtil = array<int[]@> = {array<int> = {-1, -1}, array<int> = {0, -1}, array<int> = {1, -1}, array<int> = {-1, 1}, array<int> = {0, 1}, array<int> = {1, 1}, array<int> = {1, 0}, array<int> = {-1, 0}};
    }

    CellPositionsUtil@ jinit_CellPositionsUtil()
    {
        this.jfields_CellPositionsUtil();
        return this;
    }
    

    BasicArrayList@ getAll(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ topRightGeographicMapCellPosition, int columns, int rows, BasicArrayList@ reusableList)
    {
        reusableList.clear();
        BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        int lastColumn = topRightGeographicMapCellPosition.getColumn() + columns;
        int lastRow = topRightGeographicMapCellPosition.getRow() + rows;
        if ((columns > 1 && lastColumn > geographicMapInterface.getAllBinaryTiledLayer().getColumns()) || (rows > 1 && lastRow > geographicMapInterface.getAllBinaryTiledLayer().getRows())) {
            return reusableList;
        }
        for (int rowIndex = 0; rowIndex < rows; rowIndex++) {
            for (int columnIndex = 0; columnIndex < columns; columnIndex++) {
                GeographicMapCellPosition@ geographicMapCellPosition = geographicMapCellPositionFactory.getAt(topRightGeographicMapCellPosition.getColumn() + columnIndex, topRightGeographicMapCellPosition.getRow() + rowIndex);
                reusableList.add(geographicMapCellPosition);
            }
        }
        return reusableList;
    }
    

    BasicArrayList@ getAllSurrounding(BasicGeographicMap@ geographicMapInterface, BasicArrayList@ occupyList, BasicArrayList@ reusableList)
    {
        reusableList.clear();
        for (int index = occupyList.size() - 1; index >= 0; index--) {
            GeographicMapCellPosition@ layerGeographicMapCellPosition = cast<GeographicMapCellPosition>(occupyList.get(index));
            BasicArrayList@ surroundingGeographicMapCellPositionList = this.getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, this.reusableSingleThreadedSurroundingList_CellPositionsUtil);
            for (int index2 = surroundingGeographicMapCellPositionList.size() - 1; index2 >= 0; index2--) {
                GeographicMapCellPosition@ geographicMapCellPosition = cast<GeographicMapCellPosition>(surroundingGeographicMapCellPositionList.get(index2));
                if (!reusableList.contains(geographicMapCellPosition) && !occupyList.contains(geographicMapCellPosition)) {
                    reusableList.add(geographicMapCellPosition);
                }
            }
        }
        return reusableList;
    }
    

    BasicArrayList@ getAllSurroundingAt(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ layerGeographicMapCellPosition, BasicArrayList@ reusableSurroundingList)
    {
        reusableSurroundingList.clear();
        BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int row = 0;
        int column = 0;
        for (int index = 0; index < 8; index++) {
            column = layerGeographicMapCellPosition.getColumn() + this.surroundArray_CellPositionsUtil[index][0];
            row = layerGeographicMapCellPosition.getRow() + this.surroundArray_CellPositionsUtil[index][1];
            if (tiledLayer.isOnTileLayer(column, row)) {
                GeographicMapCellPosition@ geographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row);
                reusableSurroundingList.add(geographicMapCellPosition);
            }
        }
        return reusableSurroundingList;
    }
}

namespace CellPositionsUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = CellPositionsUtil().jinit_CellPositionsUtil();
    }

    CellPositionsUtil@ jcell_instance;
    CellPositionsUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(CellPositionsUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    CellPositionsUtil@ getInstance()
    {
        return CellPositionsUtil::instance;
    }
}

