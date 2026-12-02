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
// package org.allbinary.game.input.form

class PrimaryWaypointHelper : JObjectBase
{
    PathFindingLayerInterface@ waypointLayer_PrimaryWaypointHelper;

    // Java field initializers run after the super constructor
    void jfields_PrimaryWaypointHelper()
    {
    @this.waypointLayer_PrimaryWaypointHelper = NullPathFindingLayer::NULL_PATH_FINDING_LAYER;
    }
    

    PrimaryWaypointHelper@ jinit_PrimaryWaypointHelper()
    {
        this.jfields_PrimaryWaypointHelper();
        return this;
    }
    

    PathFindingLayerInterface@ getWaypointLayer()
    {
        return this.waypointLayer_PrimaryWaypointHelper;
    }
    

    void setWaypointLayer(WaypointLayer@ waypointLayer)
    {
        @this.waypointLayer_PrimaryWaypointHelper = waypointLayer;
    }
}

namespace PrimaryWaypointHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = PrimaryWaypointHelper().jinit_PrimaryWaypointHelper();
    }

    PrimaryWaypointHelper@ jcell_instance;
    PrimaryWaypointHelper@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(PrimaryWaypointHelper@ value) property { jclinit(); @jcell_instance = value; }
    

    PrimaryWaypointHelper@ getInstance()
    {
        return PrimaryWaypointHelper::instance;
    }
}

