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

class PathFindingInfo : JObjectBase, PathFindingInfoInterface
{
    GeographicPathFinderBase@ pathFinder_PathFindingInfo;
    BasicArrayList@ startPathFindingNodeList_PathFindingInfo;
    BasicArrayList@ endPathFindingNodeList_PathFindingInfo;
    PathFindingNodeCostInfoFactoryBase@ pathFindingNodeCostInfoFactoryInterface_PathFindingInfo;

    // Java field initializers run after the super constructor
    void jfields_PathFindingInfo()
    {
    @this.pathFinder_PathFindingInfo = GeographicPathFinderBase::NULL_GEOGRAPHIC_PATH_FINDER_BASE;
    
    
    
    }
    

    PathFindingInfo@ jinit_PathFindingInfo(PathFindingNodeCostInfoFactoryBase@ pathFindingNodeCostInfoFactoryInterface, BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList)
    {
        this.jfields_PathFindingInfo();
        @this.pathFindingNodeCostInfoFactoryInterface_PathFindingInfo = pathFindingNodeCostInfoFactoryInterface;
        @this.startPathFindingNodeList_PathFindingInfo = startPathFindingNodeList;
        @this.endPathFindingNodeList_PathFindingInfo = endPathFindingNodeList;
        return this;
    }
    

    BasicArrayList@ getStartPathFindingNodeList()
    {
        return this.startPathFindingNodeList_PathFindingInfo;
    }
    

    BasicArrayList@ getEndPathFindingNodeList()
    {
        return this.endPathFindingNodeList_PathFindingInfo;
    }
    

    GeographicPathFinderBase@ getPathFinder()
    {
        return this.pathFinder_PathFindingInfo;
    }
    

    void addStartPathFindingNode(PathFindingNode@ startPathFindingNode)
    {
        this.startPathFindingNodeList_PathFindingInfo.add(startPathFindingNode);
    }
    

    void addEndPathFindingNode(PathFindingNode@ endPathFindingNode)
    {
        this.endPathFindingNodeList_PathFindingInfo.add(endPathFindingNode);
    }
    

    void setPathFinder(GeographicPathFinderBase@ pathFinder)
    {
        @this.pathFinder_PathFindingInfo = pathFinder;
    }
    

    PathFindingNodeCostInfoFactoryBase@ getPathFindingNodeCostInfoFactoryInterface()
    {
        return this.pathFindingNodeCostInfoFactoryInterface_PathFindingInfo;
    }
}

namespace PathFindingInfo
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_PATH_FINDING_INFO = PathFindingInfo().jinit_PathFindingInfo(PathFindingNodeCostInfoFactoryBase::NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, BasicArrayListUtil::getInstance().getImmutableInstance(), BasicArrayListUtil::getInstance().getImmutableInstance());
    }

    PathFindingInfo@ jcell_NULL_PATH_FINDING_INFO;
    PathFindingInfo@ get_NULL_PATH_FINDING_INFO() property { jclinit(); return jcell_NULL_PATH_FINDING_INFO; }
    void set_NULL_PATH_FINDING_INFO(PathFindingInfo@ value) property { jclinit(); @jcell_NULL_PATH_FINDING_INFO = value; }
}

