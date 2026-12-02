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

class RTSLayerHudPaintable : SelectionHudPaintable
{
    string[]@ weaponProperties_RTSLayerHudPaintable;
    CollidableDestroyableDamageableLayer@ rtsLayer_RTSLayerHudPaintable;
    int costY;
    int costY1;
    int fontHeight_RTSLayerHudPaintable;

    // Java field initializers run after the super constructor
    void jfields_RTSLayerHudPaintable()
    {
    @this.weaponProperties_RTSLayerHudPaintable = StringUtil::getInstance().getArrayInstance();
    @this.rtsLayer_RTSLayerHudPaintable = CollidableDestroyableDamageableLayer::getNullInstance();
    
    
    
    }
    

    RTSLayerHudPaintable@ jinit_RTSLayerHudPaintable()
    {
        this.jinit_SelectionHudPaintable();
        this.jfields_RTSLayerHudPaintable();
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        SelectionHudPaintable::updateMeasurement(graphics);
        Font@ font = graphics.getFont();
        this.fontHeight_RTSLayerHudPaintable = font.getHeight();
        this.costY1 = (this.y + ((int(this.weaponProperties_RTSLayerHudPaintable.length()) + 1) * this.fontHeight_RTSLayerHudPaintable));
        if (!AndroidUtil::isAndroid()) {
            this.costY = this.costY1;
        } else {
            this.costY = (this.y + ((int(this.weaponProperties_RTSLayerHudPaintable.length()) + 2) * this.fontHeight_RTSLayerHudPaintable));
        }
    }
    

    void updateSelectionInfo()
    {
        this.setName(this.getRtsLayer().getName());
        BasicWeaponPart@ partInterface = cast<BasicWeaponPart>(this.getRtsLayer().getPartInterfaceArray()[0]);
        @this.weaponProperties_RTSLayerHudPaintable = partInterface.getWeaponProperties().toStringArray();
        @this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    void paint(Graphics@ graphics)
    {
        SelectionHudPaintable::paint(graphics);
        int size = int(this.weaponProperties_RTSLayerHudPaintable.length());
        for (int index = 0; index < size; index++) {
            graphics.drawString(this.weaponProperties_RTSLayerHudPaintable[index], this.textX, this.y + ((index + 1) * this.fontHeight_RTSLayerHudPaintable), 0);
        }
    }
    

    void setRtsLayer(RTSLayer@ rtsLayer)
    {
        @this.rtsLayer_RTSLayerHudPaintable = rtsLayer;
    }
    

    CollidableDestroyableDamageableLayer@ getRtsLayer()
    {
        return this.rtsLayer_RTSLayerHudPaintable;
    }
}

namespace RTSLayerHudPaintable
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = RTSLayerHudPaintable().jinit_RTSLayerHudPaintable();
    }

    RTSLayerHudPaintable@ jcell_instance;
    RTSLayerHudPaintable@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(RTSLayerHudPaintable@ value) property { jclinit(); @jcell_instance = value; }
    

    RTSLayerHudPaintable@ getInstance()
    {
        return RTSLayerHudPaintable::instance;
    }
}

