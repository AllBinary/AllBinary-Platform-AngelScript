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

class BuildingPropertiesFactory : JObjectBase
{
    Paintable@ damageFloatersPaintableInterface;

    // Java field initializers run after the super constructor
    void jfields_BuildingPropertiesFactory()
    {
    @this.damageFloatersPaintableInterface = NullPaintable::getInstance();
    }

    BuildingPropertiesFactory@ jinit_BuildingPropertiesFactory()
    {
        this.jfields_BuildingPropertiesFactory();
        return this;
    }
    

    int getEfficiencyPerLevel(BuildingLayer@ buildingLayer)
    {
        return 10000 / buildingLayer.getMaxLevel() + 10000 % buildingLayer.getMaxLevel();
    }
    

    DamageFloaters@ getDamageFloaters(BuildingLayer@ buildingLayer)
    {
        DamageFloaters@ damageFloaters = DamageFloaters::getInstance();
        if (Features::getInstance().isFeature(GameFeatureFactory::getInstance().DAMAGE_FLOATERS)) {
            @damageFloaters = PtsDamageFloaters().jinit_PtsDamageFloaters(buildingLayer);
            @this.damageFloatersPaintableInterface = damageFloaters;
        } else {
            @damageFloaters = DamageFloaters().jinit_DamageFloaters();
        }
        return damageFloaters;
    }
    

    Paintable@ getHealthBar(BuildingLayer@ buildingLayer)
    {
        Paintable@ healthBar = NullPaintable::getInstance();
        if (Features::getInstance().isFeature(GameFeatureFactory::getInstance().HEALTH_BARS)) {
            @healthBar = HealthBar().jinit_HealthBar(buildingLayer, buildingLayer.getHealthInterface(), HealthBarTwodAnimation().jinit_HealthBarTwodAnimation(cast<AllBinaryLayer>(buildingLayer), BasicHudFactory::getInstance().BOTTOMLEFT), -1);
        }
        return healthBar;
    }
    

    ABHashtable@ getHashtable()
    {
        return StdUtil::getInstance().createHashtable();
    }
    

    TrackingEvent@ getTrackingEvent(BuildingLayer@ buildingLayer)
    {
        return TrackingEvent().jinit_TrackingEvent(buildingLayer);
    }
}

namespace BuildingPropertiesFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = BuildingPropertiesFactory().jinit_BuildingPropertiesFactory();
    }

    BuildingPropertiesFactory@ jcell_instance;
    BuildingPropertiesFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(BuildingPropertiesFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    BuildingPropertiesFactory@ getInstance()
    {
        return BuildingPropertiesFactory::instance;
    }
}

