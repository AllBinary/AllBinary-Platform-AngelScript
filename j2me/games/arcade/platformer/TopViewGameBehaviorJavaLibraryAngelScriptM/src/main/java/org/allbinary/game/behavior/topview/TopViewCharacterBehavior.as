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

class TopViewCharacterBehavior : JObjectBase
{

    TopViewCharacterBehavior@ jinit_TopViewCharacterBehavior()
    {
        return this;
    }
    

    void terrainEvent(AllBinaryLayer@ layer, Direction@ direction, int x, int y, BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellPosition@ geographicMapCellPosition)
    {
    }
    

    void terrainMove(AllBinaryLayer@ layer, BasicGeographicMap@[]@ geographicMapInterfaceArray, int x, int y)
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
}

