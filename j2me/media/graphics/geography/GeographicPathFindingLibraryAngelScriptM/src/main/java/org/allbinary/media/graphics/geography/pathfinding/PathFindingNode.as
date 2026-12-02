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

class PathFindingNode : JObjectBase
{
    JObject@ parent;
    GeographicMapCellPosition@ geographicMapCellPosition;

    // Java field initializers run after the super constructor
    void jfields_PathFindingNode()
    {
    @this.parent = NullUtil::getInstance().NULL_OBJECT;
    @this.geographicMapCellPosition = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    PathFindingNode@ jinit_PathFindingNode(JObject@ parent, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        this.jfields_PathFindingNode();
        @this.parent = parent;
        this.setGeographicMapCellPositionP(geographicMapCellPosition);
        if (this.geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            jthrow(Exception().jinit_Exception("No GeographicMapCellPosition"));
        }
        return this;
    }
    

    PathFindingNode@ getParentP()
    {
        return cast<PathFindingNode>(this.parent);
    }
    

    void setGeographicMapCellPositionP(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        @this.geographicMapCellPosition = geographicMapCellPosition;
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(jClassName(this));
        stringBuffer.append(CommonLabels::getInstance().COLON_SEP);
        stringBuffer.append(" Path: ");
        stringBuffer.append(this.geographicMapCellPosition.toString());
        PathFindingNode@ pathFindingNode = this.getParentP();
        while (pathFindingNode !is null) {
            stringBuffer.append(pathFindingNode.geographicMapCellPosition.toString());
            stringBuffer.append(CommonSeps::getInstance().SPACE);
            @pathFindingNode = pathFindingNode.getParentP();
        }
        return stringBuffer.toString();
    }
}

