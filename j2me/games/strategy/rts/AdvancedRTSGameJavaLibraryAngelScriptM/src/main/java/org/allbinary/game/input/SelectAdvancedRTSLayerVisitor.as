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
// package org.allbinary.game.input

class SelectAdvancedRTSLayerVisitor : Visitor
{
    SelectedRTSLayersPlayerGameInput@ selectedRTSLayersPlayerGameInput_SelectAdvancedRTSLayerVisitor;
    

    SelectAdvancedRTSLayerVisitor@ jinit_SelectAdvancedRTSLayerVisitor(SelectedRTSLayersPlayerGameInput@ selectedRTSLayersPlayerGameInput)
    {
        this.jinit_Visitor();
        @this.selectedRTSLayersPlayerGameInput_SelectAdvancedRTSLayerVisitor = selectedRTSLayersPlayerGameInput;
        return this;
    }
    

    JObject@ visit(JObject@ anyType)
    {
        CollidableDestroyableDamageableLayer@ selectedLayer = cast<CollidableDestroyableDamageableLayer>(anyType);
        if (selectedLayer !is CollidableDestroyableDamageableLayer::getNullInstance() && selectedLayer.getType() == BuildingLayer::getStaticType()) {
            AdvancedRTSGameLayer@ rtsGameLayer = cast<AdvancedRTSGameLayer>(selectedLayer);
            AssignWaypointsUtil@ assignWaypointsUtil = AssignWaypointsUtil::getInstance();
            BasicArrayList@ list = this.selectedRTSLayersPlayerGameInput_SelectAdvancedRTSLayerVisitor.getSelectedBasicArrayList();
            RTSLayer@ currentRTSLayer;
            UnitLayer@ unitLayer;
            for (int index = list.size() - 1; index >= 0; index--) {
                @currentRTSLayer = cast<RTSLayer>(list.get(index));
                if (currentRTSLayer.getType() == UnitLayer::getStaticType()) {
                    @unitLayer = cast<UnitLayer>(currentRTSLayer);
                    unitLayer.setParentLayer(rtsGameLayer);
                    assignWaypointsUtil.set(unitLayer, rtsGameLayer);
                }
            }
        }
        return NullUtil::getInstance().NULL_OBJECT;
    }
}

