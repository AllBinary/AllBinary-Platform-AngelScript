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
class BasePathFinderGraphVisitor : PathFinderGraphVisitorBase
{
    BasicGeographicMap@ geographicMapInterface;
    int edgeMinimum;
    int minPathWeight;
    int maxPathWeight;
    

    BasePathFinderGraphVisitor@ jinit_BasePathFinderGraphVisitor(BasicGeographicMap@ geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight)
    {
        this.jinit_PathFinderGraphVisitorBase();
        @this.geographicMapInterface = geographicMapInterface;
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
        return this;
    }
    

    void visit(JObject@ graph, BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList)
    {
    }
    

    void fixPath(BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList, BasicArrayList@ pathList)
    {
        PathFindingNode@ startPathFindingNode;
        for (int index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            @startPathFindingNode = cast<PathFindingNode>(startPathFindingNodeList.get(index));
            pathList.remove(startPathFindingNode.geographicMapCellPosition);
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
        }
    }
    

    bool isValid(JObject@ graphPath)
    {
        return false;
    }
    

    string getInvalidReason(JObject@ graphPath)
    {
        return StringUtil::getInstance().EMPTY_STRING;
    }
}

