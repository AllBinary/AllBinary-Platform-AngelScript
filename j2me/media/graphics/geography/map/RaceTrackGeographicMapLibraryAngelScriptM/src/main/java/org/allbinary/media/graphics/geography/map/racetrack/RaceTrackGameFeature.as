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

class RaceTrackGameFeature : GameFeature
{
    

    RaceTrackGameFeature@ jinit_RaceTrackGameFeature(string name)
    {
        this.jinit_GameFeature(name);
        return this;
    }
}

namespace RaceTrackGameFeature
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_MINI_MAP = RaceTrackGameFeature().jinit_RaceTrackGameFeature("Mini Map");
        @jcell_AUTO_FINISH_AI = RaceTrackGameFeature().jinit_RaceTrackGameFeature("Auto Finish AI");
    }

    GameFeature@ jcell_MINI_MAP;
    GameFeature@ get_MINI_MAP() property { jclinit(); return jcell_MINI_MAP; }
    void set_MINI_MAP(GameFeature@ value) property { jclinit(); @jcell_MINI_MAP = value; }

    GameFeature@ jcell_AUTO_FINISH_AI;
    GameFeature@ get_AUTO_FINISH_AI() property { jclinit(); return jcell_AUTO_FINISH_AI; }
    void set_AUTO_FINISH_AI(GameFeature@ value) property { jclinit(); @jcell_AUTO_FINISH_AI = value; }
}

