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
// package org.allbinary.game.behavior.topview

class GeographicMapTopViewLayerBehavior : TopViewGameLayerBehavior
{
    

    GeographicMapTopViewLayerBehavior@ jinit_GeographicMapTopViewLayerBehavior(int maxGravityActionIndex)
    {
        this.jinit_TopViewGameLayerBehavior(maxGravityActionIndex);
        return this;
    }
    

    GeographicMapCellPosition@ getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer, int x, int y)
    {
        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    GeographicMapCellPosition@ getGeographicMapCellPositionIfNotSolidBlockOrOffMap(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, GeographicMapCellPosition@ geographicMapCellPosition, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer)
    {
        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    GeographicMapCellPosition@ getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, BasicArrayList@ geographicMapCellPositionList, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer)
    {
        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    void gravity(VelocityProperties@ velocityProperties, BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, GeographicMapCellPosition@ geographicMapCellPosition)
    {
    }
    

    void left(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer)
    {
    }
    

    bool move(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer, int x, int y)
    {
        return false;
    }
    

    void moveAndLand(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, GeographicMapCellPosition@ geographicMapCellPosition, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer, int x, int y)
    {
    }
    

    void right(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer)
    {
    }
    

    bool hasSolidBlock(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray)
    {
        int size = int(geographicMapInterfaceArray.length());
        BasicTopViewGeographicMapCellTypeFactory@ basicTopViewGeographicMapCellTypeFactory;
        for (int index = 0; index < size; index++) {
            @basicTopViewGeographicMapCellTypeFactory = cast<BasicTopViewGeographicMapCellTypeFactory>(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory());
            if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[index])) {
                return true;
            }
        }
        return false;
    }
    

    bool isOffMap(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray)
    {
        int size = int(geographicMapInterfaceArray.length());
        BasicTopViewGeographicMapCellTypeFactory@ basicTopViewGeographicMapCellTypeFactory;
        for (int index = 0; index < size; index++) {
            @basicTopViewGeographicMapCellTypeFactory = cast<BasicTopViewGeographicMapCellTypeFactory>(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory());
            if (basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE.isType(geographicMapCellTypeArray[index])) {
                return true;
            }
        }
        return false;
    }
}

