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

class WaypointLogHelper : JObjectBase
{

    WaypointLogHelper@ jinit_WaypointLogHelper()
    {
        return this;
    }
    

    void onWaypointEvent(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, PathFindingLayerInterface@ advancedRTSGameLayer)
    {
    }
    

    void addWaypointFromBuilding(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, PathFindingLayerInterface@ advancedRTSGameLayer)
    {
    }
    

    void addWaypointFromBuildingList(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, PathFindingLayerInterface@ advancedRTSGameLayer, BasicArrayList@ list)
    {
    }
    

    void insertWaypoint(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int index, CollidableDestroyableDamageableLayer@ rtsLayer, string waypointName)
    {
    }
    

    void insertWaypointList(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int index, CollidableDestroyableDamageableLayer@ rtsLayer, string waypointName, BasicArrayList@ list)
    {
    }
    

    void setRandomGeographicMapCellHistoryList(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, BasicArrayList@ pathsList)
    {
    }
    

    void moveAwayFromBuilding(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void needToMove(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior)
    {
    }
    

    void setRandomGeographicMapCellHistory(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void setCurrentPathGeographicMapCellPosition(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, GeographicMapCellPosition@ existingCurrentPathGeographicMapCellPosition, GeographicMapCellPosition@ currentPathGeographicMapCellPosition)
    {
    }
    

    void setNextUnvisitedPathGeographicMapCellPosition(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, GeographicMapCellPosition@ existingNextUnvisitedPathGeographicMapCellPosition, GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPosition)
    {
    }
}

namespace WaypointLogHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = WaypointLogHelper().jinit_WaypointLogHelper();
    }

    WaypointLogHelper@ jcell_instance;
    WaypointLogHelper@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(WaypointLogHelper@ value) property { jclinit(); @jcell_instance = value; }
    

    WaypointLogHelper@ getInstance()
    {
        return WaypointLogHelper::instance;
    }
}

