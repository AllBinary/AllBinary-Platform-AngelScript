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

class DecalAnimationInterfaceFactory : JObjectBase
{

    DecalAnimationInterfaceFactory@ jinit_DecalAnimationInterfaceFactory()
    {
        return this;
    }
    

    AnimationInterfaceFactoryInterface@ getAnimationFactory(BasicGameResources@ basicGameResources, BasicColor@ basicColor)
    {
        AnimationInterfaceFactoryInterface@ animationInterfaceFactoryInterface;
        if (basicColor is BasicColorFactory::getInstance().RED) {
            @animationInterfaceFactoryInterface = FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance().get(basicGameResources.RESOURCE);
        } else {
            @animationInterfaceFactoryInterface = NullRotationAnimationFactory::getFactoryInstance();
        }
        return animationInterfaceFactoryInterface;
    }
}

namespace DecalAnimationInterfaceFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = DecalAnimationInterfaceFactory().jinit_DecalAnimationInterfaceFactory();
    }

    DecalAnimationInterfaceFactory@ jcell_instance;
    DecalAnimationInterfaceFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(DecalAnimationInterfaceFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    DecalAnimationInterfaceFactory@ getInstance()
    {
        return DecalAnimationInterfaceFactory::instance;
    }
}

