/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

class GeologicalGeographicMapCellPositionFactoryInitVisitor : JObjectBase, GeographicMapCellPositionFactoryInitVisitorInterface
{

    GeologicalGeographicMapCellPositionFactoryInitVisitor@ jinit_GeologicalGeographicMapCellPositionFactoryInitVisitor()
    {
        return this;
    }
    

    void visit(AllBinaryTiledLayer@ tiledLayer, GeographicMapCellPosition@ cellPosition)
    {
        GeologicalGeographicMapCellPosition@ geologicalGeographicMapCellPosition = (cast<GeologicalGeographicMapCellPosition>(cellPosition));
        geologicalGeographicMapCellPosition.getGeologicalResource().init();
    }
}

