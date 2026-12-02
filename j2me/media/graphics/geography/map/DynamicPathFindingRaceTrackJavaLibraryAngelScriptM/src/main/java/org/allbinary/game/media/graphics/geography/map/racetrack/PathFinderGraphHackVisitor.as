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

class PathFinderGraphHackVisitor : BasePathFinderGraphVisitor
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_PathFinderGraphHackVisitor()
    {
    @this.logUtil = LogUtil::getInstance();
    }
    

    PathFinderGraphHackVisitor@ jinit_PathFinderGraphHackVisitor(BasicGeographicMap@ geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight)
    {
        this.jinit_BasePathFinderGraphVisitor(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight);
        this.jfields_PathFinderGraphHackVisitor();
        return this;
    }
    

    void visit(SimpleWeightedGraph@ graph, BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList)
    {
        this.fixStart(graph, startPathFindingNodeList);
        this.fixEnd(graph, endPathFindingNodeList);
        this.fixOverPassEdges(graph);
    }
    

    void fixStart(SimpleWeightedGraph@ graph, BasicArrayList@ startPathFindingNodeList)
    {
        BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer@ tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        for (int index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode@ startPathFindingNode = cast<PathFindingNode>(startPathFindingNodeList.get(index));
            GeographicMapCellPosition@ geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
            int column = geographicMapCellPosition.getColumn();
            int row = geographicMapCellPosition.getRow();
            int nextRow = row + 1;
            if (tiledLayer.isOnTileLayer(column, nextRow)) {
                GeographicMapCellPosition@ geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt(column, nextRow);
                graph.removeEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        }
    }
    

    void fixEnd(SimpleWeightedGraph@ graph, BasicArrayList@ endPathFindingNodeList)
    {
        BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer@ tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        for (int index = endPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode@ endPathFindingNode = cast<PathFindingNode>(endPathFindingNodeList.get(index));
            GeographicMapCellPosition@ geographicMapCellPosition = endPathFindingNode.geographicMapCellPosition;
            graph.addVertex(geographicMapCellPosition);
            int column = geographicMapCellPosition.getColumn();
            int row = geographicMapCellPosition.getRow();
            int nextRow = row + 1;
            if (tiledLayer.isOnTileLayer(column, nextRow)) {
                GeographicMapCellPosition@ geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt(column, nextRow);
                graph.addEdge(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        }
    }
    

    void fixOverPassEdges(SimpleWeightedGraph@ graph)
    {
        BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        RaceTrackGeographicMap@ raceTrackGeographicMap = cast<RaceTrackGeographicMap>(this.geographicMapInterface);
        CellPosition@[]@ CellPositionArray = raceTrackGeographicMap.getRaceTrackData().getOverPassGeographicMapCellPositionArray();
        for (int index = int(CellPositionArray.length()) - 1; index >= 0; index--) {
            CellPosition@ overPassGeographicMapCellPosition = CellPositionArray[index];
            this.logUtil.putF("Fixing Over Pass: " + jstr(overPassGeographicMapCellPosition.getColumn()) + ", " + jstr(overPassGeographicMapCellPosition.getRow()), this, "fixOverPassEdges");
            GeographicMapCellPosition@ underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow());
            GeographicMapCellPosition@ rightUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() + 1, overPassGeographicMapCellPosition.getRow());
            GeographicMapCellPosition@ leftUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() - 1, overPassGeographicMapCellPosition.getRow());
            graph.removeEdge(underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.removeEdge(underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
            graph.addVertex(overPassGeographicMapCellPosition);
            graph.addEdge(overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.addEdge(overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
        }
    }
    

    void fixPath(BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList, BasicArrayList@ pathList)
    {
        for (int index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode@ endPathFindingNode = cast<PathFindingNode>(endPathFindingNodeList.get(index));
            PathFindingNode@ startPathFindingNode = cast<PathFindingNode>(startPathFindingNodeList.get(index));
            if (BasicGeographicMapUtil::getInstance().isSameCellPosition(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)) {
                if (pathList.remove(endPathFindingNode.geographicMapCellPosition)) {
                    pathList.remove(startPathFindingNode.geographicMapCellPosition);
                    pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
                }
            }
        }
        this.removeOverPassEdges(pathList);
    }
    

    void removeOverPassEdges(BasicArrayList@ pathList)
    {
        BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory();
        RaceTrackGeographicMap@ raceTrackGeographicMap = cast<RaceTrackGeographicMap>(this.geographicMapInterface);
        CellPosition@[]@ CellPositionArray = raceTrackGeographicMap.getRaceTrackData().getOverPassGeographicMapCellPositionArray();
        for (int index = int(CellPositionArray.length()) - 1; index >= 0; index--) {
            CellPosition@ overPassGeographicMapCellPosition = CellPositionArray[index];
            GeographicMapCellPosition@ underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow());
            int indexOf = pathList.indexOf(overPassGeographicMapCellPosition);
            if (indexOf != -1) {
                pathList.set(indexOf, underPassGeographicMapCellPosition);
            }
        }
    }
    

    bool isValid(GraphPath@ graphPath)
    {
        if (graphPath.getEdgeList().size() > this.edgeMinimum && graphPath.getWeight() < this.maxPathWeight && graphPath.getWeight() > this.minPathWeight) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

