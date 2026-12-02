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

interface PathFindingNodeCostInfoFactoryBaseInterface : JObject
{
    void create(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ comingFromGeographicMapCellPosition, GeographicMapCellPosition@ geographicMapCellPosition, int64 costFromStart, int64 costToEnd);
    int64 getTotalCost(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ comingFromGeographicMapCellPosition, GeographicMapCellPosition@ geographicMapCellPosition);
}

