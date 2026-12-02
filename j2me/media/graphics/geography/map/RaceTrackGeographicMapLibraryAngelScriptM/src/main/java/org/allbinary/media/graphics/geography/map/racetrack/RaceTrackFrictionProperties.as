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

class RaceTrackFrictionProperties : JObjectBase
{
    int ROAD_FRICTION_NOMINATOR_RaceTrackFrictionProperties;
    int GROUND_FRICTION_NOMINATOR_RaceTrackFrictionProperties;
    

    RaceTrackFrictionProperties@ jinit_RaceTrackFrictionProperties(int roadFriction, int groundFriction)
    {
        this.ROAD_FRICTION_NOMINATOR_RaceTrackFrictionProperties = FrictionData::getFrictionDenominator() - roadFriction;
        this.GROUND_FRICTION_NOMINATOR_RaceTrackFrictionProperties = FrictionData::getFrictionDenominator() - groundFriction;
        return this;
    }
    

    int getRoadFrictionNominator()
    {
        return this.ROAD_FRICTION_NOMINATOR_RaceTrackFrictionProperties;
    }
    

    int getGroundFrictionNominator()
    {
        return this.GROUND_FRICTION_NOMINATOR_RaceTrackFrictionProperties;
    }
}

