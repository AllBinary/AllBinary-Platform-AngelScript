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
class PathFinderGraphHackVisitor : BasePathFinderGraphVisitor
{
    

    PathFinderGraphHackVisitor@ jinit_PathFinderGraphHackVisitor(BasicGeographicMap@ geographicMapInterface, int edgeMinimum, int minPathWeight, int maxPathWeight)
    {
        this.jinit_BasePathFinderGraphVisitor(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight);
        return this;
    }
    

    void visit(JObject@ graph, BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList)
    {
        this.fixStart(graph, startPathFindingNodeList);
        this.fixEnd(graph, endPathFindingNodeList);
        this.fixOverPassEdges(graph);
    }
    

    void fixStart(JObject@ graph, BasicArrayList@ startPathFindingNodeList)
    {
    }
    

    void fixEnd(JObject@ graph, BasicArrayList@ endPathFindingNodeList)
    {
    }
    

    void fixOverPassEdges(JObject@ graph)
    {
    }
    

    void fixPath(BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList, BasicArrayList@ pathList)
    {
    }
    

    void removeOverPassEdges(BasicArrayList@ pathList)
    {
    }
    

    bool isValid(JObject@ graphPath)
    {
        return false;
    }
}

