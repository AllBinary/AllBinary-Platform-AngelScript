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
// package org.allbinary.game.input.form

class BuildingRTSFormInput : RTSFormInput
{
    bool isUnitProducer_BuildingRTSFormInput;
    GameNotificationEvent@ buildOnPathGameNotificationEvent_BuildingRTSFormInput;
    GameNotificationEvent@ spotTakenGameNotificationEvent_BuildingRTSFormInput;
    GameNotificationEvent@ selectBuildSpotGameNotificationEvent_BuildingRTSFormInput;
    GameNotificationEvent@ roadCollisionGameNotificationEvent_BuildingRTSFormInput;
    GameNotificationEvent@ noMoneyGameNotificationEvent_BuildingRTSFormInput;
    GameNotificationEvent@ buildingCollisionGameNotificationEvent_BuildingRTSFormInput;
    GameNotificationEvent@ structureToCloseCollisionGameNotificationEvent_BuildingRTSFormInput;
    GameNotificationEvent@ buildingGameNotificationEvent_BuildingRTSFormInput;
    GameNotificationEvent@ mapEdgeGameNotificationEvent_BuildingRTSFormInput;
    DropCellPositionHistory@ dropCellPositionHistory_BuildingRTSFormInput;

    // Java field initializers run after the super constructor
    void jfields_BuildingRTSFormInput()
    {
    
    
    
    
    
    
    
    
    
    
    @this.dropCellPositionHistory_BuildingRTSFormInput = DropCellPositionHistory::getInstance();
    }
    

    BuildingRTSFormInput@ jinit_BuildingRTSFormInput(Group@[]@ groupInterface, bool isUnitProducer)
    {
        this.jinit_RTSFormInput(groupInterface);
        this.jfields_BuildingRTSFormInput();
        this.isUnitProducer_BuildingRTSFormInput = isUnitProducer;
        SmallIntegerSingletonFactory@ smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        BasicColorFactory@ basicColorFactory = BasicColorFactory::getInstance();
        @this.buildOnPathGameNotificationEvent_BuildingRTSFormInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().BUILD_ON_PATH, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        @this.spotTakenGameNotificationEvent_BuildingRTSFormInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        @this.selectBuildSpotGameNotificationEvent_BuildingRTSFormInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().SELECT_BUILD_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        @this.roadCollisionGameNotificationEvent_BuildingRTSFormInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        @this.noMoneyGameNotificationEvent_BuildingRTSFormInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        @this.buildingCollisionGameNotificationEvent_BuildingRTSFormInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        @this.structureToCloseCollisionGameNotificationEvent_BuildingRTSFormInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().STRUCTURE_TO_CLOSE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        @this.buildingGameNotificationEvent_BuildingRTSFormInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().BUILDING, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        @this.mapEdgeGameNotificationEvent_BuildingRTSFormInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().MAP_EDGE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        RTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(allBinaryGameLayerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.buildOnPathGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.spotTakenGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.selectBuildSpotGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.roadCollisionGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingCollisionGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.structureToCloseCollisionGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.mapEdgeGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    void processGameSpecific(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, ABCustomItem@ item, int itemIndex)
    {
        RTSFormInput::process(layerManager);
        this.buildFromMotionInput(rtsPlayerLayerInterface, layerManager, item, itemIndex);
    }
    

    bool isPositionBlocked()
    {
        return this.dropCellPositionHistory_BuildingRTSFormInput.isCellPositionWithDrop(this.getSelectedGeographicCellPosition());
    }
    

    bool isDemoLocked(ABCustomItem@ item)
    {
        LayerInterfaceFactoryImageItem@ factoryItem = cast<LayerInterfaceFactoryImageItem>(item);
        DemoLockedWithCostLayerInterfaceFactoryInterface@ layerInterfaceFactoryInterface = cast<DemoLockedWithCostLayerInterfaceFactoryInterface>(factoryItem.getLayerInterfaceFactoryInterface());
        if (LockedUtil::getInstance().isLocked() && layerInterfaceFactoryInterface.isDemoLocked()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void buildFromMotionInput(RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, ABCustomItem@ item, int itemIndex)
    {
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        this.logUtil.putF(commonStrings.START, this, "buildFromMotionInput");
        if (layerManager is null) {
            jthrow(RuntimeException().jinit_RuntimeException());
        }
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(layerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        if (this.isDemoLocked(item)) {
            rtsPlayerLayerInterface.add(ErrorSound::getInstance());
            LockedFeatureNotificationUtil::getInstance().fireWithColor(geographicMapInterface.getForegroundBasicColor());
            return;
        }
        GeographicMapCellPosition@ geographicMapCellPosition = this.getSelectedGeographicCellPosition();
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            if (!this.isPositionBlocked()) {
                GeographicMapCellType@ geographicMapCellType = geographicMapInterface.getCellTypeAt(geographicMapCellPosition);
                RaceTrackGeographicMapCellTypeFactory@ raceTrackGeographicMapCellTypeFactory = cast<RaceTrackGeographicMapCellTypeFactory>(geographicMapInterface.getGeographicMapCellTypeFactory());
                if (!raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                    if (this.newUnconstructedRTSLayerInterfaceArray[itemIndex] is CollidableDestroyableDamageableLayer::getNullInstance()) {
                        @this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, item, geographicMapCellPosition);
                    } else {
                        RTSLayer@ positionedLayer = cast<RTSLayer>(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]);
                        GPoint@ cellPoint = geographicMapCellPosition.getPoint();
                        positionedLayer.setPosition(cellPoint.getX(), cellPoint.getY(), cellPoint.getZ());
                        positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
                    }
                    RTSLayer@ rtsLayer = cast<RTSLayer>(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]);
                    this.attemptBuild(rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex);
                } else {
                    rtsPlayerLayerInterface.add(ErrorSound::getInstance());
                    if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler::getInstance().fireEvent(this.buildOnPathGameNotificationEvent_BuildingRTSFormInput);
                    }
                }
            } else {
                rtsPlayerLayerInterface.add(ErrorSound::getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler::getInstance().fireEvent(this.spotTakenGameNotificationEvent_BuildingRTSFormInput);
                }
            }
        } else {
            rtsPlayerLayerInterface.add(ErrorSound::getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.selectBuildSpotGameNotificationEvent_BuildingRTSFormInput);
            }
        }
    }
    

    bool attemptBuild(RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, RTSLayer@ layerInterface, int itemIndex)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append("Layer: ").append(StringUtil::getInstance().toString(layerInterface)).toString(), this, "attemptBuild");
        GeographicMapCellPositionAreaBase@ geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList@ occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (!this.isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface)) {
            return false;
        }
        GeographicMapCellType@ geographicMapCellType;
        for (int index = occupyList.size() - 1; index >= 0; index--) {
            GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(layerManager);
            BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            @geographicMapCellType = geographicMapInterface.getCellTypeAt(cast<GeographicMapCellPosition>(occupyList.get(index)));
            RaceTrackGeographicMapCellTypeFactory@ raceTrackGeographicMapCellTypeFactory = cast<RaceTrackGeographicMapCellTypeFactory>(geographicMapInterface.getGeographicMapCellTypeFactory());
            if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                rtsPlayerLayerInterface.add(ErrorSound::getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler::getInstance().fireEvent(this.roadCollisionGameNotificationEvent_BuildingRTSFormInput);
                }
                return false;
            }
        }
        int cost = layerInterface.getCost();
        Capital@ capital = rtsPlayerLayerInterface.getCapital();
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("Trying to Build: ");
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" for: $");
        stringBuffer.appendint(cost);
        stringBuffer.append(" with ");
        stringBuffer.appendint(capital.getTotalMoney());
        this.logUtil.putF(stringBuffer.toString(), this, "attemptBuild");
        if (cost <= capital.getTotalMoney()) {
            layerInterface.construct(rtsPlayerLayerInterface);
            @this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer::getNullInstance();
            capital.removeMoney(cost);
            this.add(rtsPlayerLayerInterface, layerManager, layerInterface);
            return true;
        } else {
            rtsPlayerLayerInterface.add(ErrorSound::getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.noMoneyGameNotificationEvent_BuildingRTSFormInput);
            }
            return false;
        }
        return false;
    }
    

    bool isBuildAttemptValid(RTSPlayerLayerInterface@ rtsPlayerLayerInterface, RTSLayer@ layerInterface)
    {
        GeographicMapCellPositionAreaBase@ geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList@ occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (this.dropCellPositionHistory_BuildingRTSFormInput.anyCellPositionWithDrop(occupyList)) {
            rtsPlayerLayerInterface.add(ErrorSound::getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.buildingCollisionGameNotificationEvent_BuildingRTSFormInput);
            }
            return false;
        }
        if (this.isUnitProducer_BuildingRTSFormInput && this.dropCellPositionHistory_BuildingRTSFormInput.anyCellPositionWithDrop(geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList())) {
            rtsPlayerLayerInterface.add(ErrorSound::getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.structureToCloseCollisionGameNotificationEvent_BuildingRTSFormInput);
            }
            return false;
        } else {
            if (this.isSurroundingCellsOffMap(layerInterface)) {
                rtsPlayerLayerInterface.add(ErrorSound::getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler::getInstance().fireEvent(this.mapEdgeGameNotificationEvent_BuildingRTSFormInput);
                }
                return false;
            }
        }
        return true;
    }
    

    void add(RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, RTSLayer@ layerInterface)
    {
        GeographicMapCellPositionAreaBase@ geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList@ occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        this.dropCellPositionHistory_BuildingRTSFormInput.addAll(occupyList, layerInterface);
        RTSPlayerGameInput@ rtsPlayerGameInput = cast<RTSPlayerGameInput>(rtsPlayerLayerInterface.getPlayerGameInput());
        rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, this.getSelectedGeographicCellPosition());
        layerManager.append(layerInterface);
        rtsPlayerLayerInterface.add(BuildingSound::getInstance());
        if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
            GameNotificationEventHandler::getInstance().fireEvent(this.buildingGameNotificationEvent_BuildingRTSFormInput);
        }
    }
    

    bool isSurroundingCellsOffMap(RTSLayer@ layerInterface)
    {
        GeographicMapCellPositionAreaBase@ geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList@ occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        BasicArrayList@ surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList();
        int occupySize = occupyList.size();
        int surroundSize = surroundList.size();
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("occupySize: ");
        stringBuffer.appendint(occupySize);
        stringBuffer.append(" surroundSize: ");
        stringBuffer.appendint(surroundSize);
        stringBuffer.append(" surroundList: ");
        stringBuffer.append(StringUtil::getInstance().toString(surroundList));
        this.logUtil.putF(stringBuffer.toString(), this, "isSurroundingCellsOffMap");
        bool isSurroundOffMap = false;
        if (occupySize == 1 && surroundSize != 8) {
            isSurroundOffMap = true;
        } else if (occupySize == 4 && surroundSize != 12) {
            isSurroundOffMap = true;
        }
        if (occupySize == 0 || isSurroundOffMap) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

