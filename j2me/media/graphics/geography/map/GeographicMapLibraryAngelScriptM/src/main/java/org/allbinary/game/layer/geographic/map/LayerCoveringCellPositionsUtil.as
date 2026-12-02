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
// package org.allbinary.game.layer.geographic.map

class LayerCoveringCellPositionsUtil : JObjectBase
{
    CellPositionsUtil@ cellPositionsUtil_LayerCoveringCellPositionsUtil;

    // Java field initializers run after the super constructor
    void jfields_LayerCoveringCellPositionsUtil()
    {
    @this.cellPositionsUtil_LayerCoveringCellPositionsUtil = CellPositionsUtil::getInstance();
    }

    LayerCoveringCellPositionsUtil@ jinit_LayerCoveringCellPositionsUtil()
    {
        this.jfields_LayerCoveringCellPositionsUtil();
        return this;
    }
    

    BasicArrayList@ getAllXY(BasicGeographicMap@ geographicMapInterface, AllBinaryLayer@ layerInterface, int x, int y, BasicArrayList@ reusableList)
    {
        GeographicMapCellPosition@ topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y);
        return this.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList);
    }
    

    BasicArrayList@ getAll(BasicGeographicMap@ geographicMapInterface, GeographicMapCellPosition@ topLeftGeographicMapCellPosition, AllBinaryLayer@ layerInterface, BasicArrayList@ reusableList)
    {
        reusableList.clear();
        int columns = layerInterface.getWidth() / geographicMapInterface.getAllBinaryTiledLayer().getCellWidth();
        int rows = layerInterface.getHeight() / geographicMapInterface.getAllBinaryTiledLayer().getCellHeight();
        if (columns == 0) {
            columns = 1;
        }
        if (rows == 0) {
            rows = 1;
        }
        return this.cellPositionsUtil_LayerCoveringCellPositionsUtil.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList);
    }
}

namespace LayerCoveringCellPositionsUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = LayerCoveringCellPositionsUtil().jinit_LayerCoveringCellPositionsUtil();
    }

    LayerCoveringCellPositionsUtil@ jcell_instance;
    LayerCoveringCellPositionsUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(LayerCoveringCellPositionsUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    LayerCoveringCellPositionsUtil@ getInstance()
    {
        return LayerCoveringCellPositionsUtil::instance;
    }
}

