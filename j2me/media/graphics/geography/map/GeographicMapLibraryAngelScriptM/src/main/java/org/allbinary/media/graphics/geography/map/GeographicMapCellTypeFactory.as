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

class GeographicMapCellTypeFactory : JObjectBase
{
    LogUtil@ logUtil;
    GeographicMapCellType@[]@ geographicMapCellTypeArray_GeographicMapCellTypeFactory;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellTypeFactory()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.geographicMapCellTypeArray_GeographicMapCellTypeFactory = array<GeographicMapCellType@>(512);
    }

    GeographicMapCellTypeFactory@ jinit_GeographicMapCellTypeFactory()
    {
        this.jfields_GeographicMapCellTypeFactory();
        return this;
    }
    

    GeographicMapCellType@ get(int type)
    {
        return this.geographicMapCellTypeArray_GeographicMapCellTypeFactory[type];
    }
    

    GeographicMapCellType@[]@ getGeographicMapCellTypeArray()
    {
        return this.geographicMapCellTypeArray_GeographicMapCellTypeFactory;
    }
    

    int getStartType()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getEndType()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getEmptyType()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    bool isPath(GeographicMapCellType@ cellType)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
}

namespace GeographicMapCellTypeFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GeographicMapCellTypeFactory().jinit_GeographicMapCellTypeFactory();
    }

    GeographicMapCellTypeFactory@ jcell_instance;
    GeographicMapCellTypeFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GeographicMapCellTypeFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GeographicMapCellTypeFactory@ getInstance()
    {
        return GeographicMapCellTypeFactory::instance;
    }
}

