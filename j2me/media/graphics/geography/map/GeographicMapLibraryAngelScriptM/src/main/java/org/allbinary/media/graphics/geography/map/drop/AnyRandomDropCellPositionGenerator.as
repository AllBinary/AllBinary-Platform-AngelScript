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

class AnyRandomDropCellPositionGenerator : BaseDropCellPositionGenerator
{
    BasicArrayList@ list;
    JObject@ geographicMapInterface;

    // Java field initializers run after the super constructor
    void jfields_AnyRandomDropCellPositionGenerator()
    {
    @this.list = BasicArrayListD().jinit_BasicArrayListD();
    @this.geographicMapInterface = NullUtil::getInstance().NULL_OBJECT;
    }

    AnyRandomDropCellPositionGenerator@ jinit_AnyRandomDropCellPositionGenerator()
    {
        this.jinit_BaseDropCellPositionGenerator();
        this.jfields_AnyRandomDropCellPositionGenerator();
        return this;
    }
    

    void update(AllBinaryGameLayerManager@ allBinaryGameLayerManager, BasicGeographicMap@ geographicMapInterface)
    {
        @this.geographicMapInterface = geographicMapInterface;
        BasicGeographicMapCellPositionFactory@ basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        MyRandomFactory@ randomFactory = MyRandomFactory::getInstance();
        AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int total = tiledLayer.getColumns() * tiledLayer.getRows();
        int randomColumn = 0;
        int randomRow = 0;
        GeographicMapCellPosition@ geographicMapCellPosition;
        for (int index = total; --index >= 0; ) {
            randomColumn = randomFactory.getAbsoluteNextInt(tiledLayer.getColumns());
            randomRow = randomFactory.getAbsoluteNextInt(tiledLayer.getRows());
            @geographicMapCellPosition = basicGeographicMapCellPositionFactory.getAt(randomColumn, randomRow);
            if (this.isDropAllowedAt(geographicMapCellPosition)) {
                this.list.add(geographicMapCellPosition);
            }
        }
    }
    

    void processTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
    }
}

