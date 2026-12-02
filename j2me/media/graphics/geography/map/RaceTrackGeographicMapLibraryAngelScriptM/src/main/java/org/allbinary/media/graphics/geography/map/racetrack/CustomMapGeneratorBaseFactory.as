/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

class CustomMapGeneratorBaseFactory : JObjectBase
{
    

    CustomMapGeneratorBaseFactory@ jinit_CustomMapGeneratorBaseFactory()
    {
        return this;
    }
    

    CustomMapGeneratorBase@ create(RaceTrackGeographicMap@ raceTrackGeographicMap)
    {
        return CustomMapGeneratorBase().jinit_CustomMapGeneratorBase();
    }
}

namespace CustomMapGeneratorBaseFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = CustomMapGeneratorBaseFactory().jinit_CustomMapGeneratorBaseFactory();
    }

    CustomMapGeneratorBaseFactory@ jcell_instance;
    CustomMapGeneratorBaseFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(CustomMapGeneratorBaseFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    CustomMapGeneratorBaseFactory@ getInstance()
    {
        return CustomMapGeneratorBaseFactory::instance;
    }
}

