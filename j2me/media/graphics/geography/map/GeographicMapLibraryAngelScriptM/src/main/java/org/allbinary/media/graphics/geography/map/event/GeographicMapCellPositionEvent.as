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

class GeographicMapCellPositionEvent : AllBinaryEventObject
{
    CellPosition@ geographicMapCellPosition_GeographicMapCellPositionEvent;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellPositionEvent()
    {
    @this.geographicMapCellPosition_GeographicMapCellPositionEvent = CellPositionFactory::getInstance().NONE;
    }
    

    GeographicMapCellPositionEvent@ jinit_GeographicMapCellPositionEvent(JObject@ anyType, CellPosition@ geographicMapCellPosition)
    {
        this.jinit_AllBinaryEventObject(anyType);
        this.jfields_GeographicMapCellPositionEvent();
        @this.geographicMapCellPosition_GeographicMapCellPositionEvent = geographicMapCellPosition;
        return this;
    }
    

    void init(JObject@ anyType)
    {
        this.setSource(anyType);
    }
    

    void setGeographicMapCellPosition(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        @this.geographicMapCellPosition_GeographicMapCellPositionEvent = geographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getGeographicMapCellPosition()
    {
        return cast<GeographicMapCellPosition>(this.geographicMapCellPosition_GeographicMapCellPositionEvent);
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("CellPositionEvent: ");
        stringBuffer.append("\nGeographicMapCellPosition: ");
        stringBuffer.append(StringUtil::getInstance().toString(this.getGeographicMapCellPosition()));
        return stringBuffer.toString();
    }
}

