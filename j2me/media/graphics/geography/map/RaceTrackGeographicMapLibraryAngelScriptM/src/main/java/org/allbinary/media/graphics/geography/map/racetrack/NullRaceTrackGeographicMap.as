/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

class NullRaceTrackGeographicMap : JObjectBase, RaceTrackGeographicMapInterface
{

    NullRaceTrackGeographicMap@ jinit_NullRaceTrackGeographicMap()
    {
        return this;
    }
    

    JInteger@ getId()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    string getName()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return "";
    }
    

    void reset()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    AllBinaryTiledLayer@ getAllBinaryTiledLayer()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    bool getCellPositionsAt(ABLayer@ layer, GeographicMapCellPosition@[]@[]@ currentCellPositionArray, GeographicMapCellPosition@[]@[]@ cellPositionArray)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    GeographicMapCellPosition@ getCellPositionAtXY(int x, int y)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    GeographicMapCellPosition@ getCellPositionAtXYNoThrow(int x, int y)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    int getCellTypeFromMapCellTypeInt(int cellTypeId)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    GeographicMapCellType@ getCellTypeAtXY(int x, int y)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    GeographicMapCellType@ getCellTypeAt(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicGeographicMapCellPositionFactory@ getGeographicMapCellPositionFactory()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    GeographicMapCellPositionFactoryInterface@ getGeographicMapCellPositionFactoryInterface()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicColor@ getForegroundBasicColor()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicColor@ getBackgroundBasicColor()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    RaceTrackInfo@ getRaceTrackInfo()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void setRaceTrackInfo(RaceTrackInfo@ aRaceTrackInfo)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    RaceTrackData@ getRaceTrackData()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void setRaceTrackData(RaceTrackData@ raceTrackData)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
}

namespace NullRaceTrackGeographicMap
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP = NullRaceTrackGeographicMap().jinit_NullRaceTrackGeographicMap();
    }

    NullRaceTrackGeographicMap@ jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP;
    NullRaceTrackGeographicMap@ get_NULL_RACE_TRACK_GEOGRAPHIC_MAP() property { jclinit(); return jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP; }
    void set_NULL_RACE_TRACK_GEOGRAPHIC_MAP(NullRaceTrackGeographicMap@ value) property { jclinit(); @jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP = value; }
}

