/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

class PathFindingNodeCostInfoFactoryBase : JObjectBase, PathFindingNodeCostInfoFactoryBaseInterface
{

    PathFindingNodeCostInfoFactoryBase@ jinit_PathFindingNodeCostInfoFactoryBase()
    {
        return this;
    }
    

    void create(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ comingFromGeographicMapCellPosition, GeographicMapCellPosition@ geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    int64 getTotalCost(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ comingFromGeographicMapCellPosition, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
}

namespace PathFindingNodeCostInfoFactoryBase
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = PathFindingNodeCostInfoFactoryBase().jinit_PathFindingNodeCostInfoFactoryBase();
    }

    PathFindingNodeCostInfoFactoryBase@ jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE;
    PathFindingNodeCostInfoFactoryBase@ get_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE() property { jclinit(); return jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE; }
    void set_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(PathFindingNodeCostInfoFactoryBase@ value) property { jclinit(); @jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = value; }
}

