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
// package org.allbinary.game.layer.waypoint

class WaypointRunnableSelectedLogHelper : WaypointRunnableLogHelper
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings_WaypointRunnableSelectedLogHelper;

    // Java field initializers run after the super constructor
    void jfields_WaypointRunnableSelectedLogHelper()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings_WaypointRunnableSelectedLogHelper = CommonStrings::getInstance();
    }

    WaypointRunnableSelectedLogHelper@ jinit_WaypointRunnableSelectedLogHelper()
    {
        this.jinit_WaypointRunnableLogHelper();
        this.jfields_WaypointRunnableSelectedLogHelper();
        return this;
    }
    

    void start(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(this.commonStrings_WaypointRunnableSelectedLogHelper.START_RUNNABLE).toString(), this, this.commonStrings_WaypointRunnableSelectedLogHelper.RUN);
    }
    

    void end(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(pathFindingLayerInterface.getName()).append(this.commonStrings_WaypointRunnableSelectedLogHelper.END_RUNNABLE).toString(), this, this.commonStrings_WaypointRunnableSelectedLogHelper.RUN);
    }
}

namespace WaypointRunnableSelectedLogHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instanceC = WaypointRunnableSelectedLogHelper().jinit_WaypointRunnableSelectedLogHelper();
    }

    WaypointRunnableSelectedLogHelper@ jcell_instanceC;
    WaypointRunnableSelectedLogHelper@ get_instanceC() property { jclinit(); return jcell_instanceC; }
    void set_instanceC(WaypointRunnableSelectedLogHelper@ value) property { jclinit(); @jcell_instanceC = value; }
    

    WaypointRunnableSelectedLogHelper@ getInstance()
    {
        return WaypointRunnableSelectedLogHelper::instanceC;
    }
}

