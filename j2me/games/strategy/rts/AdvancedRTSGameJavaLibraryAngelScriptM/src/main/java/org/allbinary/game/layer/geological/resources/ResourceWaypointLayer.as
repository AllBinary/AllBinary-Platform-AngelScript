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
// package org.allbinary.game.layer.geological.resources

class ResourceWaypointLayer : WaypointLayer
{
    

    ResourceWaypointLayer@ jinit_ResourceWaypointLayer(RemoteInfo@ remoteInfo, PathFindingLayerInterface@ parentLayer, Group@[]@ groupInterface, string rootName, string name, AnimationInterfaceFactoryInterface@ animationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface@ proceduralAnimationInterfaceFactoryInterface, Rectangle@ rectangle, int x, int y)
    {
        this.jinit_WaypointLayer(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y);
        return this;
    }
    

    SelectionHudPaintable@ createHudPaintable()
    {
        GeologicalResourceInfoHudPaintable@ rtsLayerHudPaintable = GeologicalResourceInfoHudPaintableSingleton::getInstance();
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        rtsLayerHudPaintable.setRtsLayer(this);
        return rtsLayerHudPaintable;
    }
    

    SelectionHudPaintable@ getHudPaintable()
    {
        GeologicalResourceInfoHudPaintable@ rtsLayerHudPaintable = GeologicalResourceInfoHudPaintableSingleton::getInstance();
        return rtsLayerHudPaintable;
    }
}

