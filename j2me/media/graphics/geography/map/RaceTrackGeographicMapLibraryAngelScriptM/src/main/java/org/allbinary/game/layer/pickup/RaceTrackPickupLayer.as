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
// package org.allbinary.game.layer.pickup

class RaceTrackPickupLayer : PickupLayer
{
    ViewPositionEventHandler@ viewPositionEventHandler_RaceTrackPickupLayer;

    // Java field initializers run after the super constructor
    void jfields_RaceTrackPickupLayer()
    {
    @this.viewPositionEventHandler_RaceTrackPickupLayer = ViewPositionEventHandler::getInstance();
    }
    

    RaceTrackPickupLayer@ jinit_RaceTrackPickupLayer()
    {
        this.jinit_PickupLayer(RaceTrackPickupLayer::NAME, RemoteInfo::REMOTE_INFO, 0, CountedPickedUpLayerInterfaceFactory::NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory::getFactoryInstance().getInstance(0), Rectangle().jinit_Rectangle(PointFactory::getInstance().ZERO_ZERO, 0, 0), TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition());
        this.jfields_RaceTrackPickupLayer();
        return this;
    }
    

    void setTiledLayer(AllBinaryTiledLayer@ tiledLayer)
    {
        TileLayerPositionIntoViewPosition@ viewPosition = cast<TileLayerPositionIntoViewPosition>(this.getViewPosition());
        viewPosition.setTiledLayer(tiledLayer);
        this.viewPositionEventHandler_RaceTrackPickupLayer.addListener(cast<AllBinaryLayer>(this));
    }
    

    void setDestroyed(bool destroyed)
    {
        PickupLayer::setDestroyed(destroyed);
        if (this.isDestroyed()) {
            this.viewPositionEventHandler_RaceTrackPickupLayer.removeListener(this);
        }
    }
}

namespace RaceTrackPickupLayer
{
    const string NAME = "RaceTrackPickupLayer";
}

