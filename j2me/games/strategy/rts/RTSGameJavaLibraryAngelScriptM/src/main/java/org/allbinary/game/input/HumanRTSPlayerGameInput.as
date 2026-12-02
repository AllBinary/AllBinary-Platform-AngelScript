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

class HumanRTSPlayerGameInput : RTSPlayerGameInput, BaseMotionGestureEventListener
{
    bool isDragging_HumanRTSPlayerGameInput;
    GameStateFactory@ gameStateFactory;
    RectangleCollisionUtil@ rectangleCollisionUtil_HumanRTSPlayerGameInput;
    TouchMotionGestureFactory@ touchMotionGestureFactory_HumanRTSPlayerGameInput;
    MotionGestureInput@ PRESSED_HumanRTSPlayerGameInput;
    MotionGestureInput@ RELEASED_HumanRTSPlayerGameInput;
    TouchButtonsBuilderFactory@ touchButtonsBuilderFactory_HumanRTSPlayerGameInput;
    GameNotificationEvent@ notYoursGameNotificationEvent_HumanRTSPlayerGameInput;
    CollidableDestroyableDamageableLayer@ selectedRtsLayer_HumanRTSPlayerGameInput;
    GPoint@ startPoint_HumanRTSPlayerGameInput;
    GPoint@ endPoint_HumanRTSPlayerGameInput;
    string POSSIBLE;
    string AT;
    string METHOD;
    string ADDING;
    string SPACE;
    MultiSelectPaintable@ multiSelectPaintable_HumanRTSPlayerGameInput;

    // Java field initializers run after the super constructor
    void jfields_HumanRTSPlayerGameInput()
    {
    this.isDragging_HumanRTSPlayerGameInput = false;
    @this.gameStateFactory = GameStateFactory::getInstance();
    @this.rectangleCollisionUtil_HumanRTSPlayerGameInput = RectangleCollisionUtil::getInstance();
    @this.touchMotionGestureFactory_HumanRTSPlayerGameInput = TouchMotionGestureFactory::getInstance();
    @this.PRESSED_HumanRTSPlayerGameInput = this.touchMotionGestureFactory_HumanRTSPlayerGameInput.PRESSED;
    @this.RELEASED_HumanRTSPlayerGameInput = this.touchMotionGestureFactory_HumanRTSPlayerGameInput.RELEASED;
    
    
    @this.selectedRtsLayer_HumanRTSPlayerGameInput = CollidableDestroyableDamageableLayer::getNullInstance();
    @this.startPoint_HumanRTSPlayerGameInput = PointFactory::getInstance().ZERO_ZERO;
    @this.endPoint_HumanRTSPlayerGameInput = PointFactory::getInstance().ZERO_ZERO;
    this.POSSIBLE = "Possible: ";
    this.AT = "At: ";
    this.METHOD = "makeSelection";
    this.ADDING = "Adding: ";
    this.SPACE = CommonSeps::getInstance().SPACE;
    @this.multiSelectPaintable_HumanRTSPlayerGameInput = MultiSelectPaintable().jinit_MultiSelectPaintable();
    }
    

    HumanRTSPlayerGameInput@ jinit_HumanRTSPlayerGameInput(AllBinaryGameCanvas@ gameCanvas, BasicArrayList@ inputList, int playerInputId, RTSLayerInfoPaintable@ towerInfoPaintable, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, LayerPositionFinderInterface@ layerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface@ selectRTSLayerVisitorFactoryInterface, TouchButtonsBuilderFactory@ touchButtonsBuilderFactory)
    {
        this.jinit_RTSPlayerGameInput(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface);
        this.jfields_HumanRTSPlayerGameInput();
        @this.touchButtonsBuilderFactory_HumanRTSPlayerGameInput = touchButtonsBuilderFactory;
        BasicColorFactory@ basicColorFactory = BasicColorFactory::getInstance();
        @this.notYoursGameNotificationEvent_HumanRTSPlayerGameInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().NOT_YOURS, SmallIntegerSingletonFactory::getInstance().getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        BasicMotionGesturesHandler::getInstance().addListenerInterface(this);
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(allBinaryGameLayerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.notYoursGameNotificationEvent_HumanRTSPlayerGameInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    bool processDraggingMotionInput(AllBinaryLayerManager@ layerManager)
    {
        MotionGestureEvent@ motionGestureEvent = cast<MotionGestureEvent>(this.getMotionGestureInputList().get(this.getMotionGestureInputList().size() - 1));
        MotionGestureInput@ motionGestureInput = motionGestureEvent.getMotionGesture();
        RTSFormInput@ rtsFormInput = this.getSelectedRtsFormInput();
        if (motionGestureInput is this.PRESSED_HumanRTSPlayerGameInput) {
            GPoint@ point = motionGestureEvent.getCurrentPoint();
            if (this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point)) {
                this.isDragging_HumanRTSPlayerGameInput = rtsFormInput.processSticky(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
            }
        } else if (motionGestureInput is this.RELEASED_HumanRTSPlayerGameInput) {
            GPoint@ point = motionGestureEvent.getCurrentPoint();
            if (this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point)) {
                rtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
            } else if (rtsFormInput.isStickyItemSelected()) {
                RTSFormInput@ previousRtsFormInput = rtsFormInput;
                this.select(motionGestureEvent);
                this.getSelectedBuildingPlayerGameInput().selectAllPreselected();
                previousRtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
                this.getSelectedBuildingPlayerGameInput().deselectAllPreselected();
            } else {
                this.select(motionGestureEvent);
            }
            rtsFormInput.setStickyItemSelected(false);
            rtsFormInput.setSelectedStickyItem(ABCustomItem::getNullInstance());
            rtsFormInput.setSelectedStickyItemIndex(-1);
            return true;
        }
        return false;
    }
    

    void makeSelection()
    {
        BasicArrayList@ rtsLayerList = this.getRtsPlayerLayerInterface().getPlayerOwnedRTSLayers().rtsLayerList;
        int rectX1 = this.startPoint_HumanRTSPlayerGameInput.getX();
        int rectY1 = this.startPoint_HumanRTSPlayerGameInput.getY();
        int rectX2 = this.endPoint_HumanRTSPlayerGameInput.getX();
        int rectY2 = this.endPoint_HumanRTSPlayerGameInput.getY();
        if (rectX1 > rectX2) {
            rectX2 = rectX1;
            rectX1 = this.endPoint_HumanRTSPlayerGameInput.getX();
        }
        if (rectY1 > rectY2) {
            rectY2 = rectY1;
            rectY1 = this.endPoint_HumanRTSPlayerGameInput.getY();
        }
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(this.AT);
        stringBuffer.appendint(rectX1);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectY1);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectX2);
        stringBuffer.append(this.SPACE);
        stringBuffer.appendint(rectY2);
        this.logUtil.putF(stringBuffer.toString(), this, this.METHOD);
        RTSLayer@ rtsLayer;
        for (int index = rtsLayerList.size() - 1; index >= 0; index--) {
            @rtsLayer = cast<RTSLayer>(rtsLayerList.get(index));
            stringBuffer.delete(0, stringBuffer.length());
            ViewPositionBase@ viewPosition = rtsLayer.getViewPosition();
            stringBuffer.append(this.POSSIBLE);
            stringBuffer.append(rtsLayer.getName());
            stringBuffer.append(this.SPACE);
            stringBuffer.append(this.AT);
            stringBuffer.appendint((viewPosition.getX() + rtsLayer.getHalfWidth()));
            stringBuffer.append(this.SPACE);
            stringBuffer.appendint((viewPosition.getY() + rtsLayer.getHalfHeight()));
            this.logUtil.putF(stringBuffer.toString(), this, this.METHOD);
            if (this.rectangleCollisionUtil_HumanRTSPlayerGameInput.isInside(rectX1, rectY1, rectX2, rectY2, viewPosition.getX() + rtsLayer.getHalfWidth(), viewPosition.getY() + rtsLayer.getHalfHeight())) {
                this.logUtil.putF(StringMaker().jinit_StringMaker().append(this.ADDING).append(rtsLayer.getName()).toString(), this, this.METHOD);
                rtsLayer.select();
                this.getSelectedBuildingPlayerGameInput().addSelectedRTSLayer(rtsLayer);
            }
        }
        CollidableDestroyableDamageableLayer@ gameLayer = this.getSelectedBuildingPlayerGameInput().getLastSelectedRtsLayer();
        if (gameLayer !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            RTSLayer@ lastRTSLayer = cast<RTSLayer>(gameLayer);
            if (lastRTSLayer.getScrollSelectionForm() !is ScrollSelectionForm::getNullScrollSelectionForm()) {
                this.updateForm(lastRTSLayer.getScrollSelectionForm(), lastRTSLayer.getRTSFormInput());
                this.setSelectedRtsLayer(lastRTSLayer);
            }
        }
        this.updatePaintable();
    }
    

    void processSelectionBoxMotionInput(AllBinaryLayerManager@ layerManager)
    {
        for (int index = this.getMotionGestureInputList().size() - 1; index >= 0; index--) {
            MotionGestureEvent@ motionGestureEvent = cast<MotionGestureEvent>(this.getMotionGestureInputList().get(index));
            MotionGestureInput@ motionGestureInput = motionGestureEvent.getMotionGesture();
            GPoint@ point = motionGestureEvent.getCurrentPoint();
            if (motionGestureInput is this.touchMotionGestureFactory_HumanRTSPlayerGameInput.PRESSED) {
                @this.startPoint_HumanRTSPlayerGameInput = point;
                @this.endPoint_HumanRTSPlayerGameInput = point;
            } else if (motionGestureInput is this.touchMotionGestureFactory_HumanRTSPlayerGameInput.RELEASED) {
                @this.endPoint_HumanRTSPlayerGameInput = point;
                this.makeSelection();
                @this.startPoint_HumanRTSPlayerGameInput = PointFactory::getInstance().ZERO_ZERO;
                @this.endPoint_HumanRTSPlayerGameInput = PointFactory::getInstance().ZERO_ZERO;
            } else {
                @this.endPoint_HumanRTSPlayerGameInput = point;
            }
        }
    }
    

    void processMotionInput(AllBinaryLayerManager@ layerManager)
    {
        if (this.getMotionGestureInputList().size() > 0) {
            bool endDrag = this.processDraggingMotionInput(layerManager);
            if (!this.isDragging_HumanRTSPlayerGameInput) {
                this.processSelectionBoxMotionInput(layerManager);
            }
            if (endDrag) {
                this.isDragging_HumanRTSPlayerGameInput = false;
            }
        }
        this.getMotionGestureInputList().clear();
    }
    

    void setSelectedRtsFormInput(RTSFormInput@ selectedRtsFormInput)
    {
        LogUtil@ logUtil = LogUtil::getInstance();
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(CommonLabels::getInstance().START).append(StringUtil::getInstance().toString(selectedRtsFormInput)).toString(), this, "setSelectedRtsFormInput");
        RTSPlayerGameInput::setSelectedRtsFormInput(selectedRtsFormInput);
        this.setSelectedRtsLayer(CollidableDestroyableDamageableLayer::getNullInstance());
    }
    

    void updateFormForLayer(RTSLayer@ rtsLayer)
    {
        ScrollSelectionForm@ scrollSelectionForm = rtsLayer.getScrollSelectionForm();
        if (scrollSelectionForm !is ScrollSelectionForm::getNullScrollSelectionForm() && this.getRtsPlayerLayerInterface().getGroupInterface()[0] is rtsLayer.getGroupInterface()[0]) {
            this.updateForm(scrollSelectionForm, rtsLayer.getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer::getNullInstance());
            this.setSelectedRtsLayer(rtsLayer);
        } else {
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm());
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer::getNullInstance());
        }
    }
    

    void updateForm(ScrollSelectionForm@ scrollSelectionForm, RTSFormInput@ rtfFormInput)
    {
        this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(scrollSelectionForm);
        this.setSelectedRtsFormInput(rtfFormInput);
    }
    

    void setSelectedRTSLayer(CollidableDestroyableDamageableLayer@ rtSLayer, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        if (rtSLayer !is CollidableDestroyableDamageableLayer::getNullInstance() && this.getRtsPlayerLayerInterface().getGroupInterface()[0] !is rtSLayer.getGroupInterface()[0]) {
            this.getRtsPlayerLayerInterface().add(ErrorSound::getInstance());
            GameNotificationEventHandler::getInstance().fireEvent(this.notYoursGameNotificationEvent_HumanRTSPlayerGameInput);
            return;
        }
        AllBinaryGameCanvas@ gameCanvas = this.getGameCanvas();
        if (rtSLayer !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            this.getRtsPlayerLayerInterface().add(SelectBuildingSound::getInstance());
            RTSLayer@ rtsLayer = cast<RTSLayer>(rtSLayer);
            rtsLayer.select();
            this.updateFormForLayer(rtsLayer);
            if (gameCanvas.getGameState() is this.gameStateFactory.PLAYING_GAME_STATE) {
                if (rtsLayer.isSelfUpgradeable()) {
                    gameCanvas.updateCurrentTouchInputFactory(RTSTouchButtonsBuilder().jinit_RTSTouchButtonsBuilder());
                } else {
                    gameCanvas.updateCurrentTouchInputFactory(NoBuildingSelectedTouchButtonsBuilder().jinit_NoBuildingSelectedTouchButtonsBuilder());
                }
            } else {
                EndLevelTouchButtonsBuilder@ endLevelTouchButtonsBuilder = EndLevelTouchButtonsBuilder().jinit_EndLevelTouchButtonsBuilder();
                if (this.touchButtonsBuilderFactory_HumanRTSPlayerGameInput !is null) {
                    endLevelTouchButtonsBuilder.add(this.touchButtonsBuilderFactory_HumanRTSPlayerGameInput.getInstance());
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelTouchButtonsBuilder);
            }
        } else {
            this.logUtil.putF("Set Player Default Form", this, "setSelectedRTSLayer");
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm());
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer::getNullInstance());
            if (gameCanvas.getGameState() is this.gameStateFactory.PLAYING_GAME_STATE) {
                gameCanvas.updateCurrentTouchInputFactory(NoBuildingSelectedTouchButtonsBuilder().jinit_NoBuildingSelectedTouchButtonsBuilder());
            } else {
                EndLevelNoBuildingSelectedTouchButtonsBuilder@ endLevelNoBuildingSelectedTouchButtonsBuilder = EndLevelNoBuildingSelectedTouchButtonsBuilder().jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder();
                if (this.touchButtonsBuilderFactory_HumanRTSPlayerGameInput !is null) {
                    endLevelNoBuildingSelectedTouchButtonsBuilder.add(this.touchButtonsBuilderFactory_HumanRTSPlayerGameInput.getInstance());
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelNoBuildingSelectedTouchButtonsBuilder);
            }
        }
        this.getSelectedRtsFormInput().setSelectedGeographicCellPosition(geographicMapCellPosition);
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtSLayer);
        this.updatePaintable();
    }
    

    void updatePaintable()
    {
        BasicArrayList@ list = this.getSelectedBuildingPlayerGameInput().getSelectedBasicArrayList();
        if (list.size() > 1) {
            GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.getGameCanvas());
            BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            this.multiSelectPaintable_HumanRTSPlayerGameInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
            this.multiSelectPaintable_HumanRTSPlayerGameInput.update(list);
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(this.multiSelectPaintable_HumanRTSPlayerGameInput);
        } else if (list.size() == 1) {
            RTSLayer@ rtsLayer = cast<RTSLayer>(list.get(0));
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(rtsLayer.createHudPaintable());
        } else {
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoInit(NullInitUpdatePaintable::getInstance());
        }
    }
    

    void paint(Graphics@ graphics)
    {
        RTSPlayerGameInput::paint(graphics);
        if (this.startPoint_HumanRTSPlayerGameInput !is PointFactory::getInstance().ZERO_ZERO && this.endPoint_HumanRTSPlayerGameInput !is PointFactory::getInstance().ZERO_ZERO) {
            graphics.setColor(BasicColorFactory::getInstance().RED.intValue());
            int rectX1 = this.startPoint_HumanRTSPlayerGameInput.getX();
            int rectY1 = this.startPoint_HumanRTSPlayerGameInput.getY();
            int rectX2 = this.endPoint_HumanRTSPlayerGameInput.getX();
            int rectY2 = this.endPoint_HumanRTSPlayerGameInput.getY();
            if (rectX1 > rectX2) {
                rectX2 = rectX1;
                rectX1 = this.endPoint_HumanRTSPlayerGameInput.getX();
            }
            if (rectY1 > rectY2) {
                rectY2 = rectY1;
                rectY1 = this.endPoint_HumanRTSPlayerGameInput.getY();
            }
            graphics.drawRect(rectX1, rectY1, rectX2 - rectX1, rectY2 - rectY1);
        }
    }
    

    void onMotionGestureEvent(MotionGestureEvent@ motionGestureEvent)
    {
        this.getMotionGestureInputList().add(motionGestureEvent);
    }
    

    void onScrolledMotionGestureEvent(MotionGestureEvent@ motionGestureEvent)
    {
    }
    

    CollidableDestroyableDamageableLayer@ getSelectedRtsLayer()
    {
        return this.selectedRtsLayer_HumanRTSPlayerGameInput;
    }
    

    void setSelectedRtsLayer(CollidableDestroyableDamageableLayer@ selectedRtsLayer)
    {
        @this.selectedRtsLayer_HumanRTSPlayerGameInput = selectedRtsLayer;
    }
}

