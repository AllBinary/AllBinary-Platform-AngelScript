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

class BasicGeographicMap : SimpleGeographicMap, GeographicMapInterface
{
    MathUtil@ mathUtil_BasicGeographicMap;
    BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory_BasicGeographicMap;
    GeographicMapCellPositionFactoryInterface@ geographicMapCellPositionFactoryInterface_BasicGeographicMap;
    GeographicMapCellTypeFactory@ geographicMapCellTypeFactory_BasicGeographicMap;

    // Java field initializers run after the super constructor
    void jfields_BasicGeographicMap()
    {
    @this.mathUtil_BasicGeographicMap = MathUtil::getInstance();
    
    
    
    }
    

    BasicGeographicMap@ jinit_BasicGeographicMap(JInteger@ id, string name, int[]@ cellTypeIdToGeographicMapCellType, AllBinaryTiledLayer@ tiledLayer, BasicColor@ foregroundBasicColor, BasicColor@ backgroundBasicColor, GeographicMapCellPositionFactoryInterface@ geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory@ geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory@ geographicMapCellTypeFactory)
    {
        this.jinit_SimpleGeographicMap(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor);
        this.jfields_BasicGeographicMap();
        @this.geographicMapCellPositionFactoryInterface_BasicGeographicMap = geographicMapCellPositionFactoryInterface;
        @this.geographicMapCellPositionFactory_BasicGeographicMap = geographicMapCellPositionBaseFactory.getInstance(this);
        @this.geographicMapCellTypeFactory_BasicGeographicMap = geographicMapCellTypeFactory;
        return this;
    }
    

    GeographicMapCellPosition@ getCellPosition(int direction, GeographicMapCellPosition@ oldGeographicMapCellPosition)
    {
        switch (direction) {
        case 0:
                return this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(oldGeographicMapCellPosition.getColumn() - 1, oldGeographicMapCellPosition.getRow());
        case 1:
                return this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(oldGeographicMapCellPosition.getColumn() + 1, oldGeographicMapCellPosition.getRow());
        case 2:
                return this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() - 1);
        case 3:
                return this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() + 1);
        default:
                jthrow(Exception().jinit_Exception("Only Four Directions"));
        }
        return null;
    }
    

    GeographicMapCellPosition@ getCellPositionNoThrow(int direction, GeographicMapCellPosition@ oldGeographicMapCellPosition)
    {
        switch (direction) {
        case 0:
                if (oldGeographicMapCellPosition.getColumn() - 1 >= 0) {
                    return this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(oldGeographicMapCellPosition.getColumn() - 1, oldGeographicMapCellPosition.getRow());
                } else {
                    return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
        case 1:
                if (oldGeographicMapCellPosition.getColumn() + 1 < this.getAllBinaryTiledLayer().getColumns()) {
                    return this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(oldGeographicMapCellPosition.getColumn() + 1, oldGeographicMapCellPosition.getRow());
                } else {
                    return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
        case 2:
                if (oldGeographicMapCellPosition.getRow() - 1 >= 0) {
                    return this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() - 1);
                } else {
                    return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
        case 3:
                if (oldGeographicMapCellPosition.getRow() + 1 < this.getAllBinaryTiledLayer().getRows()) {
                    return this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() + 1);
                } else {
                    return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
        default:
                return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        return null;
    }
    

    bool isOfFourDirections(GeographicMapCellPosition@ oldGeographicMapCellPosition, GeographicMapCellPosition@ newGeographicMapCellPosition)
    {
        for (int index = 0; index < 4; index++) {
            if (newGeographicMapCellPosition is this.getCellPositionNoThrow(index, oldGeographicMapCellPosition)) {
                return true;
            }
        }
        return false;
    }
    

    GeographicMapCellPosition@ getCellPositionAtXY(int x, int y)
    {
        AllBinaryTiledLayer@ allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int i_column = this.mathUtil_BasicGeographicMap.abs(x / allBinaryTiledLayer.getCellHeight());
        int i_row = this.mathUtil_BasicGeographicMap.abs(y / allBinaryTiledLayer.getCellWidth());
        return this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(i_column, i_row);
    }
    

    GeographicMapCellPosition@ getCellPositionAtXYNoThrow(int x, int y)
    {
        AllBinaryTiledLayer@ allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int i_column = this.mathUtil_BasicGeographicMap.abs(x / allBinaryTiledLayer.getCellHeight());
        int i_row = this.mathUtil_BasicGeographicMap.abs(y / allBinaryTiledLayer.getCellWidth());
        if (allBinaryTiledLayer.getColumns() > i_column && allBinaryTiledLayer.getRows() > i_row) {
            try {
                return this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(i_column, i_row);
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
                else { jthrow(jex0); }
            }
        } else {
            return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        return null;
    }
    

    bool isOnMap(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        AllBinaryTiledLayer@ allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int i_column = geographicMapCellPosition.getColumn();
        int i_row = geographicMapCellPosition.getRow();
        if (allBinaryTiledLayer.getColumns() > i_column && allBinaryTiledLayer.getRows() > i_row) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    BasicArrayList@ getCellPositionAtNoThrow(int x, int y, int x2, int y2, BasicArrayList@ geographicMapCellPositionList)
    {
        geographicMapCellPositionList.clear();
        AllBinaryTiledLayer@ allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int i_columnMin = this.mathUtil_BasicGeographicMap.abs(x / allBinaryTiledLayer.getCellHeight());
        int i_rowMin = this.mathUtil_BasicGeographicMap.abs(y / allBinaryTiledLayer.getCellWidth());
        int i_columnMax = this.mathUtil_BasicGeographicMap.abs(x2 / allBinaryTiledLayer.getCellHeight()) + 1;
        int i_rowMax = this.mathUtil_BasicGeographicMap.abs(y2 / allBinaryTiledLayer.getCellWidth()) + 1;
        for (int columnIndex = i_columnMin; columnIndex < i_columnMax; columnIndex++) {
            for (int rowIndex = i_rowMin; rowIndex < i_rowMax; rowIndex++) {
                if (allBinaryTiledLayer.getColumns() > columnIndex && allBinaryTiledLayer.getRows() > rowIndex) {
                    geographicMapCellPositionList.add(this.geographicMapCellPositionFactory_BasicGeographicMap.getAt(columnIndex, rowIndex));
                }
            }
        }
        return geographicMapCellPositionList;
    }
    

    bool getCellPositionsAt(ABLayer@ layer, GeographicMapCellPosition@[]@[]@ currentCellPositionArray, GeographicMapCellPosition@[]@[]@ cellPositionArray)
    {
        bool hasChanged = false;
        int size = int(cellPositionArray.length());
        int size2 = int(cellPositionArray[0].length());
        int xPortion = layer.getXP() / (size - 1);
        int yPortion = layer.getYP() / (size - 1);
        for (int index = 0; index < size; index++) {
            for (int index2 = 0; index2 < size2; index2++) {
                int x = xPortion * index;
                int y = yPortion * index;
                @cellPositionArray[index][index2] = this.getCellPositionAtXY(x, y);
                if (currentCellPositionArray[index][index2] !is cellPositionArray[index][index2]) {
                    hasChanged = true;
                }
            }
        }
        return hasChanged;
    }
    

    GeographicMapCellType@ getCellTypeAtXY(int x, int y)
    {
        GeographicMapCellPosition@ cellPosition = this.getCellPositionAtXY(x, y);
        return this.getCellTypeAt(cellPosition);
    }
    

    BasicGeographicMapCellPositionFactory@ getGeographicMapCellPositionFactory()
    {
        return this.geographicMapCellPositionFactory_BasicGeographicMap;
    }
    

    GeographicMapCellPositionFactoryInterface@ getGeographicMapCellPositionFactoryInterface()
    {
        return this.geographicMapCellPositionFactoryInterface_BasicGeographicMap;
    }
    

    GeographicMapCellTypeFactory@ getGeographicMapCellTypeFactory()
    {
        return this.geographicMapCellTypeFactory_BasicGeographicMap;
    }
    

    JInteger@ getId()
    {
        return SimpleGeographicMap::getId();
    }
    

    string getName()
    {
        return SimpleGeographicMap::getName();
    }
    

    void reset()
    {
        SimpleGeographicMap::reset();
    }
    

    AllBinaryTiledLayer@ getAllBinaryTiledLayer()
    {
        return SimpleGeographicMap::getAllBinaryTiledLayer();
    }
    

    int getCellTypeFromMapCellTypeInt(int cellTypeId)
    {
        return SimpleGeographicMap::getCellTypeFromMapCellTypeInt(cellTypeId);
    }
    

    GeographicMapCellType@ getCellTypeAt(GeographicMapCellPosition@ cellPosition)
    {
        return SimpleGeographicMap::getCellTypeAt(cellPosition);
    }
    

    BasicColor@ getForegroundBasicColor()
    {
        return SimpleGeographicMap::getForegroundBasicColor();
    }
    

    BasicColor@ getBackgroundBasicColor()
    {
        return SimpleGeographicMap::getBackgroundBasicColor();
    }
}

namespace BasicGeographicMap
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = array<BasicGeographicMap@>(0);
    }

    BasicGeographicMap@[]@ jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
    BasicGeographicMap@[]@ get_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY() property { jclinit(); return jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY; }
    void set_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(BasicGeographicMap@[]@ value) property { jclinit(); @jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = value; }
}

