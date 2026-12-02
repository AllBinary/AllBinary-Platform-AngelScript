/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.input.motion.button

class TouchButtonsListBuilder : BaseTouchInput
{
    BasicArrayList@ baseTouchInputList_TouchButtonsListBuilder;

    // Java field initializers run after the super constructor
    void jfields_TouchButtonsListBuilder()
    {
    @this.baseTouchInputList_TouchButtonsListBuilder = BasicArrayListD().jinit_BasicArrayListD();
    }

    TouchButtonsListBuilder@ jinit_TouchButtonsListBuilder()
    {
        this.jinit_BaseTouchInput();
        this.jfields_TouchButtonsListBuilder();
        return this;
    }
    

    void addList(BasicArrayList@ list)
    {
        int size = this.baseTouchInputList_TouchButtonsListBuilder.size();
        BaseTouchInput@ baseTouchInput;
        for (int index = 0; index < size; index++) {
            @baseTouchInput = cast<BaseTouchInput>(this.baseTouchInputList_TouchButtonsListBuilder.get(index));
            list.addAllList(baseTouchInput.getList());
        }
    }
    

    void add(BaseTouchInput@ baseTouchInput)
    {
        this.baseTouchInputList_TouchButtonsListBuilder.add(baseTouchInput);
    }
}

