/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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

class ScrollMapPlayerGameInput : PlayerGameInput
{
    GameInputProcessor@[]@ inputProcessorArray;
    int border_ScrollMapPlayerGameInput;
    BasicArrayList@ inputList_ScrollMapPlayerGameInput;
    bool isSingleKeyProcessing;
    BasicGeographicMap@ geographicMapInterface_ScrollMapPlayerGameInput;
    int maxBottom_ScrollMapPlayerGameInput;
    int maxRight_ScrollMapPlayerGameInput;
    ScrollMapEvent@ scrollMapEvent_ScrollMapPlayerGameInput;

    // Java field initializers run after the super constructor
    void jfields_ScrollMapPlayerGameInput()
    {
    @this.inputProcessorArray = array<GameInputProcessor@>(InputFactory::getInstance().MAX);
    this.border_ScrollMapPlayerGameInput = 150;
    
    this.isSingleKeyProcessing = Features::getInstance().isFeature(InputFeatureFactory::getInstance().SINGLE_KEY_REPEAT_PRESS) || Features::getInstance().isFeature(InputFeatureFactory::getInstance().SINGLE_KEY_PRESS);
    
    
    
    @this.scrollMapEvent_ScrollMapPlayerGameInput = ScrollMapEvent().jinit_ScrollMapEvent(this);
    }
    

    ScrollMapPlayerGameInput@ jinit_ScrollMapPlayerGameInput(BasicGeographicMap@ geographicMapInterface, BasicArrayList@ list, int playerInputId)
    {
        this.jinit_PlayerGameInput(list, BasicArrayListD().jinit_BasicArrayListD(), playerInputId);
        this.jfields_ScrollMapPlayerGameInput();
        this.initInputProcessors();
        @this.geographicMapInterface_ScrollMapPlayerGameInput = geographicMapInterface;
        @this.inputList_ScrollMapPlayerGameInput = list;
        this.init();
        return this;
    }
    

    void move(int dx, int dy)
    {
        AllBinaryTiledLayer@ terrainTiledLayer = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer();
        terrainTiledLayer.moveDXY(-dx, -dy);
        this.scrollMapEvent_ScrollMapPlayerGameInput.setDxDy(-dx, -dy);
        ScrollMapEventHandler::getInstance().fireEvent(this.scrollMapEvent_ScrollMapPlayerGameInput);
    }
    

    void init()
    {
        this.maxBottom_ScrollMapPlayerGameInput = this.getSpecialHeight();
        this.maxRight_ScrollMapPlayerGameInput = this.getSpecialWidth();
    }
    

    void scrollMiddleX()
    {
        AllBinaryTiledLayer@ terrainTiledLayer = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer();
        DisplayInfoSingleton@ displayInfo = DisplayInfoSingleton::getInstance();
        this.move(-terrainTiledLayer.getXP(), 0);
        if (terrainTiledLayer.getWidth() < displayInfo.getLastWidth()) {
            int diffX = ((displayInfo.getLastWidth() - terrainTiledLayer.getWidth()) >>> 1);
            this.move(-diffX, 0);
        } else {
            int diffX = ((terrainTiledLayer.getWidth() - displayInfo.getLastWidth()) >>> 1);
            this.move(diffX, 0);
        }
    }
    

    void scrollY(int anchor)
    {
        AllBinaryTiledLayer@ terrainTiledLayer = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer();
        DisplayInfoSingleton@ displayInfo = DisplayInfoSingleton::getInstance();
        if (anchor == Graphics::TOP) {
            this.logUtil.putF("Top", this, "scrollY");
        } else if (anchor == Graphics::BOTTOM) {
            this.logUtil.putF("Bottom", this, "scrollY");
            int diffY = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight());
            this.move(0, diffY);
        } else if (anchor == Graphics::VCENTER) {
            this.logUtil.putF("Center", this, "scrollY");
            int diffY = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight()) / 2;
            this.move(0, diffY);
        } else {
            jthrow(Exception().jinit_Exception("No Such Anchor Supported"));
        }
    }
    

    void up()
    {
        int y = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP() - 10;
        if (this.keepOnMapMinY(y)) {
            this.move(0, -10);
        }
    }
    

    void down()
    {
        int y = -this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP() + 10;
        if (this.keepOnMapMaxY(y)) {
            this.move(0, 10);
        }
    }
    

    void right()
    {
        int x = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP() + 10;
        if (this.keepOnMapMinX(x)) {
            this.move(10, 0);
        }
    }
    

    void left()
    {
        int x = -this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP() - 10;
        if (this.keepOnMapMaxX(x)) {
            this.move(-10, 0);
        }
    }
    

    void initInputProcessors()
    {
        @this.inputProcessorArray[Canvas::UP] = ScrollMapUpGameInputProcessor().jinit_ScrollMapUpGameInputProcessor(this);
        @this.inputProcessorArray[Canvas::DOWN] = ScrollMapDownGameInputProcessor().jinit_ScrollMapDownGameInputProcessor(this);
        @this.inputProcessorArray[Canvas::KEY_NUM9] = ScrollMapRightGameInputProcessor().jinit_ScrollMapRightGameInputProcessor(this);
        @this.inputProcessorArray[Canvas::KEY_NUM7] = ScrollMapLeftGameInputProcessor().jinit_ScrollMapLeftGameInputProcessor(this);
        GameInputProcessorUtil::init(this.inputProcessorArray);
    }
    

    void processInputKey(int key)
    {
        this.inputProcessorArray[key].processEvent(AllBinaryGameLayerManager::getNullInstance(), GameKeyEvent::NONE);
    }
    

    void processInput(AllBinaryLayerManager@ layerManager)
    {
        try {
            int size = this.inputList_ScrollMapPlayerGameInput.size();
            int key = 0;
            for (int index = 0; index < size; index++) {
                GameKeyEvent@ gameKeyEvent = cast<GameKeyEvent>(this.inputList_ScrollMapPlayerGameInput.get(index));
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
    

    int getSpecialHeight()
    {
        AllBinaryTiledLayer@ terrainTiledLayer = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer();
        DisplayInfoSingleton@ displayInfo = DisplayInfoSingleton::getInstance();
        if (terrainTiledLayer.getHeight() > displayInfo.getLastHeight()) {
            return terrainTiledLayer.getHeight() - displayInfo.getLastHeight();
        } else {
            return displayInfo.getLastHeight() - terrainTiledLayer.getHeight() + terrainTiledLayer.getCellHeight();
        }
        return 0;
    }
    

    int getSpecialWidth()
    {
        AllBinaryTiledLayer@ terrainTiledLayer = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer();
        DisplayInfoSingleton@ displayInfo = DisplayInfoSingleton::getInstance();
        if (terrainTiledLayer.getWidth() > displayInfo.getLastWidth()) {
            return terrainTiledLayer.getWidth() - displayInfo.getLastWidth();
        } else {
            return displayInfo.getLastWidth() - terrainTiledLayer.getWidth() + terrainTiledLayer.getCellWidth();
        }
        return 0;
    }
    

    bool keepOnMapMaxY(int newY)
    {
        int y = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP();
        if (y > this.maxBottom_ScrollMapPlayerGameInput + this.border_ScrollMapPlayerGameInput) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    bool keepOnMapMinY(int newY)
    {
        int y = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getYP();
        if (y < -this.border_ScrollMapPlayerGameInput) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    bool keepOnMapMaxX(int newX)
    {
        int x = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getXP();
        if (x < -this.maxRight_ScrollMapPlayerGameInput - this.border_ScrollMapPlayerGameInput) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    bool keepOnMapMinX(int newX)
    {
        int x = this.geographicMapInterface_ScrollMapPlayerGameInput.getAllBinaryTiledLayer().getXP();
        if (x > this.border_ScrollMapPlayerGameInput) {
            return false;
        } else {
            return true;
        }
        return false;
    }
}

