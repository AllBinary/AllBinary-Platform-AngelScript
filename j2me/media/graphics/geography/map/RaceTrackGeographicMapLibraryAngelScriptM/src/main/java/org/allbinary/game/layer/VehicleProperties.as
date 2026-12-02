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

class VehicleProperties : JObjectBase
{
    VelocityProperties@ velocityProperties_VehicleProperties;
    VehicleFrictionProperties@ vehicleFrictionProperties_VehicleProperties;
    

    VehicleProperties@ jinit_VehicleProperties(VelocityProperties@ velocityProperties, VehicleFrictionProperties@ vehicleFrictionProperties)
    {
        @this.velocityProperties_VehicleProperties = velocityProperties;
        @this.vehicleFrictionProperties_VehicleProperties = vehicleFrictionProperties;
        return this;
    }
    

    VehicleFrictionProperties@ getVehicleFrictionProperties()
    {
        return this.vehicleFrictionProperties_VehicleProperties;
    }
    

    void setVehicleFrictionProperties(VehicleFrictionProperties@ vehicleFrictionProperties)
    {
        @this.vehicleFrictionProperties_VehicleProperties = vehicleFrictionProperties;
    }
    

    VelocityProperties@ getVelocityProperties()
    {
        return this.velocityProperties_VehicleProperties;
    }
}

