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

class RTSLayerLogHelper : JObjectBase
{

    RTSLayerLogHelper@ jinit_RTSLayerLogHelper()
    {
        return this;
    }
    

    void setClosestGeographicMapCellHistory(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, BasicArrayList@ pathsList)
    {
    }
    

    void trackTo(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPosition, int dx, int dy, string reason)
    {
    }
    

    void turnTo(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int dx, int dy, AngleInfo@ angleInfo, int angle, NamedAngle@ movementAngle, bool evading, int targetAngle)
    {
    }
    

    void doneMoving(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void closeEnough(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void movingLeft(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void movingRight(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void movingUp(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void movingDown(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void currentMoveEnded(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void evade(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void rotateLeft(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void rotateRight(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void handle(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, NamedAngle@ movementAngle)
    {
    }
    

    void noRotation(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
    }
    

    void notOnPath(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, GeographicMapCellHistory@ geographicMapCellHistory, GeographicMapCellPosition@ currentGeographicMapCellPosition, BasicArrayList@ pathList)
    {
    }
}

namespace RTSLayerLogHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = RTSLayerLogHelper().jinit_RTSLayerLogHelper();
    }

    RTSLayerLogHelper@ jcell_instance;
    RTSLayerLogHelper@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(RTSLayerLogHelper@ value) property { jclinit(); @jcell_instance = value; }
    

    RTSLayerLogHelper@ getInstance()
    {
        return RTSLayerLogHelper::instance;
    }
}

