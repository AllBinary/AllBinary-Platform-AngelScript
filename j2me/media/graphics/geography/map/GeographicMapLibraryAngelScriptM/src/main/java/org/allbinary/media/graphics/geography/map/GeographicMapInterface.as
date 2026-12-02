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

interface GeographicMapInterface : JObject
{
    JInteger@ getId();
    string getName();
    void reset();
    AllBinaryTiledLayer@ getAllBinaryTiledLayer();
    bool getCellPositionsAt(ABLayer@ layer, GeographicMapCellPosition@[]@[]@ currentCellPositionArray, GeographicMapCellPosition@[]@[]@ cellPositionArray);
    GeographicMapCellPosition@ getCellPositionAtXY(int x, int y);
    GeographicMapCellPosition@ getCellPositionAtXYNoThrow(int x, int y);
    int getCellTypeFromMapCellTypeInt(int cellTypeId);
    GeographicMapCellType@ getCellTypeAtXY(int x, int y);
    GeographicMapCellType@ getCellTypeAt(GeographicMapCellPosition@ geographicMapCellPosition);
    BasicGeographicMapCellPositionFactory@ getGeographicMapCellPositionFactory();
    GeographicMapCellPositionFactoryInterface@ getGeographicMapCellPositionFactoryInterface();
    BasicColor@ getForegroundBasicColor();
    BasicColor@ getBackgroundBasicColor();
}

