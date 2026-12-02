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

class BasicGeographicMapCellPositionFactory : JObjectBase
{
    LogUtil@ logUtil;
    GeographicMapCellPosition@[]@[]@ geographicMapCellPositionArray;
    BasicGeographicMap@ geographicMapInterface;
    GeographicMapCellPositionFactoryInterface@ geographicMapCellPositionFactoryInterface;
    int columns_BasicGeographicMapCellPositionFactory;
    int rows_BasicGeographicMapCellPositionFactory;
    AllBinaryTiledLayer@ tiledLayer_BasicGeographicMapCellPositionFactory;

    // Java field initializers run after the super constructor
    void jfields_BasicGeographicMapCellPositionFactory()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    
    
    
    
    }
    

    BasicGeographicMapCellPositionFactory@ jinit_BasicGeographicMapCellPositionFactory(BasicGeographicMap@ geographicMapInterface)
    {
        this.jfields_BasicGeographicMapCellPositionFactory();
        @this.geographicMapInterface = geographicMapInterface;
        @this.geographicMapCellPositionFactoryInterface = this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface();
        @this.tiledLayer_BasicGeographicMapCellPositionFactory = this.geographicMapInterface.getAllBinaryTiledLayer();
        this.columns_BasicGeographicMapCellPositionFactory = this.tiledLayer_BasicGeographicMapCellPositionFactory.getColumns();
        this.rows_BasicGeographicMapCellPositionFactory = this.tiledLayer_BasicGeographicMapCellPositionFactory.getRows();
        @this.geographicMapCellPositionArray = BasicGeographicMapCellPositionFactory::jnewArray2_GeographicMapCellPosition(this.rows_BasicGeographicMapCellPositionFactory, this.columns_BasicGeographicMapCellPositionFactory);
        this.init();
        return this;
    }
    

    void init()
    {
        AllBinaryTiledLayer@ tiledLayer = this.tiledLayer_BasicGeographicMapCellPositionFactory;
        int columns = this.getColumns();
        int rows = this.getRows();
        int width = tiledLayer.getCellWidth();
        int height = tiledLayer.getCellHeight();
        for (int column = 0; column < columns; column++) {
            for (int row = 0; row < rows; row++) {
                this.createInstance(column, row, width, height);
            }
        }
    }
    

    void visit(GeographicMapCellPositionFactoryInitVisitorInterface@ geographicMapCelPositionFactoryInitVisitorInterface)
    {
        AllBinaryTiledLayer@ tiledLayer = this.tiledLayer_BasicGeographicMapCellPositionFactory;
        int columns = this.getColumns();
        int rows = this.getRows();
        try {
            GeographicMapCellPosition@ cellPosition;
            for (int column = 0; column < columns; column++) {
                for (int row = 0; row < rows; row++) {
                    @cellPosition = this.getAt(column, row);
                    geographicMapCelPositionFactoryInitVisitorInterface.visit(tiledLayer, cellPosition);
                }
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonSeps@ commonSeps = CommonSeps::getInstance();
            this.logUtil.put(StringMaker().jinit_StringMaker().append(commonSeps.BRACKET_OPEN).appendint(rows).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(columns).append(commonSeps.BRACKET_CLOSE).toString(), this, "visit", e);
            jthrow(e);
            }
            else { jthrow(jex0); }
        }
    }
    

    GeographicMapCellPosition@ getAt(int i_column, int i_row)
    {
        return this.geographicMapCellPositionArray[i_row][i_column];
    }
    

    GeographicMapCellPosition@ getInstance(GeographicMapCellPosition@ anotherMapGeographicMapCellPosition)
    {
        return this.getAt(anotherMapGeographicMapCellPosition.getColumn(), anotherMapGeographicMapCellPosition.getRow());
    }
    

    GeographicMapCellPosition@ createInstance(int i_column, int i_row, int width, int height)
    {
        JObject@ cellPositionCanBeNull = this.geographicMapCellPositionArray[i_row][i_column];
        if (cellPositionCanBeNull is null) {
            @cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance(this.geographicMapInterface, i_column, i_row, this.columns_BasicGeographicMapCellPositionFactory, this.rows_BasicGeographicMapCellPositionFactory, width, height);
            @this.geographicMapCellPositionArray[i_row][i_column] = cast<GeographicMapCellPosition>(cellPositionCanBeNull);
        }
        return cast<GeographicMapCellPosition>(cellPositionCanBeNull);
    }
    

    int getColumns()
    {
        return this.columns_BasicGeographicMapCellPositionFactory;
    }
    

    int getRows()
    {
        return this.rows_BasicGeographicMapCellPositionFactory;
    }
}

namespace BasicGeographicMapCellPositionFactory
{

    GeographicMapCellPosition@[]@[]@ jnewArray2_GeographicMapCellPosition(int a, int b)
    {
        GeographicMapCellPosition@[]@[]@ result = array<GeographicMapCellPosition@[]@>(a);
        for (int i = 0; i < a; i++) { @result[i] = array<GeographicMapCellPosition@>(b); }
        return result;
    }
}

