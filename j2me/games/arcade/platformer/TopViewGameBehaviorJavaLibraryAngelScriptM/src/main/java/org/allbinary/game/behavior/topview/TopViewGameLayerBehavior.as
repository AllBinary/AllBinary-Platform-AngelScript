/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

class TopViewGameLayerBehavior : GameLayerBehavior
{
    int maxGravityActionIndex;
    bool isJumpAction;
    bool isJumpOver;
    bool isFallingWithoutJumpAttempt;
    int gravityActionIndex;

    // Java field initializers run after the super constructor
    void jfields_TopViewGameLayerBehavior()
    {
    
    this.isJumpAction = true;
    this.isJumpOver = false;
    this.isFallingWithoutJumpAttempt = false;
    this.gravityActionIndex = 0;
    }
    

    TopViewGameLayerBehavior@ jinit_TopViewGameLayerBehavior(int maxGravityActionIndex)
    {
        this.jinit_GameLayerBehavior();
        this.jfields_TopViewGameLayerBehavior();
        this.maxGravityActionIndex = maxGravityActionIndex;
        return this;
    }
    

    void gravity()
    {
        if (this.gravityActionIndex == 0) {
            this.gravityActionIndex++;
            this.isFallingWithoutJumpAttempt = true;
        }
    }
    

    void land(VelocityProperties@ velocityProperties)
    {
        velocityProperties.getVelocityYBasicDecimalP().setint(0);
        this.landReset();
    }
    

    void landReset()
    {
        this.gravityActionIndex = 0;
        this.isFallingWithoutJumpAttempt = false;
        this.isJumpAction = true;
        this.isJumpOver = false;
    }
    

    void up(VelocityProperties@ velocityProperties, BasicAccelerationProperties@ acceleration, InitialJumpBehavior@ jumpBehavior, int accelerationMultiplier)
    {
        if (!this.isJumpOver) {
            if (this.gravityActionIndex < this.maxGravityActionIndex) {
                int acceleration2 = -acceleration.getForward() * accelerationMultiplier;
                velocityProperties.getVelocityYBasicDecimalP().addint(acceleration2);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravityActionIndex++;
            } else {
            }
        } else {
        }
        if (this.isJumpAction) {
            jumpBehavior.process();
            this.isJumpAction = false;
        }
    }
    

    void inputFrames(VelocityProperties@ velocityProperties)
    {
        if (this.gravityActionIndex > 0 && velocityProperties.getVelocityYBasicDecimalP().getUnscaled() > 0) {
            this.isJumpOver = true;
        }
    }
}

