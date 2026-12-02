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
// package org.allbinary.game.view

class TileLayerPositionIntoViewPositionUtil : JObjectBase
{

    TileLayerPositionIntoViewPositionUtil@ jinit_TileLayerPositionIntoViewPositionUtil()
    {
        return this;
    }
}

namespace TileLayerPositionIntoViewPositionUtil
{
    

    void init(AllBinaryGameCanvas@ gameCanvasInterface, TileLayerPositionIntoViewPosition@ viewPosition)
    {
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(gameCanvasInterface.getLayerManager());
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        viewPosition.setTiledLayer(tiledLayer);
    }
}

