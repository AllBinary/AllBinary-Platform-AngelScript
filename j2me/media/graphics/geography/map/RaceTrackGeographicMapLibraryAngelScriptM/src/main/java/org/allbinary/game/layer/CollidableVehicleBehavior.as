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
// package org.allbinary.game.layer

class CollidableVehicleBehavior : CollidableDestroyableDamageableBehavior
{
    int64 totalImpactVelocity;
    int64 halfImpactVelocityX_CollidableVehicleBehavior;
    int64 halfImpactVelocityY_CollidableVehicleBehavior;

    // Java field initializers run after the super constructor
    void jfields_CollidableVehicleBehavior()
    {
    this.totalImpactVelocity = 0;
    
    
    }
    

    CollidableVehicleBehavior@ jinit_CollidableVehicleBehavior(bool collidable)
    {
        this.jinit_CollidableDestroyableDamageableBehavior(collidable);
        this.jfields_CollidableVehicleBehavior();
        return this;
    }
    

    void collide(CollidableCompositeLayer@ ownerLayer, CollidableCompositeLayer@ collidableInterfaceCompositeInterface)
    {
        CollisionTypeFactory@ collisionTypeFactory = CollisionTypeFactory::getInstance();
        CollisionType@ collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (collisionType is collisionTypeFactory.PICKUP) {
            CollidableDestroyableDamageableLayer@ collidableDestroyableDamageableLayer = (cast<CollidableDestroyableDamageableLayer>(ownerLayer));
            collidableDestroyableDamageableLayer.getPickupBehavior().doPickupLayer(cast<PickedUpLayerInterface>(collidableInterfaceCompositeInterface));
        } else if (collisionType is collisionTypeFactory.COLLISION) {
            CollidableDestroyableDamageableBehavior::collide(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            this.collideVehicle(ownerLayer, cast<VehiclePropertiesCompositeInterface>(collidableInterfaceCompositeInterface));
        }
    }
    

    void collideInterface(CollidableCompositeLayer@ ownerLayer, CollidableInterfaceCompositeInterface@ collidableInterfaceCompositeInterface)
    {
        ForcedLogUtil::log("Don't Use Interface Version It Is Slower", this);
    }
    

    void collideVehicle(CollidableCompositeLayer@ ownerLayer, VehiclePropertiesCompositeInterface@ vehiclePropertiesCompositeInterface)
    {
        VehiclePropertiesCompositeInterface@ ownerVehicleLayerInterface = (cast<VehiclePropertiesCompositeInterface>(ownerLayer));
        VehicleProperties@ ownerVehicleProperties = ownerVehicleLayerInterface.getVehicleProperties();
        VehicleProperties@ vehicleProperties = vehiclePropertiesCompositeInterface.getVehicleProperties();
        int64 impactVelocityX = ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        int64 impactVelocityY = ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        if (impactVelocityX != int64(0)) {
            this.halfImpactVelocityX_CollidableVehicleBehavior = (impactVelocityX >>> 1);
            ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX_CollidableVehicleBehavior);
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX_CollidableVehicleBehavior);
        } else {
        }
        if (impactVelocityY != int64(0)) {
            this.halfImpactVelocityY_CollidableVehicleBehavior = (impactVelocityY >>> 1);
            ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().addlong(this.halfImpactVelocityY_CollidableVehicleBehavior);
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityY_CollidableVehicleBehavior);
        } else {
        }
        this.collideFriction(ownerVehicleLayerInterface);
        this.collideFriction(vehiclePropertiesCompositeInterface);
        this.totalImpactVelocity = impactVelocityX + impactVelocityY;
    }
    

    void collideFriction(VehiclePropertiesCompositeInterface@ vehiclePropertiesCompositeInterface)
    {
        VehicleFrictionProperties@ vehicleFrictionProperties = vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties();
        vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties().friction(vehiclePropertiesCompositeInterface.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getCrashFrictionNominator());
    }
}

