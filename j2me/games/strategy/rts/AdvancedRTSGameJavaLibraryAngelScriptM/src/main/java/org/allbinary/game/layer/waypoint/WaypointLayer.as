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
// package org.allbinary.game.layer.waypoint

class WaypointLayer : AdvancedRTSGameLayer
{
    

    WaypointLayer@ jinit_WaypointLayer(RemoteInfo@ remoteInfo, PathFindingLayerInterface@ parentLayer, Group@[]@ groupInterface, string rootName, string name, AnimationInterfaceFactoryInterface@ animationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface@ proceduralAnimationInterfaceFactoryInterface, Rectangle@ rectangle, int x, int y)
    {
        this.jinit_AdvancedRTSGameLayer(remoteInfo, parentLayer, AdvancedRTSProperties::createProperties(), groupInterface, rootName, name, Health().jinit_Health(1000), NullRTSFormInputFactory::getInstance(), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition());
        this.setCollidableInferface(CollidableWaypointBehavior().jinit_CollidableWaypointBehavior(true));
        this.getWaypointBehavior().setWaypoint(Waypoint().jinit_Waypoint(this, AttackSound::getInstance()));
        this.setAnimationInterface(this.indexedButShouldBeRotationAnimationInterface);
        return this;
    }
    

    void construct(RTSPlayerLayerInterface@ rtsPlayerLayerInterface)
    {
        this.percentCompleteP = 100;
        this.initVisibility(rtsPlayerLayerInterface);
    }
    

    void paint(Graphics@ graphics)
    {
        if (this.isVisible()) {
            AdvancedRTSGameLayer::paint(graphics);
        }
    }
    

    void processTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
        try {
            this.indexedButShouldBeRotationAnimationInterface.nextFrame();
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void damage(int damage, int damageType)
    {
    }
    

    int getDamage(int damageType)
    {
        return 0;
    }
    

    void setDestroyed(bool destroyed)
    {
        AdvancedRTSGameLayer::setDestroyed(destroyed);
        if (this.isDestroyed()) {
            WaypointCellPositionHistory::getInstance().removeLayer(this);
        }
    }
    

    int getType()
    {
        return WaypointLayer::getStaticType();
    }
    

    bool isSelfUpgradeable()
    {
        return false;
    }
}

namespace WaypointLayer
{
    

    int getStaticType()
    {
        return 4;
    }
}

