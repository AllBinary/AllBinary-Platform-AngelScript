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

class GeographicMapCellPositionEventUtil : JObjectBase
{
    GeographicMapCellPositionEvent@ geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil;
    GeographicMapCellPositionEventHandler@ geographicMapCellPositionEventHandler_GeographicMapCellPositionEventUtil;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellPositionEventUtil()
    {
    
    @this.geographicMapCellPositionEventHandler_GeographicMapCellPositionEventUtil = GeographicMapCellPositionEventHandler::getInstance();
    }
    

    GeographicMapCellPositionEventUtil@ jinit_GeographicMapCellPositionEventUtil(JObject@ anyType)
    {
        this.jfields_GeographicMapCellPositionEventUtil();
        @this.geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil = GeographicMapCellPositionEvent().jinit_GeographicMapCellPositionEvent(anyType, CellPositionFactory::getInstance().NONE);
        return this;
    }
    

    void update(GeographicMapCellPositionTracking@ geographicMapCellPositionTracking)
    {
        this.geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition());
        this.geographicMapCellPositionEventHandler_GeographicMapCellPositionEventUtil.fireEvent(this.geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil);
    }
    

    void remove(GeographicMapCellPositionTracking@ geographicMapCellPositionTracking)
    {
        this.geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition());
        this.geographicMapCellPositionEventHandler_GeographicMapCellPositionEventUtil.fireRemoveEvent(this.geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil);
    }
}

