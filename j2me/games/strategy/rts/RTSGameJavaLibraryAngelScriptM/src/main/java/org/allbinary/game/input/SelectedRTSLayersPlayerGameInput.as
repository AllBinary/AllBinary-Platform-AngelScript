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

class SelectedRTSLayersPlayerGameInput : PlayerGameInput
{
    GameInputProcessor@[]@ inputProcessorArray;
    BasicArrayList@ list_SelectedRTSLayersPlayerGameInput;
    bool isSingleKeyProcessing;
    BasicArrayList@ selectedRTSLayersList_SelectedRTSLayersPlayerGameInput;
    BasicArrayList@ preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput;
    BasicArrayList@ paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput;
    RTSPlayerLayerInterface@ rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput;
    Visitor@ selectRTSLayerVisitorInterface_SelectedRTSLayersPlayerGameInput;
    GameNotificationEvent@ upgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput;
    GameNotificationEvent@ noMoneyGameNotificationEvent_SelectedRTSLayersPlayerGameInput;
    GameNotificationEvent@ downgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput;

    // Java field initializers run after the super constructor
    void jfields_SelectedRTSLayersPlayerGameInput()
    {
    @this.inputProcessorArray = array<GameInputProcessor@>(InputFactory::getInstance().MAX);
    
    this.isSingleKeyProcessing = Features::getInstance().isFeature(InputFeatureFactory::getInstance().SINGLE_KEY_REPEAT_PRESS) || Features::getInstance().isFeature(InputFeatureFactory::getInstance().SINGLE_KEY_PRESS);
    @this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput = BasicArrayListD().jinit_BasicArrayListD();
    @this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = BasicArrayListD().jinit_BasicArrayListD();
    @this.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = BasicArrayListUtil::getInstance().getImmutableInstance();
    
    
    
    
    
    }
    

    SelectedRTSLayersPlayerGameInput@ jinit_SelectedRTSLayersPlayerGameInput(RTSLayerInfoPaintable@ towerInfoPaintable, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, BasicArrayList@ list, int playerInputId, SelectRTSLayerVisitorFactoryInterface@ selectRTSLayerVisitorFactoryInterface)
    {
        this.jinit_PlayerGameInput(list, BasicArrayListD().jinit_BasicArrayListD(), playerInputId);
        this.jfields_SelectedRTSLayersPlayerGameInput();
        this.initInputProcessors();
        @this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput = rtsPlayerLayerInterface;
        @this.list_SelectedRTSLayersPlayerGameInput = list;
        @this.selectRTSLayerVisitorInterface_SelectedRTSLayersPlayerGameInput = selectRTSLayerVisitorFactoryInterface.create(this);
        SmallIntegerSingletonFactory@ smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        BasicColorFactory@ basicColorFactory = BasicColorFactory::getInstance();
        @this.upgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().UPGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        @this.noMoneyGameNotificationEvent_SelectedRTSLayersPlayerGameInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        @this.downgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().DOWNGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory::getInstance().FALSE);
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(allBinaryGameLayerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.upgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent_SelectedRTSLayersPlayerGameInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.downgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    bool isSelected(RTSLayer@ rtsLayer)
    {
        if (this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.contains(rtsLayer)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void upgrade()
    {
        bool anyChanged = false;
        for (int index = this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() - 1; index >= 0; index--) {
            RTSLayer@ rtsLayer = cast<RTSLayer>(this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(index));
            if (rtsLayer.isUpgradeable()) {
                Capital@ capital = this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput.getCapital();
                int upgradeCost = rtsLayer.getUpgradeCost();
                if (upgradeCost <= capital.getTotalMoney()) {
                    anyChanged = true;
                    this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput.add(UpgradeSound::getInstance());
                    rtsLayer.upgrade();
                    capital.removeMoney(upgradeCost);
                    if (!this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler::getInstance().fireEvent(this.upgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput);
                    }
                } else {
                    this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput.add(ErrorSound::getInstance());
                    if (!this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput.implmentsArtificialIntelligenceCompositeInterface()) {
                        GameNotificationEventHandler::getInstance().fireEvent(this.noMoneyGameNotificationEvent_SelectedRTSLayersPlayerGameInput);
                    }
                }
            }
        }
        if (anyChanged) {
            RTSPlayerGameInput@ rtsPlayerGameInput = (cast<RTSPlayerGameInput>(this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput.getPlayerGameInput()));
            rtsPlayerGameInput.updatePaintable();
        }
    }
    

    void downgrade()
    {
        bool anyChanged = false;
        for (int index = this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size(); --index >= 0; ) {
            RTSLayer@ rtsLayer = cast<RTSLayer>(this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(index));
            if (rtsLayer.isDowngradeable()) {
                anyChanged = true;
                this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput.add(DowngradeSound::getInstance());
                int downgradeCost = rtsLayer.getDowngradeCost();
                rtsLayer.downgrade();
                Capital@ capital = this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput.getCapital();
                capital.addMoney(downgradeCost);
                if (!this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler::getInstance().fireEvent(this.downgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput);
                }
            }
        }
        if (anyChanged) {
            RTSPlayerGameInput@ rtsPlayerGameInput = (cast<RTSPlayerGameInput>(this.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput.getPlayerGameInput()));
            rtsPlayerGameInput.updatePaintable();
        }
    }
    

    void initInputProcessors()
    {
        @this.inputProcessorArray[Canvas::KEY_NUM1] = SelectedRTSLayersPlayerUpgradeGameInputProcessor().jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor(this);
        @this.inputProcessorArray[Canvas::KEY_NUM3] = SelectedRTSLayersPlayerDowngradeGameInputProcessor().jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor(this);
        GameInputProcessorUtil::init(this.inputProcessorArray);
    }
    

    void processInputKey(int key)
    {
        if (this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput !is null) {
            this.inputProcessorArray[key].processEvent(AllBinaryGameLayerManager::getNullInstance(), GameKeyEvent::NONE);
        }
    }
    

    void processInput(AllBinaryLayerManager@ layerManager)
    {
        try {
            int size = this.list_SelectedRTSLayersPlayerGameInput.size();
            int key = 0;
            for (int index = 0; index < size; index++) {
                GameKeyEvent@ gameKeyEvent = cast<GameKeyEvent>(this.list_SelectedRTSLayersPlayerGameInput.get(index));
                key = gameKeyEvent.getKey();
                this.processInputKey(key);
            }
            if (this.isSingleKeyProcessing) {
                this.clear();
            } else {
                this.update();
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
            }
            else { jthrow(jex0); }
        }
    }
    

    BasicArrayList@ getSelectedBasicArrayList()
    {
        return this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput;
    }
    

    void addSelectedRTSLayer(RTSLayer@ selectedLayer)
    {
        @this.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = BasicArrayListUtil::getInstance().getImmutableInstance();
        if (selectedLayer is CollidableDestroyableDamageableLayer::getNullInstance()) {
            this.deselectAll();
            this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.clear();
        } else {
            if (!this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.contains(selectedLayer)) {
                this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.add(selectedLayer);
            }
        }
        @this.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput;
    }
    

    void setSelectedRTSLayer(CollidableDestroyableDamageableLayer@ selectedLayer)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("Selected Layer: ");
        if (selectedLayer !is null) {
            stringBuffer.append(selectedLayer.getName());
        }
        this.logUtil.putF(stringBuffer.toString(), this, "setSelectedRTSLayer");
        @this.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = BasicArrayListUtil::getInstance().getImmutableInstance();
        this.selectRTSLayerVisitorInterface_SelectedRTSLayersPlayerGameInput.visit(selectedLayer);
        this.deselectAll();
        if (this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() > 0) {
            this.getPreSelectedRTSLayersList().clear();
            BasicArrayList@ tempList = this.getPreSelectedRTSLayersList();
            @this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput;
            @this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput = tempList;
            this.logUtil.putF(StringMaker().jinit_StringMaker().append("Preselected: ").append(this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.toString()).toString(), this, "setSelectedRTSLayer");
        }
        if (selectedLayer !is CollidableDestroyableDamageableLayer::getNullInstance()) {
            this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.add(selectedLayer);
        }
        @this.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput;
    }
    

    CollidableDestroyableDamageableLayer@ getLastSelectedRtsLayer()
    {
        if (this.isAnyRTSLayerSelected()) {
            return cast<CollidableDestroyableDamageableLayer>(this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() - 1));
        } else {
            return CollidableDestroyableDamageableLayer::getNullInstance();
        }
        return null;
    }
    

    void selectAllPreselected()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("Select all Preselected: ");
        stringBuffer.append(this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.toString());
        this.logUtil.putF(stringBuffer.toString(), this, "selectAllPreselected");
        for (int index = this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() - 1; index >= 0; index--) {
            RTSLayer@ rtsLayer = cast<RTSLayer>(this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(index));
            rtsLayer.select();
        }
    }
    

    void deselectAllPreselected()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("Deselect all Preselected: ");
        stringBuffer.append(this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.toString());
        this.logUtil.putF(stringBuffer.toString(), this, "deselectAllPreselected");
        for (int index = this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() - 1; index >= 0; index--) {
            RTSLayer@ rtsLayer = cast<RTSLayer>(this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(index));
            rtsLayer.deselect();
        }
        this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.clear();
    }
    

    void deselectAll()
    {
        for (int index = this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() - 1; index >= 0; index--) {
            RTSLayer@ rtsLayer = cast<RTSLayer>(this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(index));
            rtsLayer.deselect();
        }
    }
    

    bool isAnyRTSLayerSelected()
    {
        if (this.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() == 0) {
            return false;
        }
        return true;
    }
    

    BasicArrayList@ getPaintSelectedRTSLayersList()
    {
        return this.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput;
    }
    

    BasicArrayList@ getPreSelectedRTSLayersList()
    {
        return this.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput;
    }
}

