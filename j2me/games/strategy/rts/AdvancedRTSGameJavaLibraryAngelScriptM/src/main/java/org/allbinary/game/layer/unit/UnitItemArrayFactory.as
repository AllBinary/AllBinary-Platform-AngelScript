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

class UnitItemArrayFactory : JObjectBase, ItemArraySingletonFactoryInterface
{
    CommonSeps@ commonSeps_UnitItemArrayFactory;
    BasicColor@ basicColor_UnitItemArrayFactory;
    BasicGameResources@[]@ resources_UnitItemArrayFactory;

    // Java field initializers run after the super constructor
    void jfields_UnitItemArrayFactory()
    {
    @this.commonSeps_UnitItemArrayFactory = CommonSeps::getInstance();
    @this.basicColor_UnitItemArrayFactory = BasicColorFactory::getInstance().WHITE;
    
    }
    

    UnitItemArrayFactory@ jinit_UnitItemArrayFactory(BasicGameResources@[]@ resources)
    {
        this.jfields_UnitItemArrayFactory();
        @this.resources_UnitItemArrayFactory = resources;
        return this;
    }
    

    ABCustomItem@ createFlagItem(FlagGameResources@ flagResources, LayerInterfaceFactoryInterface@ layerInterfaceFactoryInterface)
    {
        string name = flagResources.NAME;
        int index = String::indexOf(name, this.commonSeps_UnitItemArrayFactory.SPACE);
        if (index >= 0) {
            name = String::substring(name, index);
        }
        return this.createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface);
    }
    

    ABCustomItem@ createNamedFlagItem(FlagGameResources@ flagResources, string name, LayerInterfaceFactoryInterface@ layerInterfaceFactoryInterface)
    {
        ImageCache@ IMAGE_CACHE = GameFeatureImageCacheFactory::getInstance();
        Image@ image = IMAGE_CACHE.getWithKey(jbox(flagResources.RESOURCE_ICON));
        ABCustomItem@ item = LayerInterfaceFactoryImageItem().jinit_LayerInterfaceFactoryImageItem(name, image, ImageItem::LAYOUT_DEFAULT, flagResources.NAME, this.basicColor_UnitItemArrayFactory, array<Animation@> = {RTSLayerTextAnimation().jinit_RTSLayerTextAnimation(RTSGameStrings::getInstance().DRAGGABLE, image)}, layerInterfaceFactoryInterface);
        return item;
    }
    

    ABCustomItem@[]@ getItems()
    {
        return UnitItemArrayFactory::ITEMS;
    }
    

    BasicGameResources@[]@ getResources()
    {
        return this.resources_UnitItemArrayFactory;
    }
    

    int indexOf(BasicGameResources@ basicGameResources)
    {
        for (int index = int(this.resources_UnitItemArrayFactory.length()) - 1; index >= 0; index--) {
            if (this.resources_UnitItemArrayFactory[index] is basicGameResources) {
                return index;
            }
        }
        return -1;
    }
}

namespace UnitItemArrayFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_ITEMS = CustomItemUtil::getInstance().CUSTOM_ITEM_ARRAY;
    }

    ABCustomItem@[]@ jcell_ITEMS;
    ABCustomItem@[]@ get_ITEMS() property { jclinit(); return jcell_ITEMS; }
    void set_ITEMS(ABCustomItem@[]@ value) property { jclinit(); @jcell_ITEMS = value; }
}

