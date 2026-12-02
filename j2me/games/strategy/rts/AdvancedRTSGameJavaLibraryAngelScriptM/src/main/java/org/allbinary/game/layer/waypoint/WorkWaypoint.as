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

class WorkWaypoint : Waypoint
{
    

    WorkWaypoint@ jinit_WorkWaypoint(PathFindingLayerInterface@ ownerLayer)
    {
        this.jinit_Waypoint(ownerLayer, WorkSound::getInstance());
        return this;
    }
    

    void visit(UnitLayer@ unitLayer)
    {
        if (unitLayer.getGroupInterface()[0] !is this.ownerLayer.getGroupInterface()[0]) {
            return;
        }
        int size = this.getConnectedWaypointList().size();
        if (size > 0) {
            BasicArrayList@ occupyList = this.ownerLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList();
            bool outOfResources = true;
            GeologicalGeographicMapCellPosition@ geologicalGeographicMapCellPosition;
            GeologicalResource@ geologicalResource;
            for (int index = occupyList.size(); --index >= 0; ) {
                @geologicalGeographicMapCellPosition = cast<GeologicalGeographicMapCellPosition>(occupyList.get(index));
                @geologicalResource = geologicalGeographicMapCellPosition.getGeologicalResource();
                if (geologicalResource.getTotal() >= 1) {
                    outOfResources = false;
                    int maxResourceLoad = int(unitLayer.getMaxResourceLoad());
                    geologicalResource.remove(maxResourceLoad);
                    unitLayer.setLoad(maxResourceLoad);
                }
            }
            WaypointInfoHudPaintable@ waypointInfoHudPaintable = cast<WaypointInfoHudPaintable>(this.ownerLayer.getHudPaintable());
            if (this.ownerLayer is waypointInfoHudPaintable.getRtsLayer()) {
                waypointInfoHudPaintable.updateSelectionInfo();
            }
            if (!outOfResources) {
                UnitWaypointBehavior@ unitWaypointBehavior = cast<UnitWaypointBehavior>(unitLayer.getWaypointBehavior());
                RTSLayer@ rtsLayer;
                while (this.getConnectedWaypointList().size() > 0) {
                    @rtsLayer = cast<RTSLayer>(this.getConnectedWaypointList().get(0));
                    if (rtsLayer.isDestroyed()) {
                        this.getConnectedWaypointList().remove(rtsLayer);
                    } else {
                        unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                        break;
                    }
                }
            }
        }
    }
    

    int getType()
    {
        return 2;
    }
}

namespace WorkWaypoint
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_ID = SmallIntegerSingletonFactory::getInstance().getAt(25);
    }

    JInteger@ jcell_ID;
    JInteger@ get_ID() property { jclinit(); return jcell_ID; }
    void set_ID(JInteger@ value) property { jclinit(); @jcell_ID = value; }
}

