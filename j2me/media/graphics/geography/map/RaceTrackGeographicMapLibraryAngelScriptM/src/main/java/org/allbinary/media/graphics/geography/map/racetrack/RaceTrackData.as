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
// package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackData : JObjectBase
{
    Image@ tileSetImage_RaceTrackData;
    Image@ miniTileSetImage_RaceTrackData;
    int cellWidth_RaceTrackData;
    int cellHeight_RaceTrackData;
    int miniCellWidth_RaceTrackData;
    int miniCellHeight_RaceTrackData;
    int[]@[]@ mapArray_RaceTrackData;
    int[]@ cellTypeIdToGeographicMapCellTypeArray_RaceTrackData;
    CellPosition@[]@ NO_OVER_PASSES_ARRAY_RaceTrackData;
    CellPosition@[]@ overPassGeographicMapCellPositionArray_RaceTrackData;
    JInteger@ id_RaceTrackData;

    // Java field initializers run after the super constructor
    void jfields_RaceTrackData()
    {
    @this.tileSetImage_RaceTrackData = NullImage::NULL_IMAGE;
    @this.miniTileSetImage_RaceTrackData = NullImage::NULL_IMAGE;
    this.cellWidth_RaceTrackData = 0;
    this.cellHeight_RaceTrackData = 0;
    this.miniCellWidth_RaceTrackData = 0;
    this.miniCellHeight_RaceTrackData = 0;
    @this.mapArray_RaceTrackData = NullUtil::getInstance().NULL_INT_ARRAY_ARRAY;
    @this.cellTypeIdToGeographicMapCellTypeArray_RaceTrackData = NullUtil::getInstance().NULL_INT_ARRAY;
    @this.NO_OVER_PASSES_ARRAY_RaceTrackData = array<CellPosition@>(0);
    @this.overPassGeographicMapCellPositionArray_RaceTrackData = this.NO_OVER_PASSES_ARRAY_RaceTrackData;
    
    }
    

    RaceTrackData@ jinit_RaceTrackData(JInteger@ id, int cellWidth, int cellHeight, int miniCellWidth, int miniCellHeight, int[]@ cellTypeIdToGeographicMapCellTypeArray, int[]@[]@ mapArray)
    {
        this.jfields_RaceTrackData();
        @this.id_RaceTrackData = id;
        this.cellWidth_RaceTrackData = cellWidth;
        this.cellHeight_RaceTrackData = cellHeight;
        this.miniCellWidth_RaceTrackData = miniCellWidth;
        this.miniCellHeight_RaceTrackData = miniCellHeight;
        @this.mapArray_RaceTrackData = mapArray;
        @this.cellTypeIdToGeographicMapCellTypeArray_RaceTrackData = cellTypeIdToGeographicMapCellTypeArray;
        return this;
    }
    

    void setMapArray(int[]@[]@ mapArray)
    {
        @this.mapArray_RaceTrackData = mapArray;
    }
    

    int[]@[]@ getMapArray()
    {
        return this.mapArray_RaceTrackData;
    }
    

    void setCellTypeIdToGeographicMapCellTypeArray(int[]@ cellTypeIdToGeographicMapCellTypeArray)
    {
        @this.cellTypeIdToGeographicMapCellTypeArray_RaceTrackData = cellTypeIdToGeographicMapCellTypeArray;
    }
    

    int[]@ getCellTypeIdToGeographicMapCellTypeArray()
    {
        return this.cellTypeIdToGeographicMapCellTypeArray_RaceTrackData;
    }
    

    void setCellWidth(int cellWidth)
    {
        this.cellWidth_RaceTrackData = cellWidth;
    }
    

    int getCellWidth()
    {
        return this.cellWidth_RaceTrackData;
    }
    

    void setCellHeight(int cellHeight)
    {
        this.cellHeight_RaceTrackData = cellHeight;
    }
    

    int getCellHeight()
    {
        return this.cellHeight_RaceTrackData;
    }
    

    CellPosition@[]@ getOverPassGeographicMapCellPositionArray()
    {
        return this.overPassGeographicMapCellPositionArray_RaceTrackData;
    }
    

    void setOverPassGeographicMapCellPositionArray(CellPosition@[]@ overPassGeographicMapCellPositionArray)
    {
        @this.overPassGeographicMapCellPositionArray_RaceTrackData = overPassGeographicMapCellPositionArray;
    }
    

    Image@ getTileSetImage()
    {
        return this.tileSetImage_RaceTrackData;
    }
    

    void setTileSetImage(Image@ tileSetImage)
    {
        @this.tileSetImage_RaceTrackData = tileSetImage;
    }
    

    Image@ getMiniTileSetImage()
    {
        return this.miniTileSetImage_RaceTrackData;
    }
    

    void setMiniTileSetImage(Image@ miniTileSetImage)
    {
        @this.miniTileSetImage_RaceTrackData = miniTileSetImage;
    }
    

    int getMiniCellWidth()
    {
        return this.miniCellWidth_RaceTrackData;
    }
    

    void setMiniCellWidth(int miniCellWidth)
    {
        this.miniCellWidth_RaceTrackData = miniCellWidth;
    }
    

    int getMiniCellHeight()
    {
        return this.miniCellHeight_RaceTrackData;
    }
    

    void setMiniCellHeight(int miniCellHeight)
    {
        this.miniCellHeight_RaceTrackData = miniCellHeight;
    }
    

    void setId(JInteger@ id)
    {
        @this.id_RaceTrackData = id;
    }
    

    JInteger@ getId()
    {
        return this.id_RaceTrackData;
    }
}

