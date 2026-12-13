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
// package org.allbinary.media.graphics.geography.pathfinding

class PathFinder : GeographicPathFinderBase
{
    LogUtil@ logUtil;
    BasicArrayListUtil@ basicArrayListUtil_PathFinder;
    MathUtil@ mathUtil_PathFinder;
    ABPriorityQueue@ openPriorityQueue_PathFinder;
    ABHashSet@ closedSet_PathFinder;
    JObject@ geographicMapInterface_PathFinder;
    PathFindingNodeCost@[]@[]@ costArray_PathFinder;

    // Java field initializers run after the super constructor
    void jfields_PathFinder()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.basicArrayListUtil_PathFinder = BasicArrayListUtil::getInstance();
    @this.mathUtil_PathFinder = MathUtil::getInstance();
    @this.openPriorityQueue_PathFinder = ABPriorityQueue().jinit_ABPriorityQueue();
    @this.closedSet_PathFinder = ABHashSet().jinit_ABHashSet();
    @this.geographicMapInterface_PathFinder = NullUtil::getInstance().NULL_OBJECT;
    @this.costArray_PathFinder = PathFindingNodeCost::NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY;
    }

    PathFinder@ jinit_PathFinder()
    {
        this.jinit_GeographicPathFinderBase();
        this.jfields_PathFinder();
        return this;
    }
    

    void init(BasicGeographicMap@ geographicMapInterface)
    {
        @this.geographicMapInterface_PathFinder = geographicMapInterface;
        AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        @this.costArray_PathFinder = PathFinder::jnewArray2_PathFindingNodeCost(tiledLayer.getColumns(), tiledLayer.getRows());
        BasicGeographicMapCellPositionFactory@ basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        PathFindingNodeCost@ node;
        int sizeX = int(this.costArray_PathFinder.length());
        int sizeY = int(this.costArray_PathFinder[0].length());
        for (int column = 0; column < sizeX; column++) {
            for (int row = 0; row < sizeY; row++) {
                GeographicMapCellType@ geographicMapCellType = geographicMapInterface.getCellTypeAt(basicGeographicMapCellPositionFactory.getAt(column, row));
                RaceTrackGeographicMapCellType@ raceTrackGeographicMapCellType = cast<RaceTrackGeographicMapCellType>(geographicMapCellType);
                @node = PathFindingNodeCost().jinit_PathFindingNodeCost(NullUtil::getInstance().NULL_OBJECT, basicGeographicMapCellPositionFactory.getAt(column, row), PathFindingNodeCostInfo().jinit_PathFindingNodeCostInfo(int64(raceTrackGeographicMapCellType.getTravelCost()), int64(-1)));
                @this.costArray_PathFinder[column][row] = node;
            }
        }
    }
    

    BasicArrayList@ searchTotalPath(BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList, int totalPaths)
    {
        try {
            return this.search(cast<PathFindingNode>(startPathFindingNodeList.get(0)), cast<PathFindingNode>(endPathFindingNodeList.get(0)));
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "search", e);
            return this.basicArrayListUtil_PathFinder.getImmutableInstance();
            }
            else { jthrow(jex0); }
        }
        return null;
    }
    

    BasicArrayList@ searchTotalPathN(BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList, int totalPaths, MultipassState@ multipassState)
    {
        if (multipassState.step == 0) {
            multipassState.step++;
        } else if (multipassState.step == 1) {
            this.searchStart(cast<PathFindingNode>(startPathFindingNodeList.get(0)), cast<PathFindingNode>(endPathFindingNodeList.get(0)), multipassState);
        } else if (multipassState.step == 2) {
            return this.searchN(cast<PathFindingNode>(startPathFindingNodeList.get(0)), cast<PathFindingNode>(endPathFindingNodeList.get(0)), multipassState);
        }
        return this.basicArrayListUtil_PathFinder.getImmutableInstance();
    }
    

    BasicArrayList@ search(PathFindingNode@ startPathFindingNode, PathFindingNode@ endPathFindingNode)
    {
        BasicArrayList@ list = this.findPath(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition);
        BasicArrayList@ pathList = BasicArrayListD().jinit_BasicArrayListD();
        pathList.add(list);
        return pathList;
    }
    

    void searchStart(PathFindingNode@ startPathFindingNode, PathFindingNode@ endPathFindingNode, MultipassState@ multipassState)
    {
        this.findPathStart(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
    }
    

    BasicArrayList@ searchN(PathFindingNode@ startPathFindingNode, PathFindingNode@ endPathFindingNode, MultipassState@ multipassState)
    {
        BasicArrayList@ list = this.findPathEnd(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
        if (list is null) {
            return this.basicArrayListUtil_PathFinder.getImmutableInstance();
        }
        BasicArrayList@ pathList = BasicArrayListD().jinit_BasicArrayListD();
        pathList.add(list);
        multipassState.iteration = 0;
        multipassState.step = 0;
        return pathList;
    }
    

    BasicArrayList@ findPath(GeographicMapCellPosition@ start, GeographicMapCellPosition@ target)
    {
        this.openPriorityQueue_PathFinder.clear();
        this.closedSet_PathFinder.clear();
        int64 discoveryCalculation = 0;
        PathFindingNodeCost@ node;
        int targetColumn = target.getColumn();
        int targetRow = target.getRow();
        int sizeX = int(this.costArray_PathFinder.length());
        int sizeY = int(this.costArray_PathFinder[0].length());
        for (int column = 0; column < sizeX; column++) {
            for (int row = 0; row < sizeY; row++) {
                discoveryCalculation = int64(this.mathUtil_PathFinder.abs(column - targetColumn)) + int64(this.mathUtil_PathFinder.abs(row - targetRow));
                @node = this.costArray_PathFinder[column][row];
                node.pathFindingNodeCostInfoP.totalCostP = 0;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            }
        }
        PathFindingNodeCost@ startNode = this.costArray_PathFinder[start.getColumn()][start.getRow()];
        this.openPriorityQueue_PathFinder.add(startNode);
        BasicGeographicMap@ geographicMapInterface = cast<BasicGeographicMap>(this.geographicMapInterface_PathFinder);
        BasicGeographicMapCellPositionFactory@ basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer@ allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        PathFindingNodeCost@ targetNode = this.costArray_PathFinder[target.getColumn()][target.getRow()];
        PathFindingNodeCost@ current;
        do {
            @current = cast<PathFindingNodeCost>(this.openPriorityQueue_PathFinder.poll());
            this.closedSet_PathFinder.add(current);
            if (current.equals(targetNode)) {
                return this.extractPath(start, current);
            }
            PathFindingNodeCost@ neighbor;
            PathFindingNodeCostInfo@ neighborInfo;
            int64 calculatedCost = 0;
            for (int column = current.geographicMapCellPosition.getColumn() - 1; column < current.geographicMapCellPosition.getColumn() + 2; column++) {
                for (int row = current.geographicMapCellPosition.getRow() - 1; row < current.geographicMapCellPosition.getRow() + 2; row++) {
                    if (column > 0 && row > 0 && column < allBinaryTiledLayer.getColumns() && row < allBinaryTiledLayer.getRows() && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row))) {
                        @neighbor = this.costArray_PathFinder[column][row];
                        if (this.closedSet_PathFinder.contains(neighbor)) {
                            continue;
                        }
                        @neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP;
                        if (calculatedCost < neighborInfo.totalCostP || !this.openPriorityQueue_PathFinder.contains(neighbor)) {
                            neighborInfo.totalCostP = calculatedCost;
                            @neighbor.parent = current;
                            if (!this.openPriorityQueue_PathFinder.contains(neighbor)) {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    this.openPriorityQueue_PathFinder.add(neighbor);
                                }
                            }
                        }
                    }
                }
            }
        } while (!this.openPriorityQueue_PathFinder.isEmpty());
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void findPathStart(GeographicMapCellPosition@ start, GeographicMapCellPosition@ target, MultipassState@ multipassState)
    {
        this.openPriorityQueue_PathFinder.clear();
        this.closedSet_PathFinder.clear();
        int64 discoveryCalculation = 0;
        PathFindingNodeCost@ node;
        int targetColumn = target.getColumn();
        int targetRow = target.getRow();
        int sizeX = int(this.costArray_PathFinder.length());
        int sizeY = int(this.costArray_PathFinder[0].length());
        for (int column = 0; column < sizeX; column++) {
            for (int row = 0; row < sizeY; row++) {
                discoveryCalculation = int64(this.mathUtil_PathFinder.abs(column - targetColumn)) + int64(this.mathUtil_PathFinder.abs(row - targetRow));
                @node = this.costArray_PathFinder[column][row];
                node.pathFindingNodeCostInfoP.totalCostP = 0;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            }
        }
        PathFindingNodeCost@ startNode = this.costArray_PathFinder[start.getColumn()][start.getRow()];
        this.openPriorityQueue_PathFinder.add(startNode);
        multipassState.step++;
    }
    

    BasicArrayList@ findPathEnd(GeographicMapCellPosition@ start, GeographicMapCellPosition@ target, MultipassState@ multipassState)
    {
        BasicGeographicMap@ geographicMapInterface = cast<BasicGeographicMap>(this.geographicMapInterface_PathFinder);
        BasicGeographicMapCellPositionFactory@ basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer@ allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        PathFindingNodeCost@ targetNode = this.costArray_PathFinder[target.getColumn()][target.getRow()];
        PathFindingNodeCost@ current;
        int total = 0;
        do {
            @current = cast<PathFindingNodeCost>(this.openPriorityQueue_PathFinder.poll());
            this.closedSet_PathFinder.add(current);
            if (current.equals(targetNode)) {
                return this.extractPath(start, current);
            }
            PathFindingNodeCost@ neighbor;
            PathFindingNodeCostInfo@ neighborInfo;
            int64 calculatedCost = 0;
            for (int column = current.geographicMapCellPosition.getColumn() - 1; column < current.geographicMapCellPosition.getColumn() + 2; column++) {
                for (int row = current.geographicMapCellPosition.getRow() - 1; row < current.geographicMapCellPosition.getRow() + 2; row++) {
                    if (column > 0 && row > 0 && column < allBinaryTiledLayer.getColumns() && row < allBinaryTiledLayer.getRows() && geographicMapInterface.isOnMap(basicGeographicMapCellPositionFactory.getAt(column, row))) {
                        @neighbor = this.costArray_PathFinder[column][row];
                        if (this.closedSet_PathFinder.contains(neighbor)) {
                            continue;
                        }
                        @neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP;
                        if (calculatedCost < neighborInfo.totalCostP || !this.openPriorityQueue_PathFinder.contains(neighbor)) {
                            neighborInfo.totalCostP = calculatedCost;
                            @neighbor.parent = current;
                            if (!this.openPriorityQueue_PathFinder.contains(neighbor)) {
                                if (geographicMapInterface.isOfFourDirections(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    this.openPriorityQueue_PathFinder.add(neighbor);
                                }
                            }
                        }
                    }
                }
            }
            total++;
            if (total > 10) {
                return this.basicArrayListUtil_PathFinder.getImmutableInstance();
            }
        } while (!this.openPriorityQueue_PathFinder.isEmpty());
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicArrayList@ extractPath(GeographicMapCellPosition@ start, PathFindingNodeCost@ current)
    {
        BasicArrayList@ path = BasicArrayListD().jinit_BasicArrayListD();
        while (current.parent !is NullUtil::getInstance().NULL_OBJECT) {
            path.add(current.geographicMapCellPosition);
            @current = cast<PathFindingNodeCost>(current.parent);
        }
        path.add(start);
        this.basicArrayListUtil_PathFinder.reverse(path);
        return path;
    }
}

namespace PathFinder
{

    PathFindingNodeCost@[]@[]@ jnewArray2_PathFindingNodeCost(int a, int b)
    {
        PathFindingNodeCost@[]@[]@ result = array<PathFindingNodeCost@[]@>(a);
        for (int i = 0; i < a; i++) { @result[i] = array<PathFindingNodeCost@>(b); }
        return result;
    }
}

