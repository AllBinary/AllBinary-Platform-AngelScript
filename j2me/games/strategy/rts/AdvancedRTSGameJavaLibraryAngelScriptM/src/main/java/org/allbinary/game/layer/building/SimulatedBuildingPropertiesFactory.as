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
// package org.allbinary.game.layer.building

class SimulatedBuildingPropertiesFactory : BuildingPropertiesFactory
{

    SimulatedBuildingPropertiesFactory@ jinit_SimulatedBuildingPropertiesFactory()
    {
        this.jinit_BuildingPropertiesFactory();
        return this;
    }
    

    int getEfficiencyPerLevel(BuildingLayer@ buildingLayer)
    {
        return 0;
    }
    

    DamageFloaters@ getDamageFloaters(BuildingLayer@ buildingLayer)
    {
        DamageFloaters@ damageFloaters = DamageFloaters::getInstance();
        @this.damageFloatersPaintableInterface = damageFloaters;
        return damageFloaters;
    }
    

    Paintable@ getHealthBar(BuildingLayer@ buildingLayer)
    {
        return NullPaintable::getInstance();
    }
    

    ABHashtable@ getHashtable()
    {
        return StdUtil::getInstance().NULL_TABLE;
    }
    

    TrackingEvent@ getTrackingEvent(BuildingLayer@ buildingLayer)
    {
        return TrackingEvent().jinit_TrackingEvent(TrackingEventHandler::getInstance());
    }
}

namespace SimulatedBuildingPropertiesFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instanceC = SimulatedBuildingPropertiesFactory().jinit_SimulatedBuildingPropertiesFactory();
    }

    SimulatedBuildingPropertiesFactory@ jcell_instanceC;
    SimulatedBuildingPropertiesFactory@ get_instanceC() property { jclinit(); return jcell_instanceC; }
    void set_instanceC(SimulatedBuildingPropertiesFactory@ value) property { jclinit(); @jcell_instanceC = value; }
    

    SimulatedBuildingPropertiesFactory@ getInstance()
    {
        return SimulatedBuildingPropertiesFactory::instanceC;
    }
}

