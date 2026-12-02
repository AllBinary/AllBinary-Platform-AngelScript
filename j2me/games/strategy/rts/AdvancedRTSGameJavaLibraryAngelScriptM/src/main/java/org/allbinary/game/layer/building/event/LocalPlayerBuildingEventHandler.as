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
// package org.allbinary.game.layer.building.event

class LocalPlayerBuildingEventHandler : BasicEventHandler
{
    

    LocalPlayerBuildingEventHandler@ jinit_LocalPlayerBuildingEventHandler()
    {
        this.jinit_BasicEventHandler();
        return this;
    }
    

    void process(AllBinaryEventObject@ eventObject, EventListenerInterface@ eventListenerInterface)
    {
        BuildingEventListenerInterface@ buildingEventListenerInterface = (cast<BuildingEventListenerInterface>(eventListenerInterface));
        buildingEventListenerInterface.onBuildingEvent(cast<RTSLayerEvent>(eventObject));
    }
}

namespace LocalPlayerBuildingEventHandler
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_eventHandler = LocalPlayerBuildingEventHandler().jinit_LocalPlayerBuildingEventHandler();
    }

    LocalPlayerBuildingEventHandler@ jcell_eventHandler;
    LocalPlayerBuildingEventHandler@ get_eventHandler() property { jclinit(); return jcell_eventHandler; }
    void set_eventHandler(LocalPlayerBuildingEventHandler@ value) property { jclinit(); @jcell_eventHandler = value; }
    

    LocalPlayerBuildingEventHandler@ getInstance()
    {
        return LocalPlayerBuildingEventHandler::eventHandler;
    }
}

