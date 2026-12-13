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

class UnitWaypointBehavior2 : UnitWaypointBehavior
{
    LogUtil@ logUtil;
    UnitWaypointStrings@ unitWaypointStrings_UnitWaypointBehavior2;
    BasicColorFactory@ basicColorFactory_UnitWaypointBehavior2;
    LayerDistanceUtil@ layerDistanceUtil_UnitWaypointBehavior2;
    ThreadPool@ pathFindingThreadPool_UnitWaypointBehavior2;
    TimeDelayHelper@ progressTimeDelayHelper_UnitWaypointBehavior2;
    BasicArrayList@ wanderPathsList_UnitWaypointBehavior2;
    WaypointPathRunnableBase@ waypointPathRunnable_UnitWaypointBehavior2;
    int sensorRange_UnitWaypointBehavior2;
    int closeRange_UnitWaypointBehavior2;
    GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2;
    GeographicMapCellPosition@ afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2;
    bool waitingOnTargetPath_UnitWaypointBehavior2;
    bool waitingOnWaypointPath_UnitWaypointBehavior2;
    CollidableDestroyableDamageableLayer@ targetWithoutCachedPathLayerInterface_UnitWaypointBehavior2;
    UnitWaypointBehavior2_BuildingSteeringVisitor@ buildingSteeringVisitor_UnitWaypointBehavior2;

    // Java field initializers run after the super constructor
    void jfields_UnitWaypointBehavior2()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.unitWaypointStrings_UnitWaypointBehavior2 = UnitWaypointStrings::getInstance();
    @this.basicColorFactory_UnitWaypointBehavior2 = BasicColorFactory::getInstance();
    @this.layerDistanceUtil_UnitWaypointBehavior2 = LayerDistanceUtil::getInstance();
    @this.pathFindingThreadPool_UnitWaypointBehavior2 = PathFindingThreadPool::getInstance();
    
    
    
    this.sensorRange_UnitWaypointBehavior2 = 0;
    this.closeRange_UnitWaypointBehavior2 = 0;
    @this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
    
    @this.targetWithoutCachedPathLayerInterface_UnitWaypointBehavior2 = CollidableDestroyableDamageableLayer::getNullInstance();
    @this.buildingSteeringVisitor_UnitWaypointBehavior2 = UnitWaypointBehavior2_BuildingSteeringVisitor().jinit_UnitWaypointBehavior2_BuildingSteeringVisitor(this);
    }
    

    UnitWaypointBehavior2@ jinit_UnitWaypointBehavior2(UnitLayer@ ownerAdvancedRTSGameLayer, AdvancedRTSGameLayer@ fakeWaypoint)
    {
        this.jinit_UnitWaypointBehavior(ownerAdvancedRTSGameLayer, fakeWaypoint);
        this.jfields_UnitWaypointBehavior2();
        @this.progressTimeDelayHelper_UnitWaypointBehavior2 = TimeDelayHelper().jinit_TimeDelayHelper(5000);
        @this.wanderPathsList_UnitWaypointBehavior2 = BasicArrayListD().jinit_BasicArrayListD();
        Features@ features = Features::getInstance();
        @this.waypointPathRunnable_UnitWaypointBehavior2 = (J2MEUtil::isHTML() ? cast<WaypointPathRunnableBase>(MultipassWaypointPathRunnable().jinit_MultipassWaypointPathRunnable()) : cast<WaypointPathRunnableBase>(WaypointPathRunnable().jinit_WaypointPathRunnable()));
        return this;
    }
    

    void initRange(int weaponRange)
    {
        UnitWaypointBehavior::initRange(weaponRange);
        this.closeRange_UnitWaypointBehavior2 = weaponRange;
        this.sensorRange_UnitWaypointBehavior2 = weaponRange * 4;
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange(this.associatedAdvancedRTSGameLayer, this.closeRange_UnitWaypointBehavior2, this.sensorRange_UnitWaypointBehavior2);
    }
    

    GeographicMapCellPosition@ getNextUnvisitedPathGeographicMapCellPosition()
    {
        return this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2;
    }
    

    bool isRunning()
    {
        if (this.waypointPathRunnable_UnitWaypointBehavior2.isRunning()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void processTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
        if (this.waypointPathRunnable_UnitWaypointBehavior2.isRunning()) {
            if (this.waypointPathsListP !is UnitWaypointBehavior2::runningWaypointPathList) {
                this.waypointPathRunnable_UnitWaypointBehavior2.setRunning(false);
                if (this.waitingOnTargetPath_UnitWaypointBehavior2) {
                    this.setTargetPath();
                } else if (this.waitingOnWaypointPath_UnitWaypointBehavior2) {
                    this.setWaypointPath(cast<AdvancedRTSGameLayer>(this.waypointPathRunnable_UnitWaypointBehavior2.getTargetLayer()));
                } else {
                    jthrow(Exception().jinit_Exception("Should not happen"));
                }
            } else {
                return;
            }
        }
        this.processTargetList();
        if (!this.waypointPathRunnable_UnitWaypointBehavior2.isRunning()) {
            this.processWaypoint();
        } else {
            return;
        }
        if (!this.waypointPathRunnable_UnitWaypointBehavior2.isRunning()) {
            this.processTargeting();
        } else {
            return;
        }
        if (!this.waypointPathRunnable_UnitWaypointBehavior2.isRunning()) {
            this.teleportIfNoProgress();
        } else {
            return;
        }
    }
    

    void onEnemyMovement(AdvancedRTSGameLayer@ layerInterface)
    {
        int anotherTargetDistance = this.layerDistanceUtil_UnitWaypointBehavior2.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface);
        if (layerInterface is this.currentTargetLayerInterfaceP) {
            this.setCurrentTargetDistance(anotherTargetDistance);
        } else {
            this.processPossibleTarget(layerInterface, anotherTargetDistance);
        }
    }
    

    void processPossibleTarget(AdvancedRTSGameLayer@ layerInterface, int anotherTargetDistance)
    {
        bool isShorterThanCurrentTargetDistance = this.getCurrentTargetDistance() > anotherTargetDistance;
        bool isCurrentTargetDestroyed = this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance() && this.currentTargetLayerInterfaceP.isDestroyed();
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget(layerInterface, anotherTargetDistance);
        } else if (this.isCloseRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget(layerInterface, anotherTargetDistance);
        }
    }
    

    void teleportIfNoProgress()
    {
        if (this.isTrackingWaypoint() || this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed()) {
            if (this.progressTimeDelayHelper_UnitWaypointBehavior2.isTimeTNT() && this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2);
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT()) {
                GeographicMapCellPosition@ geographicMapCellPosition = cast<GeographicMapCellPosition>(this.currentGeographicMapCellHistoryP.getTracked().get(this.currentGeographicMapCellHistoryP.getSize() - 1));
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition);
            }
        }
    }
    

    void setTarget(AdvancedRTSGameLayer@ layerInterface, int anotherTargetDistance)
    {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior2.TARGET, BasicColorFactory::getInstance().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad(0);
        this.setCurrentTargetDistance(anotherTargetDistance);
        this.setCurrentTargetLayerInterface(layerInterface);
        this.setTrackingWaypoint(false);
        this.targetList.clear();
        if (!this.isCloseRange(layerInterface, anotherTargetDistance) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP)) {
            GeographicMapCellPosition@ geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
            PathFindingLayerInterface@ pathFindingLayerInterface = (cast<PathFindingLayerInterface>(this.currentTargetLayerInterfaceP));
            WaypointBase@ waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint();
            BasicArrayList@ list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition);
            this.setWaypointPathsList(list);
            if (this.waypointPathsListP is null) {
                @this.targetWithoutCachedPathLayerInterface_UnitWaypointBehavior2 = this.currentTargetLayerInterfaceP;
            } else if (this.waypointPathsListP.size() != 0) {
                this.setTargetPath();
            }
        }
    }
    

    void setTargetPath()
    {
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior2.KILL, this.basicColorFactory_UnitWaypointBehavior2.ORANGE);
                this.clearTarget();
                return;
            }
            if (cast<JObject>(this.currentTargetLayerInterfaceP) is cast<JObject>(this.waypointPathRunnable_UnitWaypointBehavior2.getTargetLayer())) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
            }
        }
    }
    

    void setGeographicMapCellHistoryPath(BasicArrayList@ geographicMapCellPositionBasicArrayList)
    {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        @this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        UnitWaypointBehavior::setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
    }
    

    void processWaypoint()
    {
        int size = this.targetList.size();
        if (size > 0) {
            AdvancedRTSGameLayer@ targetLayer = cast<AdvancedRTSGameLayer>(this.targetList.get(0));
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, this.basicColorFactory_UnitWaypointBehavior2.YELLOW);
                this.removeWaypoint(targetLayer, this.unitWaypointStrings_UnitWaypointBehavior2.WAYPOINT_DESTROYED);
            } else {
                GeographicMapCellPosition@ geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
                if (this.isTrackingWaypoint()) {
                    this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance()) {
                        AdvancedRTSGameLayer@ oldWaypointLayer = cast<AdvancedRTSGameLayer>(this.currentTargetLayerInterfaceP);
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior2.ALL_VISITED_SHORT, this.basicColorFactory_UnitWaypointBehavior2.GREEN);
                        this.removeWaypoint(cast<AdvancedRTSGameLayer>(this.currentTargetLayerInterfaceP), this.unitWaypointStrings_UnitWaypointBehavior2.ALL_VISITED);
                    }
                } else if (this.currentTargetLayerInterfaceP is null || this.waypointOverridesAttacking) {
                    BasicArrayList@ list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition);
                    this.setWaypointPathsList(list);
                    if (this.waypointPathsListP is null) {
                        this.waitingOnWaypointPath_UnitWaypointBehavior2 = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior2.THINKING, this.basicColorFactory_UnitWaypointBehavior2.GREEN);
                        this.runWaypointPathTask(targetLayer);
                        return;
                    }
                    this.setWaypointPath(targetLayer);
                }
            }
        }
    }
    

    void wander()
    {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2()) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior2.WANDERING, this.basicColorFactory_UnitWaypointBehavior2.RED);
            this.wanderPathsList_UnitWaypointBehavior2.clear();
            this.wanderPathsList_UnitWaypointBehavior2.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList());
            this.setRandomGeographicMapCellHistory(this.wanderPathsList_UnitWaypointBehavior2);
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition());
        this.updateCurrentPathGeographicMapCellPosition();
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings_UnitWaypointBehavior2.NEXT_PATH_NODE);
    }
    

    bool visitIfAtMidPoint(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        UnitLayer@ unitLayer = this.associatedAdvancedRTSGameLayer;
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION && this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 is geographicMapCellPosition) {
            GPoint@ point = geographicMapCellPosition.getMidPoint();
            GPoint@ afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2.getMidPoint();
            bool beyondMidPoint = true;
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2.getColumn()) {
            } else if (point.getX() < afterNextPoint.getX()) {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() < point.getX()) {
                    beyondMidPoint = false;
                }
            } else {
                if (unitLayer.getXP() + unitLayer.getHalfWidth() > point.getX()) {
                    beyondMidPoint = false;
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2.getRow()) {
            } else if (point.getY() < afterNextPoint.getY()) {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() < point.getY()) {
                    beyondMidPoint = false;
                }
            } else {
                if (unitLayer.getYP() + unitLayer.getHalfHeight() > point.getY()) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition);
            }
        }
        return false;
    }
    

    void processTargetList()
    {
        @this.targetWithoutCachedPathLayerInterface_UnitWaypointBehavior2 = CollidableDestroyableDamageableLayer::getNullInstance();
        for (int index = this.getPossibleTargetList().size() - 1; index >= 0; index--) {
            AdvancedRTSGameLayer@ layerInterface = cast<AdvancedRTSGameLayer>(this.getPossibleTargetList().get(index));
            if (layerInterface.isDestroyed()) {
                this.getPossibleTargetList().remove(layerInterface);
            } else {
                this.onEnemyMovement(layerInterface);
            }
        }
        if (this.targetWithoutCachedPathLayerInterface_UnitWaypointBehavior2 !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            this.waitingOnTargetPath_UnitWaypointBehavior2 = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior2.THINKING_ABOUT_TARGET, this.basicColorFactory_UnitWaypointBehavior2.GREEN);
            this.runWaypointPathTask(cast<AdvancedRTSGameLayer>(this.currentTargetLayerInterfaceP));
        }
        this.getPossibleTargetList().clear();
    }
    

    void processTargeting()
    {
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance() && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint())) {
            if (this.currentTargetLayerInterfaceP.isDestroyed()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior2.KILL, this.basicColorFactory_UnitWaypointBehavior2.ORANGE);
                this.clearTarget();
                return;
            }
            int dx = 0;
            int dy = 0;
            if (this.isTrackingWaypoint()) {
                this.updateCurrentPathGeographicMapCellPosition();
                GPoint@ point = this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2.getMidPoint();
                dx = this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth() - point.getX();
                dy = this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight() - point.getY();
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy);
            } else {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = (this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth());
                dy = (this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight());
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy);
        } else {
            if (this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed()) {
                this.wander();
            } else {
                if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
                    this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior2.STOP, this.basicColorFactory_UnitWaypointBehavior2.YELLOW);
                }
                this.associatedAdvancedRTSGameLayer.allStop();
            }
        }
    }
    

    void updateCurrentPathGeographicMapCellPosition()
    {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition());
        this.setCurrentPathGeographicMapCellPosition(this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2);
        @this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = this.currentGeographicMapCellHistoryP.getFirstUnvisited();
        @this.afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2);
        if (this.getCurrentPathGeographicMapCellPosition() !is this.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2) {
            this.progressTimeDelayHelper_UnitWaypointBehavior2.setStartTimeTNT();
        }
    }
    

    void setWaypointPath(AdvancedRTSGameLayer@ waypointLayer)
    {
        if (this.waypointPathsListP.size() != 0) {
            this.setCurrentTargetLayerInterface(waypointLayer);
            int MAX = Integer::MAX_VALUE;
            this.setCurrentTargetDistance(MAX);
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
        } else {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings_UnitWaypointBehavior2.ALREADY_THERE_SHORT, this.basicColorFactory_UnitWaypointBehavior2.YELLOW);
            this.removeWaypoint(waypointLayer, this.unitWaypointStrings_UnitWaypointBehavior2.ALREADY_THERE);
        }
    }
    

    void runWaypointPathTask(AdvancedRTSGameLayer@ waypointLayer)
    {
        this.setWaypointPathsList(UnitWaypointBehavior2::runningWaypointPathList);
        if (this.waypointPathRunnable_UnitWaypointBehavior2.isRunning()) {
            jthrow(Exception().jinit_Exception("Should never be running here"));
        }
        this.waypointPathRunnable_UnitWaypointBehavior2.setRunning(true);
        this.waypointPathRunnable_UnitWaypointBehavior2.setUnitLayer(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable_UnitWaypointBehavior2.setTargetLayer(waypointLayer);
        this.pathFindingThreadPool_UnitWaypointBehavior2.runTask(this.waypointPathRunnable_UnitWaypointBehavior2);
    }
    

    void removeWaypoint(RTSLayer@ waypointLayer, string reason)
    {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetList.remove(waypointLayer);
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetList);
        if (this.currentTargetLayerInterfaceP is waypointLayer) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear(this.associatedAdvancedRTSGameLayer);
            this.clearTarget();
        }
    }
    

    void clearTarget()
    {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer::getNullInstance());
        this.setTrackingWaypoint(false);
        int MAX = Integer::MAX_VALUE;
        this.setCurrentTargetDistance(MAX);
        TrackingEventHandler::getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent());
    }
    

    bool isWaypointListEmptyOrOnlyTargets()
    {
        BasicArrayList@ list = this.targetList;
        if (list.size() == 0) {
            return true;
        }
        for (int index = list.size() - 1; index >= 0; index--) {
            AdvancedRTSGameLayer@ layerInterface = cast<AdvancedRTSGameLayer>(list.get(index));
            if (layerInterface.isWaypointListEmptyOrOnlyTargets()) {
                return false;
            }
        }
        return true;
    }
    

    bool isCloseRange(AdvancedRTSGameLayer@ layerInterface, int targetDistance)
    {
        return targetDistance < this.closeRange_UnitWaypointBehavior2 + layerInterface.getHalfHeight();
    }
    

    bool isInSensorRange(CollidableDestroyableDamageableLayer@ layerInterface, int targetDistance)
    {
        return targetDistance < this.sensorRange_UnitWaypointBehavior2 + layerInterface.getHalfHeight();
    }
    

    string getCurrentTargetingStateString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        if (this.currentTargetLayerInterfaceP !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            stringBuffer.append(UnitWaypointBehavior2::TARGET_LAYER);
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.append(this.currentTargetLayerInterfaceP.getName());
            stringBuffer.append(" with ");
            stringBuffer.append(UnitWaypointBehavior2::TARGET_DISTANCE);
            stringBuffer.append(this.commonSeps.SPACE);
            stringBuffer.appendint(this.getCurrentTargetDistance());
        }
        return stringBuffer.toString();
    }
    

    void addWaypointFromUser(AdvancedRTSGameLayer@ advancedRTSGameLayer)
    {
        if (advancedRTSGameLayer.isDestroyed()) {
            jthrow(Exception().jinit_Exception("Trying to add a dead: " + jstr(advancedRTSGameLayer)));
        }
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetList.clear();
        this.targetList.add(advancedRTSGameLayer);
        this.clearTarget();
    }
    

    void addBuildingChase(AllBinaryLayer@ allbinaryLayer, GeographicMapCellPosition@ cellPosition)
    {
        if (!this.buildingSteeringVisitor_UnitWaypointBehavior2.getList().contains(allbinaryLayer)) {
            this.buildingSteeringVisitor_UnitWaypointBehavior2.getList().add(allbinaryLayer);
            this.buildingSteeringVisitor_UnitWaypointBehavior2.getPositionList().add(cellPosition);
        }
        if (!this.getSteeringVisitorList().contains(this.buildingSteeringVisitor_UnitWaypointBehavior2)) {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor_UnitWaypointBehavior2);
        }
    }
    

    bool buildingChase(AllBinaryLayer@ allbinaryLayer, GeographicMapCellPosition@ cellPosition)
    {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition);
    }
}

namespace UnitWaypointBehavior2
{
    const string TARGET_DISTANCE = "Target Distance";
    const string TARGET_LAYER = "Target Layer";

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_runningWaypointPathList = BasicArrayListD().jinit_BasicArrayListD();
        
        
    }

    BasicArrayList@ jcell_runningWaypointPathList;
    BasicArrayList@ get_runningWaypointPathList() property { jclinit(); return jcell_runningWaypointPathList; }
    void set_runningWaypointPathList(BasicArrayList@ value) property { jclinit(); @jcell_runningWaypointPathList = value; }
}

class UnitWaypointBehavior2_BuildingSteeringVisitor : SteeringVisitor
{
    UnitWaypointBehavior2@ jouter_UnitWaypointBehavior2_BuildingSteeringVisitor;
    BasicArrayList@ positionList_BuildingSteeringVisitor;

    // Java field initializers run after the super constructor
    void jfields_UnitWaypointBehavior2_BuildingSteeringVisitor()
    {
        @this.positionList_BuildingSteeringVisitor = BasicArrayListD().jinit_BasicArrayListD();
    }

    UnitWaypointBehavior2_BuildingSteeringVisitor@ jinit_UnitWaypointBehavior2_BuildingSteeringVisitor(UnitWaypointBehavior2@ jouter)
    {
        @this.jouter_UnitWaypointBehavior2_BuildingSteeringVisitor = jouter;
        this.jinit_SteeringVisitor();
        this.jfields_UnitWaypointBehavior2_BuildingSteeringVisitor();
        return this;
    }
        

        JObject@ visit(JObject@ anyType)
        {
            LogUtil@ logUtil = LogUtil::getInstance();
            try {
                if (this.getList().size() > 0) {
                    AllBinaryLayer@ allbinaryLayer = cast<AllBinaryLayer>(this.getList().get(0));
                    GeographicMapCellPosition@ cellPosition = cast<GeographicMapCellPosition>(this.getPositionList().get(0));
                    bool clear = this.jouter_UnitWaypointBehavior2_BuildingSteeringVisitor.buildingChase(allbinaryLayer, cellPosition);
                    if (clear) {
                        this.getList().clear();
                        this.positionList_BuildingSteeringVisitor.clear();
                        return NullUtil::getInstance().NULL_OBJECT;
                    }
                    return BooleanFactory::getInstance().FALSE;
                }
                return NullUtil::getInstance().NULL_OBJECT;
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                CommonStrings@ commonStrings = CommonStrings::getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return NullUtil::getInstance().NULL_OBJECT;
                }
                else { jthrow(jex0); }
            }
            return null;
        }
        

        BasicArrayList@ getPositionList()
        {
            return this.positionList_BuildingSteeringVisitor;
        }
}

