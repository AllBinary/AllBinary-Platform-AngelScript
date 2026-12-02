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
// package org.allbinary.game.behavior.topview

class NonPlayerTopViewCharacterBehavior : TopViewCharacterBehavior
{
    MultiGeographicMapBehavior@ geographicMapBehavior_NonPlayerTopViewCharacterBehavior;
    BasicTerrainInfo@ CLIFF_NonPlayerTopViewCharacterBehavior;

    // Java field initializers run after the super constructor
    void jfields_NonPlayerTopViewCharacterBehavior()
    {
    @this.geographicMapBehavior_NonPlayerTopViewCharacterBehavior = MultiGeographicMapBehavior().jinit_MultiGeographicMapBehavior();
    @this.CLIFF_NonPlayerTopViewCharacterBehavior = BasicTerrainInfo().jinit_BasicTerrainInfo(AngleFactory::getInstance().DOWN);
    }

    NonPlayerTopViewCharacterBehavior@ jinit_NonPlayerTopViewCharacterBehavior()
    {
        this.jinit_TopViewCharacterBehavior();
        this.jfields_NonPlayerTopViewCharacterBehavior();
        return this;
    }
    

    void terrainEvent(AllBinaryLayer@ layer, Direction@ direction, int x, int y, BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        int maxColumns = geographicMapInterfaceArray[0].getAllBinaryTiledLayer().getColumns();
        if (geographicMapCellPosition.getColumn() > 0 && geographicMapCellPosition.getColumn() < maxColumns) {
            GeographicMapCellPosition@ nextTerrainGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory();
            if (direction is DirectionFactory::getInstance().LEFT) {
                @nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() - 1, geographicMapCellPosition.getRow());
            } else if (direction is DirectionFactory::getInstance().RIGHT) {
                @nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() + 1, geographicMapCellPosition.getRow());
            }
            this.geographicMapBehavior_NonPlayerTopViewCharacterBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                TerrainEvent@ terrainEvent = TerrainEventCircularStaticPool::getInstance().getNext(this.CLIFF_NonPlayerTopViewCharacterBehavior);
                TerrainEventHandler::getInstance(layer).fireEvent(terrainEvent);
            }
        }
    }
    

    void terrainMove(AllBinaryLayer@ layer, BasicGeographicMap@[]@ geographicMapInterfaceArray, int x, int y)
    {
        layer.moveDXY(x, y);
    }
}

