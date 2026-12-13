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

class UnitLayer : AdvancedRTSGameLayer, BuildingEventListenerInterface, TrackingEventListenerInterface
{
    BasicColorFactory@ basicColorFactory_UnitLayer;
    GroupCommonFactory@ groupCommonFactory_UnitLayer;
    LayerPartialCellPositionsUtil@ layerPartialCellPositionsUtil_UnitLayer;
    LayerDistanceUtil@ layerDistanceUtil_UnitLayer;
    AngleFactory@ angleFactory_UnitLayer;
    CellPositionFactory@ cellPositionFactory_UnitLayer;
    int16 maxResourceLoad_UnitLayer;
    VehicleProperties@ vehicleProperties_UnitLayer;
    BasicDecimal@ accelerationBasicDecimal;
    BasicDecimal@ decelerationBasicDecimal;
    TrackingEvent@ trackingEvent_UnitLayer;
    DamageFloaters@ damageFloaters_UnitLayer;
    Paintable@ damageFloatersPaintableInterface_UnitLayer;
    Paintable@ healthBar_UnitLayer;
    Sound@ moveSoundInterface_UnitLayer;
    RotationAnimation@ initResourceAnimation_UnitLayer;
    IndexedAnimation@ resourceAnimation_UnitLayer;
    PathAnimation@ initPathAnimation_UnitLayer;
    Animation@ pathAnimation_UnitLayer;
    CaptionAnimationHelperBase@ captionAnimationHelper_UnitLayer;
    RotationAnimation@ decalAnimation_UnitLayer;
    LayerInterfaceFactoryInterface@ waypointLayerInterfaceFactoryInterface_UnitLayer;
    int resourceLoad_UnitLayer;
    int weaponRange_UnitLayer;
    RTSLayerLogHelper@ rtsLogHelper;
    RotationAnimation@ rotationAnimationInterfaceP;
    NamedAngle@ movementAngle_UnitLayer;
    GeographicMapCellPosition@ steeringInsideGeographicMapCellPosition_UnitLayer;
    BasicArrayList@ sensorGeographicMapCellPositionList_UnitLayer;
    CapitalEvent@ CAPITAL_EVENT_UnitLayer;

    // Java field initializers run after the super constructor
    void jfields_UnitLayer()
    {
    @this.basicColorFactory_UnitLayer = BasicColorFactory::getInstance();
    @this.groupCommonFactory_UnitLayer = GroupCommonFactory::getInstance();
    @this.layerPartialCellPositionsUtil_UnitLayer = LayerPartialCellPositionsUtil::getInstance();
    @this.layerDistanceUtil_UnitLayer = LayerDistanceUtil::getInstance();
    @this.angleFactory_UnitLayer = AngleFactory::getInstance();
    @this.cellPositionFactory_UnitLayer = CellPositionFactory::getInstance();
    
    
    @this.accelerationBasicDecimal = BasicDecimal().jinit_BasicDecimal(1600);
    @this.decelerationBasicDecimal = BasicDecimal().jinit_BasicDecimal(-1000);
    
    
    
    
    
    
    @this.resourceAnimation_UnitLayer = cast<IndexedAnimation>(NullIndexedAnimationFactory::getFactoryInstance().getInstance(0));
    
    @this.pathAnimation_UnitLayer = NullAnimationFactory::getFactoryInstance().getInstance(0);
    @this.captionAnimationHelper_UnitLayer = CaptionAnimationHelper().jinit_CaptionAnimationHelper(FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance().get(LayerCaptionResources::getInstance().RESOURCE).getInstance(0), -23, -25, 6, 0);
    
    
    this.resourceLoad_UnitLayer = 0;
    
    @this.rtsLogHelper = RTSLayerLogHelper::getInstance();
    
    @this.movementAngle_UnitLayer = this.angleFactory_UnitLayer.NOT_ANGLE;
    @this.steeringInsideGeographicMapCellPosition_UnitLayer = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.sensorGeographicMapCellPositionList_UnitLayer = BasicArrayListD().jinit_BasicArrayListD();
    @this.CAPITAL_EVENT_UnitLayer = CapitalEvent().jinit_CapitalEvent(this);
    }
    

    UnitLayer@ jinit_UnitLayer(RemoteInfo@ remoteInfo, PathFindingLayerInterface@ parentLayer, AdvancedRTSProperties@ advancedRTSProperties, Group@[]@ groupInterface, string rootName, string name, VehicleProperties@ vehicleProperties, Health@ healthInterface, JInteger@ maxResourceLoad, Sound@ moveSoundInterface, LayerInterfaceFactoryInterface@ waypointLayerInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ verticleBuildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ decalAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ resourceAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface@ proceduralAnimationInterfaceFactoryInterface, Rectangle@ rectangle, Direction@ direction, int x, int y, int z, ViewPositionBase@ viewPosition)
    {
        this.jinit_AdvancedRTSGameLayer(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, WaypointRTSFormInput().jinit_WaypointRTSFormInput(groupInterface, true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition);
        this.jfields_UnitLayer();
        this.setCollidableInferface(CollidableUnitBehavior().jinit_CollidableUnitBehavior(true));
        @this.waypointLayerInterfaceFactoryInterface_UnitLayer = waypointLayerInterfaceFactoryInterface;
        this.maxResourceLoad_UnitLayer = maxResourceLoad.shortValue();
        @this.moveSoundInterface_UnitLayer = moveSoundInterface;
        if (Features::getInstance().isFeature(GameFeatureFactory::getInstance().DAMAGE_FLOATERS)) {
            @this.damageFloaters_UnitLayer = PtsDamageFloaters().jinit_PtsDamageFloaters(this);
            @this.damageFloatersPaintableInterface_UnitLayer = this.damageFloaters_UnitLayer;
        } else {
            @this.damageFloatersPaintableInterface_UnitLayer = NullPaintable::getInstance();
            @this.damageFloaters_UnitLayer = DamageFloaters().jinit_DamageFloaters();
        }
        if (Features::getInstance().isFeature(GameFeatureFactory::getInstance().HEALTH_BARS)) {
            @this.healthBar_UnitLayer = HealthBar().jinit_HealthBar(this, this.getHealthInterface(), HealthBarTwodAnimation().jinit_HealthBarTwodAnimation(cast<AllBinaryLayer>(this), BasicHudFactory::getInstance().BOTTOMLEFT), -1);
        } else {
            @this.healthBar_UnitLayer = NullPaintable::getInstance();
        }
        @this.decalAnimation_UnitLayer = cast<RotationAnimation>(decalAnimationInterfaceFactoryInterface.getInstance(0));
        @this.initResourceAnimation_UnitLayer = cast<RotationAnimation>(resourceAnimationInterfaceFactoryInterface.getInstance(0));
        this.initResourceAnimation_UnitLayer.setFrameByDirection(direction);
        this.decalAnimation_UnitLayer.setFrameByDirection(direction);
        @this.rotationAnimationInterfaceP = cast<RotationAnimation>(this.indexedButShouldBeRotationAnimationInterface);
        this.rotationAnimationInterfaceP.setFrameByDirection(direction);
        this.setMaxLevel(12);
        @this.vehicleProperties_UnitLayer = vehicleProperties;
        @this.trackingEvent_UnitLayer = TrackingEvent().jinit_TrackingEvent(this);
        @this.initPathAnimation_UnitLayer = PathAnimation().jinit_PathAnimation(this, LinePathRelativeAnimation::getInstance());
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        AdvancedRTSGameLayer::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        this.initPathAnimation_UnitLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    }
    

    void updateWaypointBehavior(BasicGeographicMap@ geographicMapInterface)
    {
        ABHashtable@ hashtable = StdUtil::getInstance().createHashtable();
        hashtable.put(this.groupCommonFactory_UnitLayer.ID, jboxRef(ref(@this.getGroupInterface())));
        hashtable.put(ABLayer::ID, this);
        hashtable.put(AllBinaryGameLayerManager::ID, this.allBinaryGameLayerManagerP);
        this.setWaypointBehavior(UnitWaypointBehavior2().jinit_UnitWaypointBehavior2(this, cast<AdvancedRTSGameLayer>(this.waypointLayerInterfaceFactoryInterface_UnitLayer.getNextInstance(hashtable, this.x, this.y, this.z))));
        Features@ features = Features::getInstance();
        WaypointBase@ waypoint = (J2MEUtil::isHTML() ? cast<WaypointBase>(MultipassNoCacheWaypoint().jinit_MultipassNoCacheWaypoint(this, AttackSound::getInstance())) : cast<WaypointBase>(NoCacheWaypoint().jinit_NoCacheWaypoint(this, AttackSound::getInstance())));
        this.getWaypointBehavior().setWaypoint(waypoint);
        AdvancedRTSGameLayer::updateWaypointBehavior(geographicMapInterface);
        this.initRangeHack();
    }
    

    void construct(RTSPlayerLayerInterface@ rtsPlayerLayerInterface)
    {
        AdvancedRTSGameLayer::construct(rtsPlayerLayerInterface);
        TrackingEventHandler::getInstance().addListenerInterface(this);
        WaypointEventHandlerFactory::getInstance(this.getGroupInterface()[0]).addListenerInterface(this.getUnitWaypointBehavior());
        BuildingEventHandler::getInstance().addListenerInterface(this);
        this.getUnitWaypointBehavior().setCurrentPathGeographicMapCellPosition(this.getCurrentGeographicMapCellPosition());
        this.updateSensorGeographicMapCellPositionList();
        this.getUnitWaypointBehavior().setLastPathGeographicMapCellPosition(this.getUnitWaypointBehavior().getCurrentPathGeographicMapCellPosition());
    }
    

    void updateSensorGeographicMapCellPositionList()
    {
        if (VisibleCellPositionsSingleton::getInstance().shouldProcess()) {
            GeographicMapCellPosition@ currentGeographicMapCellPosition = this.getCurrentGeographicMapCellPosition();
            this.sensorGeographicMapCellPositionList_UnitLayer.clear();
            this.sensorGeographicMapCellPositionList_UnitLayer.add(currentGeographicMapCellPosition);
            int sensorRange = this.weaponRange_UnitLayer * UnitLayer::SENSOR_RANGE_MULTIPLIER;
            GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.allBinaryGameLayerManagerP);
            BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
            int totalCells = (sensorRange / tiledLayer.getCellHeight()) / 2;
            BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
            int column = currentGeographicMapCellPosition.getColumn();
            int row = currentGeographicMapCellPosition.getRow();
            int lastColumn = column + totalCells;
            int lastRow = row + totalCells;
            if (lastColumn > tiledLayer.getColumns()) {
                lastColumn = tiledLayer.getColumns();
            }
            if (lastRow > tiledLayer.getRows()) {
                lastRow = tiledLayer.getRows();
            }
            int firstColumn = column - totalCells;
            int firstRow = row - totalCells;
            if (firstColumn < 0) {
                firstColumn = 0;
            }
            if (firstRow < 0) {
                firstRow = 0;
            }
            for (int index = lastColumn - 1; index >= firstColumn; index--) {
                for (int index2 = lastRow - 1; index2 >= firstRow; index2--) {
                    GeographicMapCellPosition@ geographicMapCellPosition = geographicMapCellPositionFactory.getAt(index, index2);
                    if (!this.sensorGeographicMapCellPositionList_UnitLayer.contains(geographicMapCellPosition)) {
                        this.sensorGeographicMapCellPositionList_UnitLayer.add(geographicMapCellPosition);
                    }
                }
            }
        }
    }
    

    BasicArrayList@ getSensorGeographicMapCellPositionList()
    {
        return this.sensorGeographicMapCellPositionList_UnitLayer;
    }
    

    void select()
    {
        @this.pathAnimation_UnitLayer = this.initPathAnimation_UnitLayer;
        AdvancedRTSGameLayer::select();
    }
    

    void deselect()
    {
        @this.pathAnimation_UnitLayer = NullAnimationFactory::getFactoryInstance().getInstance(0);
        AdvancedRTSGameLayer::deselect();
    }
    

    void setSelected(bool selected)
    {
        AdvancedRTSGameLayer::setSelected(selected);
        if (selected) {
            if (this.debug) {
                @this.rtsLogHelper = RTSLayerSelectedLogHelper::getInstance();
            }
            @this.rtsLayer2LogHelper = RTSLayer2SelectedLogHelper::getInstance();
        } else {
            if (this.debug) {
                @this.rtsLogHelper = RTSLayerLogHelper::getInstance();
            }
            @this.rtsLayer2LogHelper = RTSLayer2LogHelper::getInstance();
        }
    }
    

    void setClosestGeographicMapCellHistory(BasicArrayList@ pathsList)
    {
        this.rtsLogHelper.setClosestGeographicMapCellHistory(this, pathsList);
        int closestIndex = -1;
        int shortestDistance = Integer::MAX_VALUE;
        int currentDistance = Integer::MAX_VALUE;
        for (int index = pathsList.size() - 1; index >= 0; index--) {
            BasicArrayList@ geographicMapCellPositionBasicArrayList = cast<BasicArrayList>(pathsList.get(index));
            GeographicMapCellPosition@ geographicMapCellPosition = cast<GeographicMapCellPosition>(geographicMapCellPositionBasicArrayList.get(geographicMapCellPositionBasicArrayList.size() - 1));
            currentDistance = this.layerDistanceUtil_UnitLayer.getDistanceAt(this, geographicMapCellPosition.getMidPoint());
            if (currentDistance < shortestDistance) {
                shortestDistance = currentDistance;
                closestIndex = index;
            }
        }
        if (closestIndex >= 0) {
            BasicArrayList@ geographicMapCellPositionBasicArrayList = cast<BasicArrayList>(pathsList.get(closestIndex));
            GeographicMapCellPosition@ geographicMapCellPosition = cast<GeographicMapCellPosition>(geographicMapCellPositionBasicArrayList.get(0));
            this.teleportTo(geographicMapCellPosition);
        }
    }
    

    void init(GeographicMapCellHistory@ geographicMapCellHistory, BasicArrayList@ geographicMapCellPositionBasicArrayList)
    {
        geographicMapCellHistory.trackAll(geographicMapCellPositionBasicArrayList);
    }
    

    void onMovement(TrackingEvent@ trackingEvent)
    {
        try {
            AdvancedRTSGameLayer@ layerInterface = cast<AdvancedRTSGameLayer>(trackingEvent.getLayerInterface());
            if (layerInterface.getGroupInterface()[0] !is this.getGroupInterface()[0]) {
                this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface);
                layerInterface.onMovementFound(this.getTrackingEvent());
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
    

    void onMovementFound(TrackingEvent@ trackingEvent)
    {
        AdvancedRTSGameLayer@ layerInterface = cast<AdvancedRTSGameLayer>(trackingEvent.getLayerInterface());
        if (layerInterface.getGroupInterface()[0] !is this.getGroupInterface()[0]) {
            this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface);
        }
    }
    

    void initRangeHack()
    {
        BasicWeaponPart@ basicWeaponPart = cast<BasicWeaponPart>(this.getPartInterfaceArray()[0]);
        WeaponProperties@ weaponProperties = basicWeaponPart.getWeaponProperties();
        this.weaponRange_UnitLayer = weaponProperties.getRange();
        @this.initRangeAnimation = AdjustedCircleAnimation::createW(this.weaponRange_UnitLayer, this.weaponRange_UnitLayer, this.getWidth(), this.basicColorFactory_UnitLayer.GREEN);
        int sensorRange = this.weaponRange_UnitLayer * UnitLayer::SENSOR_RANGE_MULTIPLIER;
        @this.initSensorRangeAnimation = AdjustedCircleAnimation::createW(sensorRange, sensorRange, this.getWidth(), this.basicColorFactory_UnitLayer.RED);
        this.getUnitWaypointBehavior().initRange(this.weaponRange_UnitLayer);
        this.fireTimeHelper.delay = (int(weaponProperties.getReloadTime()));
    }
    

    void processBuiltTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
        if (!this.getHealthInterface().isAlive()) {
            if (this.isReadyForExplosion()) {
                int currentFrame = this.destroyAnimationInterface.getFrame();
                int size = this.destroyAnimationInterface.getSize() - 1;
                if (currentFrame == size) {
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
                this.setReadyForExplosion(true);
            }
        } else {
            AdvancedRTSGameLayer::processBuiltTick(allBinaryLayerManager);
        }
        this.captionAnimationHelper_UnitLayer.tick();
        this.getUnitWaypointBehavior().processTick(allBinaryLayerManager);
    }
    

    void teleportTo(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        GPoint@ point = geographicMapCellPosition.getMidPoint();
        this.setPosition(point.getX() - this.getHalfWidth(), point.getY() - this.getHalfHeight(), this.z);
    }
    

    GeographicMapCellPosition@ getCurrentGeographicMapCellPosition()
    {
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.allBinaryGameLayerManagerP);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        GeographicMapCellPosition@ geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(this.x + this.getHalfWidth(), this.y + this.getHalfHeight());
        RaceTrackGeographicMap@ raceTrackGeographicMap = cast<RaceTrackGeographicMap>(geographicMapInterface);
        if (!raceTrackGeographicMap.isValid(geographicMapCellPosition)) {
            jthrow(Exception().jinit_Exception("Position is not really on the map: " + jstr(geographicMapCellPosition)));
        }
        return geographicMapCellPosition;
    }
    

    void fire(AllBinaryLayerManager@ layerManager, GameKeyEvent@ gameKeyEvent)
    {
        if (this.fireTimeHelper.isTimeTNT()) {
            this.fireAll(layerManager);
        } else {
            this.reload();
        }
    }
    

    void left()
    {
        this.initResourceAnimation_UnitLayer.previousRotation();
        this.decalAnimation_UnitLayer.previousRotation();
        this.rotationAnimationInterfaceP.previousRotation();
    }
    

    void right()
    {
        this.initResourceAnimation_UnitLayer.nextRotation();
        this.decalAnimation_UnitLayer.nextRotation();
        this.rotationAnimationInterfaceP.nextRotation();
    }
    

    void down()
    {
        VelocityProperties@ velocityProperties = this.getVehicleProperties().getVelocityProperties();
        if (!velocityProperties.isOverXYMaxForwardVelocity()) {
            this.accelerate(this.decelerationBasicDecimal);
        }
    }
    

    void up()
    {
        VelocityProperties@ velocityProperties = this.getVehicleProperties().getVelocityProperties();
        if (!velocityProperties.isOverXYMaxForwardVelocity()) {
            this.accelerate(this.accelerationBasicDecimal);
        }
    }
    

    void initInputProcessors()
    {
        @this.inputProcessorArray[Canvas::RIGHT] = SpecialRightGameInputProcessor().jinit_SpecialRightGameInputProcessor(this);
        @this.inputProcessorArray[Canvas::LEFT] = SpecialLeftGameInputProcessor().jinit_SpecialLeftGameInputProcessor(this);
        @this.inputProcessorArray[Canvas::KEY_NUM0] = SpecialFireGameInputProcessor().jinit_SpecialFireGameInputProcessor(this);
        @this.inputProcessorArray[Canvas::KEY_POUND] = this.inputProcessorArray[Canvas::KEY_NUM0];
        @this.inputProcessorArray[Canvas::DOWN] = SpecialDownGameInputProcessor().jinit_SpecialDownGameInputProcessor(this);
        @this.inputProcessorArray[Canvas::UP] = SpecialUpGameInputProcessor().jinit_SpecialUpGameInputProcessor(this);
        AdvancedRTSGameLayer::initInputProcessors();
    }
    

    void processInput(AllBinaryLayerManager@ layerManager)
    {
        BasicArrayList@ list = this.getGameKeyEventList();
        int size = list.size();
        for (int index = 0; index < size; index++) {
            JObject@ anyType = list.get(index);
            int key = GameKeyEventUtil::getKey(anyType);
            this.inputProcessorArray[key].processEvent(layerManager, GameKeyEvent::NONE);
        }
        list.clear();
        this.groundFriction();
        this.move();
    }
    

    void accelerate(BasicDecimal@ accelerate)
    {
        this.getVehicleProperties().getVelocityProperties().addVelocityi(accelerate.getUnscaled(), int(this.rotationAnimationInterfaceP.getAngleInfoP().getAngle()), 90);
    }
    

    void fireAll(AllBinaryLayerManager@ layerManager)
    {
        AngleInfo@ angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP();
        int angle = int((angleInfo.getAngle() + this.slightAngle));
        this.hashtable.put(SmallIntegerSingletonFactory::getInstance().getAt(1), SmallIntegerSingletonFactory::getInstance().getAt(int(AngleFactory::getInstance().getAt(angle).getValue())));
        SalvoInterface@ salvoInterface = cast<SalvoInterface>(this.getPartInterfaceArray()[0]);
        salvoInterface.process(layerManager, int16(angle), int16(90));
    }
    

    void downgrade()
    {
        if (this.getLevel() > 1) {
            AdvancedRTSGameLayer::downgrade();
        }
    }
    

    void upgrade()
    {
        AdvancedRTSGameLayer::upgrade();
        this.initRangeHack();
    }
    

    void groundFriction()
    {
        VehicleFrictionProperties@ vehicleFrictionProperties = this.getVehicleProperties().getVehicleFrictionProperties();
        this.getVehicleProperties().getVehicleFrictionProperties().friction(this.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getTireFrictionNominator());
    }
    

    void trackTo(string reason)
    {
        WaypointBehaviorBase@ waypointBehaviorBase = cast<WaypointBehaviorBase>(this.waypointBehaviorBase);
        GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        GPoint@ point = nextUnvisitedPathGeographicMapCellPosition.getMidPoint();
        int dx = (this.getXP() + this.getHalfWidth()) - point.getX();
        int dy = (this.getYP() + this.getHalfHeight()) - point.getY();
        this.rtsLogHelper.trackTo(this, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason);
        this.trackToDXY(dx, dy);
    }
    

    void trackToDXY(int dx, int dy)
    {
        int angleOfTarget = 0;
        this.trackToDXYTargetAngle(dx, dy, angleOfTarget);
    }
    

    bool turnTo(int dx, int dy, int targetAngle)
    {
        WaypointBehaviorBase@ waypointBehaviorBase = cast<WaypointBehaviorBase>(this.waypointBehaviorBase);
        GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        bool evading = false;
        if (this.getUnitWaypointBehavior().getSensorAction() is SensorActionFactory::getInstance().EVADE) {
            this.rtsLogHelper.evade(this);
            evading = true;
            targetAngle += 180;
        }
        AngleInfo@ angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP();
        int angle = FrameUtil::getInstance().adjustAngleToFrameAngle(int(angleInfo.getAngle()) - 270);
        this.rtsLogHelper.turnTo(this, dx, dy, angleInfo, angle, this.movementAngle_UnitLayer, evading, targetAngle);
        GameKeyEventFactory@ gameKeyEventFactory = GameKeyEventFactory::getInstance();
        if (dx == 0 && dy == 0) {
            this.rtsLogHelper.doneMoving(this);
            return true;
        } else if ((int(this.movementAngle_UnitLayer.getValue())) == angle) {
            if (dx > 0 && this.movementAngle_UnitLayer is this.angleFactory_UnitLayer.LEFT) {
                this.rtsLogHelper.movingLeft(this);
                return false;
            }
            if (dx < 0 && this.movementAngle_UnitLayer is this.angleFactory_UnitLayer.RIGHT) {
                this.rtsLogHelper.movingRight(this);
                return false;
            }
            if (dy > 0 && this.movementAngle_UnitLayer is this.angleFactory_UnitLayer.UP) {
                this.rtsLogHelper.movingUp(this);
                return false;
            }
            if (dy < 0 && this.movementAngle_UnitLayer is this.angleFactory_UnitLayer.DOWN) {
                this.rtsLogHelper.movingDown(this);
                return false;
            }
            this.rtsLogHelper.currentMoveEnded(this);
            if (this.movementAngle_UnitLayer is this.angleFactory_UnitLayer.LEFT || this.movementAngle_UnitLayer is this.angleFactory_UnitLayer.RIGHT) {
                this.handleDeltalY(dx, dy);
            } else if (this.movementAngle_UnitLayer is this.angleFactory_UnitLayer.UP || this.movementAngle_UnitLayer is this.angleFactory_UnitLayer.DOWN) {
                this.handleDeltalX(dx, dy);
            }
            return true;
        } else {
            if (nextUnvisitedPathGeographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
                if (this.steeringInsideGeographicMapCellPosition_UnitLayer !is nextUnvisitedPathGeographicMapCellPosition) {
                    if (Math::abs(dx) > Math::abs(dy) && dy != 0) {
                        this.handleDeltalY(dx, dy);
                    } else if (dx != 0) {
                        this.handleDeltalX(dx, dy);
                    } else {
                        this.handleDeltalY(dx, dy);
                    }
                }
                int deltaAngle2 = this.movementAngle_UnitLayer.getValue() - angle;
                if (deltaAngle2 > 0) {
                    this.rtsLogHelper.rotateRight(this);
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas::RIGHT));
                } else {
                    this.rtsLogHelper.rotateLeft(this);
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas::LEFT));
                }
                return true;
            } else {
                this.rtsLogHelper.noRotation(this);
            }
            return false;
        }
        return false;
    }
    

    void handleDeltalX(int dx, int dy)
    {
        WaypointBehaviorBase@ waypointBehaviorBase = cast<WaypointBehaviorBase>(this.waypointBehaviorBase);
        GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        if (dx > 0) {
            @this.movementAngle_UnitLayer = this.angleFactory_UnitLayer.LEFT;
            @this.steeringInsideGeographicMapCellPosition_UnitLayer = nextUnvisitedPathGeographicMapCellPosition;
        } else {
            @this.movementAngle_UnitLayer = this.angleFactory_UnitLayer.RIGHT;
            @this.steeringInsideGeographicMapCellPosition_UnitLayer = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle(this, this.movementAngle_UnitLayer);
    }
    

    void handleDeltalY(int dx, int dy)
    {
        WaypointBehaviorBase@ waypointBehaviorBase = cast<WaypointBehaviorBase>(this.waypointBehaviorBase);
        GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        if (dy > 0) {
            @this.movementAngle_UnitLayer = this.angleFactory_UnitLayer.UP;
            @this.steeringInsideGeographicMapCellPosition_UnitLayer = nextUnvisitedPathGeographicMapCellPosition;
        } else {
            @this.movementAngle_UnitLayer = this.angleFactory_UnitLayer.DOWN;
            @this.steeringInsideGeographicMapCellPosition_UnitLayer = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle(this, this.movementAngle_UnitLayer);
    }
    

    void trackToDXYTargetAngle(int dx, int dy, int targetAngle)
    {
        BasicArrayList@ list = this.getUnitWaypointBehavior().getSteeringVisitorList();
        if (list.size() > 0) {
            for (int index = list.size() - 1; index >= 0; index--) {
                SteeringVisitor@ steeringVisitor = cast<SteeringVisitor>(list.get(index));
                JObject@ anyType = steeringVisitor.visit(this);
                if (anyType is null) {
                    list.removeAt(index);
                }
            }
            this.fireOrMove();
        } else if (!this.turnTo(dx, dy, targetAngle)) {
            this.fireOrMove();
        }
    }
    

    void fireOrMove()
    {
        GameKeyEventFactory@ gameKeyEventFactory = GameKeyEventFactory::getInstance();
        if (this.getUnitWaypointBehavior().needToMove()) {
            this.rtsLayer2LogHelper.steeringUp(this);
            if (this.showMoreCaptionStates && !this.captionAnimationHelper_UnitLayer.isShowing()) {
                this.captionAnimationHelper_UnitLayer.update(UnitLayer::MOVE, this.basicColorFactory_UnitLayer.GREEN);
            }
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas::UP));
        } else {
            this.captionAnimationHelper_UnitLayer.update(CommonPhoneStrings::getInstance().FIRE, this.basicColorFactory_UnitLayer.RED);
            this.rtsLayer2LogHelper.steeringFireOrStop(this);
            this.allStop();
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas::KEY_NUM0));
            TrackingEventHandler::getInstance().fireEvent(this.getTrackingEvent());
        }
    }
    

    void move()
    {
        try {
            VelocityProperties@ velocityProperties = this.getVehicleProperties().getVelocityProperties();
            int64 velocityXScaled = int64(velocityProperties.getVelocityXBasicDecimalP().getScaled());
            int64 velocityYScaled = int64(velocityProperties.getVelocityYBasicDecimalP().getScaled());
            this.getUnitWaypointBehavior().move();
            if (velocityXScaled != int64(0) || velocityYScaled != int64(0)) {
                this.getUnitWaypointBehavior().setMoving(true);
                GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.allBinaryGameLayerManagerP);
                BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                this.layerPartialCellPositionsUtil_UnitLayer.getAllDXY(geographicMapInterface, this, int(velocityXScaled), int(velocityYScaled), UnitLayer::getPartialpositionlist());
                GeographicMapCellPosition@ cellPosition = cast<GeographicMapCellPosition>(DropCellPositionHistory::getInstance().getCellPositionWithDrop(UnitLayer::getPartialpositionlist()));
                if (cellPosition is this.cellPositionFactory_UnitLayer.NONE) {
                    AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                    TiledLayerUtil@ tiledLayerUtil = TiledLayerUtil::getInstance();
                    int x = this.x + int(velocityXScaled);
                    int y = this.y + int(velocityYScaled);
                    x = tiledLayerUtil.keepOnMapX(tiledLayer, x, this.getWidth());
                    y = tiledLayerUtil.keepOnMapY(tiledLayer, y, this.getHeight());
                    this.setPosition(x, y, this.z);
                } else {
                    AllBinaryLayer@ allbinaryLayer = DropCellPositionHistory::getInstance().getLayerInterface(cellPosition);
                    this.getUnitWaypointBehavior().setMovingFromStopped(false);
                    this.getUnitWaypointBehavior().addBuildingChase(allbinaryLayer, cellPosition);
                }
            }
            if (this.getUnitWaypointBehavior().isMoving()) {
                TrackingEventHandler::getInstance().fireEvent(this.getTrackingEvent());
            } else {
                this.getUnitWaypointBehavior().setMovingFromStopped(false);
            }
            if (this.getUnitWaypointBehavior().isMovingFromStopped() && this.isVisible()) {
                SecondaryPlayerQueueFactory::getInstance().add(this.moveSoundInterface_UnitLayer);
            }
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<Exception>(jex1) !is null) {
                Exception@ e = cast<Exception>(jex1);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "move", e);
            }
            else { jthrow(jex1); }
        }
    }
    

    void allStop()
    {
        VelocityProperties@ velocityProperties = this.getVehicleProperties().getVelocityProperties();
        velocityProperties.getVelocityXBasicDecimalP().setint(0);
        velocityProperties.getVelocityYBasicDecimalP().setint(0);
    }
    

    void paint(Graphics@ graphics)
    {
        if (this.isVisible()) {
            AdvancedRTSGameLayer::paint(graphics);
            ViewPositionBase@ viewPosition = this.getViewPosition();
            int viewX = viewPosition.getX();
            int viewY = viewPosition.getY();
            this.decalAnimation_UnitLayer.paintXY(graphics, viewX, viewY);
            this.rangeAnimation.paintXY(graphics, viewX, viewY);
            this.sensorRangeAnimation.paintXY(graphics, viewX, viewY);
            this.damageFloatersPaintableInterface_UnitLayer.paint(graphics);
            this.healthBar_UnitLayer.paint(graphics);
            this.captionAnimationHelper_UnitLayer.paintXY(graphics, viewX, viewY);
            this.pathAnimation_UnitLayer.paintXY(graphics, viewX, viewY);
            this.resourceAnimation_UnitLayer.paintXY(graphics, viewX, viewY);
        }
    }
    

    void onBuildingEvent(RTSLayerEvent@ event)
    {
        BuildingLayer@ buildingLayer = cast<BuildingLayer>(event.getRtsLayer());
        this.getUnitWaypointBehavior().moveAwayFromBuilding(buildingLayer);
    }
    

    VehicleProperties@ getVehicleProperties()
    {
        return this.vehicleProperties_UnitLayer;
    }
    

    void damage(int damage, int damageType)
    {
        AdvancedRTSGameLayer::damage(damage, damageType);
        this.damageFloaters_UnitLayer.add(damage);
        if (damage > 0) {
            this.getHealthInterface().damage(damage);
        }
    }
    

    int getDamage(int damageType)
    {
        return 0;
    }
    

    void setDestroyed(bool destroyed)
    {
        this.logUtil.putF(this.commonStrings.START, this, "setDestroyed");
        AdvancedRTSGameLayer::setDestroyed(destroyed);
        if (this.isDestroyed()) {
            WaypointEventHandlerFactory::getInstance(this.getGroupInterface()[0]).removeListener(this.getUnitWaypointBehavior());
            TrackingEventHandler::getInstance().removeListener(this);
            BuildingEventHandler::getInstance().removeListener(this);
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
    

    int getLoad()
    {
        return this.resourceLoad_UnitLayer;
    }
    

    void clearResourceAnimation()
    {
        @this.resourceAnimation_UnitLayer = cast<IndexedAnimation>(NullIndexedAnimationFactory::getFactoryInstance().getInstance(0));
    }
    

    void setLoad(int resource)
    {
        if (resource > 0) {
            @this.resourceAnimation_UnitLayer = this.initResourceAnimation_UnitLayer;
        } else {
            this.clearResourceAnimation();
        }
        this.resourceLoad_UnitLayer = resource;
    }
    

    void addLoad(int resource)
    {
        this.resourceLoad_UnitLayer += resource;
    }
    

    void handleCost(PathFindingLayerInterface@ ownerLayer)
    {
        if (this.getLoad() > 0) {
            this.CAPITAL_EVENT_UnitLayer.setValue(this.getLoad());
            CapitalEventHandlerFactory::getInstance(ownerLayer.getGroupInterface()[0]).fireEvent(this.CAPITAL_EVENT_UnitLayer);
            this.setLoad(0);
        }
    }
    

    SelectionHudPaintable@ createHudPaintable()
    {
        RTSLayerHudPaintable@ rtsLayerHudPaintable = RTSLayerHudPaintable::getInstance();
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        rtsLayerHudPaintable.setRtsLayer(this);
        return rtsLayerHudPaintable;
    }
    

    SelectionHudPaintable@ getHudPaintable()
    {
        RTSLayerHudPaintable@ rtsLayerHudPaintable = RTSLayerHudPaintable::getInstance();
        return rtsLayerHudPaintable;
    }
    

    int getType()
    {
        return 1;
    }
    

    UnitWaypointBehavior@ getUnitWaypointBehavior()
    {
        return cast<UnitWaypointBehavior>(this.getWaypointBehavior());
    }
    

    TrackingEvent@ getTrackingEvent()
    {
        return this.trackingEvent_UnitLayer;
    }
    

    CaptionAnimationHelperBase@ getCaptionAnimationHelper()
    {
        return this.captionAnimationHelper_UnitLayer;
    }
    

    bool isSelfUpgradeable()
    {
        return false;
    }
    

    int16 getMaxResourceLoad()
    {
        return this.maxResourceLoad_UnitLayer;
    }
}

namespace UnitLayer
{
    const int SENSOR_RANGE_MULTIPLIER = 6;
    const string MOVE = "Moving";

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_partialPositionList = BasicArrayListS().jinit_BasicArrayListS(4);
        
        
    }

    BasicArrayList@ jcell_partialPositionList;
    BasicArrayList@ get_partialPositionList() property { jclinit(); return jcell_partialPositionList; }
    void set_partialPositionList(BasicArrayList@ value) property { jclinit(); @jcell_partialPositionList = value; }
    

    int getStaticType()
    {
        return 1;
    }
    

    BasicArrayList@ getPartialpositionlist()
    {
        return UnitLayer::partialPositionList;
    }
}

