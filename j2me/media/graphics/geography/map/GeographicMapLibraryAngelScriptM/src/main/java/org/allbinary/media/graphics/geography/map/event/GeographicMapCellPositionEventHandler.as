/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.media.graphics.geography.map.event

class GeographicMapCellPositionEventHandler : BasicEventHandler
{
    BasicArrayList@ list_GeographicMapCellPositionEventHandler;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellPositionEventHandler()
    {
    @this.list_GeographicMapCellPositionEventHandler = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GeographicMapCellPositionEventHandler@ jinit_GeographicMapCellPositionEventHandler()
    {
        this.jinit_BasicEventHandler();
        this.jfields_GeographicMapCellPositionEventHandler();
        return this;
    }
    

    void addListener(MiniMapLayer@ miniMapLayer)
    {
        if (!this.list_GeographicMapCellPositionEventHandler.contains(miniMapLayer)) {
            this.list_GeographicMapCellPositionEventHandler.add(miniMapLayer);
        }
    }
    

    void removeAllListeners()
    {
        this.list_GeographicMapCellPositionEventHandler.clear();
        BasicEventHandler::removeAllListeners();
    }
    

    void removeListener(EventListenerInterface@ eventListenerInterface)
    {
        this.list_GeographicMapCellPositionEventHandler.remove(eventListenerInterface);
        BasicEventHandler::removeListener(eventListenerInterface);
    }
    

    void fireEvent(AllBinaryEventObject@ eventObject)
    {
        for (int index = this.list_GeographicMapCellPositionEventHandler.size(); --index >= 0; ) {
            try {
                MiniMapLayer@ miniMapLayer = cast<MiniMapLayer>(this.list_GeographicMapCellPositionEventHandler.get(index));
                miniMapLayer.onGeographicMapCellPositionEvent(cast<GeographicMapCellPositionEvent>(eventObject));
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings::getInstance().FIRE_EVENT, e);
                }
                else { jthrow(jex0); }
            }
        }
        BasicEventHandler::fireEvent(eventObject);
    }
    

    void fireRemoveEvent(AllBinaryEventObject@ eventObject)
    {
        BasicArrayList@ list = this.eventListenerInterfaceList;
        for (int index = this.list_GeographicMapCellPositionEventHandler.size(); --index >= 0; ) {
            try {
                MiniMapLayer@ miniMapLayer = cast<MiniMapLayer>(this.list_GeographicMapCellPositionEventHandler.get(index));
                miniMapLayer.onRemoveGeographicMapCellPositionEvent(cast<GeographicMapCellPositionEvent>(eventObject));
            } catch {
                Throwable@ jex1 = jcatch();
                if (cast<Exception>(jex1) !is null) {
                    Exception@ e = cast<Exception>(jex1);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings::getInstance().FIRE_EVENT, e);
                }
                else { jthrow(jex1); }
            }
        }
        EventListenerInterface@ eventListenerInterface;
        GeographicMapCellPositionEventListenerInterface@ geographicMapCellPositionEventListenerInterface;
        int size = list.size();
        for (int index = 0; index < size; index++) {
            try {
                @eventListenerInterface = cast<EventListenerInterface>(list.get(index));
                @geographicMapCellPositionEventListenerInterface = (cast<GeographicMapCellPositionEventListenerInterface>(eventListenerInterface));
                geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent(cast<GeographicMapCellPositionEvent>(eventObject));
            } catch {
                Throwable@ jex2 = jcatch();
                if (cast<Exception>(jex2) !is null) {
                    Exception@ e = cast<Exception>(jex2);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings::getInstance().FIRE_EVENT, e);
                }
                else { jthrow(jex2); }
            }
        }
    }
    

    void process(AllBinaryEventObject@ eventObject, EventListenerInterface@ eventListenerInterface)
    {
        GeographicMapCellPositionEventListenerInterface@ geographicMapCellPositionEventListenerInterface = (cast<GeographicMapCellPositionEventListenerInterface>(eventListenerInterface));
        geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent(cast<GeographicMapCellPositionEvent>(eventObject));
    }
}

namespace GeographicMapCellPositionEventHandler
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GeographicMapCellPositionEventHandler().jinit_GeographicMapCellPositionEventHandler();
    }

    GeographicMapCellPositionEventHandler@ jcell_instance;
    GeographicMapCellPositionEventHandler@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GeographicMapCellPositionEventHandler@ value) property { jclinit(); @jcell_instance = value; }
    

    GeographicMapCellPositionEventHandler@ getInstance()
    {
        return GeographicMapCellPositionEventHandler::instance;
    }
}

