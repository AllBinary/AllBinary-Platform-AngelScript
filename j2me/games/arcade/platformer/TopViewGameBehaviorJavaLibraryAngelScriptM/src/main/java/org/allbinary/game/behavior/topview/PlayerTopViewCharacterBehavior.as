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

class PlayerTopViewCharacterBehavior : TopViewCharacterBehavior
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_PlayerTopViewCharacterBehavior()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    PlayerTopViewCharacterBehavior@ jinit_PlayerTopViewCharacterBehavior()
    {
        this.jinit_TopViewCharacterBehavior();
        this.jfields_PlayerTopViewCharacterBehavior();
        return this;
    }
    

    void terrainEvent(AllBinaryLayer@ layer, Direction@ direction, int x, int y, BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        TrackingEventHandler::getInstance().fireEvent(TrackingEventCircularStaticPool::getInstance().getNextInstance(layer));
    }
    

    void terrainMove(AllBinaryLayer@ layer, BasicGeographicMap@[]@ geographicMapInterfaceArray, int x, int y)
    {
        BasicGeographicMapUtil@ basicGeographicMapUtil = BasicGeographicMapUtil::getInstance();
        basicGeographicMapUtil.setPosition(geographicMapInterfaceArray, x, y);
    }
    

    void moveIfOnScreen(AllBinaryLayer@ layer, int ax, int ay)
    {
    }
    

    bool isTiledLayerMoveable(AllBinaryTiledLayer@ terrainTiledLayer, int x, int y)
    {
        return (terrainTiledLayer.getXP() + DisplayInfoSingleton::getInstance().getLastWidth() < terrainTiledLayer.getWidth() || x < 0) && (terrainTiledLayer.getXP() > 0 || x > 0);
    }
}

