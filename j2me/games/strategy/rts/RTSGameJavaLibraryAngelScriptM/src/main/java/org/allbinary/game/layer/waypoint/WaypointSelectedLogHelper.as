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

class WaypointSelectedLogHelper : WaypointLogHelper
{
    LogUtil@ logUtil;
    CommonSeps@ commonSeps_WaypointSelectedLogHelper;
    StringUtil@ stringUtil_WaypointSelectedLogHelper;

    // Java field initializers run after the super constructor
    void jfields_WaypointSelectedLogHelper()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonSeps_WaypointSelectedLogHelper = CommonSeps::getInstance();
    @this.stringUtil_WaypointSelectedLogHelper = StringUtil::getInstance();
    }

    WaypointSelectedLogHelper@ jinit_WaypointSelectedLogHelper()
    {
        this.jinit_WaypointLogHelper();
        this.jfields_WaypointSelectedLogHelper();
        return this;
    }
    

    void onWaypointEvent(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, PathFindingLayerInterface@ advancedRTSGameLayer)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" onWaypointEvent: ");
        stringBuffer.append(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() !is null) {
            stringBuffer.append(" With Parent: ");
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(stringBuffer.toString(), this, "onWaypointEvent");
    }
    

    void addWaypointFromBuilding(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, PathFindingLayerInterface@ advancedRTSGameLayer)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Adding Waypoint: ");
        stringBuffer.append(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() !is null) {
            stringBuffer.append(" With Parent: ");
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent");
    }
    

    void addWaypointFromBuildingList(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, PathFindingLayerInterface@ advancedRTSGameLayer, BasicArrayList@ list)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.append(this.stringUtil_WaypointSelectedLogHelper.toString(list));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: onWaypointEvent");
    }
    

    void insertWaypoint(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int index, CollidableDestroyableDamageableLayer@ rtsLayer, string waypointName)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_WaypointSelectedLogHelper.SPACE);
        stringBuffer.append(waypointName);
        stringBuffer.append(" Insert: ");
        stringBuffer.append(rtsLayer.getName());
        stringBuffer.append(" for Waypoint: ");
        this.logUtil.putF(stringBuffer.toString(), this, "selected: insertWaypoint");
    }
    

    void insertWaypointList(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int index, CollidableDestroyableDamageableLayer@ rtsLayer, string waypointName, BasicArrayList@ list)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_WaypointSelectedLogHelper.SPACE);
        stringBuffer.append(waypointName);
        stringBuffer.append(" Insert: ");
        stringBuffer.append(rtsLayer.getName());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.append(this.stringUtil_WaypointSelectedLogHelper.toString(list));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: insertWaypoint");
    }
    

    void setRandomGeographicMapCellHistoryList(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, BasicArrayList@ pathsList)
    {
        int size = pathsList.size();
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_WaypointSelectedLogHelper.SPACE);
        stringBuffer.append(CommonLabels::getInstance().START);
        stringBuffer.appendint(size);
        stringBuffer.append(" -> ");
        stringBuffer.append(this.stringUtil_WaypointSelectedLogHelper.toString(pathsList));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setRandomGeographicMapCellHistory");
    }
    

    void moveAwayFromBuilding(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Trying to move away from building").toString(), this, "selected: moveAwayFromBuilding");
    }
    

    void needToMove(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, WaypointBehaviorBase@ unitWaypointBehavior)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(unitWaypointBehavior.getMovementLogicAsString()).toString(), this, "needToMove");
    }
    

    void setRandomGeographicMapCellHistory(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" pathsList is null").toString(), this, "setRandomGeographicMapCellHistory");
    }
    

    void setCurrentPathGeographicMapCellPosition(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, GeographicMapCellPosition@ existingCurrentPathGeographicMapCellPosition, GeographicMapCellPosition@ currentPathGeographicMapCellPosition)
    {
        if (existingCurrentPathGeographicMapCellPosition is null) {
            this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" currentPathGeographicMapCellPosition: ").append(this.stringUtil_WaypointSelectedLogHelper.toString(currentPathGeographicMapCellPosition)).toString(), this, "setCurrentPathGeographicMapCellPosition");
        }
    }
    

    void setNextUnvisitedPathGeographicMapCellPosition(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, GeographicMapCellPosition@ existingNextUnvisitedPathGeographicMapCellPosition, GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPosition)
    {
        if (existingNextUnvisitedPathGeographicMapCellPosition !is nextUnvisitedPathGeographicMapCellPosition) {
            this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" nextUnvisitedPathGeographicMapCellPosition: ").append(this.stringUtil_WaypointSelectedLogHelper.toString(nextUnvisitedPathGeographicMapCellPosition)).toString(), this, "setNextUnvisitedPathGeographicMapCellPosition");
        }
    }
}

namespace WaypointSelectedLogHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instanceC = WaypointSelectedLogHelper().jinit_WaypointSelectedLogHelper();
    }

    WaypointSelectedLogHelper@ jcell_instanceC;
    WaypointSelectedLogHelper@ get_instanceC() property { jclinit(); return jcell_instanceC; }
    void set_instanceC(WaypointSelectedLogHelper@ value) property { jclinit(); @jcell_instanceC = value; }
    

    WaypointSelectedLogHelper@ getInstance()
    {
        return WaypointSelectedLogHelper::instanceC;
    }
}

