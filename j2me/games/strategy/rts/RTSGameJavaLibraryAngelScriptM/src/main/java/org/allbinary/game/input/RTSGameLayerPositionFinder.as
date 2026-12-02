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
// package org.allbinary.game.input

class RTSGameLayerPositionFinder : JObjectBase, LayerPositionFinderInterface
{
    

    RTSGameLayerPositionFinder@ jinit_RTSGameLayerPositionFinder()
    {
        return this;
    }
    

    AllBinaryLayer@ getLayerInterface(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        return DropCellPositionHistory::getInstance().getLayerInterface(geographicMapCellPosition);
    }
}

namespace RTSGameLayerPositionFinder
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = RTSGameLayerPositionFinder().jinit_RTSGameLayerPositionFinder();
    }

    RTSGameLayerPositionFinder@ jcell_instance;
    RTSGameLayerPositionFinder@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(RTSGameLayerPositionFinder@ value) property { jclinit(); @jcell_instance = value; }
    

    RTSGameLayerPositionFinder@ getInstance()
    {
        return RTSGameLayerPositionFinder::instance;
    }
}

