/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

class WaypointPathRunnableBase : JObjectBase, RunnableInterface, PriorityRunnable
{
    LayerDistanceUtil@ layerDistanceUtil_WaypointPathRunnableBase;
    PathFindingLayerInterface@ pathFindingLayer;
    PathFindingLayerInterface@ targetPathFindingLayer;
    int priorityP;
    bool runningP;

    // Java field initializers run after the super constructor
    void jfields_WaypointPathRunnableBase()
    {
    @this.layerDistanceUtil_WaypointPathRunnableBase = LayerDistanceUtil::getInstance();
    @this.pathFindingLayer = NullPathFindingLayer::NULL_PATH_FINDING_LAYER;
    @this.targetPathFindingLayer = NullPathFindingLayer::NULL_PATH_FINDING_LAYER;
    this.priorityP = Integer::MAX_VALUE;
    
    }

    WaypointPathRunnableBase@ jinit_WaypointPathRunnableBase()
    {
        this.jfields_WaypointPathRunnableBase();
        return this;
    }
    

    bool isRunning()
    {
        return this.runningP;
    }
    

    void setRunning(bool isRunning)
    {
        this.runningP = isRunning;
    }
    

    void setThread(Thread@ thread)
    {
    }
    

    void setTargetLayer(PathFindingLayerInterface@ waypointLayer)
    {
        @this.targetPathFindingLayer = waypointLayer;
        this.setPriority();
    }
    

    void setPriority()
    {
        AllBinaryLayer@ pathFindingLayer = cast<AllBinaryLayer>(this.pathFindingLayer);
        AllBinaryLayer@ targetLayer = cast<AllBinaryLayer>(this.targetPathFindingLayer);
        if (targetLayer !is null) {
            int distance = this.layerDistanceUtil_WaypointPathRunnableBase.getDistance(targetLayer, pathFindingLayer);
            int distanceCategory = distance / 70;
            this.priorityP = distanceCategory;
        }
    }
    

    PathFindingLayerInterface@ getTargetLayer()
    {
        return this.targetPathFindingLayer;
    }
    

    void setUnitLayer(PathFindingLayerInterface@ unitLayer)
    {
        @this.pathFindingLayer = unitLayer;
    }
    

    int getPriority()
    {
        return this.priorityP;
    }
    

    bool isDone()
    {
        return true;
    }
    

    void run()
    {
    }
    

    void reset()
    {
    }
}

