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
// package org.allbinary.media.graphics.geography.map

class GeographicMapCellPositionFactory : GeographicMapCellPositionBaseFactory
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellPositionFactory()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    GeographicMapCellPositionFactory@ jinit_GeographicMapCellPositionFactory()
    {
        this.jinit_GeographicMapCellPositionBaseFactory();
        this.jfields_GeographicMapCellPositionFactory();
        return this;
    }
    

    BasicGeographicMapCellPositionFactory@ getInstance(BasicGeographicMap@ geographicMapInterface)
    {
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        AllBinaryTiledLayer@ allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        JObject@ geographicMapCellPositionFactoryCanBeNull = GeographicMapCellPositionFactory::hashtable.get(allBinaryTiledLayer.getDataId());
        if (geographicMapCellPositionFactoryCanBeNull is null) {
            this.logUtil.putF(StringMaker().jinit_StringMaker().append("Creating GeographicMapCellPositionFactory for TileLayer: ").appendint(allBinaryTiledLayer.getDataId().intValue()).toString(), this, commonStrings.GET_INSTANCE);
            @geographicMapCellPositionFactoryCanBeNull = BasicGeographicMapCellPositionFactory().jinit_BasicGeographicMapCellPositionFactory(geographicMapInterface);
            GeographicMapCellPositionFactory::hashtable.put(allBinaryTiledLayer.getDataId(), geographicMapCellPositionFactoryCanBeNull);
            return cast<BasicGeographicMapCellPositionFactory>(geographicMapCellPositionFactoryCanBeNull);
        } else {
            this.logUtil.putF(StringMaker().jinit_StringMaker().append("Reusing GeographicMapCellPositionFactory for TileLayer: ").appendint(allBinaryTiledLayer.getDataId().intValue()).toString(), this, commonStrings.GET_INSTANCE);
            return cast<BasicGeographicMapCellPositionFactory>(geographicMapCellPositionFactoryCanBeNull);
        }
        return null;
    }
}

namespace GeographicMapCellPositionFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_hashtable = StdUtil::getInstance().createHashtable();
    }

    ABHashtable@ jcell_hashtable;
    ABHashtable@ get_hashtable() property { jclinit(); return jcell_hashtable; }
    void set_hashtable(ABHashtable@ value) property { jclinit(); @jcell_hashtable = value; }
    

    ABHashtable@ getHashtable()
    {
        return GeographicMapCellPositionFactory::hashtable;
    }
}

