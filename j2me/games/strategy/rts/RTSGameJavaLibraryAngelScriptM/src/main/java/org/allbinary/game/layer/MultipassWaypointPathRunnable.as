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

class MultipassWaypointPathRunnable : WaypointPathRunnableBase
{
    LogUtil@ logUtil;
    BasicArrayListUtil@ basicArrayListUtil_MultipassWaypointPathRunnable;
    MultipassState@ multipassState_MultipassWaypointPathRunnable;
    bool done_MultipassWaypointPathRunnable;
    BasicArrayList@ list_MultipassWaypointPathRunnable;
    JObject@ pathFindingInfo_MultipassWaypointPathRunnable;
    Runnable@ FIRST_RUNNABLE_MultipassWaypointPathRunnable;
    Runnable@ SECOND_RUNNABLE_MultipassWaypointPathRunnable;
    Runnable@ END_RUNNABLE_MultipassWaypointPathRunnable;
    Runnable@ ALREADY_ENDED_RUNNABLE_MultipassWaypointPathRunnable;
    Runnable@ currentPassRunnable_MultipassWaypointPathRunnable;

    // Java field initializers run after the super constructor
    void jfields_MultipassWaypointPathRunnable()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.basicArrayListUtil_MultipassWaypointPathRunnable = BasicArrayListUtil::getInstance();
    @this.multipassState_MultipassWaypointPathRunnable = MultipassState().jinit_MultipassState();
    this.done_MultipassWaypointPathRunnable = false;
    @this.list_MultipassWaypointPathRunnable = this.basicArrayListUtil_MultipassWaypointPathRunnable.getImmutableInstance();
    @this.pathFindingInfo_MultipassWaypointPathRunnable = NullUtil::getInstance().NULL_OBJECT;
    @this.FIRST_RUNNABLE_MultipassWaypointPathRunnable = MultipassWaypointPathRunnable_FirstRunnable().jinit_MultipassWaypointPathRunnable_FirstRunnable(this, this);
    @this.SECOND_RUNNABLE_MultipassWaypointPathRunnable = MultipassWaypointPathRunnable_SecondRunnable().jinit_MultipassWaypointPathRunnable_SecondRunnable(this, this);
    @this.END_RUNNABLE_MultipassWaypointPathRunnable = MultipassWaypointPathRunnable_EndRunnable().jinit_MultipassWaypointPathRunnable_EndRunnable(this, this);
    @this.ALREADY_ENDED_RUNNABLE_MultipassWaypointPathRunnable = MultipassWaypointPathRunnable_j1().jinit_MultipassWaypointPathRunnable_j1(this);
    @this.currentPassRunnable_MultipassWaypointPathRunnable = this.FIRST_RUNNABLE_MultipassWaypointPathRunnable;
    }
    

    MultipassWaypointPathRunnable@ jinit_MultipassWaypointPathRunnable()
    {
        this.jinit_WaypointPathRunnableBase();
        this.jfields_MultipassWaypointPathRunnable();
        return this;
    }
    

    void setRunning(bool isRunning)
    {
        this.runningP = isRunning;
        if (this.runningP) {
            this.reset();
            this.done_MultipassWaypointPathRunnable = false;
        }
    }
    

    void run()
    {
        LogUtil@ logUtil = LogUtil::getInstance();
        try {
            this.currentPassRunnable_MultipassWaypointPathRunnable.run();
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            }
            else { jthrow(jex0); }
        }
    }
    

    void reset2()
    {
        this.multipassState_MultipassWaypointPathRunnable.step = 0;
        this.multipassState_MultipassWaypointPathRunnable.iteration = 0;
        this.multipassState_MultipassWaypointPathRunnable.iteration2 = 0;
        @this.pathFindingInfo_MultipassWaypointPathRunnable = NullUtil::getInstance().NULL_OBJECT;
    }
    

    void finish()
    {
        this.reset2();
        @this.currentPassRunnable_MultipassWaypointPathRunnable = this.ALREADY_ENDED_RUNNABLE_MultipassWaypointPathRunnable;
        this.done_MultipassWaypointPathRunnable = true;
    }
    

    bool isDone()
    {
        return this.done_MultipassWaypointPathRunnable;
    }
    

    void reset()
    {
        this.reset2();
        @this.currentPassRunnable_MultipassWaypointPathRunnable = this.FIRST_RUNNABLE_MultipassWaypointPathRunnable;
        this.done_MultipassWaypointPathRunnable = false;
    }
    

    void processFirstRunnable()
    {
        try {
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer);
            this.reset2();
            GeographicMapCellPosition@ geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition is null) {
                jthrow(Exception().jinit_Exception("Should never be running here"));
            }
            @this.pathFindingInfo_MultipassWaypointPathRunnable = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathFindingInfo(geographicMapCellPosition);
            PathFindingInfo@ localPathFindingInfo = cast<PathFindingInfo>(this.pathFindingInfo_MultipassWaypointPathRunnable);
            @this.list_MultipassWaypointPathRunnable = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState_MultipassWaypointPathRunnable);
            if (this.list_MultipassWaypointPathRunnable !is this.basicArrayListUtil_MultipassWaypointPathRunnable.getImmutableInstance()) {
                this.END_RUNNABLE_MultipassWaypointPathRunnable.run();
            } else {
                @this.currentPassRunnable_MultipassWaypointPathRunnable = this.SECOND_RUNNABLE_MultipassWaypointPathRunnable;
            }
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<Exception>(jex1) !is null) {
                Exception@ e = cast<Exception>(jex1);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
            }
            else { jthrow(jex1); }
        }
    }
    

    void processSecondRunnable()
    {
        try {
            GeographicMapCellPosition@ geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            PathFindingInfo@ localPathFindingInfo = cast<PathFindingInfo>(this.pathFindingInfo_MultipassWaypointPathRunnable);
            @this.list_MultipassWaypointPathRunnable = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState_MultipassWaypointPathRunnable);
            if (this.list_MultipassWaypointPathRunnable !is this.basicArrayListUtil_MultipassWaypointPathRunnable.getImmutableInstance()) {
                this.END_RUNNABLE_MultipassWaypointPathRunnable.run();
            }
        } catch {
            Throwable@ jex2 = jcatch();
            if (cast<Exception>(jex2) !is null) {
                Exception@ e = cast<Exception>(jex2);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
            }
            else { jthrow(jex2); }
        }
    }
    

    void processEndRunnable()
    {
        try {
            WaypointBehaviorBase@ waypointBehavior = this.pathFindingLayer.getWaypointBehavior();
            waypointBehavior.setWaypointPathsList(this.list_MultipassWaypointPathRunnable);
            this.pathFindingLayer.getWaypointRunnableLogHelper().end(this.pathFindingLayer);
        } catch {
            Throwable@ jex3 = jcatch();
            if (cast<Exception>(jex3) !is null) {
                Exception@ e = cast<Exception>(jex3);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            }
            else { jthrow(jex3); }
        }
        this.finish();
    }
}

class MultipassWaypointPathRunnable_j1 : ARunnable
{
    MultipassWaypointPathRunnable@ jouter;

    MultipassWaypointPathRunnable_j1@ jinit_MultipassWaypointPathRunnable_j1(MultipassWaypointPathRunnable@ jouter)
    {
        @this.jouter = jouter;
        this.jinit_ARunnable();
        return this;
    }


        void run()
        {
            jthrow(RuntimeException().jinit_RuntimeException());
        }
}

class MultipassWaypointPathRunnable_FirstRunnable : ARunnable
{
    MultipassWaypointPathRunnable@ jouter_MultipassWaypointPathRunnable_FirstRunnable;
    MultipassWaypointPathRunnable@ multipassWaypointPathRunnable_FirstRunnable;
        

        MultipassWaypointPathRunnable_FirstRunnable@ jinit_MultipassWaypointPathRunnable_FirstRunnable(MultipassWaypointPathRunnable@ jouter, MultipassWaypointPathRunnable@ multipassWaypointPathRunnable)
        {
            @this.jouter_MultipassWaypointPathRunnable_FirstRunnable = jouter;
            this.jinit_ARunnable();
            @this.multipassWaypointPathRunnable_FirstRunnable = multipassWaypointPathRunnable;
            return this;
        }
        

        void run()
        {
            this.multipassWaypointPathRunnable_FirstRunnable.processFirstRunnable();
        }
}

//    private boolean first = true;
class MultipassWaypointPathRunnable_SecondRunnable : ARunnable
{
    MultipassWaypointPathRunnable@ jouter_MultipassWaypointPathRunnable_SecondRunnable;
    MultipassWaypointPathRunnable@ multipassWaypointPathRunnable_FirstRunnable;
        

        MultipassWaypointPathRunnable_SecondRunnable@ jinit_MultipassWaypointPathRunnable_SecondRunnable(MultipassWaypointPathRunnable@ jouter, MultipassWaypointPathRunnable@ multipassWaypointPathRunnable)
        {
            @this.jouter_MultipassWaypointPathRunnable_SecondRunnable = jouter;
            this.jinit_ARunnable();
            @this.multipassWaypointPathRunnable_FirstRunnable = multipassWaypointPathRunnable;
            return this;
        }
        

        void run()
        {
            this.multipassWaypointPathRunnable_FirstRunnable.processSecondRunnable();
        }
}

class MultipassWaypointPathRunnable_EndRunnable : ARunnable
{
    MultipassWaypointPathRunnable@ jouter_MultipassWaypointPathRunnable_EndRunnable;
    MultipassWaypointPathRunnable@ multipassWaypointPathRunnable_FirstRunnable;
        

        MultipassWaypointPathRunnable_EndRunnable@ jinit_MultipassWaypointPathRunnable_EndRunnable(MultipassWaypointPathRunnable@ jouter, MultipassWaypointPathRunnable@ multipassWaypointPathRunnable)
        {
            @this.jouter_MultipassWaypointPathRunnable_EndRunnable = jouter;
            this.jinit_ARunnable();
            @this.multipassWaypointPathRunnable_FirstRunnable = multipassWaypointPathRunnable;
            return this;
        }
        

        void run()
        {
            this.multipassWaypointPathRunnable_FirstRunnable.processEndRunnable();
        }
}

