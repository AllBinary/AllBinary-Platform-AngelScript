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
// package org.allbinary.game.layer.unit

class UnitWaypointBehavior : WaypointBehaviorBase, WaypointEventListenerInterface
{
    CommonSeps@ commonSeps;
    UnitWaypointStrings@ unitWaypointStrings_UnitWaypointBehavior;
    int longWeaponRange_UnitWaypointBehavior;
    SensorAction@ sensorAction_UnitWaypointBehavior;
    TimeDelayHelper@ completeTimeDelayHelper_UnitWaypointBehavior;
    GeographicMapCellHistory@ currentGeographicMapCellHistoryP;
    GeographicMapCellPosition@ lastPathGeographicMapCellPosition_UnitWaypointBehavior;
    GeographicMapCellPosition@ currentPathGeographicMapCellPosition_UnitWaypointBehavior;
    CollidableDestroyableDamageableLayer@ FAKE_WAYPOINT_LAYER_UnitWaypointBehavior;
    BasicArrayList@ targetList;
    BasicArrayList@ possibleTargetList_UnitWaypointBehavior;
    UnitLayer@ associatedAdvancedRTSGameLayer;
    bool moving_UnitWaypointBehavior;
    bool movingFromStopped_UnitWaypointBehavior;
    BasicArrayList@ waypointPathsListP;
    int currentTargetDistance_UnitWaypointBehavior;
    CollidableDestroyableDamageableLayer@ currentTargetLayerInterfaceP;
    bool trackingWaypoint_UnitWaypointBehavior;
    TimeDelayHelper@ repeatedToLong_UnitWaypointBehavior;

    // Java field initializers run after the super constructor
    void jfields_UnitWaypointBehavior()
    {
    @this.commonSeps = CommonSeps::getInstance();
    @this.unitWaypointStrings_UnitWaypointBehavior = UnitWaypointStrings::getInstance();
    this.longWeaponRange_UnitWaypointBehavior = 0;
    @this.sensorAction_UnitWaypointBehavior = SensorActionFactory::getInstance().ATTACK;
    
    
    @this.lastPathGeographicMapCellPosition_UnitWaypointBehavior = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.currentPathGeographicMapCellPosition_UnitWaypointBehavior = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
    
    
    
    this.moving_UnitWaypointBehavior = false;
    this.movingFromStopped_UnitWaypointBehavior = false;
    @this.waypointPathsListP = BasicArrayListUtil::getInstance().getImmutableInstance();
    this.currentTargetDistance_UnitWaypointBehavior = Integer::MAX_VALUE;
    @this.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer::getNullInstance();
    
    @this.repeatedToLong_UnitWaypointBehavior = TimeDelayHelper().jinit_TimeDelayHelper(22000);
    }
    

    UnitWaypointBehavior@ jinit_UnitWaypointBehavior(UnitLayer@ associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer@ fakeWaypoint)
    {
        this.jinit_WaypointBehaviorBase();
        this.jfields_UnitWaypointBehavior();
        @this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        @this.completeTimeDelayHelper_UnitWaypointBehavior = TimeDelayHelper().jinit_TimeDelayHelper(30000);
        @this.targetList = BasicArrayListD().jinit_BasicArrayListD();
        @this.possibleTargetList_UnitWaypointBehavior = BasicArrayListD().jinit_BasicArrayListD();
        this.setWaypointPathsList(BasicArrayListUtil::getInstance().getImmutableInstance());
        @this.currentGeographicMapCellHistoryP = GeographicMapCellHistory().jinit_GeographicMapCellHistory();
        @this.FAKE_WAYPOINT_LAYER_UnitWaypointBehavior = fakeWaypoint;
        return this;
    }
    

    void initRange(int weaponRange)
    {
        this.longWeaponRange_UnitWaypointBehavior = weaponRange / 2;
    }
    

    void onEvent(AllBinaryEventObject@ eventObject)
    {
        ForcedLogUtil::log(EventStrings::getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onWaypointEvent(RTSLayerEvent@ event)
    {
        AdvancedRTSGameLayer@ advancedRTSGameLayer = cast<AdvancedRTSGameLayer>(event.getRtsLayer());
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        if (this.associatedAdvancedRTSGameLayer.isSelected()) {
            this.addWaypointFromUser(advancedRTSGameLayer);
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding()) {
            this.addWaypointFromBuilding(advancedRTSGameLayer);
        }
    }
    

    void addWaypointFromUser(AdvancedRTSGameLayer@ advancedRTSGameLayer)
    {
    }
    

    void addWaypointFromBuilding(AdvancedRTSGameLayer@ advancedRTSGameLayer)
    {
        if (advancedRTSGameLayer is PrimaryWaypointHelper::getInstance().getWaypointLayer() || advancedRTSGameLayer.getParentLayer() is this.associatedAdvancedRTSGameLayer.getParentLayer()) {
            if (!this.targetList.contains(advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
                if (advancedRTSGameLayer.isDestroyed()) {
                    jthrow(Exception().jinit_Exception("Trying to add a dead: " + jstr(advancedRTSGameLayer)));
                }
                this.targetList.add(advancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetList);
            }
        }
    }
    

    bool isWaypointListEmptyOrOnlyTargets()
    {
        return false;
    }
    

    bool insertWaypoint(int index, CollidableDestroyableDamageableLayer@ rtsLayer)
    {
        if (this.canInsertWaypoint(index, rtsLayer)) {
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName());
            if (rtsLayer.isDestroyed()) {
                jthrow(Exception().jinit_Exception("Trying to add a dead: " + jstr(rtsLayer)));
            }
            this.targetList.addAt(index, rtsLayer);
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetList);
            return true;
        }
        return false;
    }
    

    void move()
    {
        if (this.isMoving()) {
            this.setMovingFromStopped(false);
        } else {
            this.setMovingFromStopped(true);
        }
        this.setMoving(false);
    }
    

    void setRandomGeographicMapCellHistory(BasicArrayList@ pathsList)
    {
        int size = pathsList.size();
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList);
        if (size > 0) {
            BasicArrayList@ geographicMapCellPositionBasicArrayList = cast<BasicArrayList>(BasicArrayListUtil::getInstance().getRandom(pathsList));
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
        }
    }
    

    void setGeographicMapCellHistoryPath(BasicArrayList@ geographicMapCellPositionBasicArrayList)
    {
        @this.lastPathGeographicMapCellPosition_UnitWaypointBehavior = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior.PATHING, BasicColorFactory::getInstance().GREEN);
        }
        this.currentGeographicMapCellHistoryP.init();
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
        this.setTrackingWaypoint(true);
        this.getCompleteTimeDelayHelper().setStartTimeTNT();
    }
    

    bool canInsertWaypoint(int index, CollidableDestroyableDamageableLayer@ rtsLayer)
    {
        if (this.targetList.size() > 4) {
        } else if (this.targetList.contains(rtsLayer)) {
        } else {
            return true;
        }
        return false;
    }
    

    void addBuildingChase(AllBinaryLayer@ allbinaryLayer, GeographicMapCellPosition@ cellPosition)
    {
    }
    

    void moveAwayFromBuilding(BuildingLayer@ buildingLayer)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
        BasicArrayList@ list = buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        if (list.contains(geographicMapCellPosition)) {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER_UnitWaypointBehavior)) {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer);
                this.setCurrentTargetLayerInterface(cast<CollidableDestroyableDamageableLayer>(this.FAKE_WAYPOINT_LAYER_UnitWaypointBehavior));
                BasicArrayList@ pathsList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList);
            }
        }
    }
    

    bool needToMove()
    {
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove(this.associatedAdvancedRTSGameLayer, this);
        if (this.isTrackingWaypoint() || this.sensorAction_UnitWaypointBehavior is SensorActionFactory::getInstance().EVADE || (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance() && this.getCurrentTargetDistance() >= this.longWeaponRange_UnitWaypointBehavior + this.currentTargetLayerInterfaceP.getHalfHeight())) {
            this.repeatedToLong_UnitWaypointBehavior.setStartTimeTNT();
            return true;
        }
        if (this.repeatedToLong_UnitWaypointBehavior.isTimeTNT()) {
            string message = "Repeating too long: " + this.getMovementLogicAsString();
            ForcedLogUtil::log(message, this.associatedAdvancedRTSGameLayer);
        }
        return false;
    }
    

    string getMovementLogicAsString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("isTrackingWaypoint: ");
        stringBuffer.appendboolean(this.isTrackingWaypoint());
        stringBuffer.append(" sensorAction: ");
        stringBuffer.append(this.sensorAction_UnitWaypointBehavior.name);
        stringBuffer.append(" getCurrentTargetLayerInterface: ");
        stringBuffer.append(StringUtil::getInstance().toString(this.currentTargetLayerInterfaceP));
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            stringBuffer.append(" Target Range: ");
            stringBuffer.appendint(this.getCurrentTargetDistance());
            stringBuffer.append(" >= ");
            stringBuffer.appendint(this.longWeaponRange_UnitWaypointBehavior + this.currentTargetLayerInterfaceP.getHalfHeight());
        }
        return stringBuffer.toString();
    }
    

    bool isMovingFromStopped()
    {
        return this.movingFromStopped_UnitWaypointBehavior;
    }
    

    void setMovingFromStopped(bool movingFromStopped)
    {
        this.movingFromStopped_UnitWaypointBehavior = movingFromStopped;
    }
    

    void setWaypointPathsList(BasicArrayList@ waypointPathsList)
    {
        @this.waypointPathsListP = waypointPathsList;
    }
    

    BasicArrayList@ getWaypointPathsList()
    {
        return this.waypointPathsListP;
    }
    

    bool isMoving()
    {
        return this.moving_UnitWaypointBehavior;
    }
    

    void setMoving(bool moving)
    {
        this.moving_UnitWaypointBehavior = moving;
    }
    

    bool isTrackingWaypoint()
    {
        return this.trackingWaypoint_UnitWaypointBehavior;
    }
    

    BasicArrayList@ getPossibleTargetList()
    {
        return this.possibleTargetList_UnitWaypointBehavior;
    }
    

    void setLastPathGeographicMapCellPosition(GeographicMapCellPosition@ lastPathGeographicMapCellPosition)
    {
        @this.lastPathGeographicMapCellPosition_UnitWaypointBehavior = lastPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getLastPathGeographicMapCellPosition()
    {
        return this.lastPathGeographicMapCellPosition_UnitWaypointBehavior;
    }
    

    void setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition@ currentPathGeographicMapCellPosition)
    {
        @this.currentPathGeographicMapCellPosition_UnitWaypointBehavior = currentPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getCurrentPathGeographicMapCellPosition()
    {
        return this.currentPathGeographicMapCellPosition_UnitWaypointBehavior;
    }
    

    void setSensorAction(SensorAction@ sensorAction)
    {
        @this.sensorAction_UnitWaypointBehavior = sensorAction;
    }
    

    SensorAction@ getSensorAction()
    {
        return this.sensorAction_UnitWaypointBehavior;
    }
    

    void setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer@ currentTargetLayerInterface)
    {
        @this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
    }
    

    CollidableDestroyableDamageableLayer@ getCurrentTargetLayerInterface()
    {
        return this.currentTargetLayerInterfaceP;
    }
    

    void setCurrentTargetDistance(int currentTargetDistance)
    {
        this.currentTargetDistance_UnitWaypointBehavior = currentTargetDistance;
    }
    

    int getCurrentTargetDistance()
    {
        return this.currentTargetDistance_UnitWaypointBehavior;
    }
    

    TimeDelayHelper@ getCompleteTimeDelayHelper()
    {
        return this.completeTimeDelayHelper_UnitWaypointBehavior;
    }
    

    GeographicMapCellHistory@ getCurrentGeographicMapCellHistory()
    {
        return this.currentGeographicMapCellHistoryP;
    }
    

    void setTrackingWaypoint(bool trackingWaypoint)
    {
        this.trackingWaypoint_UnitWaypointBehavior = trackingWaypoint;
    }
}

