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

class SimpleGeographicMap : JObjectBase
{
    CommonStrings@ commonStrings;
    JInteger@ id_SimpleGeographicMap;
    string name_SimpleGeographicMap;
    int[]@ cellTypeIdToGeographicMapCellType;
    AllBinaryTiledLayer@ tiledLayer_SimpleGeographicMap;
    BasicColor@ foregroundBasicColor_SimpleGeographicMap;
    BasicColor@ backgroundBasicColor_SimpleGeographicMap;
    GeographicMapCellTypeFactory@ geographicMapCellTypeFactory_SimpleGeographicMap;

    // Java field initializers run after the super constructor
    void jfields_SimpleGeographicMap()
    {
    @this.commonStrings = CommonStrings::getInstance();
    
    
    
    
    @this.foregroundBasicColor_SimpleGeographicMap = BasicColorFactory::getInstance().NULL_COLOR;
    @this.backgroundBasicColor_SimpleGeographicMap = BasicColorFactory::getInstance().NULL_COLOR;
    @this.geographicMapCellTypeFactory_SimpleGeographicMap = GeographicMapCellTypeFactory::getInstance();
    }
    

    SimpleGeographicMap@ jinit_SimpleGeographicMap(JInteger@ id, string name, int[]@ cellTypeIdToGeographicMapCellType, AllBinaryTiledLayer@ tiledLayer, BasicColor@ foregroundBasicColor, BasicColor@ backgroundBasicColor)
    {
        this.jfields_SimpleGeographicMap();
        @this.id_SimpleGeographicMap = id;
        this.name_SimpleGeographicMap = name;
        @this.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType;
        @this.tiledLayer_SimpleGeographicMap = tiledLayer;
        this.setBackgroundBasicColor(backgroundBasicColor);
        this.setForegroundBasicColor(foregroundBasicColor);
        return this;
    }
    

    JInteger@ getId()
    {
        return this.id_SimpleGeographicMap;
    }
    

    string getName()
    {
        return this.name_SimpleGeographicMap;
    }
    

    void reset()
    {
    }
    

    AllBinaryTiledLayer@ getAllBinaryTiledLayer()
    {
        return this.tiledLayer_SimpleGeographicMap;
    }
    

    GeographicMapCellType@ getCellTypeAt(GeographicMapCellPosition@ cellPosition)
    {
        int i_column = cellPosition.getColumn();
        int i_row = cellPosition.getRow();
        int cellTypeId = this.tiledLayer_SimpleGeographicMap.getCell(i_column, i_row);
        if (cellTypeId < 0) {
            cellTypeId = this.tiledLayer_SimpleGeographicMap.getAnimatedTile(cellTypeId);
        }
        return this.geographicMapCellTypeFactory_SimpleGeographicMap.get(this.cellTypeIdToGeographicMapCellType[cellTypeId]);
    }
    

    int getCellTypeFromMapCellTypeInt(int cellTypeId)
    {
        return this.cellTypeIdToGeographicMapCellType[cellTypeId];
    }
    

    BasicColor@ getForegroundBasicColor()
    {
        return this.foregroundBasicColor_SimpleGeographicMap;
    }
    

    void setForegroundBasicColor(BasicColor@ foregroundBasicColor)
    {
        @this.foregroundBasicColor_SimpleGeographicMap = foregroundBasicColor;
    }
    

    BasicColor@ getBackgroundBasicColor()
    {
        return this.backgroundBasicColor_SimpleGeographicMap;
    }
    

    void setBackgroundBasicColor(BasicColor@ backgroundBasicColor)
    {
        @this.backgroundBasicColor_SimpleGeographicMap = backgroundBasicColor;
    }
}

