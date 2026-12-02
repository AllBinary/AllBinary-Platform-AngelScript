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

class PathFindingNodeCostInfoData : JObjectBase
{
    int MAX_TOTAL_COST;
    int MAX_NODE_COST;

    // Java field initializers run after the super constructor
    void jfields_PathFindingNodeCostInfoData()
    {
    this.MAX_TOTAL_COST = Integer::MAX_VALUE;
    this.MAX_NODE_COST = Integer::MAX_VALUE / 10000;
    }
    

    PathFindingNodeCostInfoData@ jinit_PathFindingNodeCostInfoData()
    {
        this.jfields_PathFindingNodeCostInfoData();
        return this;
    }
}

namespace PathFindingNodeCostInfoData
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = PathFindingNodeCostInfoData().jinit_PathFindingNodeCostInfoData();
    }

    PathFindingNodeCostInfoData@ jcell_instance;
    PathFindingNodeCostInfoData@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(PathFindingNodeCostInfoData@ value) property { jclinit(); @jcell_instance = value; }
    

    PathFindingNodeCostInfoData@ getInstance()
    {
        return PathFindingNodeCostInfoData::instance;
    }
}

