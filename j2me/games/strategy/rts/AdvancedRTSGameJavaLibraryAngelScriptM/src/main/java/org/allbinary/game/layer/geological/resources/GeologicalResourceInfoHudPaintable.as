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
// package org.allbinary.game.layer.geological.resources

class GeologicalResourceInfoHudPaintable : WaypointInfoHudPaintable
{
    KeyValueDrawCharArray@ keyvalueDrawString_GeologicalResourceInfoHudPaintable;
    int fontHeight_GeologicalResourceInfoHudPaintable;

    // Java field initializers run after the super constructor
    void jfields_GeologicalResourceInfoHudPaintable()
    {
    
    this.fontHeight_GeologicalResourceInfoHudPaintable = 0;
    }
    

    GeologicalResourceInfoHudPaintable@ jinit_GeologicalResourceInfoHudPaintable()
    {
        this.jinit_WaypointInfoHudPaintable();
        this.jfields_GeologicalResourceInfoHudPaintable();
        @this.keyvalueDrawString_GeologicalResourceInfoHudPaintable = KeyValueDrawCharArray().jinit_KeyValueDrawCharArray(GeologicalResourceInfoHudPaintable::RESOURCES, this.textX);
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        WaypointInfoHudPaintable::updateMeasurement(graphics);
        Font@ font = graphics.getFont();
        this.fontHeight_GeologicalResourceInfoHudPaintable = (2 * font.getHeight());
    }
    

    void updateSelectionInfo()
    {
        WaypointInfoHudPaintable::updateSelectionInfo();
        RTSLayer@ rtsLayer = cast<RTSLayer>(this.rtsLayerP);
        BasicArrayList@ list = rtsLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        int total = 0;
        for (int index = list.size(); --index >= 0; ) {
            GeologicalGeographicMapCellPosition@ geographicMapCellPosition = cast<GeologicalGeographicMapCellPosition>(list.get(index));
            total += geographicMapCellPosition.getGeologicalResource().getTotal();
        }
        this.keyvalueDrawString_GeologicalResourceInfoHudPaintable.update(this.getPrimitiveLongUtil().getCharArray(total), this.getPrimitiveLongUtil().getCurrentTotalDigits());
    }
    

    void paint(Graphics@ graphics)
    {
        WaypointInfoHudPaintable::paint(graphics);
        this.keyvalueDrawString_GeologicalResourceInfoHudPaintable.paint(graphics, (this.y + this.fontHeight_GeologicalResourceInfoHudPaintable));
    }
}

namespace GeologicalResourceInfoHudPaintable
{
    const string RESOURCES = "Resources: ";
}

