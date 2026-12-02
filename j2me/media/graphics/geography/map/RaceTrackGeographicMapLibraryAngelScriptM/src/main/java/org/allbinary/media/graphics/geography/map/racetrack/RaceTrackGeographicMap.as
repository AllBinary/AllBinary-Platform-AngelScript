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
// package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackGeographicMap : BaseRaceTrackGeographicMap
{
    CustomMapGeneratorBase@ customMapGenerator_RaceTrackGeographicMap;
    

    RaceTrackGeographicMap@ jinit_RaceTrackGeographicMap(RaceTrackInfo@ raceTrackInfo, RaceTrackData@ raceTrackData, AllBinaryTiledLayerFactoryInterface@ tiledLayerFactoryInterface, GeographicMapCellPositionFactoryInterface@ geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory@ geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory@ geographicMapCellTypeFactory, CustomMapGeneratorBaseFactory@ customMapGeneratorBaseFactory)
    {
        this.jinit_BaseRaceTrackGeographicMap(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface.getInstance(raceTrackInfo, raceTrackData), BasicGeographicMapFactory().jinit_BasicGeographicMapFactory().getInstance(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        @this.customMapGenerator_RaceTrackGeographicMap = customMapGeneratorBaseFactory.create(this);
        return this;
    }
    

    CustomMapGeneratorBase@ getCustomMapGenerator()
    {
        return this.customMapGenerator_RaceTrackGeographicMap;
    }
    

    bool isValid(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        int[]@[]@ customMapArray = this.customMapGenerator_RaceTrackGeographicMap.getCustomMapArray();
        if (geographicMapCellPosition.getColumn() >= int(customMapArray[0].length())) {
            StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
            stringBuffer.append("Column: ");
            stringBuffer.appendint(geographicMapCellPosition.getColumn());
            stringBuffer.append(" not in: ");
            stringBuffer.appendint(int(customMapArray[0].length()));
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
            if (geographicMapCellPosition.getColumn() == int(customMapArray[0].length())) {
                return true;
            } else {
                return false;
            }
        } else if (geographicMapCellPosition.getRow() > int(customMapArray.length())) {
            StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
            stringBuffer.append("Row: ");
            stringBuffer.appendint(geographicMapCellPosition.getRow());
            stringBuffer.append(" not in: ");
            stringBuffer.appendint(int(customMapArray.length()));
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
            if (geographicMapCellPosition.getRow() == int(customMapArray.length())) {
                return true;
            } else {
                return false;
            }
        }
        return true;
    }
}

