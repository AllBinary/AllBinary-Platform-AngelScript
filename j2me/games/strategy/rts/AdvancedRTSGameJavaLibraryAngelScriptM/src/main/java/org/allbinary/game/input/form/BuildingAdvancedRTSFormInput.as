/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input.form

class BuildingAdvancedRTSFormInput : BuildingRTSFormInput
{
    GameNotificationEvent@ atLeastOneHouseGameNotificationEvent;
    RTSLayerEvent@ BUILD_BUILDING_RTS_LAYER_EVENT_BuildingAdvancedRTSFormInput;

    // Java field initializers run after the super constructor
    void jfields_BuildingAdvancedRTSFormInput()
    {
    
    @this.BUILD_BUILDING_RTS_LAYER_EVENT_BuildingAdvancedRTSFormInput = RTSLayerEvent().jinit_RTSLayerEvent(NullPathFindingLayer::NULL_PATH_FINDING_LAYER);
    }
    

    BuildingAdvancedRTSFormInput@ jinit_BuildingAdvancedRTSFormInput(Group@[]@ groupInterface, bool isUnitProducer)
    {
        this.jinit_BuildingRTSFormInput(groupInterface, isUnitProducer);
        this.jfields_BuildingAdvancedRTSFormInput();
        BasicColorFactory@ basicColorFactory = BasicColorFactory::getInstance();
        @this.atLeastOneHouseGameNotificationEvent = GameNotificationEvent().jinit_GameNotificationEvent(this, "Build At Least One House First", SmallIntegerSingletonFactory::getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory::getInstance().FALSE);
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        BuildingRTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(allBinaryGameLayerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.atLeastOneHouseGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    bool isPositionBlocked()
    {
        if (DropCellPositionHistory::getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition()) || WaypointCellPositionHistory::getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition())) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isBuildAttemptValid(RTSPlayerLayerInterface@ rtsPlayerLayerInterface, RTSLayer@ layerInterface)
    {
        AdvancedRTSPlayerLayerInterface@ advancedRTSPlayerLayerInterface = cast<AdvancedRTSPlayerLayerInterface>(rtsPlayerLayerInterface);
        AdvancedPlayerOwnedRTSLayers@ advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers();
        int totalHouses = advancedPlayerOwnedRTSLayers.getHouseList().size();
        if (totalHouses < 1 && String::indexOf(layerInterface.getName(), " House") < 0) {
            rtsPlayerLayerInterface.add(ErrorSound::getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.atLeastOneHouseGameNotificationEvent);
            }
            return false;
        }
        return BuildingRTSFormInput::isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface);
    }
    

    void add(RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, RTSLayer@ layerInterface)
    {
        this.BUILD_BUILDING_RTS_LAYER_EVENT_BuildingAdvancedRTSFormInput.setRtsLayer(layerInterface);
        BuildingEventHandler::getInstance().fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT_BuildingAdvancedRTSFormInput);
        if ((cast<AdvancedRTSPlayerLayerInterface>(rtsPlayerLayerInterface)).isLocalPlayer()) {
            LocalPlayerBuildingEventHandler::getInstance().fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT_BuildingAdvancedRTSFormInput);
        }
        BuildingRTSFormInput::add(rtsPlayerLayerInterface, layerManager, layerInterface);
    }
}

