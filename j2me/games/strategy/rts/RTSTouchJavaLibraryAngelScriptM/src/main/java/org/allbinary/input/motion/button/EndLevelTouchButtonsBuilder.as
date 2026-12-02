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

class EndLevelTouchButtonsBuilder : TouchButtonsListBuilder
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_EndLevelTouchButtonsBuilder()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    EndLevelTouchButtonsBuilder@ jinit_EndLevelTouchButtonsBuilder()
    {
        this.jinit_TouchButtonsListBuilder();
        this.jfields_EndLevelTouchButtonsBuilder();
        return this;
    }
    

    BasicArrayList@ getList()
    {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            BasicArrayList@ list = BasicArrayListD().jinit_BasicArrayListD();
            list.addAllList(BasicTouchButtonsBuilder().jinit_BasicTouchButtonsBuilder().getList());
            list.addAllList(BuildingScrollTouchButtonsBuilder().jinit_BuildingScrollTouchButtonsBuilder().getList());
            list.addAllList(UpgradeDowngradeTouchButtonsBuilder().jinit_UpgradeDowngradeTouchButtonsBuilder().getList());
            this.addList(list);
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

