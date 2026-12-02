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

class EmptyRaceRaceTrackGeographicMapCellTypeFactory : RaceTrackGeographicMapCellTypeFactory
{
    

    EmptyRaceRaceTrackGeographicMapCellTypeFactory@ jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory()
    {
        this.jinit_RaceTrackGeographicMapCellTypeFactory();
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        @this.EMPTY_CELL_TYPE = RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType(commonStrings.EMPTY, 0, PathFindingNodeCostInfoData::getInstance().MAX_NODE_COST, 1);
        @this.EASY_CELL_TYPE = RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType("Easy", 19, 1, 0);
        @this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        return this;
    }
}

namespace EmptyRaceRaceTrackGeographicMapCellTypeFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instanceC = EmptyRaceRaceTrackGeographicMapCellTypeFactory().jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory();
    }

    EmptyRaceRaceTrackGeographicMapCellTypeFactory@ jcell_instanceC;
    EmptyRaceRaceTrackGeographicMapCellTypeFactory@ get_instanceC() property { jclinit(); return jcell_instanceC; }
    void set_instanceC(EmptyRaceRaceTrackGeographicMapCellTypeFactory@ value) property { jclinit(); @jcell_instanceC = value; }
    

    EmptyRaceRaceTrackGeographicMapCellTypeFactory@ getInstance()
    {
        return EmptyRaceRaceTrackGeographicMapCellTypeFactory::instanceC;
    }
}

