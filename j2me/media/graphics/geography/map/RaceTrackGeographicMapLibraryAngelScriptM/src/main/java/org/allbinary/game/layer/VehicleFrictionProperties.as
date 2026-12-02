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
// package org.allbinary.game.layer

class VehicleFrictionProperties : FrictionProperties
{
    int TIRE_FRICTION_NOMINATOR_VehicleFrictionProperties;
    int BRAKE_FRICTION_NOMINATOR_VehicleFrictionProperties;
    int AIR_FRICTION_NOMINATOR_VehicleFrictionProperties;
    int CRASH_FRICTION_NOMINATOR_VehicleFrictionProperties;
    

    VehicleFrictionProperties@ jinit_VehicleFrictionProperties(int tireFriction, int brakeFriction, int airFriction, int crashFriction)
    {
        this.jinit_FrictionProperties();
        this.TIRE_FRICTION_NOMINATOR_VehicleFrictionProperties = FrictionData::getFrictionDenominator() - tireFriction;
        this.BRAKE_FRICTION_NOMINATOR_VehicleFrictionProperties = FrictionData::getFrictionDenominator() - brakeFriction;
        this.AIR_FRICTION_NOMINATOR_VehicleFrictionProperties = FrictionData::getFrictionDenominator() - airFriction;
        this.CRASH_FRICTION_NOMINATOR_VehicleFrictionProperties = FrictionData::getFrictionDenominator() - crashFriction;
        return this;
    }
    

    int getTireFrictionNominator()
    {
        return this.TIRE_FRICTION_NOMINATOR_VehicleFrictionProperties;
    }
    

    int getBrakeFrictionNominator()
    {
        return this.BRAKE_FRICTION_NOMINATOR_VehicleFrictionProperties;
    }
    

    int getAirFrictionNominator()
    {
        return this.AIR_FRICTION_NOMINATOR_VehicleFrictionProperties;
    }
    

    int getCrashFrictionNominator()
    {
        return this.CRASH_FRICTION_NOMINATOR_VehicleFrictionProperties;
    }
}

