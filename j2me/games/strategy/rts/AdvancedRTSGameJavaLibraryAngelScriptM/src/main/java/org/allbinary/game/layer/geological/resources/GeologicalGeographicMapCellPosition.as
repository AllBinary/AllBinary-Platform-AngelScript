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

class GeologicalGeographicMapCellPosition : GeographicMapCellPosition
{
    GeologicalResource@ geologicalResource_GeologicalGeographicMapCellPosition;
    

    GeologicalGeographicMapCellPosition@ jinit_GeologicalGeographicMapCellPosition(int column, int row, int columns, int rows, int width, int height, GeologicalResource@ geologicalResource)
    {
        this.jinit_GeographicMapCellPosition(column, row, columns, rows, width, height);
        @this.geologicalResource_GeologicalGeographicMapCellPosition = geologicalResource;
        return this;
    }
    

    GeologicalResource@ getGeologicalResource()
    {
        return this.geologicalResource_GeologicalGeographicMapCellPosition;
    }
}

