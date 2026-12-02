/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer

class GeographicMapCellPositionArea : GeographicMapCellPositionAreaBase
{
    CellPositionsUtil@ cellPositionsUtil_GeographicMapCellPositionArea;
    LayerCoveringCellPositionsUtil@ layerCoveringCellPositionsUtil_GeographicMapCellPositionArea;
    BasicArrayList@ reusableOccupyingGeographicMapCellPositionList_GeographicMapCellPositionArea;
    BasicArrayList@ reusableSurroundingGeographicMapCellPositionList_GeographicMapCellPositionArea;
    CircularIndexUtil@ surroundingCircularIndexUtil_GeographicMapCellPositionArea;
    AllBinaryLayer@ layerInterface_GeographicMapCellPositionArea;
    BasicArrayList@ LIST_GeographicMapCellPositionArea;
    BasicArrayList@ occupyingGeographicMapCellPositionList_GeographicMapCellPositionArea;
    BasicArrayList@ surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellPositionArea()
    {
    @this.cellPositionsUtil_GeographicMapCellPositionArea = CellPositionsUtil::getInstance();
    @this.layerCoveringCellPositionsUtil_GeographicMapCellPositionArea = LayerCoveringCellPositionsUtil::getInstance();
    @this.reusableOccupyingGeographicMapCellPositionList_GeographicMapCellPositionArea = BasicArrayListS().jinit_BasicArrayListS(4);
    @this.reusableSurroundingGeographicMapCellPositionList_GeographicMapCellPositionArea = BasicArrayListS().jinit_BasicArrayListS(12);
    @this.surroundingCircularIndexUtil_GeographicMapCellPositionArea = CircularIndexUtil::createInstance(0);
    
    @this.LIST_GeographicMapCellPositionArea = BasicArrayListUtil::getInstance().getImmutableInstance();
    @this.occupyingGeographicMapCellPositionList_GeographicMapCellPositionArea = this.LIST_GeographicMapCellPositionArea;
    @this.surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea = this.LIST_GeographicMapCellPositionArea;
    }
    

    GeographicMapCellPositionArea@ jinit_GeographicMapCellPositionArea(AllBinaryLayer@ layerInterface)
    {
        this.jinit_GeographicMapCellPositionAreaBase();
        this.jfields_GeographicMapCellPositionArea();
        @this.layerInterface_GeographicMapCellPositionArea = layerInterface;
        return this;
    }
    

    void update(BasicGeographicMap@ geographicMapInterface)
    {
        @this.occupyingGeographicMapCellPositionList_GeographicMapCellPositionArea = this.layerCoveringCellPositionsUtil_GeographicMapCellPositionArea.getAllXY(geographicMapInterface, this.layerInterface_GeographicMapCellPositionArea, this.layerInterface_GeographicMapCellPositionArea.getXP(), this.layerInterface_GeographicMapCellPositionArea.getYP(), this.reusableOccupyingGeographicMapCellPositionList_GeographicMapCellPositionArea);
        @this.surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea = this.cellPositionsUtil_GeographicMapCellPositionArea.getAllSurrounding(geographicMapInterface, this.occupyingGeographicMapCellPositionList_GeographicMapCellPositionArea, this.reusableSurroundingGeographicMapCellPositionList_GeographicMapCellPositionArea);
        this.surroundingCircularIndexUtil_GeographicMapCellPositionArea.setSize(this.surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea.size());
    }
    

    BasicArrayList@ getOccupyingGeographicMapCellPositionList()
    {
        return this.occupyingGeographicMapCellPositionList_GeographicMapCellPositionArea;
    }
    

    BasicArrayList@ getSurroundingGeographicMapCellPositionList()
    {
        return this.surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea;
    }
    

    GeographicMapCellPosition@ getNextSurroundingGeographicMapCellPosition()
    {
        GeographicMapCellPosition@ geographicMapCellPosition = cast<GeographicMapCellPosition>(this.surroundingGeographicMapCellPositionList_GeographicMapCellPositionArea.get(this.surroundingCircularIndexUtil_GeographicMapCellPositionArea.getIndex()));
        this.surroundingCircularIndexUtil_GeographicMapCellPositionArea.next();
        return geographicMapCellPosition;
    }
}

