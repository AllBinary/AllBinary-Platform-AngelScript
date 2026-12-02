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
// package org.allbinary.game.layer

class TileLayerItem : ABCustomItem, ABCustomItemInterface
{
    AllBinaryTiledLayer@ tiledLayer_TileLayerItem;
    

    TileLayerItem@ jinit_TileLayerItem(string label, AllBinaryTiledLayer@ tiledLayer, int layout, string altText, BasicColor@ backgroundBasicColor, BasicColor@ foregroundBasicColor)
    {
        this.jinit_ABCustomItem(label, backgroundBasicColor, foregroundBasicColor);
        @this.tiledLayer_TileLayerItem = tiledLayer;
        return this;
    }
    

    void setOwner(Screen@ owner)
    {
    }
    

    int getMinimumWidth()
    {
        return this.tiledLayer_TileLayerItem.getWidth();
    }
    

    int getMinimumHeight()
    {
        return this.tiledLayer_TileLayerItem.getHeight();
    }
    

    int getMinContentHeight()
    {
        return this.tiledLayer_TileLayerItem.getHeight();
    }
    

    int getMinContentWidth()
    {
        return this.tiledLayer_TileLayerItem.getWidth();
    }
    

    int getPrefContentHeight(int width)
    {
        return this.tiledLayer_TileLayerItem.getHeight();
    }
    

    int getPrefContentWidth(int height)
    {
        return this.tiledLayer_TileLayerItem.getWidth();
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        this.tiledLayer_TileLayerItem.setPosition(x, y, this.tiledLayer_TileLayerItem.getZP());
        this.tiledLayer_TileLayerItem.paint(graphics);
    }
    

    void paintUnselected(Graphics@ graphics, int x, int y)
    {
    }
    

    string getLabel()
    {
        return ABCustomItem::getLabel();
    }
}

