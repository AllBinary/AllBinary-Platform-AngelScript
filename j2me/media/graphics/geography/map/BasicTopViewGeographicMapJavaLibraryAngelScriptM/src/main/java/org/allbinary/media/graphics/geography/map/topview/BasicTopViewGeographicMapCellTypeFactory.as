/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.graphics.geography.map.topview

class BasicTopViewGeographicMapCellTypeFactory : GeographicMapCellTypeFactory
{
    BasicTopViewGeographicMapCellType@ BLOCK_CELL_TYPE;
    BasicTopViewGeographicMapCellType@ OFF_MAP_CELL_TYPE;
    BasicTopViewGeographicMapCellType@ FLOOR_CELL_TYPE;
    BasicTopViewGeographicMapCellType@ DOOR_CELL_TYPE;
    BasicTopViewGeographicMapCellType@ STAIRS_UP_CELL_TYPE;
    BasicTopViewGeographicMapCellType@ STAIRS_DOWN_CELL_TYPE;
    BasicTopViewGeographicMapCellType@ OTHER_CELL_TYPE;
    int maxTileId_BasicTopViewGeographicMapCellTypeFactory;
    

    BasicTopViewGeographicMapCellTypeFactory@ jinit_BasicTopViewGeographicMapCellTypeFactory(ABHashtable@ tileTypeToTileIdsMap, int maxTileId)
    {
        this.jinit_GeographicMapCellTypeFactory();
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        this.maxTileId_BasicTopViewGeographicMapCellTypeFactory = maxTileId;
        BasicTopViewGeographicMapStrings@ basicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings::getInstance();
        GeographicMapCellTypeFactory@ geographicMapCellTypeFactory = GeographicMapCellTypeFactory::getInstance();
        GeographicMapCellType@[]@ geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray();
        int type = 0;
        if (geographicMapCellTypeArray[type] is null) {
            RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType(CommonStrings::getInstance().UNKNOWN, type, 999, 0);
        } else {
        }
        BasicTopViewGeographicMapCellType@ BLOCK_CELL_TYPE = BasicTopViewGeographicMapCellType::createType(basicTopViewGeographicMapStrings.DEFAULT, 1, 1);
        BasicTopViewGeographicMapCellType@ OFF_MAP_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType@ FLOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType@ DOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType@ STAIRS_UP_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType@ STAIRS_DOWN_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType@ OTHER_CELL_TYPE = BLOCK_CELL_TYPE;
        JObject@[]@ keyArray = HashtableUtil::getInstance().getKeysAsArray(tileTypeToTileIdsMap);
        int size = int(keyArray.length());
        BasicArrayList@ idsWithTypeList;
        string key = "";
        BasicTopViewGeographicMapCellType@ basicPlatormGeographicMapCellType;
        for (int index = 0; index < size; index++) {
            key = jstringOf(keyArray[index]);
            @idsWithTypeList = cast<BasicArrayList>(tileTypeToTileIdsMap.get(jbox(key)));
            if ((key == basicTopViewGeographicMapStrings.WALL)) {
                @basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, 1000);
                @BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.OFF_MAP)) {
                @basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, 1001);
                @OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.FLOOR)) {
                @basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, 1);
                @FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.DOOR)) {
                @basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, 1);
                @DOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.STAIRS_UP)) {
                @basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, 1);
                @STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.STAIRS_DOWN)) {
                @basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, 1);
                @STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if ((key == basicTopViewGeographicMapStrings.OTHER)) {
                @basicPlatormGeographicMapCellType = BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, 1);
                @OTHER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        @this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        @this.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE;
        @this.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE;
        @this.DOOR_CELL_TYPE = DOOR_CELL_TYPE;
        @this.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE;
        @this.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE;
        @this.OTHER_CELL_TYPE = OTHER_CELL_TYPE;
        type = this.maxTileId_BasicTopViewGeographicMapCellTypeFactory - 1;
        if (geographicMapCellTypeArray[type] is null) {
            RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType(commonStrings.START, type, 1, 0);
        } else {
        }
        type = this.maxTileId_BasicTopViewGeographicMapCellTypeFactory - 2;
        if (geographicMapCellTypeArray[type] is null) {
            RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType(commonStrings.START, type, 1, 0);
        } else {
        }
        return this;
    }
    

    int getStartType()
    {
        return this.maxTileId_BasicTopViewGeographicMapCellTypeFactory - 1;
    }
    

    int getEndType()
    {
        return this.maxTileId_BasicTopViewGeographicMapCellTypeFactory - 2;
    }
    

    int getEmptyType()
    {
        return this.FLOOR_CELL_TYPE.getTypes()[0];
    }
    

    bool isPath(GeographicMapCellType@ cellType)
    {
        if (this.FLOOR_CELL_TYPE.isType(cellType)) {
            return true;
        }
        return false;
    }
    

    string toString()
    {
        return StringMaker().jinit_StringMaker().append("key: WALL/BLOCK_CELL_TYPE: ").append(this.BLOCK_CELL_TYPE.toString()).append("key: FLOOR_CELL_TYPE: ").append(this.FLOOR_CELL_TYPE.toString()).append("key: OTHER_CELL_TYPE: ").append(this.OTHER_CELL_TYPE.toString()).append("key: OFF_MAP_CELL_TYPE: ").append(this.OFF_MAP_CELL_TYPE.toString()).append("key: DOOR_CELL_TYPE: ").append(this.DOOR_CELL_TYPE.toString()).append("key: STAIRS_DOWN_CELL_TYPE: ").append(this.STAIRS_DOWN_CELL_TYPE.toString()).append("key: STAIRS_UP_CELL_TYPE: ").append(this.STAIRS_UP_CELL_TYPE.toString()).toString();
    }
}

