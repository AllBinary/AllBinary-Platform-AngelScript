/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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

class RTSGameStrings : JObjectBase
{
    string DRAG_TO_SPOT;
    string NOT_YOURS;
    string NEW_UNIT;
    string NEW_WAYPOINT;
    string BUILDING;
    string UPGRADE;
    string DOWNGRADE;
    string NO_MONEY;
    string SPOT_TAKEN;
    string BUILDING_COLLISION;
    string STRUCTURE_TO_CLOSE;
    string MAP_EDGE;
    string ROAD_COLLISION;
    string SELECT_BUILD_SPOT;
    string BUILD_ON_PATH;
    string DRAGGABLE;

    // Java field initializers run after the super constructor
    void jfields_RTSGameStrings()
    {
    this.DRAG_TO_SPOT = "Please Drag";
    this.NOT_YOURS = "Not Yours";
    this.NEW_UNIT = "New Unit";
    this.NEW_WAYPOINT = "New Waypoint";
    this.BUILDING = "Building";
    this.UPGRADE = "Upgrading";
    this.DOWNGRADE = "Downgrading";
    this.NO_MONEY = "Not Enough Money";
    this.SPOT_TAKEN = "Spot Taken";
    this.BUILDING_COLLISION = "Building Collision";
    this.STRUCTURE_TO_CLOSE = "Building To Close";
    this.MAP_EDGE = "Map Edge";
    this.ROAD_COLLISION = "Road Collision";
    this.SELECT_BUILD_SPOT = "Select Build Spot";
    this.BUILD_ON_PATH = "Not On Path";
    this.DRAGGABLE = "Draggable";
    }

    RTSGameStrings@ jinit_RTSGameStrings()
    {
        this.jfields_RTSGameStrings();
        return this;
    }
}

namespace RTSGameStrings
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = RTSGameStrings().jinit_RTSGameStrings();
    }

    RTSGameStrings@ jcell_instance;
    RTSGameStrings@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(RTSGameStrings@ value) property { jclinit(); @jcell_instance = value; }
    

    RTSGameStrings@ getInstance()
    {
        return RTSGameStrings::instance;
    }
}

