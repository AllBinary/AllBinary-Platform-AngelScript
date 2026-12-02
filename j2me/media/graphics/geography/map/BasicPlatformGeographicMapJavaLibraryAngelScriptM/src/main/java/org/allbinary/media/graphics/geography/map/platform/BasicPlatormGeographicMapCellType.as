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
// package org.allbinary.media.graphics.geography.map.platform

class BasicPlatormGeographicMapCellType : JObjectBase
{
    int[]@ types_BasicPlatormGeographicMapCellType;
    

    BasicPlatormGeographicMapCellType@ jinit_BasicPlatormGeographicMapCellType(BasicArrayList@ types)
    {
        int size = types.size();
        int[]@ typeArray = array<int>(size);
        JInteger@ typeAsInteger;
        int type = 0;
        for (int index = 0; index < size; index++) {
            @typeAsInteger = (cast<JInteger>(types.get(index)));
            type = typeAsInteger.intValue();
            GeographicMapCellType().jinit_GeographicMapCellType(type, 0);
            typeArray[index] = type;
        }
        @this.types_BasicPlatormGeographicMapCellType = typeArray;
        return this;
    }
    

    bool isType(GeographicMapCellType@ type)
    {
        return this.hasType(type.getType());
    }
    

    bool hasType(int type)
    {
        int size = int(this.types_BasicPlatormGeographicMapCellType.length());
        for (int index = 0; index < size; index++) {
            if (this.types_BasicPlatormGeographicMapCellType[index] == type) {
                return true;
            }
        }
        return false;
    }
}

namespace BasicPlatormGeographicMapCellType
{
    

    BasicPlatormGeographicMapCellType@ createType(int type)
    {
        BasicArrayList@ types = BasicArrayListS().jinit_BasicArrayListS(1);
        types.add(SmallIntegerSingletonFactory::getInstance().getAt(type));
        BasicPlatormGeographicMapCellType@ basicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType().jinit_BasicPlatormGeographicMapCellType(types);
        return basicPlatormGeographicMapCellType;
    }
}

