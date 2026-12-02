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

//1.4.2
class PathFindingInfoFactory : BasePathFindingInfoFactory
{
    PathFindingInfo@ pathFindingInfo_PathFindingInfoFactory;
    PathFinder@ pathFinder_PathFindingInfoFactory;
    

    PathFindingInfoFactory@ jinit_PathFindingInfoFactory()
    {
        this.jinit_BasePathFindingInfoFactory();
        @this.pathFindingInfo_PathFindingInfoFactory = PathFindingInfo().jinit_PathFindingInfo(PathFindingNodeCostInfoFactory().jinit_PathFindingNodeCostInfoFactory(PathFindingInfoFactory::MAX), BasicArrayListS().jinit_BasicArrayListS(1), BasicArrayListS().jinit_BasicArrayListS(1));
        @this.pathFinder_PathFindingInfoFactory = PathFinder().jinit_PathFinder();
        return this;
    }
    

    PathFindingInfo@ getInstancePathFindingInfo(BasicGeographicMap@ geographicMapInterface, int[]@[]@ mapArray)
    {
        PathFindingInfo@ pathFindingInfo = PathFindingInfo().jinit_PathFindingInfo(this.pathFindingInfo_PathFindingInfoFactory.getPathFindingNodeCostInfoFactoryInterface(), BasicArrayListS().jinit_BasicArrayListS(1), BasicArrayListS().jinit_BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance().init();
        this.init(geographicMapInterface, pathFindingInfo, mapArray);
        this.pathFinder_PathFindingInfoFactory.init(geographicMapInterface);
        pathFindingInfo.setPathFinder(this.pathFinder_PathFindingInfoFactory);
        return pathFindingInfo;
    }
    

    void init(BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int[]@[]@ mapArray)
    {
        BasePathFindingInfoFactory::init(geographicMapInterface, pathFindingInfo, mapArray);
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray);
    }
    

    void buildPathFindingNodesForCellPosition(BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int[]@[]@ mapArray, GeographicMapCellPosition@ cellPosition)
    {
    }
    

    void buildPathFindingNodes(BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int[]@[]@ mapArray)
    {
        BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer@ allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int totalColumns = allBinaryTiledLayer.getColumns();
        int totalRows = allBinaryTiledLayer.getRows();
        for (int column = 0; column < totalColumns; column++) {
            for (int row = 0; row < totalRows; row++) {
                this.buildPathFindingNodesForCellPosition(geographicMapInterface, pathFindingInfo, mapArray, geographicMapCellPositionFactory.getAt(column, row));
            }
        }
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
        jcell_MAX = 32768;
    }

    PathFindingInfoFactory@ jcell_instance;
    PathFindingInfoFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(PathFindingInfoFactory@ value) property { jclinit(); @jcell_instance = value; }

    int jcell_MAX;
    int get_MAX() property { jclinit(); return jcell_MAX; }
    void set_MAX(int value) property { jclinit(); jcell_MAX = value; }
    int jpostAdd_MAX(int delta) { jclinit(); int old = jcell_MAX; jcell_MAX = int(old + delta); return old; }
    

    PathFindingInfoFactory@ getInstance()
    {
        return PathFindingInfoFactory::instance;
    }
    

    void initMax(int max)
    {
        PathFindingInfoFactory::MAX = max;
    }
}

