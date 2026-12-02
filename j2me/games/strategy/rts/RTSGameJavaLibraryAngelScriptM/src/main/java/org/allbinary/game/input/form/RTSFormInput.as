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
// package org.allbinary.game.input.form

class RTSFormInput : JObjectBase
{
    LogUtil@ logUtil;
    GroupCommonFactory@ groupCommonFactory_RTSFormInput;
    ABHashtable@ hashtable_RTSFormInput;
    CollidableDestroyableDamageableLayer@[]@ newUnconstructedRTSLayerInterfaceArray;
    Group@[]@ groupInterfaceArray;
    GeographicMapCellPosition@ selectedGeographicCellPosition_RTSFormInput;
    bool stickyItemSelected_RTSFormInput;
    int selectedStickyItemIndex_RTSFormInput;
    ABCustomItem@ selectedStickyItem_RTSFormInput;

    // Java field initializers run after the super constructor
    void jfields_RTSFormInput()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.groupCommonFactory_RTSFormInput = GroupCommonFactory::getInstance();
    @this.hashtable_RTSFormInput = StdUtil::getInstance().createHashtable();
    @this.newUnconstructedRTSLayerInterfaceArray = array<CollidableDestroyableDamageableLayer@>(7);
    
    @this.selectedGeographicCellPosition_RTSFormInput = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    
    
    @this.selectedStickyItem_RTSFormInput = ABCustomItem::getNullInstance();
    }
    

    RTSFormInput@ jinit_RTSFormInput(Group@[]@ groupInterfaceArray)
    {
        this.jfields_RTSFormInput();
        int size = int(this.newUnconstructedRTSLayerInterfaceArray.length());
        for (int index = 0; index < size; index++) {
            @this.newUnconstructedRTSLayerInterfaceArray[index] = CollidableDestroyableDamageableLayer::getNullInstance();
        }
        @this.groupInterfaceArray = groupInterfaceArray;
        this.hashtable_RTSFormInput.put(jbox(DirectionFactory::getInstance().NAME), DirectionFactory::getInstance().DOWN);
        if (groupInterfaceArray !is null) {
            this.hashtable_RTSFormInput.put(this.groupCommonFactory_RTSFormInput.ID, jboxRef(ref(@groupInterfaceArray)));
        }
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
    }
    

    void processAtPoint(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, GPoint@ point)
    {
        int index = this.getIndexAt(rtsPlayerLayerInterface, point);
        if (index < 0) {
            return;
        }
        ScrollSelectionForm@ scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        ABCustomItem@ item = scrollSelectionForm.get(index);
        if (item is null) {
            return;
        }
        this.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
    }
    

    void process(AllBinaryLayerManager@ layerManager)
    {
        this.setAllBinaryGameLayerManager(cast<AllBinaryGameLayerManager>(layerManager));
    }
    

    void processGameSpecific(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, ABCustomItem@ item, int index)
    {
    }
    

    bool processSticky(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, GPoint@ point)
    {
        int index = this.getIndexAt(rtsPlayerLayerInterface, point);
        if (index < 0) {
            return false;
        }
        ScrollSelectionForm@ scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        ABCustomItem@ item = scrollSelectionForm.get(index);
        if (item is null) {
            return false;
        }
        this.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        return true;
    }
    

    void processStickyGameSpecific(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, ABCustomItem@ item, int index)
    {
    }
    

    ABCustomItem@ getItemAt(RTSPlayerLayerInterface@ rtsPlayerLayerInterface, GPoint@ point)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append("Point: ").append(StringUtil::getInstance().toString(point)).toString(), this, "getItemAt");
        ScrollSelectionForm@ scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        return scrollSelectionForm.getSelectedItem(point);
    }
    

    int getIndexAt(RTSPlayerLayerInterface@ rtsPlayerLayerInterface, GPoint@ point)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append("Point: ").append(StringUtil::getInstance().toString(point)).toString(), this, "getItemAt");
        ScrollSelectionForm@ scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        return scrollSelectionForm.getSelectedIndexForPoint(point);
    }
    

    CollidableDestroyableDamageableLayer@ getInstance(AllBinaryLayerManager@ layerManager, ABCustomItem@ aItem, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        LayerInterfaceFactoryImageItem@ item = cast<LayerInterfaceFactoryImageItem>(aItem);
        LayerInterfaceFactoryInterface@ layerInterfaceFactoryInterface = item.getLayerInterfaceFactoryInterface();
        GPoint@ cellPoint = geographicMapCellPosition.getPoint();
        if (layerInterfaceFactoryInterface !is null) {
            this.hashtable_RTSFormInput.put(AllBinaryGameLayerManager::ID, layerManager);
            return cast<RTSLayer>(layerInterfaceFactoryInterface.getNextInstance(this.getHashtable(), cellPoint.getX(), cellPoint.getY(), cellPoint.getZ()));
        }
        return CollidableDestroyableDamageableLayer::getNullInstance();
    }
    

    GeographicMapCellPosition@ getSelectedGeographicCellPosition()
    {
        return this.selectedGeographicCellPosition_RTSFormInput;
    }
    

    void setSelectedGeographicCellPosition(GeographicMapCellPosition@ selectedGeographicCellPosition)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append("Selected GeographicMapCellPosition: ").append(selectedGeographicCellPosition.toString()).toString(), this, "setSelectedGeographicCellPosition");
        @this.selectedGeographicCellPosition_RTSFormInput = selectedGeographicCellPosition;
    }
    

    bool isStickyItemSelected()
    {
        return this.stickyItemSelected_RTSFormInput;
    }
    

    void setStickyItemSelected(bool stickyItemSelected)
    {
        this.stickyItemSelected_RTSFormInput = stickyItemSelected;
    }
    

    ABCustomItem@ getSelectedStickyItem()
    {
        return this.selectedStickyItem_RTSFormInput;
    }
    

    void setSelectedStickyItem(ABCustomItem@ selectedStickyItem)
    {
        @this.selectedStickyItem_RTSFormInput = selectedStickyItem;
    }
    

    int getSelectedStickyItemIndex()
    {
        return this.selectedStickyItemIndex_RTSFormInput;
    }
    

    void setSelectedStickyItemIndex(int selectedStickyItemIndex)
    {
        this.selectedStickyItemIndex_RTSFormInput = selectedStickyItemIndex;
    }
    

    ABHashtable@ getHashtable()
    {
        return this.hashtable_RTSFormInput;
    }
}

