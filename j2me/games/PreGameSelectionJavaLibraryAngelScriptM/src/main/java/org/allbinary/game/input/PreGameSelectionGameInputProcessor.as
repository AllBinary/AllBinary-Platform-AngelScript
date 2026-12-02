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

class PreGameSelectionGameInputProcessor : Processor, GameInputProcessorInterface, PlayerGameInputCompositeInterface
{
    LogUtil@ logUtil;
    AllBinaryGameCanvas@ gameCanvas_PreGameSelectionGameInputProcessor;
    PreGameSelectorPaintable@ preGameSelectorPaintable_PreGameSelectionGameInputProcessor;
    TimeDelayHelper@ inputTimeHelper_PreGameSelectionGameInputProcessor;
    GameState@ nextGameState_PreGameSelectionGameInputProcessor;
    PlayerGameInput@ playerGameInput_PreGameSelectionGameInputProcessor;
    int lockedIndex_PreGameSelectionGameInputProcessor;
    ABRunnable@ abRunnable_PreGameSelectionGameInputProcessor;

    // Java field initializers run after the super constructor
    void jfields_PreGameSelectionGameInputProcessor()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    @this.inputTimeHelper_PreGameSelectionGameInputProcessor = TimeDelayHelper().jinit_TimeDelayHelper(650);
    
    
    
    @this.abRunnable_PreGameSelectionGameInputProcessor = PreGameSelectionGameInputProcessor_PreGameSelectionRunnable().jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable(this, this);
    }
    

    PreGameSelectionGameInputProcessor@ jinit_PreGameSelectionGameInputProcessor(AllBinaryGameCanvas@ gameCanvas, PreGameSelectorPaintable@ preGameSelectorPaintable, GameState@ nextGameState, int lockedIndex)
    {
        this.jinit_Processor();
        this.jfields_PreGameSelectionGameInputProcessor();
        @this.gameCanvas_PreGameSelectionGameInputProcessor = gameCanvas;
        @this.preGameSelectorPaintable_PreGameSelectionGameInputProcessor = preGameSelectorPaintable;
        @this.nextGameState_PreGameSelectionGameInputProcessor = nextGameState;
        @this.playerGameInput_PreGameSelectionGameInputProcessor = GameInputProcessorComposite().jinit_GameInputProcessorComposite("Pre Game Selection", this);
        this.lockedIndex_PreGameSelectionGameInputProcessor = lockedIndex;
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
                if (this.inputTimeHelper_PreGameSelectionGameInputProcessor.isTimeTNT()) {
                    SecondaryPlayerQueueFactory::getInstance().add(SelectSound::getInstance());
                    this.getPreGameSelectorPaintable().getPreGameSelectionForm().processInputKey(key);
                    break;
                }
            } else if (key == Canvas::KEY_NUM0) {
                int selectedIndex = this.preGameSelectorPaintable_PreGameSelectionGameInputProcessor.getPreGameSelectionForm().getSelectedIndex();
                if (selectedIndex < this.lockedIndex_PreGameSelectionGameInputProcessor || !LockedUtil::getInstance().isLocked()) {
                    if (!this.abRunnable_PreGameSelectionGameInputProcessor.isRunning()) {
                        this.abRunnable_PreGameSelectionGameInputProcessor.setRunning(true);
                        ThreadObjectUtil::getInstance().processThread(this.abRunnable_PreGameSelectionGameInputProcessor);
                    }
                    break;
                } else {
                    LockedFeatureNotificationUtil::getInstance().fire();
                }
            }
        }
        list.clear();
    }
    

    PreGameSelectorPaintable@ getPreGameSelectorPaintable()
    {
        return this.preGameSelectorPaintable_PreGameSelectionGameInputProcessor;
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
        return this.playerGameInput_PreGameSelectionGameInputProcessor;
    }
}

class PreGameSelectionGameInputProcessor_PreGameSelectionRunnable : ABRunnable
{
    PreGameSelectionGameInputProcessor@ jouter_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable;
    PreGameSelectionGameInputProcessor@ inputProcessor_PreGameSelectionRunnable;
        

        PreGameSelectionGameInputProcessor_PreGameSelectionRunnable@ jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable(PreGameSelectionGameInputProcessor@ jouter, PreGameSelectionGameInputProcessor@ inputProcessor)
        {
            @this.jouter_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable = jouter;
            this.jinit_ABRunnable();
            @this.inputProcessor_PreGameSelectionRunnable = inputProcessor;
            return this;
        }
        

        void run()
        {
            try {
                this.setRunning(true);
                SecondaryPlayerQueueFactory::getInstance().add(SelectSound::getInstance());
                this.inputProcessor_PreGameSelectionRunnable.gameCanvas_PreGameSelectionGameInputProcessor.setGameState(this.inputProcessor_PreGameSelectionRunnable.nextGameState_PreGameSelectionGameInputProcessor);
                GameKeyEventHandler::getInstance().removeListener(this.inputProcessor_PreGameSelectionRunnable.getPlayerGameInput());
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

