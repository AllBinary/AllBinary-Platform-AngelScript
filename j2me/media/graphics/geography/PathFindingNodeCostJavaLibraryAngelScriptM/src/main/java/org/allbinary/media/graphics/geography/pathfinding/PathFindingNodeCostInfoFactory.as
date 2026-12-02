/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2006 AllBinary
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

class PathFindingNodeCostInfoFactory : PathFindingNodeCostInfoFactoryBase
{
    PathFindingNodeCostInfo@[]@[]@ pathFindingNodeCostInfoAdjacencyList_PathFindingNodeCostInfoFactory;
    

    PathFindingNodeCostInfoFactory@ jinit_PathFindingNodeCostInfoFactory(int max)
    {
        this.jinit_PathFindingNodeCostInfoFactoryBase();
        @this.pathFindingNodeCostInfoAdjacencyList_PathFindingNodeCostInfoFactory = PathFindingNodeCostInfoFactory::jnewArray2_PathFindingNodeCostInfo(max, max);
        return this;
    }
    

    void create(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ goingToGeographicMapCellPosition, GeographicMapCellPosition@ geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
    {
        this.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd);
    }
    

    PathFindingNodeCostInfo@ getInstance(GeographicMapCellPosition@ goingToGeographicMapCellPosition, GeographicMapCellPosition@ geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
    {
        PathFindingNodeCostInfo@ pathFindingNodeCostInfo = this.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition);
        if (pathFindingNodeCostInfo is null) {
            @pathFindingNodeCostInfo = PathFindingNodeCostInfo().jinit_PathFindingNodeCostInfo(costFromStart, costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
            @this.pathFindingNodeCostInfoAdjacencyList_PathFindingNodeCostInfoFactory[geographicMapCellPosition.getId()][goingToGeographicMapCellPosition.getId()] = pathFindingNodeCostInfo;
        } else {
            pathFindingNodeCostInfo.setCostFromStart(costFromStart);
            pathFindingNodeCostInfo.setCostToEnd(costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost();
        }
        return pathFindingNodeCostInfo;
    }
    

    PathFindingNodeCostInfo@ getInstance(GeographicMapCellPosition@ goingToFromGeographicMapCellPosition, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        return this.pathFindingNodeCostInfoAdjacencyList_PathFindingNodeCostInfoFactory[geographicMapCellPosition.getId()][goingToFromGeographicMapCellPosition.getId()];
    }
    

    int64 getTotalCost(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ comingFromGeographicMapCellPosition, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        return this.getInstance(comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP;
    }
}

namespace PathFindingNodeCostInfoFactory
{

    PathFindingNodeCostInfo@[]@[]@ jnewArray2_PathFindingNodeCostInfo(int a, int b)
    {
        PathFindingNodeCostInfo@[]@[]@ result = array<PathFindingNodeCostInfo@[]@>(a);
        for (int i = 0; i < a; i++) { @result[i] = array<PathFindingNodeCostInfo@>(b); }
        return result;
    }
}

