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

class RaceTrackGeographicMapCellTypes : JObjectBase
{
    RaceTrackGeographicMapCellType@ BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ TOP_LEFT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ TOP_RIGHT_TURN_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ START_LINE_ROAD_CELL_TYPE;
    RaceTrackGeographicMapCellType@ DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
    

    RaceTrackGeographicMapCellTypes@ jinit_RaceTrackGeographicMapCellTypes()
    {
        @this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType("Bottom Left Turn", 1, 1, 0);
        @this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType("Bottom Right Turn", 2, 1, 0);
        @this.TOP_LEFT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType("Top Left Turn", 3, 1, 0);
        @this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType("Top Right Turne", 4, 1, 0);
        @this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType("Horizontal Straight", 5, 1, 0);
        @this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType("Vertical Straight", 6, 1, 0);
        @this.START_LINE_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType("Start Line", 7, 1, 0);
        @this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType("Finish Line", 8, 1, 0);
        return this;
    }
}

namespace RaceTrackGeographicMapCellTypes
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = RaceTrackGeographicMapCellTypes().jinit_RaceTrackGeographicMapCellTypes();
    }

    RaceTrackGeographicMapCellTypes@ jcell_instance;
    RaceTrackGeographicMapCellTypes@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(RaceTrackGeographicMapCellTypes@ value) property { jclinit(); @jcell_instance = value; }
    

    RaceTrackGeographicMapCellTypes@ getInstance()
    {
        return RaceTrackGeographicMapCellTypes::instance;
    }
}

