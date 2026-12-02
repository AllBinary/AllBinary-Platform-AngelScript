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

class WaypointRunnableLogHelper : JObjectBase
{

    WaypointRunnableLogHelper@ jinit_WaypointRunnableLogHelper()
    {
        return this;
    }
    

    void start(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
    }
    

    void end(PathFindingLayerInterface@ pathFindingLayerInterface)
    {
    }
}

namespace WaypointRunnableLogHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = WaypointRunnableLogHelper().jinit_WaypointRunnableLogHelper();
    }

    WaypointRunnableLogHelper@ jcell_instance;
    WaypointRunnableLogHelper@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(WaypointRunnableLogHelper@ value) property { jclinit(); @jcell_instance = value; }
    

    WaypointRunnableLogHelper@ getInstance()
    {
        return WaypointRunnableLogHelper::instance;
    }
}

