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

class SteeringVisitor : Visitor
{
    BasicArrayList@ list_SteeringVisitor;

    // Java field initializers run after the super constructor
    void jfields_SteeringVisitor()
    {
    @this.list_SteeringVisitor = BasicArrayListD().jinit_BasicArrayListD();
    }

    SteeringVisitor@ jinit_SteeringVisitor()
    {
        this.jinit_Visitor();
        this.jfields_SteeringVisitor();
        return this;
    }
    

    BasicArrayList@ getList()
    {
        return this.list_SteeringVisitor;
    }
}

