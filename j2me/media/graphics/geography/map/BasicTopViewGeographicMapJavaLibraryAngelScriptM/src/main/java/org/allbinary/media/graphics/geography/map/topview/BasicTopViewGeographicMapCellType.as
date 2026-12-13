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
// package org.allbinary.media.graphics.geography.map.topview

class BasicTopViewGeographicMapCellType : JObjectBase
{
    LogUtil@ logUtil;
    string name;
    int cost;
    int[]@ types_BasicTopViewGeographicMapCellType;

    // Java field initializers run after the super constructor
    void jfields_BasicTopViewGeographicMapCellType()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    
    }
    

    BasicTopViewGeographicMapCellType@ jinit_BasicTopViewGeographicMapCellType(string name, BasicArrayList@ types, int cost)
    {
        this.jfields_BasicTopViewGeographicMapCellType();
        int size = types.size();
        int[]@ typeArray = array<int>(size);
        JInteger@ typeAsInteger;
        int type = 0;
        for (int index = 0; index < size; index++) {
            @typeAsInteger = (cast<JInteger>(types.get(index)));
            type = typeAsInteger.intValue();
            if (GeographicMapCellTypeFactory::getInstance().getGeographicMapCellTypeArray()[type] is null) {
                RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType(name, type, cost, 0);
            } else {
            }
            typeArray[index] = type;
        }
        this.name = name;
        this.cost = cost;
        @this.types_BasicTopViewGeographicMapCellType = typeArray;
        return this;
    }
    

    bool isType(GeographicMapCellType@ type)
    {
        return this.hasType(type.getType());
    }
    

    bool hasType(int type)
    {
        int size = int(this.types_BasicTopViewGeographicMapCellType.length());
        for (int index = 0; index < size; index++) {
            if (this.types_BasicTopViewGeographicMapCellType[index] == type) {
                return true;
            }
        }
        return false;
    }
    

    int[]@ getTypes()
    {
        return this.types_BasicTopViewGeographicMapCellType;
    }
    

    string toString()
    {
        StringMaker@ stringMaker = StringMaker().jinit_StringMaker();
        int size = int(this.types_BasicTopViewGeographicMapCellType.length());
        for (int index = 0; index < size; index++) {
            stringMaker.appendint(this.types_BasicTopViewGeographicMapCellType[index]).append(CommonSeps::getInstance().COMMA);
        }
        return stringMaker.toString();
    }
}

namespace BasicTopViewGeographicMapCellType
{
    

    BasicTopViewGeographicMapCellType@ createType(string name, int type, int cost)
    {
        BasicArrayList@ types = BasicArrayListS().jinit_BasicArrayListS(1);
        types.add(Integer::valueOf(type));
        return BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType(name, types, cost);
    }
}

