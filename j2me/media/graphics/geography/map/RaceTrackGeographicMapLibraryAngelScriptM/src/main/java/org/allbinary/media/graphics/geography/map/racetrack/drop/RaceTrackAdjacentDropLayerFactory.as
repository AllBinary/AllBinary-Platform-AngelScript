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
// package org.allbinary.media.graphics.geography.map.racetrack.drop

class RaceTrackAdjacentDropLayerFactory : JObjectBase
{
    BasicArrayList@ list_RaceTrackAdjacentDropLayerFactory;
    BasicArrayListUtil@ basicArrayListUtil_RaceTrackAdjacentDropLayerFactory;

    // Java field initializers run after the super constructor
    void jfields_RaceTrackAdjacentDropLayerFactory()
    {
    @this.list_RaceTrackAdjacentDropLayerFactory = BasicArrayListD().jinit_BasicArrayListD();
    @this.basicArrayListUtil_RaceTrackAdjacentDropLayerFactory = BasicArrayListUtil::getInstance();
    }
    

    RaceTrackAdjacentDropLayerFactory@ jinit_RaceTrackAdjacentDropLayerFactory()
    {
        this.jfields_RaceTrackAdjacentDropLayerFactory();
        return this;
    }
    

    void clear()
    {
        this.list_RaceTrackAdjacentDropLayerFactory.clear();
    }
    

    int getSize()
    {
        return this.list_RaceTrackAdjacentDropLayerFactory.size();
    }
    

    LayerInterfaceFactoryInterface@ getRandomInstance()
    {
        return cast<LayerInterfaceFactoryInterface>(this.basicArrayListUtil_RaceTrackAdjacentDropLayerFactory.getRandom(this.list_RaceTrackAdjacentDropLayerFactory));
    }
    

    void add(LayerInterfaceFactoryInterface@ layerInterfaceFactoryInterface)
    {
        this.list_RaceTrackAdjacentDropLayerFactory.add(layerInterfaceFactoryInterface);
    }
}

namespace RaceTrackAdjacentDropLayerFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_DROP_LAYER_FACTORY = RaceTrackAdjacentDropLayerFactory().jinit_RaceTrackAdjacentDropLayerFactory();
    }

    RaceTrackAdjacentDropLayerFactory@ jcell_DROP_LAYER_FACTORY;
    RaceTrackAdjacentDropLayerFactory@ get_DROP_LAYER_FACTORY() property { jclinit(); return jcell_DROP_LAYER_FACTORY; }
    void set_DROP_LAYER_FACTORY(RaceTrackAdjacentDropLayerFactory@ value) property { jclinit(); @jcell_DROP_LAYER_FACTORY = value; }
    

    RaceTrackAdjacentDropLayerFactory@ getInstance()
    {
        return RaceTrackAdjacentDropLayerFactory::DROP_LAYER_FACTORY;
    }
}

