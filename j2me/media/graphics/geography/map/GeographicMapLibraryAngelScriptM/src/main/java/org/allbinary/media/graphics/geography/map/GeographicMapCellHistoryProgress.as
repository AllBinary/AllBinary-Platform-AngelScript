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
// package org.allbinary.media.graphics.geography.map

class GeographicMapCellHistoryProgress : GeographicMapCellHistoryProgressBase
{
    int[]@ totalVisitedArray_GeographicMapCellHistoryProgress;
    GeographicMapCellHistory@[]@ geographicMapCellHistoryArray_GeographicMapCellHistoryProgress;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellHistoryProgress()
    {
    @this.totalVisitedArray_GeographicMapCellHistoryProgress = NullUtil::getInstance().NULL_INT_ARRAY;
    @this.geographicMapCellHistoryArray_GeographicMapCellHistoryProgress = GeographicMapCellHistory::NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY;
    }
    

    GeographicMapCellHistoryProgress@ jinit_GeographicMapCellHistoryProgress(GeographicMapCellHistory@[]@ geographicMapCellHistoryArray)
    {
        this.jinit_GeographicMapCellHistoryProgressBase();
        this.jfields_GeographicMapCellHistoryProgress();
        @this.geographicMapCellHistoryArray_GeographicMapCellHistoryProgress = geographicMapCellHistoryArray;
        this.init();
        return this;
    }
    

    void init()
    {
        @this.totalVisitedArray_GeographicMapCellHistoryProgress = array<int>(int(this.geographicMapCellHistoryArray_GeographicMapCellHistoryProgress.length()));
    }
    

    bool isAnyProgress()
    {
        bool isProgressing = false;
        int size = int(this.geographicMapCellHistoryArray_GeographicMapCellHistoryProgress.length());
        int currentTotalVisited = 0;
        int totalVisited = 0;
        for (int index = 0; index < size; index++) {
            totalVisited = this.geographicMapCellHistoryArray_GeographicMapCellHistoryProgress[index].getTotalVisited();
            currentTotalVisited = this.totalVisitedArray_GeographicMapCellHistoryProgress[index];
            if (currentTotalVisited < totalVisited) {
                isProgressing = true;
                this.totalVisitedArray_GeographicMapCellHistoryProgress[index] = totalVisited;
            }
        }
        return isProgressing;
    }
}

