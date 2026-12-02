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
// package org.allbinary.media.graphics.geography.map.drop

class DropCellPositionHistory : JObjectBase
{
    CellPositionFactory@ cellPositionFactory_DropCellPositionHistory;
    BasicArrayList@ positionList_DropCellPositionHistory;
    BasicArrayList@ layerList_DropCellPositionHistory;

    // Java field initializers run after the super constructor
    void jfields_DropCellPositionHistory()
    {
    @this.cellPositionFactory_DropCellPositionHistory = CellPositionFactory::getInstance();
    @this.positionList_DropCellPositionHistory = BasicArrayListD().jinit_BasicArrayListD();
    @this.layerList_DropCellPositionHistory = BasicArrayListD().jinit_BasicArrayListD();
    }

    DropCellPositionHistory@ jinit_DropCellPositionHistory()
    {
        this.jfields_DropCellPositionHistory();
        return this;
    }
    

    void add(CellPosition@ cellPosition, AllBinaryLayer@ layerInterface)
    {
        this.positionList_DropCellPositionHistory.add(cellPosition);
        this.layerList_DropCellPositionHistory.add(layerInterface);
    }
    

    void addAll(BasicArrayList@ list, AllBinaryLayer@ layerInterface)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            this.add(cast<CellPosition>(list.get(index)), layerInterface);
        }
    }
    

    void remove(CellPosition@ cellPosition)
    {
        int index = this.positionList_DropCellPositionHistory.indexOf(cellPosition);
        if (index >= 0) {
            this.positionList_DropCellPositionHistory.removeAt(index);
            this.layerList_DropCellPositionHistory.removeAt(index);
        }
    }
    

    void removeAll(AllBinaryLayer@ layerInterface)
    {
        int index = 0;
        while (index != -1) {
            index = this.layerList_DropCellPositionHistory.indexOf(layerInterface);
            if (index >= 0) {
                this.positionList_DropCellPositionHistory.removeAt(index);
                this.layerList_DropCellPositionHistory.removeAt(index);
            }
        }
    }
    

    void clear()
    {
        this.positionList_DropCellPositionHistory.clear();
        this.layerList_DropCellPositionHistory.clear();
    }
    

    bool isCellPositionWithDrop(CellPosition@ cellPosition)
    {
        return this.positionList_DropCellPositionHistory.contains(cellPosition);
    }
    

    bool anyCellPositionWithDrop(BasicArrayList@ list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            if (this.isCellPositionWithDrop(cast<CellPosition>(list.get(index)))) {
                return true;
            }
        }
        return false;
    }
    

    CellPosition@ getCellPositionWithDrop(BasicArrayList@ list)
    {
        CellPosition@ cellPosition;
        for (int index = list.size() - 1; index >= 0; index--) {
            @cellPosition = cast<CellPosition>(list.get(index));
            if (this.isCellPositionWithDrop(cellPosition)) {
                return cellPosition;
            }
        }
        return this.cellPositionFactory_DropCellPositionHistory.NONE;
    }
    

    AllBinaryLayer@ getLayerInterface(CellPosition@ cellPosition)
    {
        int index = this.positionList_DropCellPositionHistory.indexOf(cellPosition);
        if (index >= 0) {
            return cast<AllBinaryLayer>(this.layerList_DropCellPositionHistory.get(index));
        } else {
            return AllBinaryLayer::NULL_ALLBINARY_LAYER;
        }
        return null;
    }
}

namespace DropCellPositionHistory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_SINGLETON = DropCellPositionHistory().jinit_DropCellPositionHistory();
    }

    DropCellPositionHistory@ jcell_SINGLETON;
    DropCellPositionHistory@ get_SINGLETON() property { jclinit(); return jcell_SINGLETON; }
    void set_SINGLETON(DropCellPositionHistory@ value) property { jclinit(); @jcell_SINGLETON = value; }
    

    DropCellPositionHistory@ getInstance()
    {
        return DropCellPositionHistory::SINGLETON;
    }
}

