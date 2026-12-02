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
// package org.allbinary.game.input.form

class AssignWaypointsUtil : JObjectBase
{
    LogUtil@ logUtil;
    RTSLayerEvent@ WAYPOINT_EVENT_AssignWaypointsUtil;

    // Java field initializers run after the super constructor
    void jfields_AssignWaypointsUtil()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.WAYPOINT_EVENT_AssignWaypointsUtil = RTSLayerEvent().jinit_RTSLayerEvent(NullPathFindingLayer::NULL_PATH_FINDING_LAYER);
    }

    AssignWaypointsUtil@ jinit_AssignWaypointsUtil()
    {
        this.jfields_AssignWaypointsUtil();
        return this;
    }
    

    void set(UnitLayer@ unitLayer, AdvancedRTSGameLayer@ ownerAdvancedRTSGameLayer)
    {
        try {
            BasicArrayList@ list = ownerAdvancedRTSGameLayer.getWaypointBehavior().getOwnedWaypointList();
            UnitWaypointBehavior@ unitWaypointBehavior = cast<UnitWaypointBehavior>(unitLayer.getWaypointBehavior());
            for (int index = list.size() - 1; index >= 0; index--) {
                RTSLayer@ ownedWaypointLayer = cast<RTSLayer>(list.get(index));
                this.WAYPOINT_EVENT_AssignWaypointsUtil.setRtsLayer(ownedWaypointLayer);
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT_AssignWaypointsUtil);
            }
            PathFindingLayerInterface@ waypointLayer = PrimaryWaypointHelper::getInstance().getWaypointLayer();
            if (waypointLayer !is NullPathFindingLayer::NULL_PATH_FINDING_LAYER) {
                this.WAYPOINT_EVENT_AssignWaypointsUtil.setRtsLayer(waypointLayer);
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT_AssignWaypointsUtil);
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "set", e);
            }
            else { jthrow(jex0); }
        }
    }
}

namespace AssignWaypointsUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = AssignWaypointsUtil().jinit_AssignWaypointsUtil();
    }

    AssignWaypointsUtil@ jcell_instance;
    AssignWaypointsUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(AssignWaypointsUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    AssignWaypointsUtil@ getInstance()
    {
        return AssignWaypointsUtil::instance;
    }
}

