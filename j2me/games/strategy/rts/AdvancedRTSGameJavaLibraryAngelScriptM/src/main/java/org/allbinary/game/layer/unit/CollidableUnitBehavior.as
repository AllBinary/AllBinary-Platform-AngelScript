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
// package org.allbinary.game.layer.unit

class CollidableUnitBehavior : CollidableRTSBehavior
{
    LayerPartialCellPositionsUtil@ layerPartialCellPositionsUtil_CollidableUnitBehavior;
    CollidableUnitBehavior_SimpleSteeringVisitor@ simpleSteeringVisitor_CollidableUnitBehavior;

    // Java field initializers run after the super constructor
    void jfields_CollidableUnitBehavior()
    {
    @this.layerPartialCellPositionsUtil_CollidableUnitBehavior = LayerPartialCellPositionsUtil::getInstance();
    @this.simpleSteeringVisitor_CollidableUnitBehavior = CollidableUnitBehavior_SimpleSteeringVisitor().jinit_CollidableUnitBehavior_SimpleSteeringVisitor(this);
    }
    

    CollidableUnitBehavior@ jinit_CollidableUnitBehavior(bool collidable)
    {
        this.jinit_CollidableRTSBehavior(collidable);
        this.jfields_CollidableUnitBehavior();
        return this;
    }
    

    void collideNone(CollidableCompositeLayer@ ownerLayer, CollidableCompositeLayer@ collidableInterfaceCompositeInterface)
    {
        this.chase(ownerLayer, collidableInterfaceCompositeInterface);
        AdvancedRTSGameLayer@ rtsLayer = cast<AdvancedRTSGameLayer>(collidableInterfaceCompositeInterface);
        if (rtsLayer.getType() == UnitLayer::getStaticType()) {
            this.collideUnit(ownerLayer, cast<UnitLayer>(rtsLayer));
        }
    }
    

    bool steer(CollidableCompositeLayer@ ownerLayer, CollidableCompositeLayer@ collidableInterfaceCompositeInterface)
    {
        UnitLayer@ ownerUnitLayer = cast<UnitLayer>(ownerLayer);
        UnitLayer@ unitLayer = cast<UnitLayer>(collidableInterfaceCompositeInterface);
        AngleInfo@ angleInfo2 = unitLayer.getRotationAnimationInterface().getAngleInfoP();
        AngleInfo@ angleInfo = ownerUnitLayer.getRotationAnimationInterface().getAngleInfoP();
        int angle = angleInfo.getAngle() - angleInfo2.getAngle();
        if (angle < 90 || angle > 270) {
            return true;
        } else if (angle >= 90 || angle <= 270) {
            ownerUnitLayer.getGameKeyEventList().add(GameKeyEventFactory::getInstance().getInstanceForKey(ownerUnitLayer, Canvas::RIGHT));
            return false;
        }
        jthrow(Exception().jinit_Exception("Error"));
        return false;
    }
    

    void chase(CollidableCompositeLayer@ ownerLayer, CollidableCompositeLayer@ collidableInterfaceCompositeInterface)
    {
        AdvancedRTSGameLayer@ rtsLayer = cast<AdvancedRTSGameLayer>(collidableInterfaceCompositeInterface);
        if (rtsLayer.getType() == UnitLayer::getStaticType()) {
            if (!this.simpleSteeringVisitor_CollidableUnitBehavior.getList().contains(collidableInterfaceCompositeInterface)) {
                this.simpleSteeringVisitor_CollidableUnitBehavior.getList().add(collidableInterfaceCompositeInterface);
            }
            UnitLayer@ ownerUnitLayer = cast<UnitLayer>(ownerLayer);
            BasicArrayList@ list = ownerUnitLayer.getUnitWaypointBehavior().getSteeringVisitorList();
            if (!list.contains(this.simpleSteeringVisitor_CollidableUnitBehavior)) {
                list.add(this.simpleSteeringVisitor_CollidableUnitBehavior);
            }
        }
    }
    

    void collideUnit(CollidableCompositeLayer@ ownerLayer, UnitLayer@ unitLayer)
    {
        UnitLayer@ ownerUnitLayer = cast<UnitLayer>(ownerLayer);
        BasicArrayList@ partialPositionList = UnitLayer::getPartialpositionlist();
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(ownerUnitLayer.allBinaryGameLayerManagerP);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        BasicGeographicMap@ basicGeographicMap = geographicMapInterface;
        DropCellPositionHistory@ dropCellPositionHistory = DropCellPositionHistory::getInstance();
        TiledLayerUtil@ tiledLayerUtil = TiledLayerUtil::getInstance();
        AllBinaryTiledLayer@ tiledLayer = basicGeographicMap.getAllBinaryTiledLayer();
        if (ownerLayer.getXP() < unitLayer.getXP() && ownerLayer.getX2() > unitLayer.getXP()) {
            int diff = ownerLayer.getWidth() + 1;
            this.layerPartialCellPositionsUtil_CollidableUnitBehavior.getAllDXY(basicGeographicMap, ownerLayer, -diff, 0, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = unitLayer.getXP() - diff;
                int y = ownerLayer.getYP();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight());
                ownerLayer.setPosition(x, y, ownerLayer.getZP());
            }
            this.layerPartialCellPositionsUtil_CollidableUnitBehavior.getAllDXY(basicGeographicMap, unitLayer, diff, 0, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = unitLayer.getXP() + diff;
                int y = unitLayer.getYP();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight());
                unitLayer.setPosition(x, y, unitLayer.getZP());
            }
        }
        if (ownerLayer.getYP() < unitLayer.getYP() && ownerLayer.getY2() > unitLayer.getYP()) {
            int diff = ownerLayer.getHeight() + 1;
            this.layerPartialCellPositionsUtil_CollidableUnitBehavior.getAllDXY(basicGeographicMap, ownerLayer, 0, -diff, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = ownerLayer.getXP();
                int y = unitLayer.getYP() - diff;
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight());
                ownerLayer.setPosition(x, y, ownerLayer.getZP());
            }
            this.layerPartialCellPositionsUtil_CollidableUnitBehavior.getAllDXY(basicGeographicMap, unitLayer, 0, diff, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)) {
                int x = unitLayer.getXP();
                int y = unitLayer.getYP() + diff;
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight());
                unitLayer.setPosition(x, y, unitLayer.getZP());
            }
        }
    }
}

class CollidableUnitBehavior_SimpleSteeringVisitor : SteeringVisitor
{
    CollidableUnitBehavior@ jouter_CollidableUnitBehavior_SimpleSteeringVisitor;

    CollidableUnitBehavior_SimpleSteeringVisitor@ jinit_CollidableUnitBehavior_SimpleSteeringVisitor(CollidableUnitBehavior@ jouter)
    {
        @this.jouter_CollidableUnitBehavior_SimpleSteeringVisitor = jouter;
        this.jinit_SteeringVisitor();
        return this;
    }
        

        JObject@ visit(JObject@ anyType)
        {
            LogUtil@ logUtil = LogUtil::getInstance();
            try {
                CollidableCompositeLayer@ ownerLayer = cast<CollidableCompositeLayer>(anyType);
                if (this.getList().size() > 0) {
                    CollidableCompositeLayer@ allbinaryLayer = cast<CollidableCompositeLayer>(this.getList().get(0));
                    bool clear = this.jouter_CollidableUnitBehavior_SimpleSteeringVisitor.steer(ownerLayer, allbinaryLayer);
                    if (clear) {
                        this.getList().clear();
                        return NullUtil::getInstance().NULL_OBJECT;
                    }
                    return BooleanFactory::getInstance().TRUE;
                }
                return NullUtil::getInstance().NULL_OBJECT;
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                CommonStrings@ commonStrings = CommonStrings::getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return NullUtil::getInstance().NULL_OBJECT;
                }
                else { jthrow(jex0); }
            }
            return null;
        }
}

