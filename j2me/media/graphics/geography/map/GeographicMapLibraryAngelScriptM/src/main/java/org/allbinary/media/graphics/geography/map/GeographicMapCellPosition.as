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
// package org.allbinary.media.graphics.geography.map

class GeographicMapCellPosition : CellPosition
{
    GPoint@ point_GeographicMapCellPosition;
    GPoint@ midPoint_GeographicMapCellPosition;
    

    GeographicMapCellPosition@ jinit_GeographicMapCellPosition(int column, int row, int columns, int rows, int width, int height)
    {
        this.jinit_CellPosition(column, row, columns, rows);
        int x = this.getColumn() * width;
        int y = this.getRow() * height;
        PointFactory@ pointFactory = PointFactory::getInstance();
        @this.point_GeographicMapCellPosition = pointFactory.createXY(x, y);
        @this.midPoint_GeographicMapCellPosition = pointFactory.createXY(x + (width >>> 1), y + (height >>> 1));
        return this;
    }
    

    GPoint@ getPoint()
    {
        return this.point_GeographicMapCellPosition;
    }
    

    GPoint@ getMidPoint()
    {
        return this.midPoint_GeographicMapCellPosition;
    }
    

    void setMidPoint(GPoint@ midPoint)
    {
        @this.midPoint_GeographicMapCellPosition = midPoint;
    }
}

