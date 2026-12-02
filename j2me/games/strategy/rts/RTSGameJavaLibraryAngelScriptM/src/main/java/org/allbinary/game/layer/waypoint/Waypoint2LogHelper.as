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

class Waypoint2LogHelper : JObjectBase
{

    Waypoint2LogHelper@ jinit_Waypoint2LogHelper()
    {
        return this;
    }
    

    void initRange(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int closeRange, int sensorRange)
    {
    }
    

    void processPossibleTarget(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2, PathFindingLayerInterface@ layerInterface, int anotherTargetDistance, bool isShorterThanCurrentTargetDistance, bool isCurrentTargetDestroyed)
    {
    }
    

    void processSetTarget(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2, PathFindingLayerInterface@ layerInterface, int anotherTargetDistance)
    {
    }
    

    void processPossibleTargetCloser(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2, PathFindingLayerInterface@ layerInterface, int anotherTargetDistance)
    {
    }
    

    void setTarget(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2, PathFindingLayerInterface@ layerInterface, int anotherTargetDistance)
    {
    }
    

    void setTargetPath(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void setTargetPathIgnoreNewPath(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2)
    {
    }
    

    void processWaypoint(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2, PathFindingLayerInterface@ targetLayer, int size)
    {
    }
    

    void processWaypointTracked(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2)
    {
    }
    

    void processWaypointTrackedVisit(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, GeographicMapCellPosition@ geographicMapCellPosition)
    {
    }
    

    void processWaypointTrackedWithoutProgress(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, string reason)
    {
    }
    

    void wander(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void targetDestroyed(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void processTargeting(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int dx, int dy)
    {
    }
    

    void processTargetingNonWayPoint(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int dx, int dy)
    {
    }
    

    void removeWaypoint(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2, PathFindingLayerInterface@ waypointLayer, string reason)
    {
    }
    

    void removeWaypointList(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2, BasicArrayList@ list)
    {
    }
    

    void removeWaypointClear(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void clearTarget(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void addWaypointFromUser(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, PathFindingLayerInterface@ advancedRTSGameLayer)
    {
    }
    

    void targetMovedSoRetarget(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
}

namespace Waypoint2LogHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = Waypoint2LogHelper().jinit_Waypoint2LogHelper();
    }

    Waypoint2LogHelper@ jcell_instance;
    Waypoint2LogHelper@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(Waypoint2LogHelper@ value) property { jclinit(); @jcell_instance = value; }
    

    Waypoint2LogHelper@ getInstance()
    {
        return Waypoint2LogHelper::instance;
    }
}

