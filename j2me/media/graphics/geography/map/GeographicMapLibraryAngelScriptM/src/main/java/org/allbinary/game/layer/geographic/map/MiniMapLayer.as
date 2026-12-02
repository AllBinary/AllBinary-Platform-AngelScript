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

class MiniMapLayer : AllBinaryLayer, GeographicMapCellPositionEventListenerInterface
{
    AllBinaryTiledLayer@ allBinaryTiledLayer;
    BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory_MiniMapLayer;
    BasicArrayList@ list_MiniMapLayer;
    BasicArrayList@ basicColorList_MiniMapLayer;
    BasicArrayList@ positionList_MiniMapLayer;
    CircleFilledAnimation@ animationInterface_MiniMapLayer;
    

    MiniMapLayer@ jinit_MiniMapLayer(BasicGeographicMap@ geographicMapInterface, ViewPositionBase@ viewPosition)
    {
        this.jinit_AllBinaryLayer(StringUtil::getInstance().EMPTY_STRING, Rectangle().jinit_Rectangle(PointFactory::getInstance().createXY(0, viewPosition.getY()), geographicMapInterface.getAllBinaryTiledLayer().getWidth(), geographicMapInterface.getAllBinaryTiledLayer().getHeight()), viewPosition);
        @this.allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        @this.geographicMapCellPositionFactory_MiniMapLayer = geographicMapInterface.getGeographicMapCellPositionFactory();
        @this.animationInterface_MiniMapLayer = CircleFilledAnimation().jinit_CircleFilledAnimation(this.allBinaryTiledLayer.getCellWidth(), this.allBinaryTiledLayer.getCellHeight(), BasicColorFactory::getInstance().WHITE);
        @this.list_MiniMapLayer = BasicArrayListD().jinit_BasicArrayListD();
        @this.basicColorList_MiniMapLayer = BasicArrayListD().jinit_BasicArrayListD();
        @this.positionList_MiniMapLayer = BasicArrayListD().jinit_BasicArrayListD();
        GeographicMapCellPositionEventHandler::getInstance().addListener(this);
        this.init();
        return this;
    }
    

    void init()
    {
        this.allBinaryTiledLayer.setPosition(this.x, this.y, this.z);
    }
    

    void onEvent(AllBinaryEventObject@ eventObject)
    {
        ForcedLogUtil::log(EventStrings::getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onRemoveGeographicMapCellPositionEvent(GeographicMapCellPositionEvent@ geographicMapCellPositionEvent)
    {
        ColorCompositeInterface@ colorCompositeInterface = cast<ColorCompositeInterface>(geographicMapCellPositionEvent.getSource());
        int index = this.list_MiniMapLayer.indexOf(colorCompositeInterface);
        if (index >= 0) {
            this.list_MiniMapLayer.removeAt(index);
            this.basicColorList_MiniMapLayer.removeAt(index);
            this.positionList_MiniMapLayer.removeAt(index);
        }
    }
    

    void onGeographicMapCellPositionEvent(GeographicMapCellPositionEvent@ geographicMapCellPositionEvent)
    {
        ColorCompositeInterface@ colorCompositeInterface = cast<ColorCompositeInterface>(geographicMapCellPositionEvent.getSource());
        int layerIndex = -1;
        int size = this.list_MiniMapLayer.size();
        ColorCompositeInterface@ nextColorCompositeInterface;
        for (int index = 0; index < size; index++) {
            @nextColorCompositeInterface = cast<ColorCompositeInterface>(this.list_MiniMapLayer.get(index));
            if (nextColorCompositeInterface is colorCompositeInterface) {
                layerIndex = index;
                break;
            }
        }
        GeographicMapCellPosition@ geographicMapCellPosition = this.geographicMapCellPositionFactory_MiniMapLayer.getInstance(geographicMapCellPositionEvent.getGeographicMapCellPosition());
        GPoint@ point = geographicMapCellPosition.getPoint();
        if (layerIndex == -1) {
            this.list_MiniMapLayer.add(colorCompositeInterface);
            BasicColor@ basicColor = colorCompositeInterface.getBasicColorP();
            this.basicColorList_MiniMapLayer.add(basicColor);
            this.positionList_MiniMapLayer.add(point);
            layerIndex = this.basicColorList_MiniMapLayer.size() - 1;
        } else {
            this.positionList_MiniMapLayer.set(layerIndex, point);
        }
    }
    

    void paintDots(Graphics@ graphics)
    {
        BasicArrayList@ localPositionList = this.positionList_MiniMapLayer;
        BasicArrayList@ localBasicColorList = this.basicColorList_MiniMapLayer;
        int length = localPositionList.size();
        GPoint@ point;
        BasicColor@ basicColor;
        for (int index = length; --index >= 0; ) {
            @point = cast<GPoint>(localPositionList.get(index));
            @basicColor = cast<BasicColor>(localBasicColorList.get(index));
            graphics.setColor(basicColor.intValue());
            this.animationInterface_MiniMapLayer.setBasicColorP(basicColor);
            this.animationInterface_MiniMapLayer.paintXY(graphics, point.getX() + this.x, point.getY() + this.y);
        }
    }
    

    void paint(Graphics@ graphics)
    {
        this.allBinaryTiledLayer.paint(graphics);
        this.paintDots(graphics);
    }
}

