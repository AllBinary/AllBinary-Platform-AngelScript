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
// package org.allbinary.media.graphics.geography.pathfinding

class GeographicMapCellPathHistoryInfo : JObjectBase
{
    GeographicMapCellPosition@ previousGeographicMapCellPosition_GeographicMapCellPathHistoryInfo;
    GeographicMapCellPosition@ previousOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo;
    GeographicMapCellPosition@ nextUnvisitedOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo;
    GeographicMapCellPosition@ nextOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo;
    GeographicMapCellPosition@ nextChosenOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellPathHistoryInfo()
    {
    @this.previousGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.previousOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.nextUnvisitedOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.nextOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    @this.nextChosenOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }

    GeographicMapCellPathHistoryInfo@ jinit_GeographicMapCellPathHistoryInfo()
    {
        this.jfields_GeographicMapCellPathHistoryInfo();
        return this;
    }
    

    GeographicMapCellPosition@ getPreviousGeographicMapCellPosition()
    {
        return this.previousGeographicMapCellPosition_GeographicMapCellPathHistoryInfo;
    }
    

    void setPreviousGeographicMapCellPosition(GeographicMapCellPosition@ previousGeographicMapCellPosition)
    {
        @this.previousGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = previousGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getPreviousOnPathGeographicMapCellPosition()
    {
        return this.previousOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo;
    }
    

    void setPreviousOnPathGeographicMapCellPosition(GeographicMapCellPosition@ previousOnPathGeographicMapCellPosition)
    {
        @this.previousOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = previousOnPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getNextUnvisitedOnPathGeographicMapCellPosition()
    {
        return this.nextUnvisitedOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo;
    }
    

    void setNextUnvisitedOnPathGeographicMapCellPosition(GeographicMapCellPosition@ nextUnvisitedOnPathGeographicMapCellPosition)
    {
        @this.nextUnvisitedOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = nextUnvisitedOnPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getNextOnPathGeographicMapCellPosition()
    {
        return this.nextOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo;
    }
    

    void setNextOnPathGeographicMapCellPosition(GeographicMapCellPosition@ nextOnPathGeographicMapCellPosition)
    {
        @this.nextOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = nextOnPathGeographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getNextChosenOnPathGeographicMapCellPosition()
    {
        return this.nextChosenOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo;
    }
    

    void setNextChosenOnPathGeographicMapCellPosition(GeographicMapCellPosition@ nextChosenOnPathGeographicMapCellPosition)
    {
        @this.nextChosenOnPathGeographicMapCellPosition_GeographicMapCellPathHistoryInfo = nextChosenOnPathGeographicMapCellPosition;
    }
}

