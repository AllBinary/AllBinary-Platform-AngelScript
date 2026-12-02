/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.rts.technology

class UnitTechnologySingletonFactory : JObjectBase
{
    int damage_UnitTechnologySingletonFactory;
    int health_UnitTechnologySingletonFactory;
    int reload_UnitTechnologySingletonFactory;
    int repair_UnitTechnologySingletonFactory;
    int speed_UnitTechnologySingletonFactory;
    

    UnitTechnologySingletonFactory@ jinit_UnitTechnologySingletonFactory()
    {
        return this;
    }
    

    void init()
    {
        this.setDamage(0);
        this.setHealth(0);
        this.setReload(0);
        this.setRepair(0);
        this.setSpeed(0);
    }
    

    int getDamage()
    {
        return this.damage_UnitTechnologySingletonFactory;
    }
    

    void setDamage(int damage)
    {
        this.damage_UnitTechnologySingletonFactory = damage;
    }
    

    int getHealth()
    {
        return this.health_UnitTechnologySingletonFactory;
    }
    

    void setHealth(int health)
    {
        this.health_UnitTechnologySingletonFactory = health;
    }
    

    int getReload()
    {
        return this.reload_UnitTechnologySingletonFactory;
    }
    

    void setReload(int reload)
    {
        this.reload_UnitTechnologySingletonFactory = reload;
    }
    

    int getRepair()
    {
        return this.repair_UnitTechnologySingletonFactory;
    }
    

    void setRepair(int repair)
    {
        this.repair_UnitTechnologySingletonFactory = repair;
    }
    

    int getSpeed()
    {
        return this.speed_UnitTechnologySingletonFactory;
    }
    

    void setSpeed(int speed)
    {
        this.speed_UnitTechnologySingletonFactory = speed;
    }
}

namespace UnitTechnologySingletonFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = UnitTechnologySingletonFactory().jinit_UnitTechnologySingletonFactory();
    }

    UnitTechnologySingletonFactory@ jcell_instance;
    UnitTechnologySingletonFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(UnitTechnologySingletonFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    UnitTechnologySingletonFactory@ getInstance()
    {
        return UnitTechnologySingletonFactory::instance;
    }
}

