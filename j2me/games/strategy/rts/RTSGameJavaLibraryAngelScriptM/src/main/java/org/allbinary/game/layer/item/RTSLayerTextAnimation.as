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

class RTSLayerTextAnimation : Animation, UpdateMyFontInterface
{
    Image@ image_RTSLayerTextAnimation;
    string text_RTSLayerTextAnimation;
    MyFontProcessor@ myFontProcessor_RTSLayerTextAnimation;
    int fontHeight_RTSLayerTextAnimation;

    // Java field initializers run after the super constructor
    void jfields_RTSLayerTextAnimation()
    {
    
    
    @this.myFontProcessor_RTSLayerTextAnimation = UpdateMyFontProcessor().jinit_UpdateMyFontProcessor(this);
    this.fontHeight_RTSLayerTextAnimation = 0;
    }
    

    RTSLayerTextAnimation@ jinit_RTSLayerTextAnimation(string text, Image@ image)
    {
        this.jinit_Animation();
        this.jfields_RTSLayerTextAnimation();
        this.text_RTSLayerTextAnimation = text;
        @this.image_RTSLayerTextAnimation = image;
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        Font@ font = graphics.getFont();
        this.fontHeight_RTSLayerTextAnimation = font.getHeight();
        @this.myFontProcessor_RTSLayerTextAnimation = MyFontProcessor::getInstance();
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        this.myFontProcessor_RTSLayerTextAnimation.process(graphics);
        Animation::paintXY(graphics, x, y);
        int adjustedCostY = this.image_RTSLayerTextAnimation.getHeight() - this.fontHeight_RTSLayerTextAnimation;
        graphics.drawString(this.text_RTSLayerTextAnimation, x, y + adjustedCostY, 0);
    }
}

