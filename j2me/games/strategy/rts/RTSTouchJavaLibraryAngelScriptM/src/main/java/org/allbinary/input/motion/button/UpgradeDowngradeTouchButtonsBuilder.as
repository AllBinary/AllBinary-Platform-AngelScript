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

class UpgradeDowngradeTouchButtonsBuilder : BaseTouchInput
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_UpgradeDowngradeTouchButtonsBuilder()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    UpgradeDowngradeTouchButtonsBuilder@ jinit_UpgradeDowngradeTouchButtonsBuilder()
    {
        this.jinit_BaseTouchInput();
        this.jfields_UpgradeDowngradeTouchButtonsBuilder();
        return this;
    }
    

    BasicArrayList@ getList()
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            BasicArrayList@ list = BasicArrayListD().jinit_BasicArrayListD();
            TouchButtonLocationHelper@ touchButtonLocationHelper = TouchButtonLocationHelper().jinit_TouchButtonLocationHelper();
            CellPositionFactory@ cellPositionFactory = CellPositionFactory::getInstance();
            BasicTouchButtonCellPositionFactory@ basicTouchButtonCellPositionFactory = BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory();
            if (basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT !is cellPositionFactory.NONE && basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT !is cellPositionFactory.NONE) {
                CommonButtons@ commonButtons = CommonButtons::getInstance();
                TouchButton@ UP = TouchButton::createButton(BasicTouchInputFactory::getInstance().SPECIAL_BUTTON_TWO, TouchButtonUpgradeResource::getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                TouchButton@ DOWN = TouchButton::createButton(BasicTouchInputFactory::getInstance().SPECIAL_BUTTON_ONE, TouchButtonDowngradeResource::getInstance(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf(), touchButtonLocationHelper.getRowsRemainderHalf());
                list.add(UP);
                list.add(DOWN);
            }
            return list;
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            return BasicArrayListUtil::getInstance().getImmutableInstance();
            }
            else { jthrow(jex0); }
        }
        return null;
    }
}

