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
// package org.allbinary.media.graphics.geography.pathfinding

class StaticPathGenerator : JObjectBase, PathGeneratorInterface
{
    LogUtil@ logUtil;
    BasicArrayListUtil@ basicArrayListUtil_StaticPathGenerator;

    // Java field initializers run after the super constructor
    void jfields_StaticPathGenerator()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.basicArrayListUtil_StaticPathGenerator = BasicArrayListUtil::getInstance();
    }
    

    StaticPathGenerator@ jinit_StaticPathGenerator()
    {
        this.jfields_StaticPathGenerator();
        PreLogUtil::put("Using Static Path Finding", this, CommonStrings::getInstance().CONSTRUCTOR);
        return this;
    }
    

    void init(JObject@ geographicMapInterface, int totalPaths)
    {
    }
    

    BasicArrayList@ getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory, BasicArrayList@ pathList)
    {
        BasicArrayList@ list = BasicArrayListD().jinit_BasicArrayListD();
        int size = pathList.size();
        CellPosition@ basicGeographicMapCellPosition;
        GeographicMapCellPosition@ geographicMapCellPosition;
        for (int index = 0; index < size; index++) {
            @basicGeographicMapCellPosition = cast<CellPosition>(pathList.get(index));
            @geographicMapCellPosition = geographicMapCellPositionFactory.getAt(basicGeographicMapCellPosition.getColumn(), basicGeographicMapCellPosition.getRow());
            list.add(geographicMapCellPosition);
        }
        return list;
    }
    

    BasicArrayList@ createList(BasicGeographicMap@ geographicMapInterface, GeographicMapCellHistory@ geographicMapCellHistory, PathFindingInfo@ pathFindingInfo, int totalPaths)
    {
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        try {
            PathCacheFactory@ pathCacheFactory = PathCacheFactory::getInstance();
            JInteger@ mapIdInteger = geographicMapInterface.getAllBinaryTiledLayer().getDataId();
            BasicArrayList@ list = pathCacheFactory.getOrCreate(mapIdInteger);
            if (list is this.basicArrayListUtil_StaticPathGenerator.getImmutableInstance()) {
                @list = BasicArrayListD().jinit_BasicArrayListD();
                SmallIntegerSingletonFactory@ smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
                BasicGeographicMapCellPositionFactory@ geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
                int id = PathData::getInstance().OFFSET + mapIdInteger.intValue();
                BasicArrayList@ basicList = pathCacheFactory.getOrCreate(smallIntegerSingletonFactory.getAt(id));
                int size = basicList.size();
                BasicArrayList@ pathList;
                for (int index = 0; index < size; index++) {
                    @pathList = this.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(geographicMapCellPositionFactory, cast<BasicArrayList>(basicList.get(index)));
                    list.add(pathList);
                }
                pathCacheFactory.add(mapIdInteger, list);
                pathCacheFactory.remove(smallIntegerSingletonFactory.getAt(id));
            }
            this.logUtil.putF(StringMaker().jinit_StringMaker().append("Using Cached Path(s): ").append(StringUtil::getInstance().toString(list)).toString(), this, commonStrings.GET_INSTANCE);
            return list;
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            return BasicArrayListD().jinit_BasicArrayListD();
            }
            else { jthrow(jex0); }
        }
        return null;
    }
}

