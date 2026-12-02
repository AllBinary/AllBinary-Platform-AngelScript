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
// package org.allbinary.game.layer.building

class BuildingLayer : AdvancedRTSGameLayer, RotationAnimationInterfaceCompositeInterface, TrackingEventListenerInterface
{
    int buildingLevelCost_BuildingLayer;
    int productivity_BuildingLayer;
    int efficiency_BuildingLayer;
    int efficiencyPerLevel_BuildingLayer;
    TrackingEvent@ trackingEvent_BuildingLayer;
    DamageFloaters@ damageFloaters_BuildingLayer;
    Paintable@ damageFloatersPaintableInterface_BuildingLayer;
    Paintable@ healthBar_BuildingLayer;
    ABHashtable@ pathsHashtable_BuildingLayer;
    bool local;
    TimeDelayHelper@ timeDelayHelper;

    // Java field initializers run after the super constructor
    void jfields_BuildingLayer()
    {
    
    
    
    
    
    
    
    
    
    
    @this.timeDelayHelper = TimeDelayHelper().jinit_TimeDelayHelper(3000);
    }
    

    BuildingLayer@ jinit_BuildingLayer(RemoteInfo@ remoteInfo, BuildingPropertiesFactory@ buildingPropertiesFactory, AdvancedRTSProperties@ advancedRTSProperties, Group@[]@ groupInterface, string rootName, string name, Health@ healthInterface, RTSFormInput@ rtsFormInput, AnimationInterfaceFactoryInterface@ animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface@ proceduralAnimationInterfaceFactoryInterface, Rectangle@ rectangle, int x, int y)
    {
        this.jinit_AdvancedRTSGameLayer(remoteInfo, NullPathFindingLayer::NULL_PATH_FINDING_LAYER, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition());
        this.jfields_BuildingLayer();
        this.setCollidableInferface(CollidableRTSBehavior().jinit_CollidableRTSBehavior(true));
        this.getWaypointBehavior().setWaypoint(Waypoint().jinit_Waypoint(this, SelectSound::getInstance()));
        @this.damageFloaters_BuildingLayer = buildingPropertiesFactory.getDamageFloaters(this);
        @this.damageFloatersPaintableInterface_BuildingLayer = buildingPropertiesFactory.damageFloatersPaintableInterface;
        @this.healthBar_BuildingLayer = buildingPropertiesFactory.getHealthBar(this);
        @this.pathsHashtable_BuildingLayer = buildingPropertiesFactory.getHashtable();
        this.setMaxLevel(30);
        this.setProductivity(1);
        this.setEfficiency(this.calculateEfficiency());
        this.efficiencyPerLevel_BuildingLayer = buildingPropertiesFactory.getEfficiencyPerLevel(this);
        this.efficiency_BuildingLayer = this.efficiencyPerLevel_BuildingLayer;
        this.generateMoveOutOfBuildAreaPaths();
        @this.trackingEvent_BuildingLayer = buildingPropertiesFactory.getTrackingEvent(this);
        return this;
    }
    

    void initVisibility(RTSPlayerLayerInterface@ rtsPlayerLayerInterface)
    {
        AdvancedRTSPlayerLayerInterface@ advancedRTSPlayerLayerInterface = cast<AdvancedRTSPlayerLayerInterface>(rtsPlayerLayerInterface);
        if (advancedRTSPlayerLayerInterface.isLocalPlayer()) {
            this.local = true;
            this.addVisibility();
        } else {
            this.local = false;
        }
        AdvancedRTSGameLayer::initVisibility(rtsPlayerLayerInterface);
    }
    

    void construct(RTSPlayerLayerInterface@ rtsPlayerLayerInterface)
    {
        AdvancedRTSGameLayer::construct(rtsPlayerLayerInterface);
        TrackingEventHandler::getInstance().addListenerInterface(this);
    }
    

    void onMovement(TrackingEvent@ trackingEvent)
    {
        try {
            AdvancedRTSGameLayer@ layerInterface = cast<AdvancedRTSGameLayer>(trackingEvent.getLayerInterface());
            if (layerInterface.getGroupInterface()[0] !is this.getGroupInterface()[0]) {
                layerInterface.onMovementFound(this.trackingEvent_BuildingLayer);
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void processBuiltTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
        if (this.getHealthInterface().isDamaged()) {
            this.setAnimationInterface(this.destroyAnimationInterface);
        }
        if (!this.getHealthInterface().isAlive()) {
            if (this.isReadyForExplosion()) {
                int currentFrame = this.destroyAnimationInterface.getFrame();
                int size = this.destroyAnimationInterface.getSize() - 1;
                if (currentFrame == size && !this.timeDelayHelper.isTimeTNT()) {
                    if (!this.getHealthInterface().isAlive()) {
                        this.setDestroyed(true);
                    }
                } else {
                    this.destroyAnimationInterface.nextFrame();
                }
            } else {
                this.setAnimationInterface(this.destroyAnimationInterface);
                SecondaryPlayerQueueFactory::getInstance().add(ExplosionBasicSound::getInstance());
                this.shakeListener.onSmallShakeEvent();
                this.vibration.vibrate(this.duration, 0, 0);
                this.timeDelayHelper.setStartTimeTNT();
                this.setReadyForExplosion(true);
            }
        } else {
            AdvancedRTSGameLayer::processBuiltTick(allBinaryLayerManager);
        }
        this.indexedButShouldBeRotationAnimationInterface.nextFrame();
    }
    

    int calculateEfficiency()
    {
        return this.efficiencyPerLevel_BuildingLayer;
    }
    

    int getCost()
    {
        int64 total = RTSLayerUtil::getInstance().getCostExponential(int64((this.getLevel() * this.getBuildingLevelCost())));
        return int(total);
    }
    

    int getDowngradeCost()
    {
        int64 downgradeCost = RTSLayerUtil::getInstance().getCostExponential(int64(((this.getLevel() - 1) * this.getBuildingLevelCost())));
        this.logUtil.putF("Cost: " + jstr(downgradeCost), this, "getDowngradeCost");
        return int(downgradeCost) * 9 / 10;
    }
    

    int getUpgradeCost()
    {
        int64 upgradeCost = RTSLayerUtil::getInstance().getCostExponential(int64(((this.getLevel() + 1) * this.getBuildingLevelCost())));
        return int(upgradeCost);
    }
    

    void downgrade()
    {
        AdvancedRTSGameLayer::downgrade();
        this.setProductivity(this.getProductivity() - 1);
        this.setEfficiency(this.getEfficiency() - this.calculateEfficiency());
        this.getHealthInterface().setMaxHealth(this.getHealthInterface().getMaxHealth() - ((this.getLevel() + 1) * 100));
    }
    

    void upgrade()
    {
        AdvancedRTSGameLayer::upgrade();
        this.setProductivity(this.getProductivity() + 1);
        this.setEfficiency(this.getEfficiency() + this.calculateEfficiency());
        this.getHealthInterface().setMaxHealth(this.getHealthInterface().getMaxHealth() + (this.getLevel() * 100));
    }
    

    int getBuildingLevelCost()
    {
        return this.buildingLevelCost_BuildingLayer;
    }
    

    void setBuildingLevelCost(int buildingLevelCost)
    {
        this.buildingLevelCost_BuildingLayer = buildingLevelCost;
    }
    

    int getProductivity()
    {
        return this.productivity_BuildingLayer;
    }
    

    void setProductivity(int productivity)
    {
        this.productivity_BuildingLayer = productivity;
    }
    

    int getEfficiency()
    {
        return this.efficiency_BuildingLayer;
    }
    

    void setEfficiency(int efficiency)
    {
        this.efficiency_BuildingLayer = efficiency;
    }
    

    void generateMoveOutOfBuildAreaPaths()
    {
        BasicArrayList@ occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        BasicArrayList@ surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        Direction@ NO_DIRECTION = DirectionFactory::getInstance().NO_DIRECTION;
        GeographicMapDirectionUtil@ geographicMapDirectionUtil = GeographicMapDirectionUtil::getInstance();
        BasicArrayList@ pathsList;
        GeographicMapCellPosition@ occupyGeographicMapCellPosition;
        GeographicMapCellPosition@ surroundGeographicMapCellPosition;
        BasicArrayList@ list;
        for (int index2 = occupyList.size() - 1; index2 >= 0; index2--) {
            @pathsList = BasicArrayListD().jinit_BasicArrayListD();
            @occupyGeographicMapCellPosition = cast<GeographicMapCellPosition>(occupyList.get(index2));
            for (int index = surroundList.size() - 1; index >= 0; index--) {
                @surroundGeographicMapCellPosition = cast<GeographicMapCellPosition>(surroundList.get(index));
                if (geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition) !is NO_DIRECTION) {
                    @list = BasicArrayListS().jinit_BasicArrayListS(1);
                    list.add(surroundGeographicMapCellPosition);
                    pathsList.add(list);
                }
            }
            this.pathsHashtable_BuildingLayer.put(occupyGeographicMapCellPosition, pathsList);
        }
    }
    

    BasicArrayList@ getMoveOutOfBuildAreaPath(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        BasicArrayList@ pathsList = cast<BasicArrayList>(this.pathsHashtable_BuildingLayer.get(geographicMapCellPosition));
        return pathsList;
    }
    

    BasicArrayList@ getEndGeographicMapCellPositionList()
    {
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
    }
    

    bool shouldHandleStartSameAsEnd()
    {
        return false;
    }
    

    void paint(Graphics@ graphics)
    {
        if (this.isVisible()) {
            AdvancedRTSGameLayer::paint(graphics);
            this.damageFloatersPaintableInterface_BuildingLayer.paint(graphics);
            this.healthBar_BuildingLayer.paint(graphics);
        }
    }
    

    void damage(int damage, int damageType)
    {
        AdvancedRTSGameLayer::damage(damage, damageType);
        this.damageFloaters_BuildingLayer.add(damage);
        if (damage > 0) {
            this.getHealthInterface().damage(damage);
        }
    }
    

    int getDamage(int damageType)
    {
        return 0;
    }
    

    void addVisibility()
    {
        GeographicMapCellPositionAreaBase@ geographicMapCellPositionArea = this.geographicMapCellPositionAreaBase;
        BasicArrayList@ occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton::getInstance().addStationaryCellPositions(occupyList);
        BasicArrayList@ surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton::getInstance().addStationaryCellPositions(surroundList);
    }
    

    void removeVisibility()
    {
        BasicArrayList@ occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton::getInstance().removeStationaryCellPositions(occupyList);
        BasicArrayList@ surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton::getInstance().removeStationaryCellPositions(surroundList);
    }
    

    void setDestroyed(bool destroyed)
    {
        AdvancedRTSGameLayer::setDestroyed(destroyed);
        if (this.isDestroyed()) {
            DropCellPositionHistory::getInstance().removeAll(this);
            TrackingEventHandler::getInstance().removeListener(this);
            if (this.local) {
                this.removeVisibility();
            }
            if (!this.getHealthInterface().isAlive()) {
                int damage = this.getHealthInterface().getMaxHealth();
                if (damage > 10) {
                    SecondaryPlayerQueueFactory::getInstance().add(ExplosionBasicSound::getInstance());
                    if (damage < 100) {
                        this.shakeListener.onSmallShakeEvent();
                        this.vibration.vibrate(this.duration, 0, 0);
                    } else if (damage < 1000) {
                        this.shakeListener.onMediumShakeEvent();
                        this.vibration.vibrate(this.duration * 2, 0, 0);
                    } else if (damage < 3000) {
                        this.shakeListener.onLargeShakeEvent();
                        this.vibration.vibrate(this.duration * 4, 0, 0);
                    }
                }
            }
        }
    }
    

    SelectionHudPaintable@ createHudPaintable()
    {
        BuildingInfoHudPaintable@ buildingInfoHudPaintable = BuildingInfoHudPaintable::getInstance();
        buildingInfoHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        buildingInfoHudPaintable.setRtsLayer(this);
        return buildingInfoHudPaintable;
    }
    

    SelectionHudPaintable@ getHudPaintable()
    {
        BuildingInfoHudPaintable@ buildingInfoHudPaintable = BuildingInfoHudPaintable::getInstance();
        return buildingInfoHudPaintable;
    }
    

    int getType()
    {
        return BuildingLayer::getStaticType();
    }
    

    RotationAnimation@ getRotationAnimationInterface()
    {
        return AdvancedRTSGameLayer::getRotationAnimationInterface();
    }
    

    void setFrame(int index)
    {
        AdvancedRTSGameLayer::setFrame(index);
    }
}

namespace BuildingLayer
{
    

    BuildingLayer@ createSimulated()
    {
        AnimationInterfaceFactoryInterface@ nullAnimationInterfaceFactoryInterface = NullAnimationFactory::getFactoryInstance();
        AnimationInterfaceFactoryInterface@ nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory::getFactoryInstance();
        return BuildingLayer().jinit_BuildingLayer(RemoteInfo::REMOTE_INFO, SimulatedBuildingPropertiesFactory::getInstance(), AdvancedRTSProperties::createPropertiesSimulated(), GroupFactory::getInstance().NULL_GROUP_ARRAY, StringUtil::getInstance().EMPTY_STRING, StringUtil::getInstance().EMPTY_STRING, Health::NULL_HEALTH, NullRTSFormInputFactory::getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory::getFactoryInstance(), RectangleFactory::SINGLETON, 0, 0);
    }
    

    int getStaticType()
    {
        return 2;
    }
}

