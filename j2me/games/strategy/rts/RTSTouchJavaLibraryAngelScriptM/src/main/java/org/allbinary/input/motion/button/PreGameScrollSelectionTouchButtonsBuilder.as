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

class PreGameScrollSelectionTouchButtonsBuilder : BaseTouchInput
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_PreGameScrollSelectionTouchButtonsBuilder()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    PreGameScrollSelectionTouchButtonsBuilder@ jinit_PreGameScrollSelectionTouchButtonsBuilder()
    {
        this.jinit_BaseTouchInput();
        this.jfields_PreGameScrollSelectionTouchButtonsBuilder();
        return this;
    }
    

    BasicArrayList@ getList()
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_LIST);
            BasicArrayList@ list = BasicArrayListD().jinit_BasicArrayListD();
            TouchButtonLocationHelper@ touchButtonLocationHelper = TouchButtonLocationHelper().jinit_TouchButtonLocationHelper();
            CommonButtons@ commonButtons = CommonButtons::getInstance();
            BasicTouchButtonCellPositionFactory@ basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory();
            TouchButton@ LEFT = TouchButton::createButton(BasicTouchInputFactory::getInstance().LEFT, TouchButtonStrafeLeftResource::getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton@ RIGHT = TouchButton::createButton(BasicTouchInputFactory::getInstance().RIGHT, TouchButtonStrafeRightResource::getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            TouchButton@ START = TouchButton::createButton(BasicTouchInputFactory::getInstance().SPECIAL_BUTTON_FIVE, TouchButtonStartResource::getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
            list.add(LEFT);
            list.add(RIGHT);
            list.add(START);
            return list;
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            return BasicArrayListUtil::getInstance().getImmutableInstance();
            }
            else { jthrow(jex0); }
        }
        return null;
    }
}

