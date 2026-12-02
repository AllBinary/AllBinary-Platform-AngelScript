/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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

class CollidableRTSBehavior : CollidableDestroyableDamageableBehavior
{
    

    CollidableRTSBehavior@ jinit_CollidableRTSBehavior(bool collidable)
    {
        this.jinit_CollidableDestroyableDamageableBehavior(collidable);
        return this;
    }
    

    bool isCollision(CollidableCompositeLayer@ ownerLayer, CollidableCompositeLayer@ collidableInterfaceCompositeInterface)
    {
        CollisionTypeFactory@ collisionTypeFactory = CollisionTypeFactory::getInstance();
        CollisionType@ collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (collisionType is collisionTypeFactory.PICKUP) {
        } else if (collisionType is collisionTypeFactory.COLLISION) {
            return CollidableDestroyableDamageableBehavior::isCollision(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            if (collidableInterfaceCompositeInterface.getX2() <= ownerLayer.getXP() || collidableInterfaceCompositeInterface.getY2() <= ownerLayer.getYP() || collidableInterfaceCompositeInterface.getYP() >= ownerLayer.getY2() || collidableInterfaceCompositeInterface.getXP() >= ownerLayer.getX2()) {
                return false;
            } else {
                return true;
            }
        }
        return false;
    }
    

    void collide(CollidableCompositeLayer@ ownerLayer, CollidableCompositeLayer@ collidableInterfaceCompositeInterface)
    {
        CollisionTypeFactory@ collisionTypeFactory = CollisionTypeFactory::getInstance();
        CollisionType@ collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (collisionType is collisionTypeFactory.PICKUP) {
        } else if (collisionType is collisionTypeFactory.COLLISION) {
            CollidableDestroyableDamageableBehavior::collide(ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            this.collideNone(ownerLayer, collidableInterfaceCompositeInterface);
        }
    }
    

    void collideNone(CollidableCompositeLayer@ ownerLayer, CollidableCompositeLayer@ collidableInterface)
    {
    }
}

