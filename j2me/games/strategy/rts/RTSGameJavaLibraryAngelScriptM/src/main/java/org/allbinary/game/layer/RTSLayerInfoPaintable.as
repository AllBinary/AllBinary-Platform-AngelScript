/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer

class RTSLayerInfoPaintable : InitUpdatePaintable
{
    InitUpdatePaintable@ initUpdatePaintable_RTSLayerInfoPaintable;

    // Java field initializers run after the super constructor
    void jfields_RTSLayerInfoPaintable()
    {
    @this.initUpdatePaintable_RTSLayerInfoPaintable = NullInitUpdatePaintable::getInstance();
    }
    

    RTSLayerInfoPaintable@ jinit_RTSLayerInfoPaintable()
    {
        this.jinit_InitUpdatePaintable();
        this.jfields_RTSLayerInfoPaintable();
        return this;
    }
    

    void update()
    {
        this.initUpdatePaintable_RTSLayerInfoPaintable.update();
    }
    

    void paint(Graphics@ graphics)
    {
        this.initUpdatePaintable_RTSLayerInfoPaintable.paint(graphics);
    }
    

    void updateRTSLayerInfoInit(InitUpdatePaintable@ hudPaintable)
    {
        @this.initUpdatePaintable_RTSLayerInfoPaintable = hudPaintable;
    }
    

    void updateRTSLayerInfoSelection(SelectionHudPaintable@ hudPaintable)
    {
        hudPaintable.updateSelectionInfo();
        @this.initUpdatePaintable_RTSLayerInfoPaintable = hudPaintable;
    }
}

