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

class FinalPositionRaceTrackFactory : JObjectBase
{
    

    FinalPositionRaceTrackFactory@ jinit_FinalPositionRaceTrackFactory()
    {
        return this;
    }
}

namespace FinalPositionRaceTrackFactory
{
    const int FIRST_POSITION = 1;

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        
        jcell_index = FinalPositionRaceTrackFactory::FIRST_POSITION;
    }

    int jcell_index;
    int get_index() property { jclinit(); return jcell_index; }
    void set_index(int value) property { jclinit(); jcell_index = value; }
    int jpostAdd_index(int delta) { jclinit(); int old = jcell_index; jcell_index = int(old + delta); return old; }
    

    int getInstance()
    {
        return FinalPositionRaceTrackFactory::jpostAdd_index(1);
    }
    

    void reset()
    {
        FinalPositionRaceTrackFactory::index = FinalPositionRaceTrackFactory::FIRST_POSITION;
    }
}

