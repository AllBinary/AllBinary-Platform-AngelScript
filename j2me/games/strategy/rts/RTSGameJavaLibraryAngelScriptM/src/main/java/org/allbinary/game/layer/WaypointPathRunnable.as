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

class WaypointPathRunnable : WaypointPathRunnableBase
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_WaypointPathRunnable()
    {
    @this.logUtil = LogUtil::getInstance();
    }
    

    WaypointPathRunnable@ jinit_WaypointPathRunnable()
    {
        this.jinit_WaypointPathRunnableBase();
        this.jfields_WaypointPathRunnable();
        return this;
    }
    

    void run()
    {
        try {
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer);
            WaypointBehaviorBase@ waypointBehavior = this.pathFindingLayer.getWaypointBehavior();
            GeographicMapCellPosition@ geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition is null) {
                jthrow(Exception().jinit_Exception("Should never be running here"));
            }
            waypointBehavior.setWaypointPathsList(this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsListRunnable(geographicMapCellPosition));
            this.pathFindingLayer.getWaypointRunnableLogHelper().end(this.pathFindingLayer);
            Thread::sleep(15 + (this.priorityP * 2));
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            }
            else { jthrow(jex0); }
        }
    }
    

    bool isDone()
    {
        return true;
    }
}

