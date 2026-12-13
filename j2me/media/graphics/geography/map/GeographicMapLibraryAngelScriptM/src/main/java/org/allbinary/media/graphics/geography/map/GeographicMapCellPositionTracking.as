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
// package org.allbinary.media.graphics.geography.map

class GeographicMapCellPositionTracking : JObjectBase
{
    GeographicMapCellPosition@ currentGeographicMapCellPosition_GeographicMapCellPositionTracking;
    GeographicMapCellPosition@ previousGeographicMapCellPosition_GeographicMapCellPositionTracking;
    GeographicMapCellPosition@ newGeographicMapCellPosition_GeographicMapCellPositionTracking;
    GeographicMapCellType@ currentCellType_GeographicMapCellPositionTracking;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellPositionTracking()
    {
    @this.currentGeographicMapCellPosition_GeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.previousGeographicMapCellPosition_GeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.newGeographicMapCellPosition_GeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.currentCellType_GeographicMapCellPositionTracking = GeographicMapCellType::NULL_GEOGRAPHIC_MAP_CELL_TYPE;
    }
    

    GeographicMapCellPositionTracking@ jinit_GeographicMapCellPositionTracking()
    {
        this.jfields_GeographicMapCellPositionTracking();
        return this;
    }
    

    GeographicMapCellType@ getCurrentOverCellType(BasicGeographicMap@ geographicMap)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.currentGeographicMapCellPosition_GeographicMapCellPositionTracking;
        if (geographicMapCellPosition !is this.previousGeographicMapCellPosition_GeographicMapCellPositionTracking) {
            @this.currentCellType_GeographicMapCellPositionTracking = geographicMap.getCellTypeAt(geographicMapCellPosition);
        }
        return this.currentCellType_GeographicMapCellPositionTracking;
    }
    

    bool updateStart(AllBinaryGameCanvasInterface@ gameCanvasInterface, AllBinaryLayer@ layer)
    {
        if (cast<JObject>(gameCanvasInterface) !is cast<JObject>(SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(gameCanvasInterface.getLayerManager());
            BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            @this.newGeographicMapCellPosition_GeographicMapCellPositionTracking = geographicMapInterface.getCellPositionAtXY(layer.getXP() + layer.getHalfWidth(), layer.getYP() + layer.getHalfHeight());
            if (this.newGeographicMapCellPosition_GeographicMapCellPositionTracking !is this.currentGeographicMapCellPosition_GeographicMapCellPositionTracking) {
                @this.currentGeographicMapCellPosition_GeographicMapCellPositionTracking = this.newGeographicMapCellPosition_GeographicMapCellPositionTracking;
                return true;
            }
        }
        return false;
    }
    

    bool updateEnd()
    {
        if (this.currentGeographicMapCellPosition_GeographicMapCellPositionTracking !is this.previousGeographicMapCellPosition_GeographicMapCellPositionTracking) {
            @this.previousGeographicMapCellPosition_GeographicMapCellPositionTracking = this.currentGeographicMapCellPosition_GeographicMapCellPositionTracking;
            return true;
        }
        return false;
    }
    

    GeographicMapCellPosition@ getPreviousGeographicMapCellPosition()
    {
        return this.previousGeographicMapCellPosition_GeographicMapCellPositionTracking;
    }
    

    GeographicMapCellPosition@ getCurrentGeographicMapCellPosition()
    {
        return this.currentGeographicMapCellPosition_GeographicMapCellPositionTracking;
    }
}

