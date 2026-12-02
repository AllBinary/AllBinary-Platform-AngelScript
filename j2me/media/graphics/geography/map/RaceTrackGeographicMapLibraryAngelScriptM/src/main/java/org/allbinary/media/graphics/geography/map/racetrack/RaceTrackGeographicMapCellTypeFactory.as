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
// package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGeographicMapCellTypeFactory : GeographicMapCellTypeFactory
{
    GeographicMapCellType@ EMPTY_CELL_TYPE;
    GeographicMapCellType@ EASY_CELL_TYPE;
    RaceTrackGeographicMapCellType@ BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ TOP_LEFT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ TOP_RIGHT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ START_LINE_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
    GeographicMapCellType@ FINISH_LINE_ROAD_CELL_TYPE;

    // Java field initializers run after the super constructor
    void jfields_RaceTrackGeographicMapCellTypeFactory()
    {
    @this.EMPTY_CELL_TYPE = GeographicMapCellType().jinit_GeographicMapCellType(0, -1);
    @this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
    
    
    
    
    
    
    
    
    @this.FINISH_LINE_ROAD_CELL_TYPE = GeographicMapCellType::NULL_GEOGRAPHIC_MAP_CELL_TYPE;
    }
    

    RaceTrackGeographicMapCellTypeFactory@ jinit_RaceTrackGeographicMapCellTypeFactory()
    {
        this.jinit_GeographicMapCellTypeFactory();
        this.jfields_RaceTrackGeographicMapCellTypeFactory();
        RaceTrackGeographicMapCellTypes@ raceTrackGeographicMapCellTypes = RaceTrackGeographicMapCellTypes::getInstance();
        @this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
        @this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
        @this.TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE;
        @this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE;
        @this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
        @this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
        @this.START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE;
        @this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        return this;
    }
    

    int getStartType()
    {
        return this.START_LINE_ROAD_CELL_TYPE.getType();
    }
    

    int getEndType()
    {
        return this.FINISH_LINE_ROAD_CELL_TYPE.getType();
    }
    

    int getEmptyType()
    {
        return this.EMPTY_CELL_TYPE.getType();
    }
    

    bool isPath(GeographicMapCellType@ cellType)
    {
        if (cellType !is this.EMPTY_CELL_TYPE && cellType !is this.EASY_CELL_TYPE) {
            return true;
        }
        return false;
    }
}

namespace RaceTrackGeographicMapCellTypeFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instanceC = RaceTrackGeographicMapCellTypeFactory().jinit_RaceTrackGeographicMapCellTypeFactory();
    }

    RaceTrackGeographicMapCellTypeFactory@ jcell_instanceC;
    RaceTrackGeographicMapCellTypeFactory@ get_instanceC() property { jclinit(); return jcell_instanceC; }
    void set_instanceC(RaceTrackGeographicMapCellTypeFactory@ value) property { jclinit(); @jcell_instanceC = value; }
    

    RaceTrackGeographicMapCellTypeFactory@ getInstance()
    {
        return RaceTrackGeographicMapCellTypeFactory::instanceC;
    }
}

