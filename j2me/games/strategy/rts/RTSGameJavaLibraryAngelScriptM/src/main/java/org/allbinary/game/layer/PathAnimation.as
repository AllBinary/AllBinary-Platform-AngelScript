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

class PathAnimation : Animation
{
    LogUtil@ logUtil;
    LinePathAnimation@ linePathAnimation_PathAnimation;
    PathFindingLayerInterface@ pathFindingLayer_PathAnimation;
    AllBinaryGameLayerManager@ allBinaryGameLayerManagerP;
    BasicColor@ startColor_PathAnimation;
    BasicColor@ middleColor_PathAnimation;
    BasicColor@ endColor_PathAnimation;

    // Java field initializers run after the super constructor
    void jfields_PathAnimation()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    @this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager::getNullInstance();
    @this.startColor_PathAnimation = BasicColorFactory::getInstance().RED;
    @this.middleColor_PathAnimation = BasicColorFactory::getInstance().BLUE;
    @this.endColor_PathAnimation = BasicColorFactory::getInstance().GREEN;
    }
    

    PathAnimation@ jinit_PathAnimation(PathFindingLayerInterface@ pathFindingLayer, LinePathAnimation@ linePathAnimation)
    {
        this.jinit_Animation();
        this.jfields_PathAnimation();
        @this.pathFindingLayer_PathAnimation = pathFindingLayer;
        @this.linePathAnimation_PathAnimation = linePathAnimation;
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        @this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
    }
    

    void nextFrame()
    {
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        try {
            WaypointBehaviorBase@ waypointBehaviorBase = this.pathFindingLayer_PathAnimation.getWaypointBehavior();
            if (waypointBehaviorBase !is null) {
                GeographicMapCellHistory@ geographicMapCellHistory = waypointBehaviorBase.getCurrentGeographicMapCellHistory();
                BasicArrayList@ list = geographicMapCellHistory.getTracked();
                int size = list.size();
                if (size > 0) {
                    GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.allBinaryGameLayerManagerP);
                    BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                    AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                    GeographicMapCellPosition@ geographicMapCellPosition = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    GPoint@ nextPoint;
                    GPoint@ point;
                    int start = size - 2;
                    for (int index = 0; index < size - 1; index++) {
                        if (index == start) {
                            this.setBasicColorP(this.startColor_PathAnimation);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        } else if (geographicMapCellHistory.isVisited(geographicMapCellPosition)) {
                            this.setBasicColorP(this.endColor_PathAnimation);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        } else {
                            this.setBasicColorP(this.middleColor_PathAnimation);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        }
                        @geographicMapCellPosition = cast<GeographicMapCellPosition>(list.get(index));
                        @point = geographicMapCellPosition.getMidPoint();
                        @geographicMapCellPosition = cast<GeographicMapCellPosition>(list.get(index + 1));
                        @nextPoint = geographicMapCellPosition.getMidPoint();
                        this.linePathAnimation_PathAnimation.paint(graphics, point, nextPoint, tiledLayer);
                    }
                }
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.putF("Cleared Target", this, CanvasStrings::getInstance().PAINT);
            }
            else { jthrow(jex0); }
        }
    }
}

