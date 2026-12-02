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
// package org.allbinary.game.layer.waypoint

class WaypointBase : JObjectBase, EventListenerInterface
{
    BasicArrayList@ connectedWaypointList_WaypointBase;
    Sound@ sound_WaypointBase;
    AllBinaryGameLayerManager@ allBinaryGameLayerManagerP;

    // Java field initializers run after the super constructor
    void jfields_WaypointBase()
    {
    @this.connectedWaypointList_WaypointBase = BasicArrayListD().jinit_BasicArrayListD();
    
    @this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager::getNullInstance();
    }
    

    WaypointBase@ jinit_WaypointBase(Sound@ sound)
    {
        this.jfields_WaypointBase();
        @this.sound_WaypointBase = sound;
        return this;
    }
    

    Sound@ getSound()
    {
        return this.sound_WaypointBase;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        @this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
    }
    

    BasicArrayList@ getConnectedWaypointList()
    {
        return this.connectedWaypointList_WaypointBase;
    }
    

    void onEvent(AllBinaryEventObject@ eventObject)
    {
        ForcedLogUtil::log(EventStrings::getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    PathFindingInfo@ getPathFindingInfo(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicArrayList@ getPathsList(GeographicMapCellPosition@ geographicMapCellPosition, PathFindingInfo@ pathFindingInfo, MultipassState@ multipassState)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicArrayList@ getPathsListRunnable(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicArrayList@ getPathsListFromCacheOnly(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void visit(PathFindingLayerInterface@ unitLayer)
    {
    }
    

    void reset()
    {
    }
    

    int getType()
    {
        return 0;
    }
}

namespace WaypointBase
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_WAYPOINT_BASE = WaypointBase().jinit_WaypointBase(NoSound::getInstance());
    }

    WaypointBase@ jcell_NULL_WAYPOINT_BASE;
    WaypointBase@ get_NULL_WAYPOINT_BASE() property { jclinit(); return jcell_NULL_WAYPOINT_BASE; }
    void set_NULL_WAYPOINT_BASE(WaypointBase@ value) property { jclinit(); @jcell_NULL_WAYPOINT_BASE = value; }
}

