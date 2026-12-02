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
    

    void visit(SimpleWeightedGraph@ graph, BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList)
    {
    }
    

    void fixPath(BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList, BasicArrayList@ pathList)
    {
        for (int index = startPathFindingNodeList.size() - 1; index >= 0; index--) {
            PathFindingNode@ startPathFindingNode = cast<PathFindingNode>(startPathFindingNodeList.get(index));
            pathList.remove(startPathFindingNode.geographicMapCellPosition);
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition);
        }
    }
    

    bool isValid(GraphPath@ graphPath)
    {
        if (graphPath.getEdgeList().size() > this.edgeMinimum && graphPath.getWeight() < int64(this.maxPathWeight) && graphPath.getWeight() > int64(this.minPathWeight)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    string getInvalidReason(GraphPath@ graphPath)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        if (graphPath.getEdgeList().size() < this.edgeMinimum) {
            stringBuffer.append("Ignoring Small: " + jstr(graphPath.getEdgeList().size()));
        }
        if (graphPath.getWeight() <= int64(this.minPathWeight)) {
            stringBuffer.append(" Low Weighted Path: " + jstr(graphPath.getWeight()));
        }
        if (graphPath.getWeight() >= int64(this.maxPathWeight)) {
            stringBuffer.append(" To High Weighted Path: " + jstr(graphPath.getWeight()));
        }
        return stringBuffer.toString();
    }
}

