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

class AllBinaryTiledLayer : ABLayer, NamedInterface, PaintableInterface
{
    int cellWidth_AllBinaryTiledLayer;
    int cellHeight_AllBinaryTiledLayer;
    int halfWidth_AllBinaryTiledLayer;
    int halfHeight_AllBinaryTiledLayer;
    int halfCellWidth_AllBinaryTiledLayer;
    int halfCellHeight_AllBinaryTiledLayer;
    JInteger@ dataId_AllBinaryTiledLayer;
    

    AllBinaryTiledLayer@ jinit_AllBinaryTiledLayer(JInteger@ dataId, int width, int height, int cellWidth, int cellHeight)
    {
        this.jinit_ABLayer(0, 0);
        @this.dataId_AllBinaryTiledLayer = dataId;
        this.setLayerWidth(width);
        this.setLayerHeight(height);
        ABLayer::setPosition(0, 0, 0);
        this.cellWidth_AllBinaryTiledLayer = cellWidth;
        this.cellHeight_AllBinaryTiledLayer = cellHeight;
        this.halfWidth_AllBinaryTiledLayer = (this.getWidth() >>> 1);
        this.halfHeight_AllBinaryTiledLayer = (this.getHeight() >>> 1);
        this.halfCellWidth_AllBinaryTiledLayer = (cellWidth >>> 1);
        this.halfCellHeight_AllBinaryTiledLayer = (cellHeight >>> 1);
        return this;
    }
    

    void setCells(int[]@[]@ mapTwoDArray)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("Start: r: ");
        stringBuffer.appendint(int(mapTwoDArray.length()));
        stringBuffer.append(" c: ");
        stringBuffer.appendint(int(mapTwoDArray[0].length()));
        stringBuffer.append(" rows: ");
        stringBuffer.appendint(this.getRows());
        stringBuffer.append(" columns: ");
        stringBuffer.appendint(this.getColumns());
        this.logUtil.putF(stringBuffer.toString(), this, "setCells");
        int rows = this.getRows();
        int columns = this.getColumns();
        for (int col = 0; col < columns; col++) {
            for (int row = 0; row < rows; row++) {
                this.setCell(col, row, mapTwoDArray[row][col]);
            }
        }
    }
    

    void updateCells(int[]@[]@ mapTwoDArray, int fromTileId, int toTileId)
    {
        int rows = this.getRows();
        int columns = this.getColumns();
        for (int col = 0; col < columns; col++) {
            for (int row = 0; row < rows; row++) {
                if (fromTileId == mapTwoDArray[row][col]) {
                    mapTwoDArray[row][col] = toTileId;
                    this.setCell(col, row, mapTwoDArray[row][col]);
                }
            }
        }
    }
    

    string getName()
    {
        return jClassName(this);
    }
    

    void paint(Graphics@ graphics)
    {
    }
    

    void paintThreed(Graphics@ graphics)
    {
    }
    

    int getX2()
    {
        return this.x + this.getWidth();
    }
    

    int getY2()
    {
        return this.y + this.getHeight();
    }
    

    int getZ2()
    {
        return int((this.z + this.getDepth()));
    }
    

    int getCellWidth()
    {
        return this.cellWidth_AllBinaryTiledLayer;
    }
    

    int getCellHeight()
    {
        return this.cellHeight_AllBinaryTiledLayer;
    }
    

    int getCell(int col, int row)
    {
        return -1;
    }
    

    int getColumns()
    {
        return -1;
    }
    

    int getRows()
    {
        return -1;
    }
    

    void setCell(int col, int row, int tileIndex)
    {
    }
    

    int getHalfWidth()
    {
        return this.halfWidth_AllBinaryTiledLayer;
    }
    

    int getHalfHeight()
    {
        return this.halfHeight_AllBinaryTiledLayer;
    }
    

    JInteger@ getDataId()
    {
        return this.dataId_AllBinaryTiledLayer;
    }
    

    int getHalfCellWidth()
    {
        return this.halfCellWidth_AllBinaryTiledLayer;
    }
    

    int getHalfCellHeight()
    {
        return this.halfCellHeight_AllBinaryTiledLayer;
    }
    

    bool isOnTileLayer(int column, int row)
    {
        if (this.getColumns() > column && this.getRows() > row && row >= 0 && column >= 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    int getAnimatedTile(int animationTileIndex)
    {
        return animationTileIndex;
    }
}

