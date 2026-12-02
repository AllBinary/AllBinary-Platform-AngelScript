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

class RaceTrackRoadsGeographicMapCellHistoryFactory : JObjectBase
{
    

    RaceTrackRoadsGeographicMapCellHistoryFactory@ jinit_RaceTrackRoadsGeographicMapCellHistoryFactory()
    {
        return this;
    }
}

namespace RaceTrackRoadsGeographicMapCellHistoryFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_geographicMapCellHistory = GeographicMapCellHistory().jinit_GeographicMapCellHistory();
    }

    GeographicMapCellHistory@ jcell_geographicMapCellHistory;
    GeographicMapCellHistory@ get_geographicMapCellHistory() property { jclinit(); return jcell_geographicMapCellHistory; }
    void set_geographicMapCellHistory(GeographicMapCellHistory@ value) property { jclinit(); @jcell_geographicMapCellHistory = value; }
    

    GeographicMapCellHistory@ getInstance()
    {
        return RaceTrackRoadsGeographicMapCellHistoryFactory::geographicMapCellHistory;
    }
}

