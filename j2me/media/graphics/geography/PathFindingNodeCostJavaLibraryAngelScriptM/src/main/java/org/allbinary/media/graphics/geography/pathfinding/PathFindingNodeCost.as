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

class PathFindingNodeCost : PathFindingNode, Comparable
{
    CommonSeps@ commonSeps_PathFindingNodeCost;
    PathFindingNodeCostInfo@ pathFindingNodeCostInfoP;

    // Java field initializers run after the super constructor
    void jfields_PathFindingNodeCost()
    {
    @this.commonSeps_PathFindingNodeCost = CommonSeps::getInstance();
    
    }
    

    PathFindingNodeCost@ jinit_PathFindingNodeCost(JObject@ parent, GeographicMapCellPosition@ geographicMapCellPosition, PathFindingNodeCostInfo@ pathFindingNodeCostInfo)
    {
        this.jinit_PathFindingNode(parent, geographicMapCellPosition);
        this.jfields_PathFindingNodeCost();
        @this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
        if (this.geographicMapCellPosition is null) {
            jthrow(Exception().jinit_Exception("No GeographicMapCellPosition"));
        }
        if (this.getPathFindingNodeCostInfo() is null) {
            jthrow(Exception().jinit_Exception("No PathFindingNodeCostInfo"));
        }
        return this;
    }
    

    PathFindingNodeCostInfo@ getPathFindingNodeCostInfo()
    {
        return this.pathFindingNodeCostInfoP;
    }
    

    void setPathFindingNodeCostInfo(PathFindingNodeCostInfo@ pathFindingNodeCostInfo)
    {
        @this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
    }
    

    int compareTo(PathFindingNodeCost@ pathFindingNodeCost)
    {
        return this.pathFindingNodeCostInfoP.compareTo(pathFindingNodeCost.pathFindingNodeCostInfoP);
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(jClassName(this));
        stringBuffer.append(CommonLabels::getInstance().COLON_SEP);
        stringBuffer.append(this.getPathFindingNodeCostInfo().toString());
        stringBuffer.append(" Path: ");
        stringBuffer.append(this.geographicMapCellPosition.toString());
        PathFindingNode@ pathFindingNode = cast<PathFindingNode>(this.parent);
        while (pathFindingNode !is null) {
            stringBuffer.append(pathFindingNode.geographicMapCellPosition.toString());
            stringBuffer.append(this.commonSeps_PathFindingNodeCost.SPACE);
            @pathFindingNode = cast<PathFindingNode>(pathFindingNode.parent);
        }
        return stringBuffer.toString();
    }

    // Comparable bridge
    int compareTo(JObject@ jother)
    {
        return this.compareTo(cast<PathFindingNodeCost>(jother));
    }
}

namespace PathFindingNodeCost
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = PathFindingNodeCost::jnewArray2_PathFindingNodeCost(0, 0);
    }

    PathFindingNodeCost@[]@[]@ jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY;
    PathFindingNodeCost@[]@[]@ get_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY() property { jclinit(); return jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY; }
    void set_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(PathFindingNodeCost@[]@[]@ value) property { jclinit(); @jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = value; }

    PathFindingNodeCost@[]@[]@ jnewArray2_PathFindingNodeCost(int a, int b)
    {
        PathFindingNodeCost@[]@[]@ result = array<PathFindingNodeCost@[]@>(a);
        for (int i = 0; i < a; i++) { @result[i] = array<PathFindingNodeCost@>(b); }
        return result;
    }
}

