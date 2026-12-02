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

class RTSLayer : MultiPlayerGameLayer, TickableInterface, GameInputInterface, GameKeyEventSourceInterface, RTSInterface, PathFindingLayerInterface
{
    bool debug;
    bool showMoreCaptionStates;
    GameInputProcessor@[]@ inputProcessorArray;
    RTSLayer2LogHelper@ rtsLayer2LogHelper;
    WaypointLogHelper@ waypointLogHelperP;
    Waypoint2LogHelper@ waypoint2LogHelperP;
    WaypointRunnableLogHelper@ waypointRunnableLogHelperP;
    RTSFormInput@ rtsFormInput_RTSLayer;
    IndexedAnimation@ verticleBuildAnimationInterface_RTSLayer;
    Animation@ rangeAnimation;
    Animation@ initRangeAnimation;
    Animation@ sensorRangeAnimation;
    Animation@ initSensorRangeAnimation;
    Animation@ baseAnimationInterface;
    TimeDelayHelper@ buildFrameTimeHelper_RTSLayer;
    Animation@ buildAnimationInterface_RTSLayer;
    Animation@ animationInterface_RTSLayer;
    IndexedAnimation@ initAnimationInterface;
    IndexedAnimation@ indexedButShouldBeRotationAnimationInterface;
    IndexedAnimation@ emptyAnimationInterface;
    IndexedAnimation@ destroyAnimationInterface;
    TimeDelayHelper@ fireTimeHelper;
    string rootName_RTSLayer;
    ABHashtable@ hashtable;
    int BUILD_VALUE_RTSLayer;
    GeographicMapCellPositionAreaBase@ geographicMapCellPositionAreaBase;
    Health@ healthInterface_RTSLayer;
    int level_RTSLayer;
    int maxLevel_RTSLayer;
    int hackVerticleBuild_RTSLayer;
    int slightAngle;
    int percentCompleteP;
    bool destroyed_RTSLayer;
    bool selected_RTSLayer;
    RTSLayerUtil@ rtsLayerUtil_RTSLayer;
    LayerDistanceUtil@ layerDistanceUtil_RTSLayer;

    // Java field initializers run after the super constructor
    void jfields_RTSLayer()
    {
    this.debug = true;
    this.showMoreCaptionStates = this.debug;
    @this.inputProcessorArray = array<GameInputProcessor@>(InputFactory::getInstance().MAX);
    @this.rtsLayer2LogHelper = RTSLayer2LogHelper::getInstance();
    @this.waypointLogHelperP = WaypointLogHelper::getInstance();
    @this.waypoint2LogHelperP = Waypoint2LogHelper::getInstance();
    @this.waypointRunnableLogHelperP = WaypointRunnableLogHelper::getInstance();
    
    
    
    
    
    
    
    @this.buildFrameTimeHelper_RTSLayer = TimeDelayHelper().jinit_TimeDelayHelper(50);
    
    
    
    
    
    
    @this.fireTimeHelper = TimeDelayHelper().jinit_TimeDelayHelper(700);
    
    @this.hashtable = StdUtil::getInstance().createHashtable();
    this.BUILD_VALUE_RTSLayer = 63;
    
    @this.healthInterface_RTSLayer = Health::NULL_HEALTH;
    this.level_RTSLayer = 1;
    this.maxLevel_RTSLayer = 1;
    this.hackVerticleBuild_RTSLayer = this.BUILD_VALUE_RTSLayer;
    this.slightAngle = 0;
    
    this.destroyed_RTSLayer = false;
    this.selected_RTSLayer = false;
    @this.rtsLayerUtil_RTSLayer = RTSLayerUtil::getInstance();
    @this.layerDistanceUtil_RTSLayer = LayerDistanceUtil::getInstance();
    }
    

    RTSLayer@ jinit_RTSLayer(RemoteInfo@ remoteInfo, Group@[]@ groupInterface, string rootName, string name, Health@ healthInterface, RTSFormInput@ rtsFormInput, AnimationInterfaceFactoryInterface@ animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface@ verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface@ proceduralAnimationInterfaceFactoryInterface, Rectangle@ rectangle, int x, int y, ViewPositionBase@ viewPosition)
    {
        this.jinit_MultiPlayerGameLayer(remoteInfo, groupInterface, name, rectangle, viewPosition);
        this.jfields_RTSLayer();
        this.initInputProcessors();
        this.rootName_RTSLayer = rootName;
        @this.healthInterface_RTSLayer = healthInterface;
        @this.rtsFormInput_RTSLayer = rtsFormInput;
        this.setPosition(x, y, this.z);
        @this.verticleBuildAnimationInterface_RTSLayer = cast<IndexedAnimation>(verticleBuildAnimationInterfaceFactoryInterface.getInstance(0));
        @this.buildAnimationInterface_RTSLayer = buildAnimationInterfaceFactoryInterface.getInstance(0);
        @this.baseAnimationInterface = baseAnimationInterfaceFactoryInterface.getInstance(0);
        @this.emptyAnimationInterface = cast<IndexedAnimation>(emptyAnimationInterfaceFactoryInterface.getInstance(0));
        @this.indexedButShouldBeRotationAnimationInterface = cast<IndexedAnimation>(animationInterfaceFactoryInterface.getInstance(0));
        @this.initAnimationInterface = this.indexedButShouldBeRotationAnimationInterface;
        @this.destroyAnimationInterface = cast<IndexedAnimation>(proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation(this.indexedButShouldBeRotationAnimationInterface));
        Animation@ animation = NullAnimationFactory::getFactoryInstance().getInstance(0);
        @this.rangeAnimation = animation;
        @this.initRangeAnimation = animation;
        @this.sensorRangeAnimation = animation;
        @this.initSensorRangeAnimation = animation;
        @this.animationInterface_RTSLayer = this.initAnimationInterface;
        @this.geographicMapCellPositionAreaBase = GeographicMapCellPositionArea().jinit_GeographicMapCellPositionArea(this);
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        MultiPlayerGameLayer::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.allBinaryGameLayerManagerP);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        TileLayerPositionIntoViewPosition@ viewPosition2 = cast<TileLayerPositionIntoViewPosition>(this.getViewPosition());
        viewPosition2.setTiledLayer(tiledLayer);
        this.updateWaypointBehavior(geographicMapInterface);
    }
    

    void updateWaypointBehavior(BasicGeographicMap@ geographicMapInterface)
    {
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface);
    }
    

    void construct(RTSPlayerLayerInterface@ rtsPlayerLayerInterface)
    {
        ViewPositionEventHandler::getInstance().addListener(cast<AllBinaryLayer>(this));
        @this.animationInterface_RTSLayer = this.buildAnimationInterface_RTSLayer;
        this.hackVerticleBuild_RTSLayer = 0;
    }
    

    void select()
    {
        @this.rangeAnimation = this.initRangeAnimation;
        @this.sensorRangeAnimation = this.initSensorRangeAnimation;
        this.setSelected(true);
    }
    

    void deselect()
    {
        Animation@ animation = NullAnimationFactory::getFactoryInstance().getInstance(0);
        @this.rangeAnimation = animation;
        @this.sensorRangeAnimation = animation;
        this.setSelected(false);
    }
    

    void setSelected(bool selected)
    {
        this.selected_RTSLayer = selected;
    }
    

    bool isSelected()
    {
        return this.selected_RTSLayer;
    }
    

    int getPercentComplete()
    {
        return this.percentCompleteP;
    }
    

    ScrollSelectionForm@ getScrollSelectionForm()
    {
        return ScrollSelectionForm::getNullScrollSelectionForm();
    }
    

    void initInputProcessors()
    {
        GameInputProcessorUtil::init(this.inputProcessorArray);
    }
    

    void processBuiltTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
        @this.animationInterface_RTSLayer = this.indexedButShouldBeRotationAnimationInterface;
    }
    

    void processTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
        try {
            if (this.isCompleted()) {
                this.processBuiltTick(allBinaryLayerManager);
            } else {
                this.build();
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void processInput(AllBinaryLayerManager@ layerManager)
    {
    }
    

    void reload()
    {
    }
    

    void onMovement(TrackingEvent@ trackingEvent)
    {
    }
    

    void onMovementFound(TrackingEvent@ trackingEvent)
    {
    }
    

    void paint(Graphics@ graphics)
    {
        MultiPlayerGameLayer::paintFirst(graphics);
        ViewPositionBase@ viewPosition = this.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        this.getAnimationInterface().paintXY(graphics, viewX, viewY);
    }
    

    void damage(int damage, int damageType)
    {
    }
    

    int getSourceId()
    {
        return RTSLayer::id;
    }
    

    void downgrade()
    {
        this.rtsLayerUtil_RTSLayer.downgrade(this);
    }
    

    void upgrade()
    {
        this.rtsLayerUtil_RTSLayer.upgrade(this);
    }
    

    bool isCompleted()
    {
        if (this.hackVerticleBuild_RTSLayer < this.BUILD_VALUE_RTSLayer) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    void build()
    {
        if (this.buildFrameTimeHelper_RTSLayer.isTimeTNT()) {
            @this.animationInterface_RTSLayer = this.buildAnimationInterface_RTSLayer;
            this.verticleBuildAnimationInterface_RTSLayer.nextFrame();
            this.hackVerticleBuild_RTSLayer++;
        }
        this.percentCompleteP = 100 * this.hackVerticleBuild_RTSLayer / this.BUILD_VALUE_RTSLayer;
        this.getHudPaintable().updateInfo();
    }
    

    bool isSelfUpgradeable()
    {
        return true;
    }
    

    int getCost()
    {
        return this.rtsLayerUtil_RTSLayer.getCost(this);
    }
    

    int getDowngradeCost()
    {
        return this.rtsLayerUtil_RTSLayer.getDowngradeCost(this);
    }
    

    int getUpgradeCost()
    {
        return this.rtsLayerUtil_RTSLayer.getUpgradeCost(this);
    }
    

    bool isUpgradeable()
    {
        if (this.getLevel() < this.getMaxLevel()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isDowngradeable()
    {
        if (this.getLevel() > 1) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    int getLevel()
    {
        return this.level_RTSLayer;
    }
    

    void setLevel(int level)
    {
        this.level_RTSLayer = level;
    }
    

    Animation@ getVerticleBuildAnimationInterface()
    {
        return this.verticleBuildAnimationInterface_RTSLayer;
    }
    

    Animation@ getAnimationInterface()
    {
        return this.animationInterface_RTSLayer;
    }
    

    void setAnimationInterface(Animation@ animationInterface)
    {
        @this.animationInterface_RTSLayer = animationInterface;
    }
    

    void setTarget(PathFindingLayerInterface@ targetGameLayer)
    {
        int anotherTargetDistance = this.layerDistanceUtil_RTSLayer.getDistance(cast<AllBinaryLayer>(this), cast<AllBinaryLayer>(targetGameLayer));
        WaypointBehaviorBase@ waypointBehaviorBase = this.getWaypointBehavior();
        waypointBehaviorBase.setTargetWithDistance(cast<PathFindingLayerInterface>(targetGameLayer), anotherTargetDistance);
    }
    

    SelectionHudPaintable@ createHudPaintable()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    SelectionHudPaintable@ getHudPaintable()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    int getMaxLevel()
    {
        return this.maxLevel_RTSLayer;
    }
    

    void setMaxLevel(int maxLevel)
    {
        this.maxLevel_RTSLayer = maxLevel;
    }
    

    Health@ getHealthInterface()
    {
        return this.healthInterface_RTSLayer;
    }
    

    void setHealthInterface(Health@ healthInterface)
    {
        @this.healthInterface_RTSLayer = healthInterface;
    }
    

    RTSFormInput@ getRTSFormInput()
    {
        return this.rtsFormInput_RTSLayer;
    }
    

    bool isDestroyed()
    {
        return this.destroyed_RTSLayer;
    }
    

    void setDestroyed(bool destroyed)
    {
        this.destroyed_RTSLayer = destroyed;
        if (this.isDestroyed()) {
            DestroyedLayerProcessor::getInstance().add(this);
            ViewPositionEventHandler::getInstance().removeListener(this);
        }
    }
    

    BasicArrayList@ getEndGeographicMapCellPositionList()
    {
        return this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
    }
    

    GeographicMapCellPositionAreaBase@ getGeographicMapCellPositionArea()
    {
        return this.geographicMapCellPositionAreaBase;
    }
    

    bool shouldHandleStartSameAsEnd()
    {
        return true;
    }
    

    void handleCost(PathFindingLayerInterface@ ownerLayer)
    {
    }
    

    WaypointBehaviorBase@ getWaypointBehavior()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    PathFindingLayerInterface@ getParentLayer()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    RTSLayer2LogHelper@ getRTSLayer2LogHelper()
    {
        return this.rtsLayer2LogHelper;
    }
    

    WaypointLogHelper@ getWaypointLogHelper()
    {
        return this.waypointLogHelperP;
    }
    

    Waypoint2LogHelper@ getWaypoint2LogHelper()
    {
        return this.waypoint2LogHelperP;
    }
    

    WaypointRunnableLogHelper@ getWaypointRunnableLogHelper()
    {
        return this.waypointRunnableLogHelperP;
    }
    

    bool shouldAddWaypointFromBuilding()
    {
        return false;
    }
    

    CaptionAnimationHelperBase@ getCaptionAnimationHelper()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    bool isShowMoreCaptionStates()
    {
        return this.showMoreCaptionStates;
    }
    

    void init(GeographicMapCellHistory@ geographicMapCellHistory, BasicArrayList@ geographicMapCellPositionBasicArrayList)
    {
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
    

    BasicArrayList@ getMoveOutOfBuildAreaPath(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void setClosestGeographicMapCellHistory(BasicArrayList@ pathsList)
    {
    }
    

    void teleportTo(GeographicMapCellPosition@ geographicMapCellPosition)
    {
    }
    

    void setLoad(int resource)
    {
    }
    

    BasicArrayList@ getSurroundingGeographicMapCellPositionList()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void trackTo(string reason)
    {
    }
    

    void trackToDXY(int dx, int dy)
    {
    }
    

    bool isWaypointListEmptyOrOnlyTargets()
    {
        return false;
    }
    

    TrackingEvent@ getTrackingEvent()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    bool buildingChase(AllBinaryLayer@ allbinaryLayer, GeographicMapCellPosition@ cellPosition)
    {
        return false;
    }
    

    void allStop()
    {
    }
    

    bool implmentsTickableInterface()
    {
        return true;
    }
    

    bool implmentsGameInputInterface()
    {
        return true;
    }
    

    string getRootName()
    {
        return this.rootName_RTSLayer;
    }
    

    RotationAnimation@ getRotationAnimationInterface()
    {
        return cast<RotationAnimation>(this.indexedButShouldBeRotationAnimationInterface);
    }
    

    void setFrame(int index)
    {
        this.getRotationAnimationInterface().setFrame(index);
    }
    

    void setRotationAnimationInterface(RotationAnimation@ rotationAnimationInterface)
    {
        @this.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface;
    }
}

namespace RTSLayer
{
    const int id = 0;
    const int MAIN_INDEX = 0;
    const int SECONDARY_INDEX = 1;
    

    RTSLayer@ createSimulatedInstance(RemoteInfo@ remoteInfo)
    {
        AnimationInterfaceFactoryInterface@ nullAnimationInterfaceFactoryInterface = NullAnimationFactory::getFactoryInstance();
        AnimationInterfaceFactoryInterface@ nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory::getFactoryInstance();
        return RTSLayer().jinit_RTSLayer(RemoteInfo::REMOTE_INFO, GroupFactory::getInstance().NULL_GROUP_ARRAY, StringUtil::getInstance().EMPTY_STRING, StringUtil::getInstance().EMPTY_STRING, Health::NULL_HEALTH, NullRTSFormInputFactory::getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory::getFactoryInstance(), RectangleFactory::SINGLETON, 0, 0, TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition());
    }
    

    int getMinStaticType()
    {
        return 1;
    }
    

    int getMaxStaticType()
    {
        return 4;
    }
    

    bool isRTSLayer(AllBinaryLayer@ layerInterface)
    {
        if (layerInterface.getType() >= RTSLayer::getMinStaticType() && layerInterface.getType() <= RTSLayer::getMaxStaticType()) {
            return true;
        }
        return false;
    }
}

