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
// package org.allbinary.game.layer

class RTSLayerEvent : AllBinaryEventObject
{
    PathFindingLayerInterface@ rtsLayer_RTSLayerEvent;

    // Java field initializers run after the super constructor
    void jfields_RTSLayerEvent()
    {
    @this.rtsLayer_RTSLayerEvent = NullPathFindingLayer::NULL_PATH_FINDING_LAYER;
    }
    

    RTSLayerEvent@ jinit_RTSLayerEvent(PathFindingLayerInterface@ rtsLayer)
    {
        this.jinit_AllBinaryEventObject(rtsLayer);
        this.jfields_RTSLayerEvent();
        return this;
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("RTSLayerEvent: \n");
        stringBuffer.append("RTSLayer: ");
        stringBuffer.append(this.getRtsLayer().toString());
        return stringBuffer.toString();
    }
    

    PathFindingLayerInterface@ getRtsLayer()
    {
        return this.rtsLayer_RTSLayerEvent;
    }
    

    void setRtsLayer(PathFindingLayerInterface@ rtsLayer)
    {
        @this.rtsLayer_RTSLayerEvent = rtsLayer;
    }
}

