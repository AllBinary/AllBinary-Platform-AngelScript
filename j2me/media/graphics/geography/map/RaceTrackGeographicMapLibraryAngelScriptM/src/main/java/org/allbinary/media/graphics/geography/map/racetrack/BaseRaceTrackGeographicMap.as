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
// package org.allbinary.media.graphics.geography.map.racetrack

class BaseRaceTrackGeographicMap : BasicGeographicMap, RaceTrackGeographicMapInterface
{
    LogUtil@ logUtil;
    RaceTrackInfo@ raceTrackInfo_BaseRaceTrackGeographicMap;
    RaceTrackData@ raceTrackData_BaseRaceTrackGeographicMap;
    BasicGeographicMap@ miniGeographicMap_BaseRaceTrackGeographicMap;

    // Java field initializers run after the super constructor
    void jfields_BaseRaceTrackGeographicMap()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    
    }
    

    BaseRaceTrackGeographicMap@ jinit_BaseRaceTrackGeographicMap(RaceTrackInfo@ raceTrackInfo, RaceTrackData@ raceTrackData, AllBinaryTiledLayer@ tiledLayer, BasicGeographicMap@ miniGeographicMap, GeographicMapCellPositionFactoryInterface@ geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory@ geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory@ geographicMapCellTypeFactory)
    {
        this.jinit_BasicGeographicMap(raceTrackInfo.getId(), raceTrackInfo.getName(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayer, raceTrackInfo.getForegroundBasicColor(), raceTrackInfo.getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        this.jfields_BaseRaceTrackGeographicMap();
        @this.raceTrackInfo_BaseRaceTrackGeographicMap = raceTrackInfo;
        @this.raceTrackData_BaseRaceTrackGeographicMap = raceTrackData;
        @this.miniGeographicMap_BaseRaceTrackGeographicMap = miniGeographicMap;
        AllBinaryTiledLayer@ miniTiledLayer = this.miniGeographicMap_BaseRaceTrackGeographicMap.getAllBinaryTiledLayer();
        if (miniTiledLayer.getColumns() != this.getGeographicMapCellPositionFactory().getColumns()) {
            string error = StringMaker().jinit_StringMaker().append("RaceTrackMap has incorrect Mini Map columns: ").appendint(miniTiledLayer.getColumns()).append(" != ").appendint(this.getGeographicMapCellPositionFactory().getColumns()).toString();
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            jthrow(Exception().jinit_Exception(error));
        }
        if (miniTiledLayer.getRows() != this.getGeographicMapCellPositionFactory().getRows()) {
            string error = "RaceTrackMap has incorrect Mini Map rows";
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            jthrow(Exception().jinit_Exception(error));
        }
        return this;
    }
    

    RaceTrackInfo@ getRaceTrackInfo()
    {
        return this.raceTrackInfo_BaseRaceTrackGeographicMap;
    }
    

    void setRaceTrackInfo(RaceTrackInfo@ aRaceTrackInfo)
    {
        @this.raceTrackInfo_BaseRaceTrackGeographicMap = aRaceTrackInfo;
    }
    

    void setMiniBasicGeographicMap(BasicGeographicMap@ miniBasicGeographicMap)
    {
        @this.miniGeographicMap_BaseRaceTrackGeographicMap = miniBasicGeographicMap;
    }
    

    BasicGeographicMap@ getMiniBasicGeographicMap()
    {
        return this.miniGeographicMap_BaseRaceTrackGeographicMap;
    }
    

    RaceTrackData@ getRaceTrackData()
    {
        return this.raceTrackData_BaseRaceTrackGeographicMap;
    }
    

    void setRaceTrackData(RaceTrackData@ raceTrackData)
    {
        @this.raceTrackData_BaseRaceTrackGeographicMap = raceTrackData;
    }
    

    JInteger@ getId()
    {
        return BasicGeographicMap::getId();
    }
    

    string getName()
    {
        return BasicGeographicMap::getName();
    }
    

    void reset()
    {
        BasicGeographicMap::reset();
    }
    

    AllBinaryTiledLayer@ getAllBinaryTiledLayer()
    {
        return BasicGeographicMap::getAllBinaryTiledLayer();
    }
    

    int getCellTypeFromMapCellTypeInt(int cellTypeId)
    {
        return BasicGeographicMap::getCellTypeFromMapCellTypeInt(cellTypeId);
    }
    

    GeographicMapCellType@ getCellTypeAt(GeographicMapCellPosition@ cellPosition)
    {
        return BasicGeographicMap::getCellTypeAt(cellPosition);
    }
    

    BasicColor@ getForegroundBasicColor()
    {
        return BasicGeographicMap::getForegroundBasicColor();
    }
    

    BasicColor@ getBackgroundBasicColor()
    {
        return BasicGeographicMap::getBackgroundBasicColor();
    }
}

