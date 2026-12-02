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
// package org.allbinary.game.input.form

class AdvancedRTSGameLayerPositionFinder : JObjectBase, LayerPositionFinderInterface
{
    

    AdvancedRTSGameLayerPositionFinder@ jinit_AdvancedRTSGameLayerPositionFinder()
    {
        return this;
    }
    

    AllBinaryLayer@ getLayerInterface(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        AllBinaryLayer@ layerInterface = DropCellPositionHistory::getInstance().getLayerInterface(geographicMapCellPosition);
        if (layerInterface is AllBinaryLayer::NULL_ALLBINARY_LAYER) {
            @layerInterface = WaypointCellPositionHistory::getInstance().getLayerInterface(geographicMapCellPosition);
        }
        return layerInterface;
    }
}

namespace AdvancedRTSGameLayerPositionFinder
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = AdvancedRTSGameLayerPositionFinder().jinit_AdvancedRTSGameLayerPositionFinder();
    }

    AdvancedRTSGameLayerPositionFinder@ jcell_instance;
    AdvancedRTSGameLayerPositionFinder@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(AdvancedRTSGameLayerPositionFinder@ value) property { jclinit(); @jcell_instance = value; }
    

    AdvancedRTSGameLayerPositionFinder@ getInstance()
    {
        return AdvancedRTSGameLayerPositionFinder::instance;
    }
}

