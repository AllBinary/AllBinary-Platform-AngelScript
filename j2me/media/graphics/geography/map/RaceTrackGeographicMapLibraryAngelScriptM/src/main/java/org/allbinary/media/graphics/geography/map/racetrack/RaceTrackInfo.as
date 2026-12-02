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

class RaceTrackInfo : JObjectBase
{
    JInteger@ id_RaceTrackInfo;
    string name_RaceTrackInfo;
    RaceTrackFrictionProperties@ raceTrackFrictionProperties_RaceTrackInfo;
    BasicColor@ foregroundBasicColor_RaceTrackInfo;
    BasicColor@ backgroundBasicColor_RaceTrackInfo;
    int qualifyTime_RaceTrackInfo;
    int worstContinuePosition_RaceTrackInfo;
    int totalLaps_RaceTrackInfo;
    

    RaceTrackInfo@ jinit_RaceTrackInfo(JInteger@ id, string name, RaceTrackFrictionProperties@ raceTrackFrictionProperties, BasicColor@ foregroundBasicColor, BasicColor@ backgroundBasicColor, int qualifyTime, int worstContinuePosition, int totalLaps)
    {
        @this.id_RaceTrackInfo = id;
        this.name_RaceTrackInfo = name;
        @this.raceTrackFrictionProperties_RaceTrackInfo = raceTrackFrictionProperties;
        @this.backgroundBasicColor_RaceTrackInfo = backgroundBasicColor;
        @this.foregroundBasicColor_RaceTrackInfo = foregroundBasicColor;
        this.qualifyTime_RaceTrackInfo = qualifyTime;
        this.worstContinuePosition_RaceTrackInfo = worstContinuePosition;
        this.totalLaps_RaceTrackInfo = totalLaps;
        return this;
    }
    

    JInteger@ getId()
    {
        return this.id_RaceTrackInfo;
    }
    

    void setId(JInteger@ id)
    {
        @this.id_RaceTrackInfo = id;
    }
    

    string getName()
    {
        return this.name_RaceTrackInfo;
    }
    

    void setName(string name)
    {
        this.name_RaceTrackInfo = name;
    }
    

    int getQualifyTime()
    {
        return this.qualifyTime_RaceTrackInfo;
    }
    

    void setQualifyTime(int qualifyTime)
    {
        this.qualifyTime_RaceTrackInfo = qualifyTime;
    }
    

    int getWorstContinuePosition()
    {
        return this.worstContinuePosition_RaceTrackInfo;
    }
    

    void setWorstContinuePosition(int worstContinuePosition)
    {
        this.worstContinuePosition_RaceTrackInfo = worstContinuePosition;
    }
    

    int getTotalLaps()
    {
        return this.totalLaps_RaceTrackInfo;
    }
    

    void setTotalLaps(int totalLaps)
    {
        this.totalLaps_RaceTrackInfo = totalLaps;
    }
    

    BasicColor@ getForegroundBasicColor()
    {
        return this.foregroundBasicColor_RaceTrackInfo;
    }
    

    void setForegroundBasicColor(BasicColor@ foregroundBasicColor)
    {
        @this.foregroundBasicColor_RaceTrackInfo = foregroundBasicColor;
    }
    

    BasicColor@ getBackgroundBasicColor()
    {
        return this.backgroundBasicColor_RaceTrackInfo;
    }
    

    void setBackgroundBasicColor(BasicColor@ backgroundBasicColor)
    {
        @this.backgroundBasicColor_RaceTrackInfo = backgroundBasicColor;
    }
    

    RaceTrackFrictionProperties@ getRaceTrackFrictionProperties()
    {
        return this.raceTrackFrictionProperties_RaceTrackInfo;
    }
    

    void setRaceTrackFrictionProperties(RaceTrackFrictionProperties@ raceTrackFrictionProperties)
    {
        @this.raceTrackFrictionProperties_RaceTrackInfo = raceTrackFrictionProperties;
    }
}

