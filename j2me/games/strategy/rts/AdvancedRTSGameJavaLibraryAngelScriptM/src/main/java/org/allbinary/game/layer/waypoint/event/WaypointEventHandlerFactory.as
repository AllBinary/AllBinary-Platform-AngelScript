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
// package org.allbinary.game.layer.waypoint.event

class WaypointEventHandlerFactory : JObjectBase
{

    WaypointEventHandlerFactory@ jinit_WaypointEventHandlerFactory()
    {
        return this;
    }
}

namespace WaypointEventHandlerFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_eventHandlerArray = array<WaypointEventHandler@> = {WaypointEventHandler().jinit_WaypointEventHandler(), WaypointEventHandler().jinit_WaypointEventHandler(), WaypointEventHandler().jinit_WaypointEventHandler(), WaypointEventHandler().jinit_WaypointEventHandler(), WaypointEventHandler().jinit_WaypointEventHandler(), WaypointEventHandler().jinit_WaypointEventHandler(), WaypointEventHandler().jinit_WaypointEventHandler(), WaypointEventHandler().jinit_WaypointEventHandler(), WaypointEventHandler().jinit_WaypointEventHandler(), WaypointEventHandler().jinit_WaypointEventHandler()};
    }

    WaypointEventHandler@[]@ jcell_eventHandlerArray;
    WaypointEventHandler@[]@ get_eventHandlerArray() property { jclinit(); return jcell_eventHandlerArray; }
    void set_eventHandlerArray(WaypointEventHandler@[]@ value) property { jclinit(); @jcell_eventHandlerArray = value; }
    

    WaypointEventHandler@ getInstance(Group@ groupInterface)
    {
        int groupId = int(groupInterface.getGroupId());
        return WaypointEventHandlerFactory::eventHandlerArray[groupId];
    }
    

    void removeAll()
    {
        for (int index = int(WaypointEventHandlerFactory::eventHandlerArray.length()) - 1; index >= 0; index--) {
            WaypointEventHandlerFactory::eventHandlerArray[index].removeAllListeners();
        }
    }
}

