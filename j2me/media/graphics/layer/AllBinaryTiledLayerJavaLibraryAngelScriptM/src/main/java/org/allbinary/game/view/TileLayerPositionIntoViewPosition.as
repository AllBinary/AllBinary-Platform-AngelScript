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
// package org.allbinary.game.view

class TileLayerPositionIntoViewPosition : ViewPosition
{
    ABLayer@ tiledLayer_TileLayerPositionIntoViewPosition;

    // Java field initializers run after the super constructor
    void jfields_TileLayerPositionIntoViewPosition()
    {
    @this.tiledLayer_TileLayerPositionIntoViewPosition = NullLayer::getInstance();
    }
    

    TileLayerPositionIntoViewPosition@ jinit_TileLayerPositionIntoViewPosition()
    {
        this.jinit_ViewPosition(0, 0, 0);
        this.jfields_TileLayerPositionIntoViewPosition();
        return this;
    }
    

    int getX()
    {
        return ViewPosition::getX() - this.tiledLayer_TileLayerPositionIntoViewPosition.getXP();
    }
    

    int getY()
    {
        return ViewPosition::getY() - this.tiledLayer_TileLayerPositionIntoViewPosition.getYP();
    }
    

    int getZ()
    {
        return ViewPosition::getZ() - this.tiledLayer_TileLayerPositionIntoViewPosition.getZP();
    }
    

    void setTiledLayer(AllBinaryTiledLayer@ tiledLayer)
    {
        @this.tiledLayer_TileLayerPositionIntoViewPosition = tiledLayer;
    }
}

