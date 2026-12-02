/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.waypoint

class WaypointInfoHudPaintable : SelectionHudPaintable
{
    KeyValueDrawString@ keyvalueDrawString_WaypointInfoHudPaintable;
    PathFindingLayerInterface@ rtsLayerP;
    int textLine2Y_WaypointInfoHudPaintable;

    // Java field initializers run after the super constructor
    void jfields_WaypointInfoHudPaintable()
    {
    
    @this.rtsLayerP = NullPathFindingLayer::NULL_PATH_FINDING_LAYER;
    
    }
    

    WaypointInfoHudPaintable@ jinit_WaypointInfoHudPaintable()
    {
        this.jinit_SelectionHudPaintable();
        this.jfields_WaypointInfoHudPaintable();
        @this.keyvalueDrawString_WaypointInfoHudPaintable = KeyValueDrawString().jinit_KeyValueDrawString("Owner: ", this.textX);
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        SelectionHudPaintable::updateMeasurement(graphics);
        Font@ font = graphics.getFont();
        this.textLine2Y_WaypointInfoHudPaintable = (this.y + font.getHeight());
    }
    

    void updateSelectionInfo()
    {
        RTSLayer@ rtsLayer = cast<RTSLayer>(this.rtsLayerP);
        this.setName(rtsLayer.getName());
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        this.keyvalueDrawString_WaypointInfoHudPaintable.update(rtsLayer.getParentLayer().getName());
    }
    

    void setRtsLayer(RTSLayer@ rtsLayer)
    {
        @this.rtsLayerP = rtsLayer;
    }
    

    PathFindingLayerInterface@ getRtsLayer()
    {
        return this.rtsLayerP;
    }
    

    void paint(Graphics@ graphics)
    {
        SelectionHudPaintable::paint(graphics);
        this.keyvalueDrawString_WaypointInfoHudPaintable.paint(graphics, this.textLine2Y_WaypointInfoHudPaintable);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }
}

