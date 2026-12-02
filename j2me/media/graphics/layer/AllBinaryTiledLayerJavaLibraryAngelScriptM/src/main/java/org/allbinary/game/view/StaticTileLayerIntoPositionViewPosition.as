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
// package org.allbinary.game.view

class StaticTileLayerIntoPositionViewPosition : ViewPosition
{
    

    StaticTileLayerIntoPositionViewPosition@ jinit_StaticTileLayerIntoPositionViewPosition()
    {
        this.jinit_ViewPosition(0, 0, 0);
        return this;
    }
    

    int getX()
    {
        return ViewPosition::getX() - StaticTileLayerIntoPositionViewPosition::tiledLayer.getXP();
    }
    

    int getY()
    {
        return ViewPosition::getY() - StaticTileLayerIntoPositionViewPosition::tiledLayer.getYP();
    }
    

    int getZ()
    {
        return ViewPosition::getZ() - StaticTileLayerIntoPositionViewPosition::tiledLayer.getZP();
    }
}

namespace StaticTileLayerIntoPositionViewPosition
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_tiledLayer = NullLayer::getInstance();
        @jcell_layer = AllBinaryLayer::NULL_ALLBINARY_LAYER;
    }

    ABLayer@ jcell_tiledLayer;
    ABLayer@ get_tiledLayer() property { jclinit(); return jcell_tiledLayer; }
    void set_tiledLayer(ABLayer@ value) property { jclinit(); @jcell_tiledLayer = value; }

    AllBinaryLayer@ jcell_layer;
    AllBinaryLayer@ get_layer() property { jclinit(); return jcell_layer; }
    void set_layer(AllBinaryLayer@ value) property { jclinit(); @jcell_layer = value; }
    

    void setTiledLayer(AllBinaryTiledLayer@ tiledLayer)
    {
        @StaticTileLayerIntoPositionViewPosition::tiledLayer = tiledLayer;
    }
}

