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
// package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackStartPointUtil : JObjectBase
{

    RaceTrackStartPointUtil@ jinit_RaceTrackStartPointUtil()
    {
        return this;
    }
}

namespace RaceTrackStartPointUtil
{
    

    GPoint@ get(BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int index)
    {
        BasicArrayList@ list = pathFindingInfo.getStartPathFindingNodeList();
        PathFindingNode@ startPathFindingNode = cast<PathFindingNode>(list.get(index));
        GeographicMapCellPosition@ geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
        GPoint@ point = geographicMapCellPosition.getPoint();
        return PointFactory::getInstance().createXY(point.getX(), point.getY() + geographicMapInterface.getAllBinaryTiledLayer().getHalfCellHeight());
    }
}

