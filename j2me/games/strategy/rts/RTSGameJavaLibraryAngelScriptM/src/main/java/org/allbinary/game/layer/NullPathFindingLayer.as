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
// package org.allbinary.game.layer

class NullPathFindingLayer : JObjectBase, PathFindingLayerInterface
{

    NullPathFindingLayer@ jinit_NullPathFindingLayer()
    {
        return this;
    }
    

    string getName()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return "";
    }
    

    BasicArrayList@ getEndGeographicMapCellPositionList()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    bool shouldHandleStartSameAsEnd()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    GeographicMapCellPositionAreaBase@ getGeographicMapCellPositionArea()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    SelectionHudPaintable@ getHudPaintable()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void handleCost(PathFindingLayerInterface@ ownerLayer)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    PathFindingLayerInterface@ getParentLayer()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    RTSLayer2LogHelper@ getRTSLayer2LogHelper()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void setTarget(PathFindingLayerInterface@ targetGameLayer)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void init(GeographicMapCellHistory@ geographicMapCellHistory, BasicArrayList@ geographicMapCellPositionBasicArrayList)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    BasicArrayList@ getMoveOutOfBuildAreaPath(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void setClosestGeographicMapCellHistory(BasicArrayList@ pathsList)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void teleportTo(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void setLoad(int resource)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    BasicArrayList@ getSurroundingGeographicMapCellPositionList()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    bool isSelected()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    bool shouldAddWaypointFromBuilding()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    bool isShowMoreCaptionStates()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    void trackTo(string reason)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void trackToDXY(int dx, int dy)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    bool buildingChase(AllBinaryLayer@ allbinaryLayer, GeographicMapCellPosition@ cellPosition)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    TrackingEvent@ getTrackingEvent()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void allStop()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    bool isWaypointListEmptyOrOnlyTargets()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    GeographicMapCellPosition@ getCurrentGeographicMapCellPosition()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    GeographicMapCellPosition@ getTopLeftGeographicMapCellPosition()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    CaptionAnimationHelperBase@ getCaptionAnimationHelper()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    WaypointBehaviorBase@ getWaypointBehavior()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    WaypointLogHelper@ getWaypointLogHelper()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    Waypoint2LogHelper@ getWaypoint2LogHelper()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    WaypointRunnableLogHelper@ getWaypointRunnableLogHelper()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    Group@[]@ getGroupInterface()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    bool isDestroyed()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    int getSourceId()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
}

namespace NullPathFindingLayer
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_PATH_FINDING_LAYER = NullPathFindingLayer().jinit_NullPathFindingLayer();
    }

    NullPathFindingLayer@ jcell_NULL_PATH_FINDING_LAYER;
    NullPathFindingLayer@ get_NULL_PATH_FINDING_LAYER() property { jclinit(); return jcell_NULL_PATH_FINDING_LAYER; }
    void set_NULL_PATH_FINDING_LAYER(NullPathFindingLayer@ value) property { jclinit(); @jcell_NULL_PATH_FINDING_LAYER = value; }
}

