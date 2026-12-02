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

class PathFindingNodeCostInfoFactory : PathFindingNodeCostInfoFactoryBase
{
    

    PathFindingNodeCostInfoFactory@ jinit_PathFindingNodeCostInfoFactory(int max)
    {
        this.jinit_PathFindingNodeCostInfoFactoryBase();
        return this;
    }
    

    void create(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ goingToGeographicMapCellPosition, GeographicMapCellPosition@ geographicMapCellPosition, int64 costFromStart, int64 costToEnd)
    {
    }
    

    int64 getTotalCost(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ comingFromGeographicMapCellPosition, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        GeographicMapCellType@ geographicMapCellType = geographicMapInterface.getCellTypeAt(comingFromGeographicMapCellPosition);
        GeographicMapCellType@ geographicMapCellType2 = geographicMapInterface.getCellTypeAt(geographicMapCellPosition);
        RaceTrackGeographicMapCellType@ raceTrackGeographicMapCellType = cast<RaceTrackGeographicMapCellType>(geographicMapCellType);
        RaceTrackGeographicMapCellType@ raceTrackGeographicMapCellType2 = cast<RaceTrackGeographicMapCellType>(geographicMapCellType2);
        return int64(raceTrackGeographicMapCellType.getTravelCost()) + int64(raceTrackGeographicMapCellType2.getTravelCost());
    }
}

