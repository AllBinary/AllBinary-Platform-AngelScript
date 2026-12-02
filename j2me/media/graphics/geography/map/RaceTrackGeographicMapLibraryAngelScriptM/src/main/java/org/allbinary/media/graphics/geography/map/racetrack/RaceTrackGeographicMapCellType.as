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

class RaceTrackGeographicMapCellType : GeographicMapCellType
{
    string name;
    int travelCost_RaceTrackGeographicMapCellType;
    

    RaceTrackGeographicMapCellType@ jinit_RaceTrackGeographicMapCellType(string name, int type, int travelCost, int reset)
    {
        this.jinit_GeographicMapCellType(type, reset);
        this.name = name;
        this.travelCost_RaceTrackGeographicMapCellType = travelCost;
        return this;
    }
    

    int getTravelCost()
    {
        return this.travelCost_RaceTrackGeographicMapCellType;
    }
}

