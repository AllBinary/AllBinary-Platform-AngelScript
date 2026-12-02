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
// package org.allbinary.game.layer

class AdvancedRTSLayerFormFactory : RTSLayerFormFactory
{
    LogUtil@ logUtil;
    ScrollSelectionForm@ scrollSelectionForm_AdvancedRTSLayerFormFactory;

    // Java field initializers run after the super constructor
    void jfields_AdvancedRTSLayerFormFactory()
    {
    @this.logUtil = LogUtil::getInstance();
    
    }
    

    AdvancedRTSLayerFormFactory@ jinit_AdvancedRTSLayerFormFactory(string label, ItemArraySingletonFactoryInterface@ itemArrayFactoryInterface)
    {
        this.jinit_RTSLayerFormFactory();
        this.jfields_AdvancedRTSLayerFormFactory();
        ScrollSelectionForm@ scrollSelectionForm = ScrollSelectionForm::getNullScrollSelectionForm();
        try {
            ABCustomItem@[]@ items = itemArrayFactoryInterface.getItems();
            @scrollSelectionForm = RTSScrollSelectionFormFactory::getInstance(label, items);
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else { jthrow(jex0); }
        }
        @this.scrollSelectionForm_AdvancedRTSLayerFormFactory = scrollSelectionForm;
        return this;
    }
    

    ScrollSelectionForm@ getInstance(RTSLayer@ rtsLayer)
    {
        return this.scrollSelectionForm_AdvancedRTSLayerFormFactory;
    }
}

