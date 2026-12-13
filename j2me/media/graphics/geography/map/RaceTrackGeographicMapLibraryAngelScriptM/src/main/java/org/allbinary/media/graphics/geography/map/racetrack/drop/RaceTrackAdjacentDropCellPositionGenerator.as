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

class RaceTrackAdjacentDropCellPositionGenerator : RaceTrackDropCellPositionGenerator
{
    LayerCoveringCellPositionsUtil@ layerCoveringCellPositionsUtil_RaceTrackAdjacentDropCellPositionGenerator;
    GroupCommonFactory@ groupCommonFactory_RaceTrackAdjacentDropCellPositionGenerator;
    GeographicMapCellPosition@[]@ surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator;
    ABHashtable@ hashtable_RaceTrackAdjacentDropCellPositionGenerator;
    GeographicMapDirectionUtil@ geographicMapDirectionUtil_RaceTrackAdjacentDropCellPositionGenerator;

    // Java field initializers run after the super constructor
    void jfields_RaceTrackAdjacentDropCellPositionGenerator()
    {
    @this.layerCoveringCellPositionsUtil_RaceTrackAdjacentDropCellPositionGenerator = LayerCoveringCellPositionsUtil::getInstance();
    @this.groupCommonFactory_RaceTrackAdjacentDropCellPositionGenerator = GroupCommonFactory::getInstance();
    @this.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator = array<GeographicMapCellPosition@>(4);
    @this.hashtable_RaceTrackAdjacentDropCellPositionGenerator = StdUtil::getInstance().createHashtable();
    @this.geographicMapDirectionUtil_RaceTrackAdjacentDropCellPositionGenerator = GeographicMapDirectionUtil::getInstance();
    }
    

    RaceTrackAdjacentDropCellPositionGenerator@ jinit_RaceTrackAdjacentDropCellPositionGenerator()
    {
        this.jinit_RaceTrackDropCellPositionGenerator();
        this.jfields_RaceTrackAdjacentDropCellPositionGenerator();
        return this;
    }
    

    GeographicMapCellPosition@ getFirstNonRoadAdjacentCellPosition(int column, int row)
    {
        GeographicMapCellPosition@ nonRoadGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory();
        @this.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator[0] = geographicMapCellPositionFactory.getAt(column, row - 1);
        @this.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator[1] = geographicMapCellPositionFactory.getAt(column, row + 1);
        @this.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator[2] = geographicMapCellPositionFactory.getAt(column - 1, row);
        @this.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator[3] = geographicMapCellPositionFactory.getAt(column + 1, row);
        BaseRaceTrackGeographicMap@ baseRaceTrackGeographicMap = cast<BaseRaceTrackGeographicMap>(this.raceTrackGeographicMap);
        RaceTrackGeographicMapCellTypeFactory@ raceTrackGeographicMapCellTypeFactory = cast<RaceTrackGeographicMapCellTypeFactory>(baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory());
        GeographicMapCellPosition@ geographicMapCellPosition;
        RaceTrackGeographicMapCellType@ raceTrackGeographicMapCellType;
        for (int index = int(this.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator.length()); --index >= 0; ) {
            @geographicMapCellPosition = this.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator[index];
            @raceTrackGeographicMapCellType = cast<RaceTrackGeographicMapCellType>(this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition));
            if (!raceTrackGeographicMapCellTypeFactory.isPath(raceTrackGeographicMapCellType)) {
                @nonRoadGeographicMapCellPosition = geographicMapCellPosition;
                break;
            }
        }
        return nonRoadGeographicMapCellPosition;
    }
    

    void update(AllBinaryGameLayerManager@ allBinaryGameLayerManager, BasicGeographicMap@ geographicMapInterface)
    {
        this.hashtable_RaceTrackAdjacentDropCellPositionGenerator.put(AllBinaryGameLayerManager::ID, allBinaryGameLayerManager);
        RaceTrackDropCellPositionGenerator::update(allBinaryGameLayerManager, geographicMapInterface);
    }
    

    void drop(AllBinaryLayerManager@ allBinaryLayerManager, int index)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = cast<GeographicMapCellPosition>(this.list.get(index));
        GeographicMapCellPosition@ randomGeographicMapCellPosition = this.getFirstNonRoadAdjacentCellPosition(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow());
        if (randomGeographicMapCellPosition is null) {
            return;
        }
        DropCellPositionHistory@ dropCellPositionHistory = DropCellPositionHistory::getInstance();
        if (!dropCellPositionHistory.isCellPositionWithDrop(geographicMapCellPosition)) {
            Direction@ direction = this.geographicMapDirectionUtil_RaceTrackAdjacentDropCellPositionGenerator.getDirectionFromCellPositionToAdjacentCellPosition(randomGeographicMapCellPosition, geographicMapCellPosition);
            JObject@ objectCanBeNull = this.hashtable_RaceTrackAdjacentDropCellPositionGenerator.get(this.groupCommonFactory_RaceTrackAdjacentDropCellPositionGenerator.ID);
            if (objectCanBeNull !is null) {
            } else {
                this.hashtable_RaceTrackAdjacentDropCellPositionGenerator.put(this.groupCommonFactory_RaceTrackAdjacentDropCellPositionGenerator.ID, jboxRef(ref(@BasicGroupFactory::getInstance().NONE_ARRAY)));
            }
            this.hashtable_RaceTrackAdjacentDropCellPositionGenerator.put(jbox(DirectionFactory::getInstance().NAME), direction);
            GPoint@ point = randomGeographicMapCellPosition.getPoint();
            int x = point.getX();
            int y = point.getY();
            int z = point.getZ();
            AllBinaryLayer@ layerInterface = RaceTrackAdjacentDropLayerFactory::getInstance().getRandomInstance().getNextInstance(this.hashtable_RaceTrackAdjacentDropCellPositionGenerator, x, y, z);
            BaseRaceTrackGeographicMap@ baseRaceTrackGeographicMap = cast<BaseRaceTrackGeographicMap>(this.raceTrackGeographicMap);
            BasicArrayList@ list = this.layerCoveringCellPositionsUtil_RaceTrackAdjacentDropCellPositionGenerator.getAll(baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, BasicArrayListD().jinit_BasicArrayListD());
            if (dropCellPositionHistory.anyCellPositionWithDrop(list)) {
                return;
            }
            GeographicMapCellType@ geographicMapCellType;
            for (int index2 = list.size(); --index2 >= 0; ) {
                @geographicMapCellType = this.raceTrackGeographicMap.getCellTypeAt(cast<GeographicMapCellPosition>(list.get(index2)));
                if (this.raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                    return;
                }
            }
            dropCellPositionHistory.addAll(list, layerInterface);
            allBinaryLayerManager.append(layerInterface);
        }
    }
}

namespace RaceTrackAdjacentDropCellPositionGenerator
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_SINGLETON = RaceTrackAdjacentDropCellPositionGenerator().jinit_RaceTrackAdjacentDropCellPositionGenerator();
    }

    RaceTrackAdjacentDropCellPositionGenerator@ jcell_SINGLETON;
    RaceTrackAdjacentDropCellPositionGenerator@ get_SINGLETON() property { jclinit(); return jcell_SINGLETON; }
    void set_SINGLETON(RaceTrackAdjacentDropCellPositionGenerator@ value) property { jclinit(); @jcell_SINGLETON = value; }
    

    DropCellPositionGeneratorInterface@ getInstance()
    {
        return RaceTrackAdjacentDropCellPositionGenerator::SINGLETON;
    }
}

