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

class AllBinaryJ2METiledLayer : AllBinaryTiledLayer
{
    TiledLayer@ tiledLayerP;
    int debugColor;
    Font@ font2;

    // Java field initializers run after the super constructor
    void jfields_AllBinaryJ2METiledLayer()
    {
    
    
    @this.font2 = Font::getFont_jstatic(Font::FACE_SYSTEM, Font::STYLE_PLAIN, 4);
    }
    

    AllBinaryJ2METiledLayer@ jinit_AllBinaryJ2METiledLayer(JInteger@ dataId, TiledLayer@ tiledLayer, int[]@[]@ mapTwoDArray, int debugColor)
    {
        this.jinit_AllBinaryTiledLayer(dataId, tiledLayer.getWidth(), tiledLayer.getHeight(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight());
        this.jfields_AllBinaryJ2METiledLayer();
        @this.tiledLayerP = tiledLayer;
        this.debugColor = debugColor;
        this.setCells(mapTwoDArray);
        return this;
    }
    

    void paint(Graphics@ graphics)
    {
        this.tiledLayerP.paint(graphics);
    }
    

    void paintDebug(Graphics@ graphics)
    {
        Font@ font = graphics.getFont();
        graphics.setFont(this.font2);
        graphics.setColor(this.debugColor);
        int x = this.tiledLayerP.getX();
        int y = this.tiledLayerP.getY();
        int firstColumn = 0;
        int firstRow = 0;
        int totalColumns = this.tiledLayerP.getColumns();
        int totalRows = this.tiledLayerP.getRows();
        int x0 = x;
        int tile = 0;
        int tileHeight = this.tiledLayerP.getCellHeight();
        int tileWidth = this.tiledLayerP.getCellWidth();
        CommonSeps@ commonSeps = CommonSeps::getInstance();
        StringMaker@ stringMaker = StringMaker().jinit_StringMaker();
        for (int rowIndex = firstRow; rowIndex < totalRows; rowIndex++, y += tileHeight) {
            x = x0;
            for (int columnIndex = firstColumn; columnIndex < totalColumns; columnIndex++, x += tileWidth) {
                tile = this.tiledLayerP.getCell(columnIndex, rowIndex);
                if (tile < 0) {
                    tile = this.tiledLayerP.getAnimatedTile(tile);
                }
                if (tile == 0) {
                    continue;
                }
                tile--;
                stringMaker.delete(0, stringMaker.length());
                graphics.drawString(stringMaker.appendint(columnIndex).append(commonSeps.COMMA).appendint(rowIndex).append(commonSeps.COLON).appendint(tile).toString(), x + 5, y + 10, 0);
            }
        }
        graphics.setFont(font);
    }
    

    void moveDXY(int dx, int dy)
    {
        this.tiledLayerP.move(dx, dy);
        AllBinaryTiledLayer::moveDXY(-dx, -dy);
    }
    

    void setPosition(int x, int y, int z)
    {
        this.tiledLayerP.setPosition(x, y);
        AllBinaryTiledLayer::setPosition(-x, -y, z);
    }
    

    TiledLayer@ getTiledLayer()
    {
        return this.tiledLayerP;
    }
    

    int getCellWidth()
    {
        return this.tiledLayerP.getCellWidth();
    }
    

    int getCellHeight()
    {
        return this.tiledLayerP.getCellHeight();
    }
    

    int getCell(int col, int row)
    {
        return this.tiledLayerP.getCell(col, row);
    }
    

    int getColumns()
    {
        return this.tiledLayerP.getColumns();
    }
    

    int getRows()
    {
        return this.tiledLayerP.getRows();
    }
    

    void setCell(int col, int row, int index)
    {
        this.tiledLayerP.setCell(col, row, index);
    }
    

    int getAnimatedTile(int animationTileIndex)
    {
        return this.tiledLayerP.getAnimatedTile(animationTileIndex);
    }
}

