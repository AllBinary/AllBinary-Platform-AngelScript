/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

class WaypointInfoHudPaintableSingleton : JObjectBase
{

    WaypointInfoHudPaintableSingleton@ jinit_WaypointInfoHudPaintableSingleton()
    {
        return this;
    }
}

namespace WaypointInfoHudPaintableSingleton
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = WaypointInfoHudPaintable().jinit_WaypointInfoHudPaintable();
    }

    WaypointInfoHudPaintable@ jcell_instance;
    WaypointInfoHudPaintable@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(WaypointInfoHudPaintable@ value) property { jclinit(); @jcell_instance = value; }
    

    WaypointInfoHudPaintable@ getInstance()
    {
        return WaypointInfoHudPaintableSingleton::instance;
    }
}

