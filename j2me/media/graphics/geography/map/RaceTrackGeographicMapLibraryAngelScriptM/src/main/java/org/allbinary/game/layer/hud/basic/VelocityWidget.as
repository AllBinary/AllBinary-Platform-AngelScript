/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.layer.hud.basic

class VelocityWidget : BasicHud
{
    uint16[]@ KILOMETERS_PER_HOUR_STR_VelocityWidget;
    int totalChars_VelocityWidget;
    int velocity_VelocityWidget;
    int maxVelocity_VelocityWidget;
    uint16[]@ string__VelocityWidget;
    int totalDigits_VelocityWidget;
    int powerOfTenVelocity_VelocityWidget;
    PrimitiveLongUtil@ primitiveLongUtil_VelocityWidget;
    int offset_VelocityWidget;
    int offset2_VelocityWidget;

    // Java field initializers run after the super constructor
    void jfields_VelocityWidget()
    {
    @this.KILOMETERS_PER_HOUR_STR_VelocityWidget = array<uint16> = {uint16(' '), uint16('k'), uint16('m'), uint16('/'), uint16('h')};
    this.totalChars_VelocityWidget = int(this.KILOMETERS_PER_HOUR_STR_VelocityWidget.length());
    
    
    @this.string__VelocityWidget = PrimitiveLongSingleton::getInstance().ZERO;
    this.totalDigits_VelocityWidget = 1;
    
    
    this.offset_VelocityWidget = 0;
    this.offset2_VelocityWidget = 0;
    }
    

    VelocityWidget@ jinit_VelocityWidget(int powerOfTenVelocity, int location, int direction, BasicColor@ basicColor)
    {
        this.jinit_BasicHud(location, direction, 2, basicColor);
        this.jfields_VelocityWidget();
        this.powerOfTenVelocity_VelocityWidget = powerOfTenVelocity;
        this.maxVelocity_VelocityWidget = powerOfTenVelocity;
        this.velocity_VelocityWidget = 0;
        @this.primitiveLongUtil_VelocityWidget = PrimitiveLongUtil::createPowerOfTen(powerOfTenVelocity);
        this.updateMaxHeight = 14;
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        Font@ font = graphics.getFont();
        this.updateMaxWidth = font.getSize() * (5 + MathUtil::getInstance().getTotalDigits(this.powerOfTenVelocity_VelocityWidget) + 1);
        BasicHud::updateMeasurement(graphics);
        this.offset_VelocityWidget = MyFontProcessor::defaultStringWidth(font, this.primitiveLongUtil_VelocityWidget.getMaxDigits()) + MyFontProcessor::defaultStringWidth(font, 2);
        this.offset2_VelocityWidget = this.offset_VelocityWidget - MyFontProcessor::defaultStringWidth(font, this.totalDigits_VelocityWidget) - MyFontProcessor::defaultStringWidth(font, 2);
    }
    

    int get()
    {
        return this.velocity_VelocityWidget;
    }
    

    void add(int value)
    {
        this.set(this.velocity_VelocityWidget + value);
    }
    

    void set(int value)
    {
        int lastVelocity = this.velocity_VelocityWidget;
        this.velocity_VelocityWidget = value;
        if (this.velocity_VelocityWidget > this.maxVelocity_VelocityWidget) {
            this.velocity_VelocityWidget = 0;
        }
        if (lastVelocity != this.velocity_VelocityWidget) {
            @this.string__VelocityWidget = this.primitiveLongUtil_VelocityWidget.getCharArray(this.velocity_VelocityWidget * 18);
            if (OpenGLFeatureUtil::getInstance().isAnyThreed()) {
                this.totalDigits_VelocityWidget = this.primitiveLongUtil_VelocityWidget.getCurrentTotalDigits() + 1;
            } else {
                this.totalDigits_VelocityWidget = this.primitiveLongUtil_VelocityWidget.getCurrentTotalDigits();
            }
            @this.myFontProcessor = this.updateMyFontProcessor;
        }
    }
    

    void reduce(int value)
    {
        this.set(this.velocity_VelocityWidget - value);
    }
    

    void paint(Graphics@ graphics)
    {
        BasicHud::paintDXY(graphics, this.string__VelocityWidget, 0, this.totalDigits_VelocityWidget, this.KILOMETERS_PER_HOUR_STR_VelocityWidget, 0, this.totalChars_VelocityWidget, this.offset2_VelocityWidget, this.offset_VelocityWidget);
    }
}

