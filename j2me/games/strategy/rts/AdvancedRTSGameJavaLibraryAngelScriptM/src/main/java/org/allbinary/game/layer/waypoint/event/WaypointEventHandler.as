/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint.event

class WaypointEventHandler : BasicEventHandler
{
    

    WaypointEventHandler@ jinit_WaypointEventHandler()
    {
        this.jinit_BasicEventHandler();
        return this;
    }
    

    void process(AllBinaryEventObject@ eventObject, EventListenerInterface@ eventListenerInterface)
    {
        WaypointEventListenerInterface@ waypointEventListenerInterface = (cast<WaypointEventListenerInterface>(eventListenerInterface));
        waypointEventListenerInterface.onWaypointEvent(cast<RTSLayerEvent>(eventObject));
    }
}

