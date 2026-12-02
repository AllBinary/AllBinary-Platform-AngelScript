/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

class FakeLayerManager : AllBinaryGameLayerManager, GeographicMapCompositeInterface
{
    BasicGeographicMap@[]@ geographicMapInterfaceArray_FakeLayerManager;
    GeographicMapCellType@[]@ cachedGeographicMapCellTypes_FakeLayerManager;

    // Java field initializers run after the super constructor
    void jfields_FakeLayerManager()
    {
    @this.geographicMapInterfaceArray_FakeLayerManager = BasicGeographicMap::NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
    @this.cachedGeographicMapCellTypes_FakeLayerManager = GeographicMapCellType::NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
    }
    

    FakeLayerManager@ jinit_FakeLayerManager(GameInfo@ gameInfo)
    {
        this.jinit_AllBinaryGameLayerManager(BasicColorFactory::getInstance().BLACK, BasicColorFactory::getInstance().WHITE, gameInfo);
        this.jfields_FakeLayerManager();
        return this;
    }
    

    BasicGeographicMap@[]@ getGeographicMapInterface()
    {
        return this.geographicMapInterfaceArray_FakeLayerManager;
    }
    

    void setGeographicMapInterface(BasicGeographicMap@[]@ geographicMapInterfaceArray)
    {
        @this.geographicMapInterfaceArray_FakeLayerManager = geographicMapInterfaceArray;
        @this.cachedGeographicMapCellTypes_FakeLayerManager = array<GeographicMapCellType@>(int(this.geographicMapInterfaceArray_FakeLayerManager.length()));
    }
    

    GeographicMapCellType@[]@ geographicMapCellTypeArray()
    {
        return this.cachedGeographicMapCellTypes_FakeLayerManager;
    }
}

