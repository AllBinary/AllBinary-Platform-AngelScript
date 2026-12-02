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

class Waypoint : WaypointBase, BuildingEventListenerInterface
{
    LogUtil@ logUtil;
    BasicArrayListUtil@ basicArrayListUtil;
    PathFindingLayerInterface@ ownerLayer;
    BasicArrayList@ endList_Waypoint;
    BasicArrayList@[]@[]@ paths_Waypoint;

    // Java field initializers run after the super constructor
    void jfields_Waypoint()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.basicArrayListUtil = BasicArrayListUtil::getInstance();
    
    @this.endList_Waypoint = this.basicArrayListUtil.getImmutableInstance();
    @this.paths_Waypoint = this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY;
    }
    

    Waypoint@ jinit_Waypoint(PathFindingLayerInterface@ ownerLayer, Sound@ sound)
    {
        this.jinit_WaypointBase(sound);
        this.jfields_Waypoint();
        @this.ownerLayer = ownerLayer;
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        WaypointBase::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(allBinaryGameLayerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer@ tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        if (this.paths_Waypoint !is this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY) {
            jthrow(RuntimeException().jinit_RuntimeException());
        }
        @this.endList_Waypoint = this.ownerLayer.getEndGeographicMapCellPositionList();
        @this.paths_Waypoint = Waypoint::jnewArray2_BasicArrayList(tiledLayer.getColumns(), tiledLayer.getRows());
        this.clearPaths();
    }
    

    void releaseCachedPaths()
    {
        for (int columnIndex = int(this.paths_Waypoint.length()); --columnIndex >= 0; ) {
            for (int rowIndex = int(this.paths_Waypoint.length()); --rowIndex >= 0; ) {
                BasicArrayList@ pathsList = this.paths_Waypoint[columnIndex][rowIndex];
                if (pathsList !is this.basicArrayListUtil.getImmutableInstance()) {
                    BasicGeographicMapExtractedPathsCacheFactory::getInstance().release(pathsList);
                }
            }
        }
    }
    

    BasicArrayList@ getPathsListFromCacheOnly(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        return this.paths_Waypoint[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()];
    }
    

    BasicArrayList@ getPathsListRunnable(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        BasicArrayList@ pathsList = this.paths_Waypoint[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()];
        if (pathsList is this.basicArrayListUtil.getImmutableInstance()) {
            @pathsList = this.createPaths(geographicMapCellPosition);
            @this.paths_Waypoint[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()] = pathsList;
        }
        return pathsList;
    }
    

    GeographicMapCellPosition@ getEndGeographicMapCellPosition(GeographicMapCellPosition@ startGeographicMapCellPosition)
    {
        GeographicMapCellPosition@ endGeographicMapCellPosition = cast<GeographicMapCellPosition>(this.basicArrayListUtil.getRandom(this.endList_Waypoint));
        if (startGeographicMapCellPosition is endGeographicMapCellPosition) {
            for (int index = this.endList_Waypoint.size() - 1; index >= 0; index--) {
                @endGeographicMapCellPosition = cast<GeographicMapCellPosition>(this.endList_Waypoint.get(index));
                if (startGeographicMapCellPosition !is endGeographicMapCellPosition) {
                    break;
                }
            }
        }
        return endGeographicMapCellPosition;
    }
    

    BasicArrayList@ createPaths(GeographicMapCellPosition@ startGeographicMapCellPosition)
    {
        if (this.endList_Waypoint.size() == 0) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        GeographicMapCellPosition@ endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition is null) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        if (startGeographicMapCellPosition is endGeographicMapCellPosition) {
            if (this.ownerLayer.shouldHandleStartSameAsEnd()) {
                return this.basicArrayListUtil.getImmutableInstance();
            } else {
                jthrow(Exception().jinit_Exception("Start should not be End: " + jstr(this.endList_Waypoint.size())));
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
        BasicArrayList@ list = PathGenerator::getInstance().getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2);
        if (list.size() < 1) {
            jthrow(Exception().jinit_Exception("Path may have been cleared by clearing caching"));
        }
        return list;
    }
    

    void onEvent(AllBinaryEventObject@ eventObject)
    {
        ForcedLogUtil::log(EventStrings::getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onBuildingEvent(RTSLayerEvent@ event)
    {
        this.clearPaths();
    }
    

    void clearPaths()
    {
        for (int columnIndex = int(this.paths_Waypoint.length()); --columnIndex >= 0; ) {
            for (int rowIndex = int(this.paths_Waypoint.length()); --rowIndex >= 0; ) {
                @this.paths_Waypoint[columnIndex][rowIndex] = this.basicArrayListUtil.getImmutableInstance();
            }
        }
    }
    

    void reset()
    {
        this.getConnectedWaypointList().clear();
        this.releaseCachedPaths();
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

namespace Waypoint
{

    BasicArrayList@[]@[]@ jnewArray2_BasicArrayList(int a, int b)
    {
        BasicArrayList@[]@[]@ result = array<BasicArrayList@[]@>(a);
        for (int i = 0; i < a; i++) { @result[i] = array<BasicArrayList@>(b); }
        return result;
    }
}

