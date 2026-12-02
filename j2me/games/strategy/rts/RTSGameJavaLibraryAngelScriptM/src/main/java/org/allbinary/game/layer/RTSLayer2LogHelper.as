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

class RTSLayer2LogHelper : JObjectBase
{

    RTSLayer2LogHelper@ jinit_RTSLayer2LogHelper()
    {
        return this;
    }
    

    void steeringUp(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
    }
    

    void steeringFireOrStop(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
    }
    

    void buildingAbove(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
    }
    

    void buildingChaseLeft(PathFindingLayerInterface@ pathFindingLayerInterface, int angle)
    {
    }
    

    void buildingChaseRight(PathFindingLayerInterface@ pathFindingLayerInterface, int angle)
    {
    }
    

    void buildingDown(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
    }
    

    void buildingChaseDown(PathFindingLayerInterface@ pathFindingLayerInterface, int angle)
    {
    }
    

    void buildingChaseUp(PathFindingLayerInterface@ pathFindingLayerInterface, int angle)
    {
    }
    

    void buildingLeft()
    {
    }
    

    void buildingRight()
    {
    }
}

namespace RTSLayer2LogHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = RTSLayer2LogHelper().jinit_RTSLayer2LogHelper();
    }

    RTSLayer2LogHelper@ jcell_instance;
    RTSLayer2LogHelper@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(RTSLayer2LogHelper@ value) property { jclinit(); @jcell_instance = value; }
    

    RTSLayer2LogHelper@ getInstance()
    {
        return RTSLayer2LogHelper::instance;
    }
}

