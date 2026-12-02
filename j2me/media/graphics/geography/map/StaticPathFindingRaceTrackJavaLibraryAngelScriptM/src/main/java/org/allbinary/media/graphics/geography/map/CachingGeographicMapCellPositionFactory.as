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

class CachingGeographicMapCellPositionFactory : BasicGeographicMapCellPositionFactory
{
    

    CachingGeographicMapCellPositionFactory@ jinit_CachingGeographicMapCellPositionFactory(BasicGeographicMap@ geographicMapInterface)
    {
        this.jinit_BasicGeographicMapCellPositionFactory(geographicMapInterface);
        return this;
    }
    

    GeographicMapCellPosition@ createInstance(int i_column, int i_row, int width, int height)
    {
        ABHashtable@ hashtable = GeographicMapCellPositionFactory::getHashtable();
        string cellPositionKey = CellPosition::toStringColRow(i_column, i_row);
        JObject@ cellPositionCanBeNull = hashtable.get(jbox(cellPositionKey));
        if (cellPositionCanBeNull is null) {
            @cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance(this.geographicMapInterface, i_column, i_row, this.getColumns(), this.getRows(), width, height);
            @this.geographicMapCellPositionArray[i_row][i_column] = cast<GeographicMapCellPosition>(cellPositionCanBeNull);
            hashtable.put(jbox(cellPositionKey), cellPositionCanBeNull);
        }
        return cast<GeographicMapCellPosition>(cellPositionCanBeNull);
    }
}

