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

class WaypointRTSFormInput : RTSFormInput
{
    RTSLayerEvent@ WAYPOINT_EVENT_WaypointRTSFormInput;
    GameNotificationEvent@ dragToSpotGameNotificationEvent;
    GameNotificationEvent@ spotTakenGameNotificationEvent;
    GameNotificationEvent@ buildingCollisionGameNotificationEvent;
    GameNotificationEvent@ roadCollisionGameNotificationEvent;
    GameNotificationEvent@ newWaypointGameNotificationEvent;
    GameNotificationEvent@ noMoneyGameNotificationEvent;
    bool isPrimaryWaypointCreator_WaypointRTSFormInput;
    PathFindingLayerInterface@ stickyAssociatedRtsLayer_WaypointRTSFormInput;

    // Java field initializers run after the super constructor
    void jfields_WaypointRTSFormInput()
    {
    @this.WAYPOINT_EVENT_WaypointRTSFormInput = RTSLayerEvent().jinit_RTSLayerEvent(NullRTSLayer::NULL_RTS_LAYER);
    
    
    
    
    
    
    
    @this.stickyAssociatedRtsLayer_WaypointRTSFormInput = NullPathFindingLayer::NULL_PATH_FINDING_LAYER;
    }
    

    WaypointRTSFormInput@ jinit_WaypointRTSFormInput(Group@[]@ groupInterface, bool isPrimaryWaypointCreator)
    {
        this.jinit_RTSFormInput(groupInterface);
        this.jfields_WaypointRTSFormInput();
        this.isPrimaryWaypointCreator_WaypointRTSFormInput = isPrimaryWaypointCreator;
        SmallIntegerSingletonFactory@ smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        BasicColorFactory@ basicColorFactory = BasicColorFactory::getInstance();
        @this.dragToSpotGameNotificationEvent = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().DRAG_TO_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory::getInstance().FALSE);
        @this.spotTakenGameNotificationEvent = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory::getInstance().FALSE);
        @this.buildingCollisionGameNotificationEvent = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory::getInstance().FALSE);
        @this.roadCollisionGameNotificationEvent = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory::getInstance().FALSE);
        @this.newWaypointGameNotificationEvent = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().NEW_WAYPOINT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory::getInstance().FALSE);
        @this.noMoneyGameNotificationEvent = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory::getInstance().FALSE);
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        RTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(allBinaryGameLayerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.dragToSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.newWaypointGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    void processAtPoint(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, GPoint@ point)
    {
        RTSFormInput::process(layerManager);
        if (this.isStickyItemSelected() || associatedRtsLayer is CollidableDestroyableDamageableLayer::getNullInstance()) {
            if (this.isStickyItemSelected() && associatedRtsLayer is CollidableDestroyableDamageableLayer::getNullInstance()) {
                GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(layerManager);
                BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                AllBinaryTiledLayer@ allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                int x = point.getX() + allBinaryTiledLayer.getXP();
                int y = point.getY() + allBinaryTiledLayer.getYP();
                GeographicMapCellPosition@ geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y);
                this.processCellPosition(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition);
            } else {
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler::getInstance().fireEvent(this.dragToSpotGameNotificationEvent);
                }
            }
        } else {
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.spotTakenGameNotificationEvent);
            }
        }
    }
    

    void processCellPosition(RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        int itemIndex = this.getSelectedStickyItemIndex();
        if (this.newUnconstructedRTSLayerInterfaceArray[itemIndex] is CollidableDestroyableDamageableLayer::getNullInstance()) {
            @this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, this.getSelectedStickyItem(), geographicMapCellPosition);
        } else {
            GPoint@ cellPoint = geographicMapCellPosition.getPoint();
            RTSLayer@ rtsLayer = cast<RTSLayer>(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]);
            rtsLayer.setPosition(cellPoint.getX(), cellPoint.getY(), rtsLayer.getZP());
            GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(rtsLayer.allBinaryGameLayerManagerP);
            BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            rtsLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        }
        this.attemptBuild(rtsPlayerLayerInterface, layerManager, cast<RTSLayer>(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]), itemIndex);
    }
    

    void processStickyGameSpecific(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, ABCustomItem@ item, int index)
    {
        this.logUtil.putF("Set Sticking Item: " + jstr(item), this, "processSticky");
        this.setSelectedStickyItem(item);
        this.setSelectedStickyItemIndex(index);
        this.setStickyItemSelected(true);
        @this.stickyAssociatedRtsLayer_WaypointRTSFormInput = cast<RTSLayer>(associatedRtsLayer);
        this.getHashtable().put(ABLayer::ID, associatedRtsLayer);
    }
    

    bool attemptBuild(RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, RTSLayer@ layerInterface, int itemIndex)
    {
        this.logUtil.putF("Layer: " + jstr(layerInterface), this, "attemptBuild");
        if (layerInterface is null) {
            this.logUtil.put("Layer was null", this, "attemptBuild", Exception().jinit_Exception());
            return false;
        }
        GeographicMapCellPositionAreaBase@ geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList@ list = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (DropCellPositionHistory::getInstance().anyCellPositionWithDrop(list) || WaypointCellPositionHistory::getInstance().anyCellPositionWithDrop(list)) {
            rtsPlayerLayerInterface.add(ErrorSound::getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.buildingCollisionGameNotificationEvent);
            }
            return false;
        }
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(layerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        RaceTrackGeographicMapCellTypeFactory@ raceTrackGeographicMapCellTypeFactory = cast<RaceTrackGeographicMapCellTypeFactory>(geographicMapInterface.getGeographicMapCellTypeFactory());
        GeographicMapCellType@ geographicMapCellType;
        for (int index = list.size(); --index >= 0; ) {
            @geographicMapCellType = geographicMapInterface.getCellTypeAt(cast<GeographicMapCellPosition>(list.get(index)));
            if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                rtsPlayerLayerInterface.add(ErrorSound::getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler::getInstance().fireEvent(this.roadCollisionGameNotificationEvent);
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
            WaypointCellPositionHistory::getInstance().addList(list, layerInterface);
            GeographicMapCellPosition@ geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layerInterface.getXP(), layerInterface.getYP());
            WaypointLayer@ waypointLayer = cast<WaypointLayer>(layerInterface);
            this.addWayPoint(waypointLayer);
            RTSPlayerGameInput@ rtsPlayerGameInput = cast<RTSPlayerGameInput>(rtsPlayerLayerInterface.getPlayerGameInput());
            rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, geographicMapCellPosition);
            AdvancedRTSPlayerLayerInterface@ advancedRTSPlayerLayerInterface = cast<AdvancedRTSPlayerLayerInterface>(rtsPlayerLayerInterface);
            advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers().addWaypoint(layerInterface);
            layerManager.append(layerInterface);
            AdvancedRTSGameLayer@ waypointAvancedRTSGameLayer = cast<AdvancedRTSGameLayer>(waypointLayer);
            rtsPlayerLayerInterface.add(waypointAvancedRTSGameLayer.getWaypointBehavior().getWaypoint().getSound());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.newWaypointGameNotificationEvent);
            }
            return true;
        } else {
            rtsPlayerLayerInterface.add(ErrorSound::getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.noMoneyGameNotificationEvent);
            }
            return false;
        }
        return false;
    }
    

    void addWayPoint(WaypointLayer@ layerInterface)
    {
        AdvancedRTSGameLayer@ stickyAssociatedAdvandedRtsLayer = cast<AdvancedRTSGameLayer>(this.stickyAssociatedRtsLayer_WaypointRTSFormInput);
        BasicArrayList@ list = stickyAssociatedAdvandedRtsLayer.getWaypointBehavior().getOwnedWaypointList();
        RTSLayerUtil::getInstance().destroyAndClear(list);
        list.add(layerInterface);
        if (this.isPrimaryWaypointCreator_WaypointRTSFormInput) {
            PrimaryWaypointHelper::getInstance().setWaypointLayer(layerInterface);
        }
        this.WAYPOINT_EVENT_WaypointRTSFormInput.setRtsLayer(layerInterface);
        WaypointEventHandlerFactory::getInstance(layerInterface.getGroupInterface()[0]).fireEvent(this.WAYPOINT_EVENT_WaypointRTSFormInput);
    }
}

