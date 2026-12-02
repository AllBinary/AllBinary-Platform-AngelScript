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
// package org.allbinary.media.graphics.geography.map.drop

class BaseDropCellPositionGenerator : JObjectBase, DropCellPositionGeneratorInterface
{

    BaseDropCellPositionGenerator@ jinit_BaseDropCellPositionGenerator()
    {
        return this;
    }
    

    string getName()
    {
        return jClassName(this);
    }
    

    void update(AllBinaryGameLayerManager@ allBinaryGameLayerManager, BasicGeographicMap@ geographicMapInterface)
    {
    }
    

    bool isDropAllowedAt(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        return true;
    }
    

    void processTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
    }
}

