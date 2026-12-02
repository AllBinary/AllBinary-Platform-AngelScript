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
// package org.allbinary.game.layer

class TiledLayerUtil : JObjectBase
{

    TiledLayerUtil@ jinit_TiledLayerUtil()
    {
        return this;
    }
    

    int keepOnBorderdMapX(AllBinaryTiledLayer@ terrainTiledLayer, int x, int width, int mapBorderBufferWidth)
    {
        int newX = x;
        int maxRight = terrainTiledLayer.getWidth() - width - mapBorderBufferWidth;
        if (x + width > maxRight) {
            newX = maxRight;
        }
        if (x < mapBorderBufferWidth) {
            newX = mapBorderBufferWidth;
        }
        return newX;
    }
    

    int keepOnBorderdMapY(AllBinaryTiledLayer@ terrainTiledLayer, int y, int height, int mapBorderBufferHeight)
    {
        int newY = y;
        int maxBottom = terrainTiledLayer.getHeight() - height - mapBorderBufferHeight;
        if (y + height > maxBottom) {
            newY = maxBottom;
        }
        if (y < mapBorderBufferHeight) {
            newY = mapBorderBufferHeight;
        }
        return newY;
    }
    

    int keepOnMapX(AllBinaryTiledLayer@ terrainTiledLayer, int x, int width)
    {
        int newX = x;
        int maxRight = terrainTiledLayer.getWidth() - width;
        if (x >= maxRight) {
            newX = maxRight;
        }
        if (x < 0) {
            newX = 0;
        }
        return newX;
    }
    

    int keepOnMapY(AllBinaryTiledLayer@ terrainTiledLayer, int y, int height)
    {
        int newY = y;
        int maxBottom = terrainTiledLayer.getHeight() - height;
        if (y >= maxBottom) {
            newY = maxBottom;
        }
        if (y < 0) {
            newY = 0;
        }
        return newY;
    }
}

namespace TiledLayerUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = TiledLayerUtil().jinit_TiledLayerUtil();
    }

    TiledLayerUtil@ jcell_instance;
    TiledLayerUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(TiledLayerUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    TiledLayerUtil@ getInstance()
    {
        return TiledLayerUtil::instance;
    }
}

