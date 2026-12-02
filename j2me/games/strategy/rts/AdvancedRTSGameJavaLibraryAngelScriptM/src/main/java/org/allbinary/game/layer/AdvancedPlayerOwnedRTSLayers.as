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
// package org.allbinary.game.layer

class AdvancedPlayerOwnedRTSLayers : PlayerOwnedRTSLayers
{
    BasicArrayList@ unitsList_AdvancedPlayerOwnedRTSLayers;
    BasicArrayList@ waypointsList_AdvancedPlayerOwnedRTSLayers;
    BasicArrayList@ buildingList_AdvancedPlayerOwnedRTSLayers;
    BasicArrayList@ baseList_AdvancedPlayerOwnedRTSLayers;
    BasicArrayList@ garrisonList_AdvancedPlayerOwnedRTSLayers;
    BasicArrayList@ houseList_AdvancedPlayerOwnedRTSLayers;
    BasicArrayList@ labList_AdvancedPlayerOwnedRTSLayers;
    BasicArrayList@ factoryList_AdvancedPlayerOwnedRTSLayers;

    // Java field initializers run after the super constructor
    void jfields_AdvancedPlayerOwnedRTSLayers()
    {
    @this.unitsList_AdvancedPlayerOwnedRTSLayers = BasicArrayListD().jinit_BasicArrayListD();
    @this.waypointsList_AdvancedPlayerOwnedRTSLayers = BasicArrayListD().jinit_BasicArrayListD();
    @this.buildingList_AdvancedPlayerOwnedRTSLayers = BasicArrayListD().jinit_BasicArrayListD();
    @this.baseList_AdvancedPlayerOwnedRTSLayers = BasicArrayListD().jinit_BasicArrayListD();
    @this.garrisonList_AdvancedPlayerOwnedRTSLayers = BasicArrayListD().jinit_BasicArrayListD();
    @this.houseList_AdvancedPlayerOwnedRTSLayers = BasicArrayListD().jinit_BasicArrayListD();
    @this.labList_AdvancedPlayerOwnedRTSLayers = BasicArrayListD().jinit_BasicArrayListD();
    @this.factoryList_AdvancedPlayerOwnedRTSLayers = BasicArrayListD().jinit_BasicArrayListD();
    }

    AdvancedPlayerOwnedRTSLayers@ jinit_AdvancedPlayerOwnedRTSLayers()
    {
        this.jinit_PlayerOwnedRTSLayers();
        this.jfields_AdvancedPlayerOwnedRTSLayers();
        return this;
    }
    

    void addUnit(RTSLayer@ rtsLayer)
    {
        this.unitsList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addWaypoint(RTSLayer@ rtsLayer)
    {
        this.waypointsList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addBase(RTSLayer@ rtsLayer)
    {
        this.baseList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.buildingList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addGarrison(RTSLayer@ rtsLayer)
    {
        this.garrisonList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.buildingList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addHouse(RTSLayer@ rtsLayer)
    {
        this.houseList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.buildingList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addLab(RTSLayer@ rtsLayer)
    {
        this.labList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.buildingList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void addFactory(RTSLayer@ rtsLayer)
    {
        this.factoryList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.buildingList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer);
        this.rtsLayerList.add(rtsLayer);
    }
    

    void removeUnit(AllBinaryGameLayer@ gameLayer)
    {
        this.unitsList_AdvancedPlayerOwnedRTSLayers.remove(gameLayer);
        this.rtsLayerList.remove(gameLayer);
    }
    

    void removeWaypoint(AllBinaryGameLayer@ gameLayer)
    {
        this.waypointsList_AdvancedPlayerOwnedRTSLayers.remove(gameLayer);
        this.rtsLayerList.remove(gameLayer);
    }
    

    BasicArrayList@ getUnitsList()
    {
        return this.unitsList_AdvancedPlayerOwnedRTSLayers;
    }
    

    BasicArrayList@ getWaypointsList()
    {
        return this.waypointsList_AdvancedPlayerOwnedRTSLayers;
    }
    

    BasicArrayList@ getBaseList()
    {
        return this.baseList_AdvancedPlayerOwnedRTSLayers;
    }
    

    BasicArrayList@ getGarrisonList()
    {
        return this.garrisonList_AdvancedPlayerOwnedRTSLayers;
    }
    

    BasicArrayList@ getHouseList()
    {
        return this.houseList_AdvancedPlayerOwnedRTSLayers;
    }
    

    BasicArrayList@ getLabList()
    {
        return this.labList_AdvancedPlayerOwnedRTSLayers;
    }
    

    BasicArrayList@ getFactoryList()
    {
        return this.factoryList_AdvancedPlayerOwnedRTSLayers;
    }
    

    int getTotalBuildings()
    {
        return this.baseList_AdvancedPlayerOwnedRTSLayers.size() + this.garrisonList_AdvancedPlayerOwnedRTSLayers.size() + this.houseList_AdvancedPlayerOwnedRTSLayers.size() + this.labList_AdvancedPlayerOwnedRTSLayers.size() + this.factoryList_AdvancedPlayerOwnedRTSLayers.size();
    }
    

    void removeBuilding(AllBinaryGameLayer@ layerInterface)
    {
        this.buildingList_AdvancedPlayerOwnedRTSLayers.add(layerInterface);
        if (this.getBaseList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getFactoryList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getGarrisonList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getLabList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        } else if (this.getHouseList().remove(layerInterface)) {
            this.rtsLayerList.remove(layerInterface);
        }
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(PlayerOwnedRTSLayers::toString());
        stringBuffer.append(" Bases: ");
        stringBuffer.appendint(this.getBaseList().size());
        stringBuffer.append(" Factory: ");
        stringBuffer.appendint(this.getFactoryList().size());
        stringBuffer.append(" Garrison: ");
        stringBuffer.appendint(this.getGarrisonList().size());
        stringBuffer.append(" Labs: ");
        stringBuffer.appendint(this.getLabList().size());
        stringBuffer.append(" Houses: ");
        stringBuffer.appendint(this.getHouseList().size());
        stringBuffer.append(" Waypoints: ");
        stringBuffer.appendint(this.getWaypointsList().size());
        stringBuffer.append(" Units: ");
        stringBuffer.appendint(this.getUnitsList().size());
        return stringBuffer.toString();
    }
    

    BasicArrayList@ getBuildingList()
    {
        return this.buildingList_AdvancedPlayerOwnedRTSLayers;
    }
}

