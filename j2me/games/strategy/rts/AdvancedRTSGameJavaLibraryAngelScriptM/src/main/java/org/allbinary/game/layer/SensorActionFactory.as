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
// package org.allbinary.game.layer

class SensorActionFactory : JObjectBase
{
    SensorAction@ ATTACK;
    SensorAction@ EVADE;

    // Java field initializers run after the super constructor
    void jfields_SensorActionFactory()
    {
    @this.ATTACK = SensorAction().jinit_SensorAction("Attack");
    @this.EVADE = SensorAction().jinit_SensorAction("Evade");
    }
    

    SensorActionFactory@ jinit_SensorActionFactory()
    {
        this.jfields_SensorActionFactory();
        return this;
    }
}

namespace SensorActionFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = SensorActionFactory().jinit_SensorActionFactory();
    }

    SensorActionFactory@ jcell_instance;
    SensorActionFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(SensorActionFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    SensorActionFactory@ getInstance()
    {
        return SensorActionFactory::instance;
    }
}

