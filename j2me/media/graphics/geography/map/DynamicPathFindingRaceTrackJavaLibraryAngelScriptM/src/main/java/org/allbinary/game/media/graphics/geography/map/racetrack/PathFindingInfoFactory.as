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
    int MAX_DIRECTIONS_PathFindingInfoFactory;
    PathFindingInfo@ pathFindingInfo_PathFindingInfoFactory;
    BasicGeographicMapGraph@ basicGeographicMapGraph_PathFindingInfoFactory;
    BasicGeographicMapPathFinder@ basicGeographicMapPathFinder_PathFindingInfoFactory;
    PathFinderGraphVisitorFactoryBase@ pathFinderGraphVisitorFactoryInterface_PathFindingInfoFactory;

    // Java field initializers run after the super constructor
    void jfields_PathFindingInfoFactory()
    {
    this.MAX_DIRECTIONS_PathFindingInfoFactory = 4;
    
    
    
    
    }
    

    PathFindingInfoFactory@ jinit_PathFindingInfoFactory(PathFinderGraphVisitorFactoryBase@ pathFinderGraphVisitorFactoryInterface, int max)
    {
        this.jinit_BasePathFindingInfoFactory();
        this.jfields_PathFindingInfoFactory();
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        PreLogUtil::put("Using Dynamic Path Finding", this, commonStrings.GET_INSTANCE);
        @this.basicGeographicMapPathFinder_PathFindingInfoFactory = BasicGeographicMapPathFinder().jinit_BasicGeographicMapPathFinder(max);
        @this.pathFindingInfo_PathFindingInfoFactory = PathFindingInfo().jinit_PathFindingInfo(PathFindingNodeCostInfoFactory().jinit_PathFindingNodeCostInfoFactory(max), BasicArrayListS().jinit_BasicArrayListS(1), BasicArrayListS().jinit_BasicArrayListS(1));
        @this.basicGeographicMapGraph_PathFindingInfoFactory = BasicGeographicMapGraph().jinit_BasicGeographicMapGraph(cast<PathFindingNodeCostInfoFactory>(this.pathFindingInfo_PathFindingInfoFactory.getPathFindingNodeCostInfoFactoryInterface()));
        @this.pathFinderGraphVisitorFactoryInterface_PathFindingInfoFactory = pathFinderGraphVisitorFactoryInterface;
        return this;
    }
    

    PathFindingInfo@ getInstancePathFindingInfo(BasicGeographicMap@ geographicMapInterface, int[]@[]@ mapArray)
    {
        PathFindingInfo@ pathFindingInfo = PathFindingInfo().jinit_PathFindingInfo(this.pathFindingInfo_PathFindingInfoFactory.getPathFindingNodeCostInfoFactoryInterface(), BasicArrayListS().jinit_BasicArrayListS(1), BasicArrayListS().jinit_BasicArrayListS(1));
        RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance().init();
        this.init(geographicMapInterface, pathFindingInfo, mapArray);
        this.basicGeographicMapPathFinder_PathFindingInfoFactory.init(geographicMapInterface, this.basicGeographicMapGraph_PathFindingInfoFactory, this.pathFinderGraphVisitorFactoryInterface_PathFindingInfoFactory.getInstance(geographicMapInterface));
        pathFindingInfo.setPathFinder(this.basicGeographicMapPathFinder_PathFindingInfoFactory);
        return pathFindingInfo;
    }
    

    void init(BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int[]@[]@ mapArray)
    {
        BasePathFindingInfoFactory::init(geographicMapInterface, pathFindingInfo, mapArray);
        this.buildPathFindingNodes(geographicMapInterface, pathFindingInfo, mapArray);
    }
    

    void buildPathFindingNodesForCellPosition(BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int[]@[]@ mapArray, GeographicMapCellPosition@ cellPosition)
    {
        BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        int cellTypeId = mapArray[cellPosition.getRow()][cellPosition.getColumn()];
        GeographicMapCellType@ geographicMapCellType = GeographicMapCellTypeFactory::getInstance().get(geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId));
        RaceTrackGeographicMapCellType@ raceTrackGeographicMapCellType = cast<RaceTrackGeographicMapCellType>(geographicMapCellType);
        AllBinaryTiledLayer@ allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        PathFindingNodeCostInfoFactoryBase@ pathFindingNodeCostInfoFactoryInterface = pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface();
        BasicGeographicMapUtil@ basicGeographicMapUtil = BasicGeographicMapUtil::getInstance();
        int row = 0;
        int column = 0;
        GeographicMapCellPosition@ goingToGeographicMapCellPosition;
        int costFromStart = 0;
        int costToEnd = 0;
        for (int index = 0; index < this.MAX_DIRECTIONS_PathFindingInfoFactory; index++) {
            row = basicGeographicMapUtil.getBorderingRow(index, cellPosition);
            column = basicGeographicMapUtil.getBorderingColumn(index, cellPosition);
            if (row < allBinaryTiledLayer.getRows() && column < allBinaryTiledLayer.getColumns() && row >= 0 && column >= 0) {
                @goingToGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row);
                costFromStart = raceTrackGeographicMapCellType.getTravelCost();
                costToEnd = costFromStart;
                pathFindingNodeCostInfoFactoryInterface.create(geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd);
            }
        }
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
        
    }

    PathFindingInfoFactory@ jcell_instance;
    PathFindingInfoFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(PathFindingInfoFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    PathFindingInfoFactory@ getInstance()
    {
        return PathFindingInfoFactory::instance;
    }
    

    void initMax(int max)
    {
        @PathFindingInfoFactory::instance = PathFindingInfoFactory().jinit_PathFindingInfoFactory(SimplePathFinderGraphVisitorFactory().jinit_SimplePathFinderGraphVisitorFactory(1, 1, Integer::MAX_VALUE), max);
    }
}

