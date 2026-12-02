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
// package org.allbinary.game.layer

class AllBinaryTiledLayerFactory : JObjectBase, AllBinaryTiledLayerFactoryInterface
{

    AllBinaryTiledLayerFactory@ jinit_AllBinaryTiledLayerFactory()
    {
        return this;
    }
    

    AllBinaryTiledLayer@ getInstance(RaceTrackInfo@ raceTrackInfo, RaceTrackData@ raceTrackData)
    {
        AllBinaryTiledLayer@ allbinaryTiledLayer;
        TiledLayer@ tiledLayer = TiledLayerFactory().jinit_TiledLayerFactory().getInstance(raceTrackData);
        @allbinaryTiledLayer = AllBinaryJ2METiledLayer().jinit_AllBinaryJ2METiledLayer(raceTrackData.getId(), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory::getInstance().RED.intValue());
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray());
        return allbinaryTiledLayer;
    }
    

    AllBinaryTiledLayer@ getMiniInstance(RaceTrackData@ raceTrackData)
    {
        SmallIntegerSingletonFactory@ smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        TiledLayer@ tiledLayer = TiledLayerFactory().jinit_TiledLayerFactory().getMiniInstance(raceTrackData);
        AllBinaryTiledLayer@ allbinaryTiledLayer = AllBinaryJ2METiledLayer().jinit_AllBinaryJ2METiledLayer(smallIntegerSingletonFactory.getAt(raceTrackData.getId().intValue() + 100 + 1), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory::getInstance().RED.intValue());
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray());
        return allbinaryTiledLayer;
    }
}

