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

class UpgradableRTSLayerHudPaintable : SelectionHudPaintable
{
    string PERCENT_UpgradableRTSLayerHudPaintable;
    CollidableDestroyableDamageableLayer@ rtsLayer_UpgradableRTSLayerHudPaintable;
    int costY;
    int costY1;
    int percentCompleteX2_UpgradableRTSLayerHudPaintable;
    RTSLayerCompositePaintable@ rtsLayerCompositePaintableLateInit_UpgradableRTSLayerHudPaintable;
    int charHeight_UpgradableRTSLayerHudPaintable;
    int charWidth_UpgradableRTSLayerHudPaintable;
    int percentComplete_UpgradableRTSLayerHudPaintable;
    int percentCompleteX_UpgradableRTSLayerHudPaintable;
    uint16[]@ percentCompleteArray_UpgradableRTSLayerHudPaintable;
    int currentTotalDigits_UpgradableRTSLayerHudPaintable;

    // Java field initializers run after the super constructor
    void jfields_UpgradableRTSLayerHudPaintable()
    {
    this.PERCENT_UpgradableRTSLayerHudPaintable = "%";
    @this.rtsLayer_UpgradableRTSLayerHudPaintable = CollidableDestroyableDamageableLayer::getNullInstance();
    
    
    
    
    
    
    
    
    @this.percentCompleteArray_UpgradableRTSLayerHudPaintable = CharArrayFactory::getInstance().getZeroCharArray();
    
    }
    

    UpgradableRTSLayerHudPaintable@ jinit_UpgradableRTSLayerHudPaintable()
    {
        this.jinit_SelectionHudPaintable();
        this.jfields_UpgradableRTSLayerHudPaintable();
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        SelectionHudPaintable::updateMeasurement(graphics);
        Font@ font = graphics.getFont();
        this.charHeight_UpgradableRTSLayerHudPaintable = font.getHeight();
        this.charWidth_UpgradableRTSLayerHudPaintable = MyFontProcessor::defaultCharWidth(font);
    }
    

    void update()
    {
        SelectionHudPaintable::update();
        CommonButtons@ commonButtons = CommonButtons::getInstance();
        this.costY = (this.y + commonButtons.STANDARD_BUTTON_SIZE);
        this.costY1 = (this.y + commonButtons.STANDARD_BUTTON_SIZE - this.charHeight_UpgradableRTSLayerHudPaintable);
        this.percentCompleteX2_UpgradableRTSLayerHudPaintable = this.imageX + commonButtons.STANDARD_BUTTON_SIZE - this.charWidth_UpgradableRTSLayerHudPaintable;
        DisplayInfoSingleton@ displayInfoSingleton = DisplayInfoSingleton::getInstance();
        if (displayInfoSingleton.getLastWidth() > 320) {
            @this.rtsLayerCompositePaintableLateInit_UpgradableRTSLayerHudPaintable = UpgradableWideRTSLayerPaintable().jinit_UpgradableWideRTSLayerPaintable(this);
        } else {
            @this.rtsLayerCompositePaintableLateInit_UpgradableRTSLayerHudPaintable = RTSLayerCompositePaintable().jinit_RTSLayerCompositePaintable(this);
        }
    }
    

    void updateSelectionInfo()
    {
        RTSLayer@ rtsLayer = cast<RTSLayer>(this.getRtsLayer());
        this.rtsLayerCompositePaintableLateInit_UpgradableRTSLayerHudPaintable.update(rtsLayer);
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        this.setName(rtsLayer.getName());
    }
    

    void updateInfo()
    {
        RTSLayer@ rtsLayer = cast<RTSLayer>(this.getRtsLayer());
        this.percentComplete_UpgradableRTSLayerHudPaintable = rtsLayer.getPercentComplete();
        if (this.percentComplete_UpgradableRTSLayerHudPaintable < 10) {
            this.percentCompleteX_UpgradableRTSLayerHudPaintable = 32;
        } else if (this.percentComplete_UpgradableRTSLayerHudPaintable < 100) {
            this.percentCompleteX_UpgradableRTSLayerHudPaintable = 24;
        } else {
            this.percentCompleteX_UpgradableRTSLayerHudPaintable = 16;
        }
        @this.percentCompleteArray_UpgradableRTSLayerHudPaintable = this.getPrimitiveLongUtil().getCharArray(this.percentComplete_UpgradableRTSLayerHudPaintable);
        this.currentTotalDigits_UpgradableRTSLayerHudPaintable = this.getPrimitiveLongUtil().getCurrentTotalDigits();
    }
    

    void paint(Graphics@ graphics)
    {
        SelectionHudPaintable::paint(graphics);
        this.rtsLayerCompositePaintableLateInit_UpgradableRTSLayerHudPaintable.paint(graphics);
        graphics.drawChars(this.percentCompleteArray_UpgradableRTSLayerHudPaintable, 0, this.currentTotalDigits_UpgradableRTSLayerHudPaintable, this.imageX + this.percentCompleteX_UpgradableRTSLayerHudPaintable, this.costY, 0);
        graphics.drawString(this.PERCENT_UpgradableRTSLayerHudPaintable, this.percentCompleteX2_UpgradableRTSLayerHudPaintable, this.costY, 0);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }
    

    void setRtsLayer(RTSLayer@ rtsLayer)
    {
        @this.rtsLayer_UpgradableRTSLayerHudPaintable = rtsLayer;
    }
    

    CollidableDestroyableDamageableLayer@ getRtsLayer()
    {
        return this.rtsLayer_UpgradableRTSLayerHudPaintable;
    }
}

namespace UpgradableRTSLayerHudPaintable
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = UpgradableRTSLayerHudPaintable().jinit_UpgradableRTSLayerHudPaintable();
    }

    UpgradableRTSLayerHudPaintable@ jcell_instance;
    UpgradableRTSLayerHudPaintable@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(UpgradableRTSLayerHudPaintable@ value) property { jclinit(); @jcell_instance = value; }
    

    UpgradableRTSLayerHudPaintable@ getInstance()
    {
        return UpgradableRTSLayerHudPaintable::instance;
    }
}

