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

class WaypointBehaviorBase : JObjectBase, TickableInterface
{
    BasicArrayList@ ownedWaypointList_WaypointBehaviorBase;
    bool waypointOverridesAttacking;
    WaypointBase@ waypoint_WaypointBehaviorBase;
    BasicArrayList@ steeringVisitorList_WaypointBehaviorBase;

    // Java field initializers run after the super constructor
    void jfields_WaypointBehaviorBase()
    {
    
    this.waypointOverridesAttacking = true;
    @this.waypoint_WaypointBehaviorBase = WaypointBase::NULL_WAYPOINT_BASE;
    @this.steeringVisitorList_WaypointBehaviorBase = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    WaypointBehaviorBase@ jinit_WaypointBehaviorBase()
    {
        this.jfields_WaypointBehaviorBase();
        @this.ownedWaypointList_WaypointBehaviorBase = BasicArrayListS().jinit_BasicArrayListS(1);
        return this;
    }
    

    string getName()
    {
        return jClassName(this);
    }
    

    bool isRunning()
    {
        return false;
    }
    

    void processTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
    }
    

    BasicArrayList@ getOwnedWaypointList()
    {
        return this.ownedWaypointList_WaypointBehaviorBase;
    }
    

    WaypointBase@ getWaypoint()
    {
        return this.waypoint_WaypointBehaviorBase;
    }
    

    void setWaypoint(WaypointBase@ waypoint)
    {
        @this.waypoint_WaypointBehaviorBase = waypoint;
    }
    

    BasicArrayList@ getSteeringVisitorList()
    {
        return this.steeringVisitorList_WaypointBehaviorBase;
    }
    

    string getMovementLogicAsString()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return "";
    }
    

    bool isWaypointListEmptyOrOnlyTargets()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    bool isInSensorRange(CollidableDestroyableDamageableLayer@ layerInterface, int targetDistance)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    CollidableDestroyableDamageableLayer@ getCurrentTargetLayerInterface()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    string getCurrentTargetingStateString()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return "";
    }
    

    bool isTrackingWaypoint()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    GeographicMapCellPosition@ getCurrentPathGeographicMapCellPosition()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    GeographicMapCellHistory@ getCurrentGeographicMapCellHistory()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    bool isWaypointOverridesAttacking()
    {
        return this.waypointOverridesAttacking;
    }
    

    GeographicMapCellPosition@ getNextUnvisitedPathGeographicMapCellPosition()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    bool needToMove()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    void setWaypointPathsList(BasicArrayList@ waypointPathsList)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    BasicArrayList@ getWaypointPathsList()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void setTarget(PathFindingLayerInterface@ layerInterface)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void setTargetWithDistance(PathFindingLayerInterface@ layerInterface, int anotherTargetDistance)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void clearTarget()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void updatePathOnTargetMove(string reason)
    {
    }
}

