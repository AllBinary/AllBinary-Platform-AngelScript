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

class TiledLayerFactory : JObjectBase
{

    TiledLayerFactory@ jinit_TiledLayerFactory()
    {
        return this;
    }
    

    TiledLayer@ getInstance(RaceTrackData@ raceTrackData)
    {
        int[]@[]@ mapArray = raceTrackData.getMapArray();
        return TiledLayer().jinit_TiledLayer(int(mapArray[0].length()), int(mapArray.length()), raceTrackData.getTileSetImage(), raceTrackData.getCellWidth(), raceTrackData.getCellHeight());
    }
    

    TiledLayer@ getMiniInstance(RaceTrackData@ raceTrackData)
    {
        int[]@[]@ mapArray = raceTrackData.getMapArray();
        return TiledLayer().jinit_TiledLayer(int(mapArray[0].length()), int(mapArray.length()), raceTrackData.getMiniTileSetImage(), raceTrackData.getMiniCellWidth(), raceTrackData.getMiniCellHeight());
    }
}

