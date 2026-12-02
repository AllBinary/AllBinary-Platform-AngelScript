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
// package org.allbinary.media.graphics.geography.map.racetrack

class CustomMapGenerator : CustomMapGeneratorBase
{
    int[]@[]@ customMapArray_CustomMapGenerator;
    RaceTrackGeographicMap@ raceTrackGeographicMap_CustomMapGenerator;
    GeographicMapCellTypeFactory@ geographicMapCellTypeFactory_CustomMapGenerator;
    DropCellPositionHistory@ dropCellPositionHistory_CustomMapGenerator;

    // Java field initializers run after the super constructor
    void jfields_CustomMapGenerator()
    {
    
    
    
    @this.dropCellPositionHistory_CustomMapGenerator = DropCellPositionHistory::getInstance();
    }
    

    CustomMapGenerator@ jinit_CustomMapGenerator(RaceTrackGeographicMap@ raceTrackGeographicMap)
    {
        this.jinit_CustomMapGeneratorBase();
        this.jfields_CustomMapGenerator();
        @this.raceTrackGeographicMap_CustomMapGenerator = raceTrackGeographicMap;
        @this.geographicMapCellTypeFactory_CustomMapGenerator = this.raceTrackGeographicMap_CustomMapGenerator.getGeographicMapCellTypeFactory();
        int[]@[]@ mapArray = raceTrackGeographicMap.getRaceTrackData().getMapArray();
        int size2 = int(mapArray[0].length());
        @this.customMapArray_CustomMapGenerator = jnewArray2_Int(int(mapArray.length()), size2);
        if (int(mapArray.length()) != int(this.customMapArray_CustomMapGenerator.length()) || int(mapArray[0].length()) != int(this.customMapArray_CustomMapGenerator[0].length())) {
            jthrow(Exception().jinit_Exception("Array Incorrect"));
        }
        return this;
    }
    

    void copyMapIntoCustomMap()
    {
        int[]@[]@ mapArray = this.raceTrackGeographicMap_CustomMapGenerator.getRaceTrackData().getMapArray();
        int startIndex2 = int(mapArray[0].length()) - 1;
        for (int index = int(mapArray.length()) - 1; index >= 0; index--) {
            for (int index2 = startIndex2; index2 >= 0; index2--) {
                this.customMapArray_CustomMapGenerator[index][index2] = this.getCustomType(index2, index, mapArray[index][index2]);
            }
        }
    }
    

    int getCustomType(int column, int row, int currentType)
    {
        int emptyType = this.geographicMapCellTypeFactory_CustomMapGenerator.getEmptyType();
        BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = this.raceTrackGeographicMap_CustomMapGenerator.getGeographicMapCellPositionFactory();
        CellPosition@ cellPosition = geographicMapCellPositionFactory.getAt(column, row);
        if (this.dropCellPositionHistory_CustomMapGenerator.isCellPositionWithDrop(cellPosition)) {
            AllBinaryLayer@ layer = this.dropCellPositionHistory_CustomMapGenerator.getLayerInterface(cellPosition);
            if (layer is AllBinaryLayer::NULL_ALLBINARY_LAYER) {
                return emptyType;
            }
            AdvancedRTSGameLayer@ rtsLayer = cast<AdvancedRTSGameLayer>(layer);
            if (!(rtsLayer.getType() == WaypointLayer::getStaticType())) {
                return emptyType;
            }
        }
        return currentType;
    }
    

    int[]@[]@ getCustomMapArray()
    {
        return this.customMapArray_CustomMapGenerator;
    }
}

