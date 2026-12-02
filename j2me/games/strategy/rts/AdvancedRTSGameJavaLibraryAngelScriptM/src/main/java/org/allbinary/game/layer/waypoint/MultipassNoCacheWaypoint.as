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
// package org.allbinary.game.layer.waypoint

class MultipassNoCacheWaypoint : WaypointBase, BuildingEventListenerInterface
{
    LogUtil@ logUtil;
    PathFindingLayerInterface@ ownerLayer;

    // Java field initializers run after the super constructor
    void jfields_MultipassNoCacheWaypoint()
    {
    @this.logUtil = LogUtil::getInstance();
    
    }
    

    MultipassNoCacheWaypoint@ jinit_MultipassNoCacheWaypoint(PathFindingLayerInterface@ ownerLayer, Sound@ sound)
    {
        this.jinit_WaypointBase(sound);
        this.jfields_MultipassNoCacheWaypoint();
        @this.ownerLayer = ownerLayer;
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        WaypointBase::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    }
    

    void releaseCachedPaths()
    {
    }
    

    PathFindingInfo@ getPathFindingInfo(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        GeographicMapCellPosition@ startGeographicMapCellPosition = geographicMapCellPosition;
        GeographicMapCellPosition@ endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition is null) {
            return PathFindingInfo::NULL_PATH_FINDING_INFO;
        }
        if (startGeographicMapCellPosition is endGeographicMapCellPosition) {
            if (this.ownerLayer.shouldHandleStartSameAsEnd()) {
                return PathFindingInfo::NULL_PATH_FINDING_INFO;
            } else {
                jthrow(Exception().jinit_Exception("Start should not be End: " + jstr(endGeographicMapCellPosition)));
            }
        }
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.allBinaryGameLayerManagerP);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        RaceTrackGeographicMap@ raceTrackGeographicMap = cast<RaceTrackGeographicMap>(geographicMapInterface);
        GeographicMapCellTypeFactory@ raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory();
        CustomMapGenerator@ customMapGenerator = cast<CustomMapGenerator>(raceTrackGeographicMap.getCustomMapGenerator());
        customMapGenerator.copyMapIntoCustomMap();
        int[]@[]@ customMapArray = customMapGenerator.getCustomMapArray();
        customMapArray[startGeographicMapCellPosition.getRow()][startGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getStartType();
        customMapArray[endGeographicMapCellPosition.getRow()][endGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getEndType();
        PathFindingInfo@ pathFindingInfo = PathFindingInfoFactory::getInstance().getInstancePathFindingInfo(raceTrackGeographicMap, customMapArray);
        return pathFindingInfo;
    }
    

    BasicArrayList@ getPathsList(GeographicMapCellPosition@ geographicMapCellPosition, PathFindingInfo@ pathFindingInfo, MultipassState@ multipassState)
    {
        try {
            if (pathFindingInfo is null) {
                this.logUtil.putF("pathFindingInfo: " + jstr(pathFindingInfo), this, "getPathsList");
                return BasicArrayListUtil::getInstance().getImmutableInstance();
            }
            GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(this.allBinaryGameLayerManagerP);
            BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            BasicArrayList@ list = PathGenerator::getInstance().createN(geographicMapInterface, pathFindingInfo, 2, multipassState);
            if (list !is null && list !is BasicArrayListUtil::getInstance().getImmutableInstance()) {
                if (list.size() < 1) {
                    jthrow(Exception().jinit_Exception("Path may have been cleared by clearing caching"));
                }
                return list;
            }
            return BasicArrayListUtil::getInstance().getImmutableInstance();
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "getPathsList", e);
            return BasicArrayListUtil::getInstance().getImmutableInstance();
            }
            else { jthrow(jex0); }
        }
        return null;
    }
    

    GeographicMapCellPosition@ getEndGeographicMapCellPosition(GeographicMapCellPosition@ startGeographicMapCellPosition)
    {
        BasicArrayList@ endList = this.ownerLayer.getEndGeographicMapCellPositionList();
        GeographicMapCellPosition@ endGeographicMapCellPosition = cast<GeographicMapCellPosition>(BasicArrayListUtil::getInstance().getRandom(endList));
        if (startGeographicMapCellPosition is endGeographicMapCellPosition) {
            for (int index = endList.size() - 1; index >= 0; index--) {
                @endGeographicMapCellPosition = cast<GeographicMapCellPosition>(endList.get(index));
                if (startGeographicMapCellPosition !is endGeographicMapCellPosition) {
                    break;
                }
            }
        }
        return endGeographicMapCellPosition;
    }
    

    void onEvent(AllBinaryEventObject@ eventObject)
    {
        ForcedLogUtil::log(EventStrings::getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onBuildingEvent(RTSLayerEvent@ event)
    {
    }
    

    void reset()
    {
        this.getConnectedWaypointList().clear();
    }
    

    void visit(PathFindingLayerInterface@ unitLayer)
    {
        if (unitLayer.getGroupInterface()[0] !is this.ownerLayer.getGroupInterface()[0]) {
            return;
        }
        int size = this.getConnectedWaypointList().size();
        if (size > 0) {
            UnitWaypointBehavior@ unitWaypointBehavior = cast<UnitWaypointBehavior>(unitLayer.getWaypointBehavior());
            while (this.getConnectedWaypointList().size() > 0) {
                CollidableDestroyableDamageableLayer@ rtsLayer = cast<CollidableDestroyableDamageableLayer>(this.getConnectedWaypointList().get(0));
                if (rtsLayer.isDestroyed()) {
                    this.getConnectedWaypointList().remove(rtsLayer);
                } else {
                    unitLayer.handleCost(this.ownerLayer);
                    unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                    break;
                }
            }
        }
    }
}

