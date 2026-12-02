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

class UpgradableWideRTSLayerPaintable : RTSLayerCompositePaintable
{
    string cost_UpgradableWideRTSLayerPaintable;

    // Java field initializers run after the super constructor
    void jfields_UpgradableWideRTSLayerPaintable()
    {
    this.cost_UpgradableWideRTSLayerPaintable = StringUtil::getInstance().EMPTY_STRING;
    }
    

    UpgradableWideRTSLayerPaintable@ jinit_UpgradableWideRTSLayerPaintable(UpgradableRTSLayerHudPaintable@ upgradableRTSLayerHudPaintable)
    {
        this.jinit_RTSLayerCompositePaintable(upgradableRTSLayerHudPaintable);
        this.jfields_UpgradableWideRTSLayerPaintable();
        return this;
    }
    

    void update(RTSLayer@ rtsLayer)
    {
        RTSLayerCompositePaintable::update(rtsLayer);
        this.setCost(StringMaker().jinit_StringMaker().append(this.getUpgradeCost()).append(CommonSeps::getInstance().SPACE).append(this.getDownGradeCost()).toString());
    }
    

    void paint(Graphics@ graphics)
    {
        graphics.drawString(this.getCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
    }
    

    void setCost(string cost)
    {
        this.cost_UpgradableWideRTSLayerPaintable = cost;
    }
    

    string getCost()
    {
        return this.cost_UpgradableWideRTSLayerPaintable;
    }
}

