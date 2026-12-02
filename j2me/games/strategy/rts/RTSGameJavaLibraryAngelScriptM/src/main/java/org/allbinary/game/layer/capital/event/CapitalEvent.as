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
// package org.allbinary.game.layer.capital.event

class CapitalEvent : AllBinaryEventObject
{
    int value_CapitalEvent;
    

    CapitalEvent@ jinit_CapitalEvent(JObject@ anyType)
    {
        this.jinit_AllBinaryEventObject(anyType);
        return this;
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("CapitalEvent: Value: \n");
        stringBuffer.appendint(this.getValue());
        return stringBuffer.toString();
    }
    

    int getValue()
    {
        return this.value_CapitalEvent;
    }
    

    void setValue(int value)
    {
        this.value_CapitalEvent = value;
    }
}

