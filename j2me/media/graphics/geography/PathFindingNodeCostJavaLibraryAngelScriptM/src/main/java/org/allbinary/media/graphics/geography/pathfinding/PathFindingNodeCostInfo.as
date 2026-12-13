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

class PathFindingNodeCostInfo : JObjectBase, Comparable
{
    PathFindingNodeCostInfoData@ pathFindingNodeCostInfoData_PathFindingNodeCostInfo;
    int64 costFromStartP;
    int64 costToEndP;
    int64 totalCostP;

    // Java field initializers run after the super constructor
    void jfields_PathFindingNodeCostInfo()
    {
    @this.pathFindingNodeCostInfoData_PathFindingNodeCostInfo = PathFindingNodeCostInfoData::getInstance();
    
    
    
    }
    

    PathFindingNodeCostInfo@ jinit_PathFindingNodeCostInfo(int64 costFromStart, int64 costToGoal)
    {
        this.jfields_PathFindingNodeCostInfo();
        this.costFromStartP = costFromStart;
        this.costToEndP = costToGoal;
        this.setCalculatedTotalCost();
        return this;
    }
    

    void setCostToEnd(int64 costToEnd)
    {
        this.costToEndP = costToEnd;
    }
    

    void setTotalCost(int64 totalCost)
    {
        this.totalCostP = totalCost;
    }
    

    void setCalculatedTotalCost()
    {
        this.totalCostP = this.costFromStartP + this.costToEndP;
        if (this.totalCostP > int64(this.pathFindingNodeCostInfoData_PathFindingNodeCostInfo.MAX_NODE_COST)) {
            jthrow(Exception().jinit_Exception("Max Cost Exceeded"));
        }
    }
    

    void setCostFromStart(int64 cost)
    {
        this.costFromStartP = cost;
    }
    

    void addCostFromStart(int64 cost)
    {
        this.costFromStartP += cost;
    }
    

    int compareTo(PathFindingNodeCostInfo@ pathFindingNodeCostInfo)
    {
        if (this.totalCostP < pathFindingNodeCostInfo.totalCostP) {
            return -1;
        } else if (this.totalCostP > pathFindingNodeCostInfo.totalCostP) {
            return 1;
        }
        return 0;
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(jClassName(this));
        stringBuffer.append(CommonLabels::getInstance().COLON_SEP);
        stringBuffer.append("CostFromStart: ");
        stringBuffer.appendlong(this.costFromStartP);
        stringBuffer.append(" CostToEnd: ");
        stringBuffer.appendlong(this.costToEndP);
        stringBuffer.append(" TotalCost: ");
        stringBuffer.appendlong(this.totalCostP);
        return stringBuffer.toString();
    }

    // Comparable bridge
    int compareTo(JObject@ jother)
    {
        return this.compareTo(cast<PathFindingNodeCostInfo>(jother));
    }
}

