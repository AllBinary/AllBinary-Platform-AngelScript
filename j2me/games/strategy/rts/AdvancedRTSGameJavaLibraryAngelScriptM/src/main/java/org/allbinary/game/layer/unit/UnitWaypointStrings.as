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
// package org.allbinary.game.layer.unit

class UnitWaypointStrings : JObjectBase
{
    string PATHING;
    string WANDERING;
    string THINKING;
    string THINKING_ABOUT_TARGET;
    string TARGET;
    string KILL;
    string STOP;
    string WAYPOINT_DESTROYED_SHORT;
    string WAYPOINT_DESTROYED;
    string ALL_VISITED_SHORT;
    string ALL_VISITED;
    string ALREADY_THERE_SHORT;
    string ALREADY_THERE;
    string NEXT_PATH_NODE;
    string _ALL_VISITED_SHORT;
    string _ALREADY_THERE_SHORT;
    string VISITED_MOST_OF_THE_PATH;
    string RETURNING_AS_WAYPOINT_PATH_LIST;

    // Java field initializers run after the super constructor
    void jfields_UnitWaypointStrings()
    {
    this.PATHING = "Pathing";
    this.WANDERING = "Order?";
    this.THINKING = "Thinking";
    this.THINKING_ABOUT_TARGET = "Hmmm";
    this.TARGET = "Target";
    this.KILL = "Kill!";
    this.STOP = "Stop";
    this.WAYPOINT_DESTROYED_SHORT = "Uh Oh";
    this.WAYPOINT_DESTROYED = "Waypoint Destroyed";
    this.ALL_VISITED_SHORT = "Arrived";
    this.ALL_VISITED = "All Visited";
    this.ALREADY_THERE_SHORT = "Again?";
    this.ALREADY_THERE = "Already There";
    this.NEXT_PATH_NODE = CommonLabels::getInstance().NEXT + " Path Node";
    this._ALL_VISITED_SHORT = " Arrived";
    this._ALREADY_THERE_SHORT = " Again?";
    this.VISITED_MOST_OF_THE_PATH = " visited most of the path";
    this.RETURNING_AS_WAYPOINT_PATH_LIST = " returning as waypointPathsList was runningWaypointPathList";
    }

    UnitWaypointStrings@ jinit_UnitWaypointStrings()
    {
        this.jfields_UnitWaypointStrings();
        return this;
    }
}

namespace UnitWaypointStrings
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = UnitWaypointStrings().jinit_UnitWaypointStrings();
    }

    UnitWaypointStrings@ jcell_instance;
    UnitWaypointStrings@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(UnitWaypointStrings@ value) property { jclinit(); @jcell_instance = value; }
    

    UnitWaypointStrings@ getInstance()
    {
        return UnitWaypointStrings::instance;
    }
}

