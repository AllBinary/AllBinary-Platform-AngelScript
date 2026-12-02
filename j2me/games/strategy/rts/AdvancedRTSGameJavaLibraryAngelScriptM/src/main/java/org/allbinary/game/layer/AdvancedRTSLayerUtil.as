/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

class AdvancedRTSLayerUtil : JObjectBase
{

    AdvancedRTSLayerUtil@ jinit_AdvancedRTSLayerUtil()
    {
        return this;
    }
    

    ABHashtable@ createFakeRTSLayerHashtable(BaseRaceTrackGeographicMap@ baseRaceTrackGeographicMap)
    {
        ABHashtable@ hashtable = RTSLayerUtil::getInstance().createFakeRTSLayerHashtable(baseRaceTrackGeographicMap);
        hashtable.put(WorkWaypoint::ID, SmallIntegerSingletonFactory::getInstance().getAt(50));
        return hashtable;
    }
}

namespace AdvancedRTSLayerUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = AdvancedRTSLayerUtil().jinit_AdvancedRTSLayerUtil();
    }

    AdvancedRTSLayerUtil@ jcell_instance;
    AdvancedRTSLayerUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(AdvancedRTSLayerUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    AdvancedRTSLayerUtil@ getInstance()
    {
        return AdvancedRTSLayerUtil::instance;
    }
}

