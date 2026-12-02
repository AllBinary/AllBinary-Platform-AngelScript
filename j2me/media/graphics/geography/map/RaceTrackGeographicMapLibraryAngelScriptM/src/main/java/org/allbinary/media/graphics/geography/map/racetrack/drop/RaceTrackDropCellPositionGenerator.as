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
// package org.allbinary.media.graphics.geography.map.racetrack.drop

class RaceTrackDropCellPositionGenerator : BaseDropCellPositionGenerator
{
    BasicArrayList@ list;
    TimeDelayHelper@ timeDelayHelper_RaceTrackDropCellPositionGenerator;
    int STRAIGHTAWAY_RaceTrackDropCellPositionGenerator;
    RaceTrackGeographicMapInterface@ raceTrackGeographicMap;
    GeographicMapCellTypeFactory@ raceTrackGeographicMapCellTypeFactory;
    BasicArrayListUtil@ basicArrayListUtil_RaceTrackDropCellPositionGenerator;

    // Java field initializers run after the super constructor
    void jfields_RaceTrackDropCellPositionGenerator()
    {
    @this.list = BasicArrayListD().jinit_BasicArrayListD();
    
    this.STRAIGHTAWAY_RaceTrackDropCellPositionGenerator = 4;
    @this.raceTrackGeographicMap = NullRaceTrackGeographicMap::NULL_RACE_TRACK_GEOGRAPHIC_MAP;
    @this.raceTrackGeographicMapCellTypeFactory = GeographicMapCellTypeFactory::getInstance();
    @this.basicArrayListUtil_RaceTrackDropCellPositionGenerator = BasicArrayListUtil::getInstance();
    }
    

    RaceTrackDropCellPositionGenerator@ jinit_RaceTrackDropCellPositionGenerator()
    {
        this.jinit_BaseDropCellPositionGenerator();
        this.jfields_RaceTrackDropCellPositionGenerator();
        @this.timeDelayHelper_RaceTrackDropCellPositionGenerator = TimeDelayHelper().jinit_TimeDelayHelper(10000);
        return this;
    }
    

    void init()
    {
        this.list.clear();
    }
    

    bool isDropAllowedAt(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        RaceTrackGeographicMapCellType@ raceTrackGeographicMapCellType = cast<RaceTrackGeographicMapCellType>(this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition));
        RaceTrackGeographicMapCellTypeFactory@ raceTrackGeographicMapCellTypeFactory = cast<RaceTrackGeographicMapCellTypeFactory>(this.raceTrackGeographicMapCellTypeFactory);
        if (raceTrackGeographicMapCellType is raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE || raceTrackGeographicMapCellType is raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE) {
            return true;
        }
        return false;
    }
    

    void update(AllBinaryGameLayerManager@ allBinaryGameLayerManager, BasicGeographicMap@ geographicMapInterface)
    {
        this.init();
        BaseRaceTrackGeographicMap@ baseRaceTrackGeographicMap = cast<BaseRaceTrackGeographicMap>(geographicMapInterface);
        @this.raceTrackGeographicMap = baseRaceTrackGeographicMap;
        @this.raceTrackGeographicMapCellTypeFactory = cast<RaceTrackGeographicMapCellTypeFactory>(baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory());
        GeographicMapCellHistory@ roadGeographicMapCellHistory = RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance();
        BasicArrayList@ trackedList = roadGeographicMapCellHistory.getTracked();
        GeographicMapCellPosition@ geographicMapCellPosition;
        int lastIndex = trackedList.size() - 1;
        int total = 0;
        int ahead = 0;
        for (int index = lastIndex; index > 0; index--) {
            @geographicMapCellPosition = cast<GeographicMapCellPosition>(trackedList.get(index));
            total = 0;
            ahead = index;
            while (this.isDropAllowedAt(cast<GeographicMapCellPosition>(trackedList.get(ahead)))) {
                total++;
                if (total > this.STRAIGHTAWAY_RaceTrackDropCellPositionGenerator) {
                    this.list.add(geographicMapCellPosition);
                    break;
                }
                ahead++;
                if (ahead > lastIndex) {
                    break;
                }
            }
        }
        int size = this.list.size();
        for (int index = size - 1; index >= 0; index--) {
            this.drop(allBinaryGameLayerManager, index);
        }
    }
    

    void processTick(AllBinaryLayerManager@ allBinaryLayerManager)
    {
        if (this.timeDelayHelper_RaceTrackDropCellPositionGenerator.isTime(GameTickTimeDelayHelperFactory::getInstance().startTime)) {
            int index = this.basicArrayListUtil_RaceTrackDropCellPositionGenerator.getRandomIndex(this.list);
            this.drop(allBinaryLayerManager, index);
        }
    }
    

    void drop(AllBinaryLayerManager@ allBinaryLayerManager, int index)
    {
        jthrow(Exception().jinit_Exception(CommonStrings::getInstance().NOT_IMPLEMENTED));
    }
}

