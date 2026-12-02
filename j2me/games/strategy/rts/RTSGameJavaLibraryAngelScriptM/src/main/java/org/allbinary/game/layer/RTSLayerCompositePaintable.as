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

class RTSLayerCompositePaintable : Paintable
{
    string upgradeCost_RTSLayerCompositePaintable;
    string downGradeCost_RTSLayerCompositePaintable;
    string UPGRADE_RTSLayerCompositePaintable;
    string DOWNGRADE_RTSLayerCompositePaintable;
    UpgradableRTSLayerHudPaintable@ upgradableRTSLayerHudPaintable;

    // Java field initializers run after the super constructor
    void jfields_RTSLayerCompositePaintable()
    {
    this.upgradeCost_RTSLayerCompositePaintable = StringUtil::getInstance().EMPTY_STRING;
    this.downGradeCost_RTSLayerCompositePaintable = StringUtil::getInstance().EMPTY_STRING;
    this.UPGRADE_RTSLayerCompositePaintable = "Up: $";
    this.DOWNGRADE_RTSLayerCompositePaintable = "Down: $-";
    
    }
    

    RTSLayerCompositePaintable@ jinit_RTSLayerCompositePaintable(UpgradableRTSLayerHudPaintable@ upgradableRTSLayerHudPaintable)
    {
        this.jinit_Paintable();
        this.jfields_RTSLayerCompositePaintable();
        @this.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable;
        return this;
    }
    

    void update(RTSLayer@ rtsLayer)
    {
        if (rtsLayer.isUpgradeable()) {
            this.setUpgradeCost(StringMaker().jinit_StringMaker().append(this.UPGRADE_RTSLayerCompositePaintable).appendint(int(rtsLayer.getUpgradeCost())).toString());
        } else {
            this.setUpgradeCost(StringUtil::getInstance().EMPTY_STRING);
        }
        if (rtsLayer.isDowngradeable()) {
            this.setDownGradeCost(StringMaker().jinit_StringMaker().append(this.DOWNGRADE_RTSLayerCompositePaintable).appendint(rtsLayer.getDowngradeCost()).toString());
        } else {
            this.setDownGradeCost(StringUtil::getInstance().EMPTY_STRING);
        }
    }
    

    void paint(Graphics@ graphics)
    {
        graphics.drawString(this.getDownGradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY1, 0);
        graphics.drawString(this.getUpgradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
    }
    

    void setUpgradeCost(string upgradeCost)
    {
        this.upgradeCost_RTSLayerCompositePaintable = upgradeCost;
    }
    

    string getUpgradeCost()
    {
        return this.upgradeCost_RTSLayerCompositePaintable;
    }
    

    void setDownGradeCost(string downGradeCost)
    {
        this.downGradeCost_RTSLayerCompositePaintable = downGradeCost;
    }
    

    string getDownGradeCost()
    {
        return this.downGradeCost_RTSLayerCompositePaintable;
    }
}

