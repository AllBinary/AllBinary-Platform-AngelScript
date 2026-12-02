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

class CompositeRTSFormInput : RTSFormInput
{
    RTSFormInput@[]@ rtsFormInputArray_CompositeRTSFormInput;
    int[]@ itemIndex_CompositeRTSFormInput;
    bool isPrimaryWaypointCreator_CompositeRTSFormInput;
    

    CompositeRTSFormInput@ jinit_CompositeRTSFormInput(Group@[]@ groupInterface, bool isPrimaryWaypointCreator, int[]@ itemIndex)
    {
        this.jinit_RTSFormInput(groupInterface);
        @this.itemIndex_CompositeRTSFormInput = itemIndex;
        this.isPrimaryWaypointCreator_CompositeRTSFormInput = isPrimaryWaypointCreator;
        @this.rtsFormInputArray_CompositeRTSFormInput = array<RTSFormInput@>(2);
        @this.rtsFormInputArray_CompositeRTSFormInput[0] = WaypointRTSFormInput().jinit_WaypointRTSFormInput(this.groupInterfaceArray, isPrimaryWaypointCreator);
        @this.rtsFormInputArray_CompositeRTSFormInput[1] = UnitRTSFormInput().jinit_UnitRTSFormInput(this.groupInterfaceArray);
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        RTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(allBinaryGameLayerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        int size = int(this.rtsFormInputArray_CompositeRTSFormInput.length());
        for (int index = 0; index < size; index++) {
            this.rtsFormInputArray_CompositeRTSFormInput[index].setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
    }
    

    void processAtPoint(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, GPoint@ point)
    {
        ScrollSelectionForm@ scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        int index = scrollSelectionForm.getSelectedIndexForPoint(point);
        if (this.isStickyItemSelected() && associatedRtsLayer is CollidableDestroyableDamageableLayer::getNullInstance()) {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex_CompositeRTSFormInput[0]) {
                this.rtsFormInputArray_CompositeRTSFormInput[0].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
            }
        } else if (index > this.itemIndex_CompositeRTSFormInput[0]) {
            this.rtsFormInputArray_CompositeRTSFormInput[1].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
        }
    }
    

    void processGameSpecific(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, ABCustomItem@ item, int index)
    {
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        this.logUtil.putF(CommonLabels::getInstance().INDEX_LABEL + jstr(index) + " > " + jstr(this.itemIndex_CompositeRTSFormInput[0]), this, commonStrings.PROCESS);
        if (this.isStickyItemSelected() && associatedRtsLayer is CollidableDestroyableDamageableLayer::getNullInstance()) {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex_CompositeRTSFormInput[0]) {
                this.rtsFormInputArray_CompositeRTSFormInput[0].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
            }
        } else if (index > this.itemIndex_CompositeRTSFormInput[0]) {
            this.rtsFormInputArray_CompositeRTSFormInput[1].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        }
    }
    

    bool processSticky(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, GPoint@ point)
    {
        return this.rtsFormInputArray_CompositeRTSFormInput[0].processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
    }
    

    void processStickyGameSpecific(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, ABCustomItem@ item, int index)
    {
        this.rtsFormInputArray_CompositeRTSFormInput[0].processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
    }
    

    int getSelectedStickyItemIndex()
    {
        return this.rtsFormInputArray_CompositeRTSFormInput[0].getSelectedStickyItemIndex();
    }
    

    bool isStickyItemSelected()
    {
        return this.rtsFormInputArray_CompositeRTSFormInput[0].isStickyItemSelected();
    }
    

    void setStickyItemSelected(bool stickyItemSelected)
    {
        this.rtsFormInputArray_CompositeRTSFormInput[0].setStickyItemSelected(stickyItemSelected);
    }
    

    ABCustomItem@ getSelectedStickyItem()
    {
        return this.rtsFormInputArray_CompositeRTSFormInput[0].getSelectedStickyItem();
    }
    

    void setSelectedStickyItem(ABCustomItem@ selectedStickyItem)
    {
        this.rtsFormInputArray_CompositeRTSFormInput[0].setSelectedStickyItem(selectedStickyItem);
    }
}

