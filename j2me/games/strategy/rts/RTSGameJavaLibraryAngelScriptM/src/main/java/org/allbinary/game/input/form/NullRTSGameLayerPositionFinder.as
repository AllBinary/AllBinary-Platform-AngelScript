/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input.form

class NullRTSGameLayerPositionFinder : JObjectBase, LayerPositionFinderInterface
{
    

    NullRTSGameLayerPositionFinder@ jinit_NullRTSGameLayerPositionFinder()
    {
        return this;
    }
    

    AllBinaryLayer@ getLayerInterface(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        AllBinaryLayer@ layerInterface = DropCellPositionHistory::getInstance().getLayerInterface(geographicMapCellPosition);
        return layerInterface;
    }
}

namespace NullRTSGameLayerPositionFinder
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = NullRTSGameLayerPositionFinder().jinit_NullRTSGameLayerPositionFinder();
    }

    NullRTSGameLayerPositionFinder@ jcell_instance;
    NullRTSGameLayerPositionFinder@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(NullRTSGameLayerPositionFinder@ value) property { jclinit(); @jcell_instance = value; }
    

    NullRTSGameLayerPositionFinder@ getInstance()
    {
        return NullRTSGameLayerPositionFinder::instance;
    }
}

