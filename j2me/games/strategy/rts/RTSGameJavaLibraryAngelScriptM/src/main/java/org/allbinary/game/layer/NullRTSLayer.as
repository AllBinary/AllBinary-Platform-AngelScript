/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

class NullRTSLayer : NullPathFindingLayer, RTSPlayerLayerInterface
{

    NullRTSLayer@ jinit_NullRTSLayer()
    {
        this.jinit_NullPathFindingLayer();
        return this;
    }
    

    string getName()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return "";
    }
    

    void processInput(AllBinaryLayerManager@ layerManager)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void initInputProcessors()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    GameNotificationHud@ getGameNotificationHud()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    ScrollSelectionForm@ getCurrentScrollSelectionForm()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void setCurrentScrollSelectionForm(ScrollSelectionForm@ currentScrollSelectionForm)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    ScrollSelectionForm@ getBuildingScrollSelectionForm()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    PlayerGameInput@ getPlayerGameInput()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void onEvent(AllBinaryEventObject@ eventObject)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void onDestroyed(DestroyedEvent@ destroyedEvent)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void processTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    Capital@ getCapital()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    RTSFormInput@ getRTSFormInput()
    {
        return NullRTSFormInputFactory::getInstance();
    }
    

    void add(Sound@ sound)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    PlayerOwnedRTSLayers@ getPlayerOwnedRTSLayers()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    bool implmentsArtificialIntelligenceCompositeInterface()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
}

namespace NullRTSLayer
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_RTS_LAYER = NullRTSLayer().jinit_NullRTSLayer();
    }

    NullRTSLayer@ jcell_NULL_RTS_LAYER;
    NullRTSLayer@ get_NULL_RTS_LAYER() property { jclinit(); return jcell_NULL_RTS_LAYER; }
    void set_NULL_RTS_LAYER(NullRTSLayer@ value) property { jclinit(); @jcell_NULL_RTS_LAYER = value; }
}

