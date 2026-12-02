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

class Driver : JObjectBase
{
    JInteger@ turnSpeed_Driver;
    JInteger@ trackPathSelectionSkill_Driver;
    Aggression@ aggression_Driver;

    // Java field initializers run after the super constructor
    void jfields_Driver()
    {
    @this.turnSpeed_Driver = SmallIntegerSingletonFactory::getInstance().getAt(0);
    @this.trackPathSelectionSkill_Driver = SmallIntegerSingletonFactory::getInstance().getAt(0);
    
    }
    

    Driver@ jinit_Driver(JInteger@ turnSpeed, JInteger@ trackPathSelectionSkill, Aggression@ aggression)
    {
        this.jfields_Driver();
        this.setTurnSpeed(turnSpeed);
        this.setTrackPathSelectionSkill(trackPathSelectionSkill);
        @this.aggression_Driver = aggression;
        return this;
    }
    

    JInteger@ getTurnSpeed()
    {
        return this.turnSpeed_Driver;
    }
    

    void setTurnSpeed(JInteger@ turnSpeed)
    {
        @this.turnSpeed_Driver = turnSpeed;
    }
    

    JInteger@ getTrackPathSelectionSkill()
    {
        return this.trackPathSelectionSkill_Driver;
    }
    

    void setTrackPathSelectionSkill(JInteger@ trackPathSelectionSkill)
    {
        @this.trackPathSelectionSkill_Driver = trackPathSelectionSkill;
    }
    

    Aggression@ getAggression()
    {
        return this.aggression_Driver;
    }
    

    void setAggression(Aggression@ aggression)
    {
        @this.aggression_Driver = aggression;
    }
}

namespace Driver
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_DRIVER = Driver().jinit_Driver(SmallIntegerSingletonFactory::getInstance().getAt(0), SmallIntegerSingletonFactory::getInstance().getAt(0), Aggression().jinit_Aggression(SmallIntegerSingletonFactory::getInstance().getAt(0), SmallIntegerSingletonFactory::getInstance().getAt(0), SmallIntegerSingletonFactory::getInstance().getAt(0)));
    }

    Driver@ jcell_NULL_DRIVER;
    Driver@ get_NULL_DRIVER() property { jclinit(); return jcell_NULL_DRIVER; }
    void set_NULL_DRIVER(Driver@ value) property { jclinit(); @jcell_NULL_DRIVER = value; }
}

