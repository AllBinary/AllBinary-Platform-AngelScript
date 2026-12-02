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
// package org.allbinary.media.graphics.geography.map.platform

class BasicPlatormGeographicMapCellTypeFactory : GeographicMapCellTypeFactory
{
    EnumerationUtil@ enumerationUtil_BasicPlatormGeographicMapCellTypeFactory;
    BasicPlatormGeographicMapCellType@ BLOCK_CELL_TYPE;
    BasicPlatormGeographicMapCellType@ JUMP_THRU_CELL_TYPE;
    BasicPlatormGeographicMapCellType@ LADDER_CELL_TYPE;
    int maxTileId_BasicPlatormGeographicMapCellTypeFactory;

    // Java field initializers run after the super constructor
    void jfields_BasicPlatormGeographicMapCellTypeFactory()
    {
    @this.enumerationUtil_BasicPlatormGeographicMapCellTypeFactory = EnumerationUtil::getInstance();
    
    
    
    
    }
    

    BasicPlatormGeographicMapCellTypeFactory@ jinit_BasicPlatormGeographicMapCellTypeFactory(ABHashtable@ tileTypeToTileIdsMap, int maxTileId)
    {
        this.jinit_GeographicMapCellTypeFactory();
        this.jfields_BasicPlatormGeographicMapCellTypeFactory();
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.INIT);
        this.maxTileId_BasicPlatormGeographicMapCellTypeFactory = maxTileId;
        GeographicMapCellType().jinit_GeographicMapCellType(0, 0);
        BasicPlatormGeographicMapCellType@ BLOCK_CELL_TYPE = BasicPlatormGeographicMapCellType::createType(1);
        BasicPlatormGeographicMapCellType@ JUMP_THRU_CELL_TYPE = BLOCK_CELL_TYPE;
        BasicPlatormGeographicMapCellType@ LADDER_CELL_TYPE = BLOCK_CELL_TYPE;
        string PLATFORM = "Platform";
        string JUMP_TRHU = "JumpThru";
        string LADDER = "Ladder";
        Enumeration@ enumeration = tileTypeToTileIdsMap.keys();
        BasicArrayList@ idsWithTypeList;
        string key = "";
        BasicPlatormGeographicMapCellType@ basicPlatormGeographicMapCellType;
        while (this.enumerationUtil_BasicPlatormGeographicMapCellTypeFactory.hasMoreElements(enumeration)) {
            key = jstringOf(this.enumerationUtil_BasicPlatormGeographicMapCellTypeFactory.nextElement(enumeration));
            this.logUtil.putF(key, this, commonStrings.INIT);
            @idsWithTypeList = cast<BasicArrayList>(tileTypeToTileIdsMap.get(jbox(key)));
            @basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType().jinit_BasicPlatormGeographicMapCellType(idsWithTypeList);
            if ((key == PLATFORM)) {
                @BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if ((key == JUMP_TRHU)) {
                @JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if ((key == LADDER)) {
                @LADDER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        @this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        @this.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE;
        @this.LADDER_CELL_TYPE = LADDER_CELL_TYPE;
        GeographicMapCellType().jinit_GeographicMapCellType(this.maxTileId_BasicPlatormGeographicMapCellTypeFactory - 1, 0);
        GeographicMapCellType().jinit_GeographicMapCellType(this.maxTileId_BasicPlatormGeographicMapCellTypeFactory - 2, 0);
        return this;
    }
    

    int getStartType()
    {
        return this.maxTileId_BasicPlatormGeographicMapCellTypeFactory - 1;
    }
    

    int getEndType()
    {
        return this.maxTileId_BasicPlatormGeographicMapCellTypeFactory - 2;
    }
    

    int getEmptyType()
    {
        return 0;
    }
    

    bool isPath(GeographicMapCellType@ cellType)
    {
        if (cellType.getType() == 0) {
            return true;
        }
        return false;
    }
}

