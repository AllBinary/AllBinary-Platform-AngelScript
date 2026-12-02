/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.input.form

class VisibleCellPositionsSingleton : JObjectBase, BuildingEventListenerInterface, ScrollMapEventListenerInterface
{
    int16[]@[]@ stationaryVisibleCellPositions_VisibleCellPositionsSingleton;
    int16[]@[]@ visibleCellPositions_VisibleCellPositionsSingleton;
    int16[]@[]@ currentlyVisibleCellPositions_VisibleCellPositionsSingleton;
    SimpleTiledLayer@ ALL_VISIBLE_TILEDLAYER;
    SimpleTiledLayer@ simpleTiledLayer_VisibleCellPositionsSingleton;
    SimpleTiledLayer@ paintSimpleTiledLayer_VisibleCellPositionsSingleton;
    int currentIndex_VisibleCellPositionsSingleton;

    // Java field initializers run after the super constructor
    void jfields_VisibleCellPositionsSingleton()
    {
    @this.stationaryVisibleCellPositions_VisibleCellPositionsSingleton = NullUtil::getInstance().NULL_SHORT_ARRAY_ARRAY;
    @this.visibleCellPositions_VisibleCellPositionsSingleton = NullUtil::getInstance().NULL_SHORT_ARRAY_ARRAY;
    @this.currentlyVisibleCellPositions_VisibleCellPositionsSingleton = NullUtil::getInstance().NULL_SHORT_ARRAY_ARRAY;
    @this.ALL_VISIBLE_TILEDLAYER = SimpleTiledLayer().jinit_SimpleTiledLayer(0, 0, 0, 0);
    @this.simpleTiledLayer_VisibleCellPositionsSingleton = this.ALL_VISIBLE_TILEDLAYER;
    @this.paintSimpleTiledLayer_VisibleCellPositionsSingleton = this.ALL_VISIBLE_TILEDLAYER;
    
    }
    

    VisibleCellPositionsSingleton@ jinit_VisibleCellPositionsSingleton()
    {
        this.jfields_VisibleCellPositionsSingleton();
        LocalPlayerBuildingEventHandler::getInstance().addListenerInterface(this);
        ScrollMapEventHandler::getInstance().addListenerInterface(this);
        return this;
    }
    

    void init(SimpleTiledLayer@ simpleTiledLayer)
    {
        @this.paintSimpleTiledLayer_VisibleCellPositionsSingleton = this.ALL_VISIBLE_TILEDLAYER;
        this.currentIndex_VisibleCellPositionsSingleton = 0;
        int rows = simpleTiledLayer.getRows();
        int columns = simpleTiledLayer.getColumns();
        @this.stationaryVisibleCellPositions_VisibleCellPositionsSingleton = jnewArray2_Short(rows, columns);
        @this.visibleCellPositions_VisibleCellPositionsSingleton = jnewArray2_Short(rows, columns);
        @this.currentlyVisibleCellPositions_VisibleCellPositionsSingleton = jnewArray2_Short(rows, columns);
        this.setSimpleTiledLayer(simpleTiledLayer);
    }
    

    void onEvent(AllBinaryEventObject@ eventObject)
    {
        ForcedLogUtil::log(EventStrings::getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onBuildingEvent(RTSLayerEvent@ event)
    {
        @this.paintSimpleTiledLayer_VisibleCellPositionsSingleton = this.simpleTiledLayer_VisibleCellPositionsSingleton;
    }
    

    void onMoveEvent(ScrollMapEvent@ scrollMapEvent)
    {
        this.move(scrollMapEvent.getDx(), scrollMapEvent.getDy());
    }
    

    void addStationaryCellPositions(BasicArrayList@ list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            CellPosition@ cellPosition = cast<CellPosition>(list.get(index));
            this.stationaryVisibleCellPositions_VisibleCellPositionsSingleton[cellPosition.getRow()][cellPosition.getColumn()]++;
        }
    }
    

    void removeStationaryCellPositions(BasicArrayList@ list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            CellPosition@ cellPosition = cast<CellPosition>(list.get(index));
            this.stationaryVisibleCellPositions_VisibleCellPositionsSingleton[cellPosition.getRow()][cellPosition.getColumn()]--;
        }
    }
    

    void update()
    {
        if (this.currentIndex_VisibleCellPositionsSingleton == 0) {
            int16[]@[]@ temp = this.currentlyVisibleCellPositions_VisibleCellPositionsSingleton;
            @this.currentlyVisibleCellPositions_VisibleCellPositionsSingleton = this.visibleCellPositions_VisibleCellPositionsSingleton;
            @this.visibleCellPositions_VisibleCellPositionsSingleton = temp;
            for (int index = int(this.visibleCellPositions_VisibleCellPositionsSingleton.length()) - 1; index >= 0; index--) {
                for (int index2 = int(this.visibleCellPositions_VisibleCellPositionsSingleton[0].length()) - 1; index2 >= 0; index2--) {
                    this.visibleCellPositions_VisibleCellPositionsSingleton[index][index2] = this.stationaryVisibleCellPositions_VisibleCellPositionsSingleton[index][index2];
                }
            }
        }
        this.currentIndex_VisibleCellPositionsSingleton++;
        if (this.currentIndex_VisibleCellPositionsSingleton > 10) {
            this.currentIndex_VisibleCellPositionsSingleton = 0;
        }
    }
    

    bool shouldProcess()
    {
        if (this.currentIndex_VisibleCellPositionsSingleton == 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void addCellPositions(BasicArrayList@ list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            CellPosition@ cellPosition = cast<CellPosition>(list.get(index));
            this.visibleCellPositions_VisibleCellPositionsSingleton[cellPosition.getRow()][cellPosition.getColumn()]++;
        }
    }
    

    bool isVisible(CellPosition@ cellPosition)
    {
        if (this.visibleCellPositions_VisibleCellPositionsSingleton[cellPosition.getRow()][cellPosition.getColumn()] > 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void move(int dx, int dy)
    {
        this.getSimpleTiledLayer().moveDXY(dx, dy);
    }
    

    void paint(Graphics@ graphics)
    {
        this.paintSimpleTiledLayer_VisibleCellPositionsSingleton.paint(graphics, this.currentlyVisibleCellPositions_VisibleCellPositionsSingleton);
    }
    

    void setSimpleTiledLayer(SimpleTiledLayer@ simpleTiledLayer)
    {
        @this.simpleTiledLayer_VisibleCellPositionsSingleton = simpleTiledLayer;
    }
    

    SimpleTiledLayer@ getSimpleTiledLayer()
    {
        return this.simpleTiledLayer_VisibleCellPositionsSingleton;
    }
}

namespace VisibleCellPositionsSingleton
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = VisibleCellPositionsSingleton().jinit_VisibleCellPositionsSingleton();
    }

    VisibleCellPositionsSingleton@ jcell_instance;
    VisibleCellPositionsSingleton@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(VisibleCellPositionsSingleton@ value) property { jclinit(); @jcell_instance = value; }
    

    VisibleCellPositionsSingleton@ getInstance()
    {
        return VisibleCellPositionsSingleton::instance;
    }
}

