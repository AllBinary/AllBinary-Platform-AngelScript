/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

class NullVehicleLayer : JObjectBase, VehicleLayerInterface
{

    NullVehicleLayer@ jinit_NullVehicleLayer()
    {
        return this;
    }
    

    string getName()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return "";
    }
    

    Group@[]@ getGroupInterface()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void setPosition(int x, int y, int z)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    int getHeight()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getWidth()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getHalfHeight()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getHalfWidth()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getXP()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getYP()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getZP()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getX2()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getY2()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int getZ2()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    bool isVisible()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    void moveDXYZ(int dx, int dy, int dz)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void setVisible(bool visible)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    bool implmentsTickableInterface()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    bool implmentsCollidableInterface()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    bool implmentsGameInputInterface()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    bool implmentsArtificialIntelligenceCompositeInterface()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    int getType()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    VehicleProperties@ getVehicleProperties()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicArrayList@ getGameKeyEventList()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicDecimal@ getSpeedBasicDecimal()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    bool isReadyForExplosion()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    RotationAnimation@ getRotationAnimationInterface()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void setRotationAnimationInterface(RotationAnimation@ animationInterface)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    bool isDestroyed()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    bool isFinish()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    int getFinalPosition()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    void handleFinish()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    GeographicMapCellPositionTracking@ getGeographicMapCellPositionTracking()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    GeographicMapCellHistory@[]@ getGeographicMapCellHistoryArray()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void setGeographicMapCellHistoryArray(GeographicMapCellHistory@[]@ geographicMapCellHistory)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void paint(Graphics@ graphics)
    {
    }
    

    void paintThreed(Graphics@ graphics)
    {
    }
}

namespace NullVehicleLayer
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_VEHICLE_LAYER = NullVehicleLayer().jinit_NullVehicleLayer();
    }

    NullVehicleLayer@ jcell_NULL_VEHICLE_LAYER;
    NullVehicleLayer@ get_NULL_VEHICLE_LAYER() property { jclinit(); return jcell_NULL_VEHICLE_LAYER; }
    void set_NULL_VEHICLE_LAYER(NullVehicleLayer@ value) property { jclinit(); @jcell_NULL_VEHICLE_LAYER = value; }
}

