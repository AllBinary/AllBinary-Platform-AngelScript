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
// package org.allbinary.game.layer.item

class RTSLayerCostAnimation : Animation, TechEventListenerInterface, UpdateMyFontInterface
{
    LogUtil@ logUtil;
    PrimitiveLongUtil@ primitiveLongUtil_RTSLayerCostAnimation;
    string DOLLAR_RTSLayerCostAnimation;
    Image@ image_RTSLayerCostAnimation;
    CostLayerInterfaceFactoryInterface@ layerInterfaceFactoryInterface_RTSLayerCostAnimation;
    MyFontProcessor@ myFontProcessor_RTSLayerCostAnimation;
    uint16[]@ costString_RTSLayerCostAnimation;
    int len_RTSLayerCostAnimation;
    int adjustedCostX_RTSLayerCostAnimation;
    int fontHeight_RTSLayerCostAnimation;

    // Java field initializers run after the super constructor
    void jfields_RTSLayerCostAnimation()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.primitiveLongUtil_RTSLayerCostAnimation = PrimitiveLongUtil::createPowerOfTen(10000);
    this.DOLLAR_RTSLayerCostAnimation = "$";
    
    
    @this.myFontProcessor_RTSLayerCostAnimation = UpdateMyFontProcessor().jinit_UpdateMyFontProcessor(this);
    @this.costString_RTSLayerCostAnimation = NullUtil::getInstance().NULL_CHAR_ARRAY;
    
    
    this.fontHeight_RTSLayerCostAnimation = 0;
    }
    

    RTSLayerCostAnimation@ jinit_RTSLayerCostAnimation(Image@ image, CostLayerInterfaceFactoryInterface@ layerInterfaceFactoryInterface)
    {
        this.jinit_Animation();
        this.jfields_RTSLayerCostAnimation();
        @this.image_RTSLayerCostAnimation = image;
        @this.layerInterfaceFactoryInterface_RTSLayerCostAnimation = layerInterfaceFactoryInterface;
        this.update();
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        Font@ font = graphics.getFont();
        this.fontHeight_RTSLayerCostAnimation = font.getHeight();
        this.adjustedCostX_RTSLayerCostAnimation = font.stringWidth(this.DOLLAR_RTSLayerCostAnimation);
        @this.myFontProcessor_RTSLayerCostAnimation = MyFontProcessor::getInstance();
    }
    

    void onEvent(AllBinaryEventObject@ event)
    {
        ForcedLogUtil::log(EventStrings::getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onTechEvent(AllBinaryEventObject@ event)
    {
        try {
            this.update();
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "onTechEvent", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void update()
    {
        this.len_RTSLayerCostAnimation = 0;
        @this.costString_RTSLayerCostAnimation = this.primitiveLongUtil_RTSLayerCostAnimation.getCharArray(this.layerInterfaceFactoryInterface_RTSLayerCostAnimation.getCost());
        this.len_RTSLayerCostAnimation = this.primitiveLongUtil_RTSLayerCostAnimation.getCurrentTotalDigits();
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        this.myFontProcessor_RTSLayerCostAnimation.process(graphics);
        Animation::paintXY(graphics, x, y);
        int adjustedCostY = this.image_RTSLayerCostAnimation.getHeight() - this.fontHeight_RTSLayerCostAnimation;
        int xa = x + 2;
        graphics.drawString(this.DOLLAR_RTSLayerCostAnimation, xa, y + adjustedCostY, 0);
        graphics.drawChars(this.costString_RTSLayerCostAnimation, 0, this.len_RTSLayerCostAnimation, x + this.adjustedCostX_RTSLayerCostAnimation, y + adjustedCostY, 0);
    }
}

