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
// package org.allbinary.media.graphics.geography.map

class GeographicMapEventHandler : BasicEventHandler
{
    BasicArrayList@ list_GeographicMapEventHandler;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapEventHandler()
    {
    @this.list_GeographicMapEventHandler = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GeographicMapEventHandler@ jinit_GeographicMapEventHandler()
    {
        this.jinit_BasicEventHandler();
        this.jfields_GeographicMapEventHandler();
        return this;
    }
    

    void addListener(AllBinaryGameLayer@ gameLayer)
    {
        if (!this.list_GeographicMapEventHandler.contains(gameLayer)) {
            this.list_GeographicMapEventHandler.add(gameLayer);
        }
    }
    

    void removeAllListeners()
    {
        this.list_GeographicMapEventHandler.clear();
        BasicEventHandler::removeAllListeners();
    }
    

    void removeListener(EventListenerInterface@ eventListenerInterface)
    {
        this.list_GeographicMapEventHandler.remove(eventListenerInterface);
        BasicEventHandler::removeListener(eventListenerInterface);
    }
    

    void fireEvent()
    {
        for (int index = this.list_GeographicMapEventHandler.size(); --index >= 0; ) {
            try {
                AllBinaryGameLayer@ gameLayer = cast<AllBinaryGameLayer>(this.list_GeographicMapEventHandler.get(index));
                gameLayer.move();
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings::getInstance().FIRE_EVENT, e);
                }
                else { jthrow(jex0); }
            }
        }
    }
}

namespace GeographicMapEventHandler
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GeographicMapEventHandler().jinit_GeographicMapEventHandler();
    }

    GeographicMapEventHandler@ jcell_instance;
    GeographicMapEventHandler@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GeographicMapEventHandler@ value) property { jclinit(); @jcell_instance = value; }
    

    GeographicMapEventHandler@ getInstance()
    {
        return GeographicMapEventHandler::instance;
    }
}

