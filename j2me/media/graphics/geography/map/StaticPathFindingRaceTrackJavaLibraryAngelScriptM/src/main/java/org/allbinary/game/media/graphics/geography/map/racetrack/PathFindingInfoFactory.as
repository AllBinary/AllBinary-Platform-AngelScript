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
// package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFindingInfoFactory : BasePathFindingInfoFactory
{
    

    PathFindingInfoFactory@ jinit_PathFindingInfoFactory()
    {
        this.jinit_BasePathFindingInfoFactory();
        return this;
    }
    

    PathFindingInfo@ getInstancePathFindingInfo(BasicGeographicMap@ geographicMapInterface, int[]@[]@ graphArray)
    {
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        PreLogUtil::put(commonStrings.START, this, commonStrings.GET_INSTANCE);
        PathFindingInfo@ pathFindingInfo = PathFindingInfo().jinit_PathFindingInfo(PathFindingNodeCostInfoFactoryBase().jinit_PathFindingNodeCostInfoFactoryBase(), BasicArrayListS().jinit_BasicArrayListS(1), BasicArrayListS().jinit_BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance().init();
        this.init(geographicMapInterface, pathFindingInfo, graphArray);
        return pathFindingInfo;
    }
}

namespace PathFindingInfoFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = PathFindingInfoFactory().jinit_PathFindingInfoFactory();
    }

    PathFindingInfoFactory@ jcell_instance;
    PathFindingInfoFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(PathFindingInfoFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    PathFindingInfoFactory@ getInstance()
    {
        return PathFindingInfoFactory::instance;
    }
}

