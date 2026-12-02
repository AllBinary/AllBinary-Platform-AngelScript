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

class RTSLayer2SelectedLogHelper : RTSLayer2LogHelper
{
    LogUtil@ logUtil;
    string TRACK_TO_FIRE_OR_MOVE_RTSLayer2SelectedLogHelper;
    string BUILDING_CHASE_RTSLayer2SelectedLogHelper;

    // Java field initializers run after the super constructor
    void jfields_RTSLayer2SelectedLogHelper()
    {
    @this.logUtil = LogUtil::getInstance();
    this.TRACK_TO_FIRE_OR_MOVE_RTSLayer2SelectedLogHelper = "trackTo:fireOrMove";
    this.BUILDING_CHASE_RTSLayer2SelectedLogHelper = "buildingChase";
    }

    RTSLayer2SelectedLogHelper@ jinit_RTSLayer2SelectedLogHelper()
    {
        this.jinit_RTSLayer2LogHelper();
        this.jfields_RTSLayer2SelectedLogHelper();
        return this;
    }
    

    void steeringUp(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Up").toString(), this, this.TRACK_TO_FIRE_OR_MOVE_RTSLayer2SelectedLogHelper);
    }
    

    void steeringFireOrStop(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Fire/All Stop").toString(), this, this.TRACK_TO_FIRE_OR_MOVE_RTSLayer2SelectedLogHelper);
    }
    

    void buildingAbove(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Above").toString(), this, this.BUILDING_CHASE_RTSLayer2SelectedLogHelper);
    }
    

    void buildingChaseLeft(PathFindingLayerInterface@ pathFindingLayerInterface, int angle)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Left: ").appendint(angle).toString(), this, this.BUILDING_CHASE_RTSLayer2SelectedLogHelper);
    }
    

    void buildingChaseRight(PathFindingLayerInterface@ pathFindingLayerInterface, int angle)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Right: ").appendint(angle).toString(), this, this.BUILDING_CHASE_RTSLayer2SelectedLogHelper);
    }
    

    void buildingDown(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Below").toString(), this, this.BUILDING_CHASE_RTSLayer2SelectedLogHelper);
    }
    

    void buildingChaseDown(PathFindingLayerInterface@ pathFindingLayerInterface, int angle)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Down: ").appendint(angle).toString(), this, this.BUILDING_CHASE_RTSLayer2SelectedLogHelper);
    }
    

    void buildingChaseUp(PathFindingLayerInterface@ pathFindingLayerInterface, int angle)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(" steering - Going Up: ").appendint(angle).toString(), this, this.BUILDING_CHASE_RTSLayer2SelectedLogHelper);
    }
    

    void buildingLeft(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Left").toString(), this, this.BUILDING_CHASE_RTSLayer2SelectedLogHelper);
    }
    

    void buildingRight(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(" Building Right").toString(), this, this.BUILDING_CHASE_RTSLayer2SelectedLogHelper);
    }
}

namespace RTSLayer2SelectedLogHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instanceC = RTSLayer2SelectedLogHelper().jinit_RTSLayer2SelectedLogHelper();
    }

    RTSLayer2SelectedLogHelper@ jcell_instanceC;
    RTSLayer2SelectedLogHelper@ get_instanceC() property { jclinit(); return jcell_instanceC; }
    void set_instanceC(RTSLayer2SelectedLogHelper@ value) property { jclinit(); @jcell_instanceC = value; }
    

    RTSLayer2SelectedLogHelper@ getInstance()
    {
        return RTSLayer2SelectedLogHelper::instanceC;
    }
}

