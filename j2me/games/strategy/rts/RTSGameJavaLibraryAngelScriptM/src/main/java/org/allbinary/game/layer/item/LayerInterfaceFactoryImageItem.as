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
// package org.allbinary.game.layer.item

class LayerInterfaceFactoryImageItem : ABCustomImageItem
{
    Animation@[]@ animationArray_LayerInterfaceFactoryImageItem;
    LayerInterfaceFactoryInterface@ layerInterfaceFactoryInterface_LayerInterfaceFactoryImageItem;
    

    LayerInterfaceFactoryImageItem@ jinit_LayerInterfaceFactoryImageItem(string label, Image@ img, int layout, string altText, BasicColor@ basicColor, Animation@[]@ animationArray, LayerInterfaceFactoryInterface@ layerInterfaceFactoryInterface)
    {
        this.jinit_ABCustomImageItem(label, img, layout, altText, basicColor, 0);
        @this.animationArray_LayerInterfaceFactoryImageItem = animationArray;
        @this.layerInterfaceFactoryInterface_LayerInterfaceFactoryImageItem = layerInterfaceFactoryInterface;
        return this;
    }
    

    LayerInterfaceFactoryInterface@ getLayerInterfaceFactoryInterface()
    {
        return this.layerInterfaceFactoryInterface_LayerInterfaceFactoryImageItem;
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        ABCustomImageItem::paintXY(graphics, x, y);
        for (int index = int(this.animationArray_LayerInterfaceFactoryImageItem.length()); --index >= 0; ) {
            this.animationArray_LayerInterfaceFactoryImageItem[index].paintXY(graphics, x, y);
        }
    }
}

