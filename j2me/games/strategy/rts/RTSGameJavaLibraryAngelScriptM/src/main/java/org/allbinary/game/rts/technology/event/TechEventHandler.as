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
// package org.allbinary.game.rts.technology.event

class TechEventHandler : BasicEventHandler
{
    

    TechEventHandler@ jinit_TechEventHandler()
    {
        this.jinit_BasicEventHandler();
        return this;
    }
    

    void process(AllBinaryEventObject@ eventObject, EventListenerInterface@ eventListenerInterface)
    {
        TechEventListenerInterface@ techEventListenerInterface = (cast<TechEventListenerInterface>(eventListenerInterface));
        techEventListenerInterface.onTechEvent(eventObject);
    }
}

namespace TechEventHandler
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_eventHandler = TechEventHandler().jinit_TechEventHandler();
    }

    TechEventHandler@ jcell_eventHandler;
    TechEventHandler@ get_eventHandler() property { jclinit(); return jcell_eventHandler; }
    void set_eventHandler(TechEventHandler@ value) property { jclinit(); @jcell_eventHandler = value; }
    

    TechEventHandler@ getInstance()
    {
        return TechEventHandler::eventHandler;
    }
}

