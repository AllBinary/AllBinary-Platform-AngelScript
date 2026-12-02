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
// package org.allbinary.game.input

class RTSPlayerGameInput : PlayerGameInput
{
    GameInputProcessor@[]@ inputProcessorArray;
    GameInputProcessor@[]@ removeInputProcessorArray;
    BasicArrayList@ inputList_RTSPlayerGameInput;
    bool isSingleKeyProcessing_RTSPlayerGameInput;
    AllBinaryGameCanvas@ gameCanvas_RTSPlayerGameInput;
    BasicArrayList@ motionGestureInputList_RTSPlayerGameInput;
    ScrollMapPlayerGameInput@ scrollPlayerGameInput_RTSPlayerGameInput;
    SelectedRTSLayersPlayerGameInput@ selectedRTSLayerPlayerGameInput_RTSPlayerGameInput;
    RTSLayerInfoPaintable@ towerInfoPaintable_RTSPlayerGameInput;
    RTSPlayerLayerInterface@ rtsPlayerLayerInterface_RTSPlayerGameInput;
    LayerPositionFinderInterface@ layerPositionFinderInterface_RTSPlayerGameInput;
    RTSFormInput@ selectedRtsFormInput_RTSPlayerGameInput;

    // Java field initializers run after the super constructor
    void jfields_RTSPlayerGameInput()
    {
    @this.inputProcessorArray = array<GameInputProcessor@>(InputFactory::getInstance().MAX);
    @this.removeInputProcessorArray = array<GameInputProcessor@>(InputFactory::getInstance().MAX);
    
    this.isSingleKeyProcessing_RTSPlayerGameInput = Features::getInstance().isFeature(InputFeatureFactory::getInstance().SINGLE_KEY_REPEAT_PRESS) || Features::getInstance().isFeature(InputFeatureFactory::getInstance().SINGLE_KEY_PRESS);
    
    @this.motionGestureInputList_RTSPlayerGameInput = BasicArrayListD().jinit_BasicArrayListD();
    
    
    
    
    
    @this.selectedRtsFormInput_RTSPlayerGameInput = NullRTSFormInputFactory::getInstance();
    }
    

    RTSPlayerGameInput@ jinit_RTSPlayerGameInput(AllBinaryGameCanvas@ gameCanvas, BasicArrayList@ inputList, int playerInputId, RTSLayerInfoPaintable@ towerInfoPaintable, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, LayerPositionFinderInterface@ layerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface@ selectRTSLayerVisitorFactoryInterface)
    {
        this.jinit_PlayerGameInput(inputList, BasicArrayListD().jinit_BasicArrayListD(), playerInputId);
        this.jfields_RTSPlayerGameInput();
        this.initInputProcessors();
        @this.gameCanvas_RTSPlayerGameInput = gameCanvas;
        @this.inputList_RTSPlayerGameInput = inputList;
        @this.towerInfoPaintable_RTSPlayerGameInput = towerInfoPaintable;
        @this.rtsPlayerLayerInterface_RTSPlayerGameInput = rtsPlayerLayerInterface;
        @this.selectedRTSLayerPlayerGameInput_RTSPlayerGameInput = SelectedRTSLayersPlayerGameInput().jinit_SelectedRTSLayersPlayerGameInput(this.getRTSLayerInfoPaintable(), this.getRtsPlayerLayerInterface(), this.inputList_RTSPlayerGameInput, playerInputId, selectRTSLayerVisitorFactoryInterface);
        if (this.rtsPlayerLayerInterface_RTSPlayerGameInput !is NullRTSLayer::NULL_RTS_LAYER) {
            this.setSelectedRtsFormInput(this.rtsPlayerLayerInterface_RTSPlayerGameInput.getRTSFormInput());
        }
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.gameCanvas_RTSPlayerGameInput.getLayerManager());
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        @this.scrollPlayerGameInput_RTSPlayerGameInput = ScrollMapPlayerGameInput().jinit_ScrollMapPlayerGameInput(geographicMapInterface, this.inputList_RTSPlayerGameInput, playerInputId);
        @this.layerPositionFinderInterface_RTSPlayerGameInput = layerPositionFinderInterface;
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        this.selectedRTSLayerPlayerGameInput_RTSPlayerGameInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        if (this.selectedRtsFormInput_RTSPlayerGameInput !is NullRTSFormInputFactory::getInstance()) {
            this.selectedRtsFormInput_RTSPlayerGameInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
    }
    

    void onDisplayChangeEvent(DisplayChangeEvent@ displayChangeEvent)
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, "onDisplayChangeEvent");
            this.getRTSLayerInfoPaintable().update();
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDisplayChangeEvent", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void left()
    {
        this.rtsPlayerLayerInterface_RTSPlayerGameInput.getCurrentScrollSelectionForm().processInputKey(Canvas::LEFT);
    }
    

    void right()
    {
        this.rtsPlayerLayerInterface_RTSPlayerGameInput.getCurrentScrollSelectionForm().processInputKey(Canvas::RIGHT);
    }
    

    void initInputProcessors()
    {
        @this.inputProcessorArray[Canvas::LEFT] = RTSPlayerLeftGameInputProcessor().jinit_RTSPlayerLeftGameInputProcessor(this);
        @this.inputProcessorArray[Canvas::KEY_NUM0] = this.inputProcessorArray[Canvas::LEFT];
        @this.inputProcessorArray[Canvas::RIGHT] = RTSPlayerRightGameInputProcessor().jinit_RTSPlayerRightGameInputProcessor(this);
        @this.inputProcessorArray[Canvas::KEY_POUND] = this.inputProcessorArray[Canvas::RIGHT];
        @this.removeInputProcessorArray[Canvas::KEY_NUM1] = RTSPlayerFireGameInputProcessor().jinit_RTSPlayerFireGameInputProcessor(this);
        @this.removeInputProcessorArray[Canvas::KEY_NUM3] = this.removeInputProcessorArray[Canvas::KEY_NUM1];
        @this.removeInputProcessorArray[Canvas::KEY_NUM3] = this.removeInputProcessorArray[Canvas::KEY_NUM1];
        @this.removeInputProcessorArray[Canvas::LEFT] = this.removeInputProcessorArray[Canvas::KEY_NUM1];
        @this.removeInputProcessorArray[Canvas::RIGHT] = this.removeInputProcessorArray[Canvas::KEY_NUM1];
        @this.removeInputProcessorArray[Canvas::KEY_NUM0] = this.removeInputProcessorArray[Canvas::KEY_NUM1];
        @this.removeInputProcessorArray[Canvas::KEY_POUND] = this.removeInputProcessorArray[Canvas::KEY_NUM1];
        GameInputProcessorUtil::init(this.inputProcessorArray);
        GameInputProcessorUtil::init(this.removeInputProcessorArray);
    }
    

    void processInput(AllBinaryLayerManager@ layerManager)
    {
        try {
            this.processMotionInput(layerManager);
            int size = this.inputList_RTSPlayerGameInput.size();
            int key = 0;
            for (int index = 0; index < size; index++) {
                GameKeyEvent@ gameKeyEvent = cast<GameKeyEvent>(this.inputList_RTSPlayerGameInput.get(index));
                key = gameKeyEvent.getKey();
                this.getScrollPlayerGameInput().processInputKey(key);
                this.getSelectedBuildingPlayerGameInput().processInputKey(key);
                this.inputProcessorArray[key].processEvent(layerManager, gameKeyEvent);
                this.removeInputProcessorArray[key].processEvent(layerManager, gameKeyEvent);
            }
            if (this.isIsSingleKeyProcessing()) {
                this.clear();
            } else {
                this.update();
            }
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<Exception>(jex1) !is null) {
                Exception@ e = cast<Exception>(jex1);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
            }
            else { jthrow(jex1); }
        }
    }
    

    void processMotionInput(AllBinaryLayerManager@ layerManager)
    {
    }
    

    void select(MotionGestureEvent@ motionGestureEvent)
    {
        GPoint@ point = motionGestureEvent.getCurrentPoint();
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.gameCanvas_RTSPlayerGameInput.getLayerManager());
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer@ allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int x = point.getX() + allBinaryTiledLayer.getXP();
        int y = point.getY() + allBinaryTiledLayer.getYP();
        GeographicMapCellPosition@ geographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(x, y);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            SecondaryPlayerQueueFactory::getInstance().add(SelectSound::getInstance());
            AllBinaryLayer@ layer = this.layerPositionFinderInterface_RTSPlayerGameInput.getLayerInterface(geographicMapCellPosition);
            if (layer is AllBinaryLayer::NULL_ALLBINARY_LAYER) {
                @layer = CollidableDestroyableDamageableLayer::getNullInstance();
            } else {
                @geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layer.getXP(), layer.getYP());
            }
            CollidableDestroyableDamageableLayer@ foundRTSLayer = cast<CollidableDestroyableDamageableLayer>(layer);
            this.setSelectedRTSLayer(foundRTSLayer, geographicMapCellPosition);
        } else {
            CommonLabels@ commonLabels = CommonLabels::getInstance();
            this.logUtil.putF(StringMaker().jinit_StringMaker().append("Off Of Map -").append(commonLabels.WIDTH_LABEL).appendint(allBinaryTiledLayer.getWidth()).append(commonLabels.HEIGHT_LABEL).appendint(allBinaryTiledLayer.getHeight()).toString(), this, "select");
        }
    }
    

    void setSelectedRTSLayer(CollidableDestroyableDamageableLayer@ rtsLayer, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtsLayer);
    }
    

    void paint(Graphics@ graphics)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.getSelectedRtsFormInput().getSelectedGeographicCellPosition();
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.gameCanvas_RTSPlayerGameInput.getLayerManager());
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer@ allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        graphics.setColor(BasicColorFactory::getInstance().GREEN.intValue());
        BasicArrayList@ list = this.getSelectedBuildingPlayerGameInput().getPaintSelectedRTSLayersList();
        int width = 0;
        int height = 0;
        if (list.size() > 0) {
            for (int index = list.size() - 1; index >= 0; index--) {
                RTSLayer@ rtsLayer = cast<RTSLayer>(list.get(index));
                width = rtsLayer.getWidth();
                height = rtsLayer.getHeight();
                graphics.drawRect(rtsLayer.getXP() - allBinaryTiledLayer.getXP(), rtsLayer.getYP() - allBinaryTiledLayer.getYP(), width, height);
            }
        } else if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GPoint@ point = geographicMapCellPosition.getPoint();
            width = allBinaryTiledLayer.getCellWidth();
            height = allBinaryTiledLayer.getCellHeight();
            graphics.drawRect(point.getX() - allBinaryTiledLayer.getXP(), point.getY() - allBinaryTiledLayer.getYP(), width, height);
        }
    }
    

    void updatePaintable()
    {
    }
    

    SelectedRTSLayersPlayerGameInput@ getSelectedBuildingPlayerGameInput()
    {
        return this.selectedRTSLayerPlayerGameInput_RTSPlayerGameInput;
    }
    

    RTSFormInput@ getSelectedRtsFormInput()
    {
        return this.selectedRtsFormInput_RTSPlayerGameInput;
    }
    

    void setSelectedRtsFormInput(RTSFormInput@ selectedRtsFormInput)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append("RTSFormInput: ").append(StringUtil::getInstance().toString(selectedRtsFormInput)).toString(), this, "setSelectedRtsFormInput");
        @this.selectedRtsFormInput_RTSPlayerGameInput = selectedRtsFormInput;
    }
    

    RTSPlayerLayerInterface@ getRtsPlayerLayerInterface()
    {
        return this.rtsPlayerLayerInterface_RTSPlayerGameInput;
    }
    

    RTSLayerInfoPaintable@ getRTSLayerInfoPaintable()
    {
        return this.towerInfoPaintable_RTSPlayerGameInput;
    }
    

    BasicArrayList@ getMotionGestureInputList()
    {
        return this.motionGestureInputList_RTSPlayerGameInput;
    }
    

    AllBinaryGameCanvas@ getGameCanvas()
    {
        return this.gameCanvas_RTSPlayerGameInput;
    }
    

    bool isIsSingleKeyProcessing()
    {
        return this.isSingleKeyProcessing_RTSPlayerGameInput;
    }
    

    ScrollMapPlayerGameInput@ getScrollPlayerGameInput()
    {
        return this.scrollPlayerGameInput_RTSPlayerGameInput;
    }
}

