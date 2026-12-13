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

class RaceTrackRandomDropCellPositionGenerator : RaceTrackDropCellPositionGenerator
{
    MyRandomFactory@ myRandomFactory_RaceTrackRandomDropCellPositionGenerator;
    int cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator;
    int totalCells_RaceTrackRandomDropCellPositionGenerator;
    int[]@ rowArray_RaceTrackRandomDropCellPositionGenerator;
    int[]@ columnArray_RaceTrackRandomDropCellPositionGenerator;
    int cellWidth_RaceTrackRandomDropCellPositionGenerator;
    int cellHeight_RaceTrackRandomDropCellPositionGenerator;

    // Java field initializers run after the super constructor
    void jfields_RaceTrackRandomDropCellPositionGenerator()
    {
    @this.myRandomFactory_RaceTrackRandomDropCellPositionGenerator = MyRandomFactory::getInstance();
    this.cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator = 3;
    this.totalCells_RaceTrackRandomDropCellPositionGenerator = this.cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator * this.cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator;
    @this.rowArray_RaceTrackRandomDropCellPositionGenerator = array<int> = {0, 1, 2, 0, 1, 2, 0, 1, 2};
    @this.columnArray_RaceTrackRandomDropCellPositionGenerator = array<int> = {0, 0, 0, 1, 1, 1, 2, 2, 2};
    
    
    }
    

    RaceTrackRandomDropCellPositionGenerator@ jinit_RaceTrackRandomDropCellPositionGenerator()
    {
        this.jinit_RaceTrackDropCellPositionGenerator();
        this.jfields_RaceTrackRandomDropCellPositionGenerator();
        return this;
    }
    

    void update(AllBinaryGameLayerManager@ allBinaryGameLayerManager, BasicGeographicMap@ geographicMapInterface)
    {
        RaceTrackDropCellPositionGenerator::update(allBinaryGameLayerManager, geographicMapInterface);
        AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.cellWidth_RaceTrackRandomDropCellPositionGenerator = tiledLayer.getCellWidth() / this.cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator;
        this.cellHeight_RaceTrackRandomDropCellPositionGenerator = tiledLayer.getCellHeight() / this.cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator;
    }
    

    void drop(AllBinaryLayerManager@ allBinaryLayerManager, int index)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = cast<GeographicMapCellPosition>(this.list.get(index));
        GPoint@ point = geographicMapCellPosition.getPoint();
        int randomCell = this.myRandomFactory_RaceTrackRandomDropCellPositionGenerator.getAbsoluteNextInt(this.totalCells_RaceTrackRandomDropCellPositionGenerator);
        int row = this.rowArray_RaceTrackRandomDropCellPositionGenerator[randomCell];
        int column = this.columnArray_RaceTrackRandomDropCellPositionGenerator[randomCell];
        int x = point.getX() + (row * this.cellWidth_RaceTrackRandomDropCellPositionGenerator);
        int y = point.getY() + (column * this.cellHeight_RaceTrackRandomDropCellPositionGenerator);
        PickedUpLayerInterfaceFactoryInterface@ pickedUpLayerInterfaceFactory = DropLayerFactory::getInstance().getRandomInstance();
        AllBinaryTiledLayer@ tiledLayer = this.raceTrackGeographicMap.getAllBinaryTiledLayer();
        RaceTrackPickupLayer@ pickupLayer = cast<RaceTrackPickupLayer>(PickupLayerCircularStaticPool::getInstance_jstatic().getInstanceXYZ(pickedUpLayerInterfaceFactory, x, y, tiledLayer.getZP() + 3));
        pickupLayer.setTiledLayer(tiledLayer);
        allBinaryLayerManager.append(pickupLayer);
    }
}

namespace RaceTrackRandomDropCellPositionGenerator
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_SINGLETON = RaceTrackRandomDropCellPositionGenerator().jinit_RaceTrackRandomDropCellPositionGenerator();
    }

    RaceTrackRandomDropCellPositionGenerator@ jcell_SINGLETON;
    RaceTrackRandomDropCellPositionGenerator@ get_SINGLETON() property { jclinit(); return jcell_SINGLETON; }
    void set_SINGLETON(RaceTrackRandomDropCellPositionGenerator@ value) property { jclinit(); @jcell_SINGLETON = value; }
    

    RaceTrackRandomDropCellPositionGenerator@ getInstance()
    {
        return RaceTrackRandomDropCellPositionGenerator::SINGLETON;
    }
}

