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

class GeographicMapCellType : JObjectBase
{
    LogUtil@ logUtil;
    int type_GeographicMapCellType;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellType()
    {
    @this.logUtil = LogUtil::getInstance();
    
    }
    

    GeographicMapCellType@ jinit_GeographicMapCellType(int type, int reset)
    {
        this.jfields_GeographicMapCellType();
        this.type_GeographicMapCellType = type;
        if (type != Integer::MIN_VALUE) {
            GeographicMapCellTypeFactory@ geographicMapCellTypeFactory = GeographicMapCellTypeFactory::getInstance();
            GeographicMapCellType@[]@ geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray();
            if (geographicMapCellTypeArray[type] is null || reset == 1) {
                @geographicMapCellTypeArray[type] = this;
            } else {
                if (reset != -1) {
                    jthrow(RuntimeException().jinit_RuntimeException());
                }
            }
        }
        return this;
    }
    

    int getType()
    {
        return this.type_GeographicMapCellType;
    }
    

    string toString()
    {
        return SmallIntegerSingletonFactory::getInstance().getAt(this.type_GeographicMapCellType).toString();
    }
}

namespace GeographicMapCellType
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = array<GeographicMapCellType@>(0);
        @jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE = GeographicMapCellType().jinit_GeographicMapCellType(Integer::MIN_VALUE, 0);
    }

    GeographicMapCellType@[]@ jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
    GeographicMapCellType@[]@ get_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY() property { jclinit(); return jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY; }
    void set_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(GeographicMapCellType@[]@ value) property { jclinit(); @jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = value; }

    GeographicMapCellType@ jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE;
    GeographicMapCellType@ get_NULL_GEOGRAPHIC_MAP_CELL_TYPE() property { jclinit(); return jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE; }
    void set_NULL_GEOGRAPHIC_MAP_CELL_TYPE(GeographicMapCellType@ value) property { jclinit(); @jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE = value; }
}

