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

class MapSelectionGameInputProcessor : Processor, GameInputProcessorInterface, PlayerGameInputCompositeInterface
{
    LogUtil@ logUtil;
    AllBinaryGameCanvas@ gameCanvas_MapSelectionGameInputProcessor;
    MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface@ raceTrackGeographicMapInterfaceFactoryInterface_MapSelectionGameInputProcessor;
    PreGameSelectorPaintable@ preGameSelectorPaintable_MapSelectionGameInputProcessor;
    TimeDelayHelper@ inputTimeHelper_MapSelectionGameInputProcessor;
    PlayerGameInput@ playerGameInput_MapSelectionGameInputProcessor;
    int lockedIndex_MapSelectionGameInputProcessor;
    ABRunnable@ abRunnable_MapSelectionGameInputProcessor;

    // Java field initializers run after the super constructor
    void jfields_MapSelectionGameInputProcessor()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    
    @this.inputTimeHelper_MapSelectionGameInputProcessor = TimeDelayHelper().jinit_TimeDelayHelper(650);
    
    
    @this.abRunnable_MapSelectionGameInputProcessor = MapSelectionGameInputProcessor_MapSelectionRunnable().jinit_MapSelectionGameInputProcessor_MapSelectionRunnable(this, this);
    }
    

    MapSelectionGameInputProcessor@ jinit_MapSelectionGameInputProcessor(AllBinaryGameCanvas@ gameCanvas, MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface@ raceTrackGeographicMapInterfaceFactoryInterface, PreGameSelectorPaintable@ mapSelectorPaintable, int lockedIndex)
    {
        this.jinit_Processor();
        this.jfields_MapSelectionGameInputProcessor();
        @this.gameCanvas_MapSelectionGameInputProcessor = gameCanvas;
        @this.raceTrackGeographicMapInterfaceFactoryInterface_MapSelectionGameInputProcessor = raceTrackGeographicMapInterfaceFactoryInterface;
        @this.preGameSelectorPaintable_MapSelectionGameInputProcessor = mapSelectorPaintable;
        @this.playerGameInput_MapSelectionGameInputProcessor = GameInputProcessorComposite().jinit_GameInputProcessorComposite("Map Selection", this);
        this.lockedIndex_MapSelectionGameInputProcessor = lockedIndex;
        return this;
    }
    

    void process()
    {
        this.getPlayerGameInput().update();
    }
    

    void onInput(BasicArrayList@ list)
    {
        int size = list.size();
        for (int index = 0; index < size; index++) {
            JObject@ anyType = list.get(index);
            int key = GameKeyEventUtil::getKey(anyType);
            if (key == Canvas::LEFT || key == Canvas::RIGHT || key == Canvas::UP || key == Canvas::DOWN) {
                if (this.inputTimeHelper_MapSelectionGameInputProcessor.isTimeTNT()) {
                    SecondaryPlayerQueueFactory::getInstance().add(SelectSound::getInstance());
                    this.preGameSelectorPaintable_MapSelectionGameInputProcessor.getPreGameSelectionForm().processInputKey(key);
                    break;
                }
            } else if (key == Canvas::KEY_NUM0) {
                int selectedIndex = this.preGameSelectorPaintable_MapSelectionGameInputProcessor.getPreGameSelectionForm().getSelectedIndex();
                if (selectedIndex < this.lockedIndex_MapSelectionGameInputProcessor || !LockedUtil::getInstance().isLocked()) {
                    if (!this.abRunnable_MapSelectionGameInputProcessor.isRunning()) {
                        this.abRunnable_MapSelectionGameInputProcessor.setRunning(true);
                        ThreadObjectUtil::getInstance().processThread(this.abRunnable_MapSelectionGameInputProcessor);
                    }
                    break;
                } else {
                    LockedFeatureNotificationUtil::getInstance().fire();
                }
            }
            list.clear();
        }
    }
    

    void processInput(AllBinaryLayerManager@ layerManager)
    {
    }
    

    void initInputProcessors()
    {
    }
    

    string getName()
    {
        return this.toString();
    }
    

    PlayerGameInput@ getPlayerGameInput()
    {
        return this.playerGameInput_MapSelectionGameInputProcessor;
    }
}

class MapSelectionGameInputProcessor_MapSelectionRunnable : ABRunnable
{
    MapSelectionGameInputProcessor@ jouter_MapSelectionGameInputProcessor_MapSelectionRunnable;
    MapSelectionGameInputProcessor@ inputProcessor_MapSelectionRunnable;
        

        MapSelectionGameInputProcessor_MapSelectionRunnable@ jinit_MapSelectionGameInputProcessor_MapSelectionRunnable(MapSelectionGameInputProcessor@ jouter, MapSelectionGameInputProcessor@ inputProcessor)
        {
            @this.jouter_MapSelectionGameInputProcessor_MapSelectionRunnable = jouter;
            this.jinit_ABRunnable();
            @this.inputProcessor_MapSelectionRunnable = inputProcessor;
            return this;
        }
        

        void run()
        {
            try {
                this.setRunning(true);
                SecondaryPlayerQueueFactory::getInstance().add(SelectSound::getInstance());
                int track = this.inputProcessor_MapSelectionRunnable.preGameSelectorPaintable_MapSelectionGameInputProcessor.getPreGameSelectionForm().getSelectedIndex() + 1;
                int wave = this.inputProcessor_MapSelectionRunnable.raceTrackGeographicMapInterfaceFactoryInterface_MapSelectionGameInputProcessor.getFirstWaveWithTrack(track);
                this.inputProcessor_MapSelectionRunnable.gameCanvas_MapSelectionGameInputProcessor.getLayerManager().getGameInfo().setCurrentLevel(wave);
                this.inputProcessor_MapSelectionRunnable.gameCanvas_MapSelectionGameInputProcessor.buildGameInit(false);
                GameKeyEventHandler::getInstance().removeListener(this.inputProcessor_MapSelectionRunnable.getPlayerGameInput());
                this.setRunning(false);
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                this.setRunning(false);
                LogUtil@ logUtil = LogUtil::getInstance();
                CommonStrings@ commonStrings = CommonStrings::getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
                else { jthrow(jex0); }
            }
        }
}

