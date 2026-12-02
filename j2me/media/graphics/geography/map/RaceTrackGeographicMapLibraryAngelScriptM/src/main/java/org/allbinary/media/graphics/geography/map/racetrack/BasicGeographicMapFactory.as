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

class BasicGeographicMapFactory : JObjectBase
{

    BasicGeographicMapFactory@ jinit_BasicGeographicMapFactory()
    {
        return this;
    }
    

    BasicGeographicMap@ getInstance(RaceTrackInfo@ raceTrackInfo, RaceTrackData@ raceTrackData, AllBinaryTiledLayerFactoryInterface@ tiledLayerFactoryInterface, GeographicMapCellPositionFactoryInterface@ geographicMapCellPositionFactoryInterface, GeographicMapCellTypeFactory@ geographicMapCellTypeFactory)
    {
        return BasicGeographicMap().jinit_BasicGeographicMap(SmallIntegerSingletonFactory::getInstance().getAt(raceTrackInfo.getId().intValue() + 100 + 1), raceTrackInfo.getName(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayerFactoryInterface.getMiniInstance(raceTrackData), BasicColorFactory::getInstance().CLEAR_COLOR, BasicColorFactory::getInstance().CLEAR_COLOR, geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory().jinit_GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory);
    }
}

