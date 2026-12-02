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
// package org.allbinary.game.media.graphics.geography.map.racetrack

class DynamicRaceTracksPathPrinter : RaceTracksPathPrinter
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_DynamicRaceTracksPathPrinter()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    DynamicRaceTracksPathPrinter@ jinit_DynamicRaceTracksPathPrinter()
    {
        this.jinit_RaceTracksPathPrinter();
        this.jfields_DynamicRaceTracksPathPrinter();
        return this;
    }
    

    void printAllPaths(RaceTrackGeographicMapInterfaceFactoryInterface@ raceTrackGeographicMapInterfaceFactoryInterface, PathFindingInfo@ pathFindingInfo, int size)
    {
        try {
            for (int index = 0; index < size; index++) {
                BasicGeographicMap@ geographicMapInterface = raceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance(SmallIntegerSingletonFactory::getInstance().getAt(index));
                BasicArrayList@ list = PathGenerator::getInstance().createList(geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance(), pathFindingInfo, 10);
                System::out_println("Track " + jstr(index));
                this.printPaths(list);
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
            }
            else { jthrow(jex0); }
        }
    }
}

