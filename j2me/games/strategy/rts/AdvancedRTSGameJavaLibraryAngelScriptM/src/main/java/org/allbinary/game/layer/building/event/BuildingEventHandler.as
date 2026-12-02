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
// package org.allbinary.game.layer.building.event

class BuildingEventHandler : BasicEventHandler
{
    

    BuildingEventHandler@ jinit_BuildingEventHandler()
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

namespace BuildingEventHandler
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_eventHandler = BuildingEventHandler().jinit_BuildingEventHandler();
    }

    BuildingEventHandler@ jcell_eventHandler;
    BuildingEventHandler@ get_eventHandler() property { jclinit(); return jcell_eventHandler; }
    void set_eventHandler(BuildingEventHandler@ value) property { jclinit(); @jcell_eventHandler = value; }
    

    BuildingEventHandler@ getInstance()
    {
        return BuildingEventHandler::eventHandler;
    }
}

