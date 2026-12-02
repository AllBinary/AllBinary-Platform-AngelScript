/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer.geological.resources

class GeologicalGeographicMapCellPositionFactory : JObjectBase, GeographicMapCellPositionFactoryInterface
{
    int[]@ resourcePerMapCellType_GeologicalGeographicMapCellPositionFactory;
    

    GeologicalGeographicMapCellPositionFactory@ jinit_GeologicalGeographicMapCellPositionFactory(int[]@ resourcePerMapCellType)
    {
        @this.resourcePerMapCellType_GeologicalGeographicMapCellPositionFactory = resourcePerMapCellType;
        return this;
    }
    

    GeographicMapCellPosition@ getInstance(BasicGeographicMap@ geographicMapInterface, int i_column, int i_row, int columns, int rows, int width, int height)
    {
        AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int resources = this.resourcePerMapCellType_GeologicalGeographicMapCellPositionFactory[tiledLayer.getCell(i_column, i_row)] + MyRandomFactory::getInstance().getAbsoluteNextInt(1000);
        return GeologicalGeographicMapCellPosition().jinit_GeologicalGeographicMapCellPosition(i_column, i_row, columns, rows, width, height, GeologicalResource().jinit_GeologicalResource(resources));
    }
}

