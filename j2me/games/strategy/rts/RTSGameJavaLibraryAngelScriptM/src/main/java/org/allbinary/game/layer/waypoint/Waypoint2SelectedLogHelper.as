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

class Waypoint2SelectedLogHelper : Waypoint2LogHelper
{
    LogUtil@ logUtil;
    CommonSeps@ commonSeps_Waypoint2SelectedLogHelper;
    PositionStrings@ positionStrings_Waypoint2SelectedLogHelper;
    StringUtil@ stringUtil_Waypoint2SelectedLogHelper;
    string ENEMY_POSSIBLE_TARGET_Waypoint2SelectedLogHelper;
    string CLOSE_RANGE_Waypoint2SelectedLogHelper;
    string SENSOR_RANGE_Waypoint2SelectedLogHelper;
    string ONLY_TARGETS_Waypoint2SelectedLogHelper;
    string SHORTER_THAN_CURRENT_TARGET_DISTANCE_Waypoint2SelectedLogHelper;
    string CURRENT_TARGET_DESTROYED_Waypoint2SelectedLogHelper;
    string CURRENT_TARGET_NOT_AVAILABLE_Waypoint2SelectedLogHelper;
    string PROCESS_POSSIBLE_TARGET_Waypoint2SelectedLogHelper;

    // Java field initializers run after the super constructor
    void jfields_Waypoint2SelectedLogHelper()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonSeps_Waypoint2SelectedLogHelper = CommonSeps::getInstance();
    @this.positionStrings_Waypoint2SelectedLogHelper = PositionStrings::getInstance();
    @this.stringUtil_Waypoint2SelectedLogHelper = StringUtil::getInstance();
    this.ENEMY_POSSIBLE_TARGET_Waypoint2SelectedLogHelper = " Enemy Possible Target: ";
    this.CLOSE_RANGE_Waypoint2SelectedLogHelper = "closeRange: ";
    this.SENSOR_RANGE_Waypoint2SelectedLogHelper = " sensorRange: ";
    this.ONLY_TARGETS_Waypoint2SelectedLogHelper = " Only Targets: ";
    this.SHORTER_THAN_CURRENT_TARGET_DISTANCE_Waypoint2SelectedLogHelper = " isShorterThanCurrentTargetDistance: ";
    this.CURRENT_TARGET_DESTROYED_Waypoint2SelectedLogHelper = " isCurrentTargetDestroyed: ";
    this.CURRENT_TARGET_NOT_AVAILABLE_Waypoint2SelectedLogHelper = " isCurrentTargetNotAvailable: ";
    this.PROCESS_POSSIBLE_TARGET_Waypoint2SelectedLogHelper = "selected: processPossibleTarget1";
    }

    Waypoint2SelectedLogHelper@ jinit_Waypoint2SelectedLogHelper()
    {
        this.jinit_Waypoint2LogHelper();
        this.jfields_Waypoint2SelectedLogHelper();
        return this;
    }
    

    void initRange(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int closeRange, int sensorRange)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.CLOSE_RANGE_Waypoint2SelectedLogHelper);
        stringBuffer.appendint(closeRange);
        stringBuffer.append(this.SENSOR_RANGE_Waypoint2SelectedLogHelper);
        stringBuffer.appendint(sensorRange);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: initRange");
    }
    

    void processPossibleTarget(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ waypointBehaviorBase, PathFindingLayerInterface@ layerInterface, int anotherTargetDistance, bool isShorterThanCurrentTargetDistance, bool isCurrentTargetDestroyed)
    {
        if (waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets() && waypointBehaviorBase.isInSensorRange(cast<CollidableDestroyableDamageableLayer>(layerInterface), anotherTargetDistance)) {
            StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
            stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
            stringBuffer.append(this.ONLY_TARGETS_Waypoint2SelectedLogHelper);
            stringBuffer.appendboolean(waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets());
            stringBuffer.append(this.SHORTER_THAN_CURRENT_TARGET_DISTANCE_Waypoint2SelectedLogHelper);
            stringBuffer.appendboolean(isShorterThanCurrentTargetDistance);
            stringBuffer.append(this.CURRENT_TARGET_DESTROYED_Waypoint2SelectedLogHelper);
            stringBuffer.appendboolean(isCurrentTargetDestroyed);
            stringBuffer.append(this.CURRENT_TARGET_NOT_AVAILABLE_Waypoint2SelectedLogHelper);
            stringBuffer.appendboolean((waypointBehaviorBase.getCurrentTargetLayerInterface() is null));
            this.logUtil.putF(stringBuffer.toString(), this, this.PROCESS_POSSIBLE_TARGET_Waypoint2SelectedLogHelper);
        }
    }
    

    void processSetTarget(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ waypointBehaviorBase, PathFindingLayerInterface@ layerInterface, int anotherTargetDistance)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_Waypoint2SelectedLogHelper.SPACE);
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        stringBuffer.append(this.ENEMY_POSSIBLE_TARGET_Waypoint2SelectedLogHelper);
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" anotherTargetDistance: ");
        stringBuffer.appendint(anotherTargetDistance);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processPossibleTarget2");
    }
    

    void processPossibleTargetCloser(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ waypointBehaviorBase, PathFindingLayerInterface@ layerInterface, int anotherTargetDistance)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_Waypoint2SelectedLogHelper.SPACE);
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        stringBuffer.append(this.ENEMY_POSSIBLE_TARGET_Waypoint2SelectedLogHelper);
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" anotherTargetDistance: ");
        stringBuffer.appendint(anotherTargetDistance);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processPossibleTarget3");
    }
    

    void setTarget(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ waypointBehaviorBase, PathFindingLayerInterface@ layerInterface, int anotherTargetDistance)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_Waypoint2SelectedLogHelper.SPACE);
        stringBuffer.append(waypointBehaviorBase.getName());
        stringBuffer.append(" targeting: ");
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" at: ");
        stringBuffer.appendint(anotherTargetDistance);
        stringBuffer.append(" instead of: ");
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setTarget");
    }
    

    void setTargetPath(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF("Target Destroyed", this, "selected: setTargetPath");
    }
    

    void setTargetPathIgnoreNewPath(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ waypointBehaviorBase)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Set Path To Target: ");
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetLayerInterface().getName());
        stringBuffer.append(this.commonSeps_Waypoint2SelectedLogHelper.SPACE);
        stringBuffer.append(this.stringUtil_Waypoint2SelectedLogHelper.toString(waypointBehaviorBase.getCurrentTargetLayerInterface()));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setTargetPath");
    }
    

    void processWaypoint(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ waypointBehaviorBase, PathFindingLayerInterface@ targetLayer, int size)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Size: ");
        stringBuffer.appendint(size);
        stringBuffer.append(" Waypoint: ");
        stringBuffer.append(targetLayer.getName());
        stringBuffer.append(" Target: ");
        stringBuffer.append(this.stringUtil_Waypoint2SelectedLogHelper.toString(waypointBehaviorBase.getCurrentTargetLayerInterface()));
        stringBuffer.append(" isTrackingWaypoint: ");
        stringBuffer.appendboolean(waypointBehaviorBase.isTrackingWaypoint());
        stringBuffer.append(" WaypointOverridesAttacking: ");
        stringBuffer.appendboolean(waypointBehaviorBase.isWaypointOverridesAttacking());
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint");
    }
    

    void processWaypointTracked(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ waypointBehaviorBase)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" currentPathGeographicMapCellPosition: ");
        stringBuffer.append(this.stringUtil_Waypoint2SelectedLogHelper.toString(waypointBehaviorBase.getCurrentPathGeographicMapCellPosition()));
        stringBuffer.append(" nextUnvisitedPathGeographicMapCellPosition: ");
        stringBuffer.append(this.stringUtil_Waypoint2SelectedLogHelper.toString(waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()));
        stringBuffer.append(" Tracked: ");
        stringBuffer.append(this.stringUtil_Waypoint2SelectedLogHelper.toString(waypointBehaviorBase.getCurrentGeographicMapCellHistory().getTracked()));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint");
    }
    

    void processWaypointTrackedVisit(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Visited: ");
        stringBuffer.append(this.stringUtil_Waypoint2SelectedLogHelper.toString(geographicMapCellPosition));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processWaypoint");
    }
    

    void processWaypointTrackedWithoutProgress(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, string reason)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(reason).toString(), this, "turnTo");
    }
    

    void wander(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(associatedAdvancedRTSGameLayer.getName(), this, "wander");
    }
    

    void targetDestroyed(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Target Destroyed").toString(), this, "selected: processTargeting");
    }
    

    void processTargeting(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int dx, int dy)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_Waypoint2SelectedLogHelper.SPACE);
        stringBuffer.append(this.positionStrings_Waypoint2SelectedLogHelper.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps_Waypoint2SelectedLogHelper.SPACE);
        stringBuffer.append(this.positionStrings_Waypoint2SelectedLogHelper.DY_LABEL);
        stringBuffer.appendint(dy);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processTargeting");
    }
    

    void processTargetingNonWayPoint(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int dx, int dy)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Targeting Non Waypoint ");
        stringBuffer.append(this.positionStrings_Waypoint2SelectedLogHelper.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps_Waypoint2SelectedLogHelper.SPACE);
        stringBuffer.append(this.positionStrings_Waypoint2SelectedLogHelper.DY_LABEL);
        stringBuffer.appendint(dy);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: processTargeting");
    }
    

    void removeWaypoint(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2, PathFindingLayerInterface@ waypointLayer, string reason)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_Waypoint2SelectedLogHelper.SPACE);
        stringBuffer.append(unitWaypointBehavior2.getName());
        stringBuffer.append(" remove: ");
        stringBuffer.append(waypointLayer.getName());
        stringBuffer.append(" because: ");
        stringBuffer.append(reason);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: removeWaypoint");
    }
    

    void removeWaypointList(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior2, BasicArrayList@ list)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_Waypoint2SelectedLogHelper.SPACE);
        stringBuffer.append(unitWaypointBehavior2.getName());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.append(this.stringUtil_Waypoint2SelectedLogHelper.toString(list));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: removeWaypoint");
    }
    

    void removeWaypointClear(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Clearing removed waypoint").toString(), this, "selected: removeWaypoint");
    }
    

    void clearTarget(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Cleared Target").toString(), this, "selected: clearTarget");
    }
    

    void addWaypointFromUser(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, PathFindingLayerInterface@ advancedRTSGameLayer)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Adding Waypoint to Selected: ");
        stringBuffer.append(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() !is null) {
            stringBuffer.append(" With Parent: ");
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent");
    }
    

    void targetMovedSoRetarget(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" - target moved so retargeting").toString(), this, "turnTo");
    }
}

namespace Waypoint2SelectedLogHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instanceC = Waypoint2SelectedLogHelper().jinit_Waypoint2SelectedLogHelper();
    }

    Waypoint2SelectedLogHelper@ jcell_instanceC;
    Waypoint2SelectedLogHelper@ get_instanceC() property { jclinit(); return jcell_instanceC; }
    void set_instanceC(Waypoint2SelectedLogHelper@ value) property { jclinit(); @jcell_instanceC = value; }
    

    Waypoint2LogHelper@ getInstance()
    {
        return Waypoint2SelectedLogHelper::instanceC;
    }
}

