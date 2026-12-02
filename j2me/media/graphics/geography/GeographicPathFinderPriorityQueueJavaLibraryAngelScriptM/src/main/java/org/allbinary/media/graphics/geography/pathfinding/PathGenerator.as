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

class PathGenerator : JObjectBase, PathGeneratorInterface
{
    

    PathGenerator@ jinit_PathGenerator()
    {
        return this;
    }
    

    void init(JObject@ geographicMapInterface, int totalPaths)
    {
    }
    

    BasicArrayList@ getInstanceNoCache(BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int totalPaths)
    {
        BasicArrayList@ geographicMapCellPositionBasicArrayList = this.create(geographicMapInterface, pathFindingInfo, totalPaths);
        return geographicMapCellPositionBasicArrayList;
    }
    

    BasicArrayList@ createList(BasicGeographicMap@ geographicMapInterface, GeographicMapCellHistory@ geographicMapCellHistory, PathFindingInfo@ pathFindingInfo, int totalPaths)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicArrayList@ create(BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int totalPaths)
    {
        BasicArrayList@ startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList();
        BasicArrayList@ endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList();
        GeographicPathFinderBase@ geographicPathFinderInterface = pathFindingInfo.getPathFinder();
        BasicArrayList@ geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths);
        return geographicMapCellPositionBasicArrayList;
    }
    

    BasicArrayList@ createN(BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int totalPaths, MultipassState@ multipassState)
    {
        BasicArrayList@ startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList();
        BasicArrayList@ endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList();
        GeographicPathFinderBase@ geographicPathFinderInterface = pathFindingInfo.getPathFinder();
        BasicArrayList@ geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState);
        return geographicMapCellPositionBasicArrayList;
    }
    

    bool isValid(BasicArrayList@ pathList, GeographicMapCellHistory@ geographicMapCellHistory)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
}

namespace PathGenerator
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_SINGLETON = PathGenerator().jinit_PathGenerator();
    }

    PathGenerator@ jcell_SINGLETON;
    PathGenerator@ get_SINGLETON() property { jclinit(); return jcell_SINGLETON; }
    void set_SINGLETON(PathGenerator@ value) property { jclinit(); @jcell_SINGLETON = value; }
    

    PathGenerator@ getInstance()
    {
        return PathGenerator::SINGLETON;
    }
}

