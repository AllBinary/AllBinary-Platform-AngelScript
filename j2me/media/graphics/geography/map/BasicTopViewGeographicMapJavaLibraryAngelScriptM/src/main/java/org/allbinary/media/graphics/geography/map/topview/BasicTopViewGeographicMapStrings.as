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
// package org.allbinary.media.graphics.geography.map.topview

class BasicTopViewGeographicMapStrings : JObjectBase
{
    string DEFAULT;
    string OTHER;
    string WALL;
    string OFF_MAP;
    string FLOOR;
    string DOOR;
    string STAIRS_UP;
    string STAIRS_DOWN;

    // Java field initializers run after the super constructor
    void jfields_BasicTopViewGeographicMapStrings()
    {
    this.DEFAULT = "Default";
    this.OTHER = "Other";
    this.WALL = "Wall";
    this.OFF_MAP = "OffMap";
    this.FLOOR = "Floor";
    this.DOOR = "Door";
    this.STAIRS_UP = "StairsUp";
    this.STAIRS_DOWN = "StairsDown";
    }

    BasicTopViewGeographicMapStrings@ jinit_BasicTopViewGeographicMapStrings()
    {
        this.jfields_BasicTopViewGeographicMapStrings();
        return this;
    }
}

namespace BasicTopViewGeographicMapStrings
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = BasicTopViewGeographicMapStrings().jinit_BasicTopViewGeographicMapStrings();
    }

    BasicTopViewGeographicMapStrings@ jcell_instance;
    BasicTopViewGeographicMapStrings@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(BasicTopViewGeographicMapStrings@ value) property { jclinit(); @jcell_instance = value; }
    

    BasicTopViewGeographicMapStrings@ getInstance()
    {
        return BasicTopViewGeographicMapStrings::instance;
    }
}

