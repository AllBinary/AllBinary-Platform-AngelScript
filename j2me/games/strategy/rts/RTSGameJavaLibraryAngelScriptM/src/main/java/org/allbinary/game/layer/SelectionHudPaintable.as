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

class SelectionHudPaintable : InitUpdatePaintable, UpdateMyFontInterface
{
    int y;
    PrimitiveLongUtil@ primitiveLongUtil_SelectionHudPaintable;
    MyFontProcessor@ updateMyFontProcessor;
    MyFontProcessor@ myFontProcessor;
    int x_SelectionHudPaintable;
    int textX;
    int imageX;
    BasicColor@ basicColor_SelectionHudPaintable;
    int color_SelectionHudPaintable;
    int width_SelectionHudPaintable;
    int height_SelectionHudPaintable;
    string name_SelectionHudPaintable;
    Animation@ animationInterface_SelectionHudPaintable;
    int backgroundColor_SelectionHudPaintable;

    // Java field initializers run after the super constructor
    void jfields_SelectionHudPaintable()
    {
    this.y = CommonButtons::getInstance().STANDARD_BUTTON_SIZE + 17;
    
    @this.updateMyFontProcessor = UpdateMyFontProcessor().jinit_UpdateMyFontProcessor(this);
    @this.myFontProcessor = this.updateMyFontProcessor;
    
    
    
    @this.basicColor_SelectionHudPaintable = BasicColorFactory::getInstance().BLACK;
    
    
    
    this.name_SelectionHudPaintable = StringUtil::getInstance().EMPTY_STRING;
    @this.animationInterface_SelectionHudPaintable = NullAnimationFactory::getFactoryInstance().getInstance(0);
    this.backgroundColor_SelectionHudPaintable = BasicColorFactory::getInstance().GREY.intValue();
    }
    

    SelectionHudPaintable@ jinit_SelectionHudPaintable()
    {
        this.jinit_InitUpdatePaintable();
        this.jfields_SelectionHudPaintable();
        this.update();
        @this.primitiveLongUtil_SelectionHudPaintable = PrimitiveLongUtil::createPowerOfTen(10000);
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        CommonButtons@ commonButtons = CommonButtons::getInstance();
        Font@ font = graphics.getFont();
        this.setHeight(commonButtons.STANDARD_BUTTON_SIZE + font.getHeight());
        @this.myFontProcessor = MyFontProcessor::getInstance();
    }
    

    void update()
    {
        CommonButtons@ commonButtons = CommonButtons::getInstance();
        TouchButtonLocationHelper@ touchButtonLocationHelper = TouchButtonLocationHelper().jinit_TouchButtonLocationHelper();
        DisplayInfoSingleton@ displayInfoSingleton = DisplayInfoSingleton::getInstance();
        this.x_SelectionHudPaintable = commonButtons.STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf();
        this.textX = this.getX() + 4;
        this.width_SelectionHudPaintable = displayInfoSingleton.getLastWidth() - this.getX() * 2;
        this.imageX = this.getWidth() + touchButtonLocationHelper.getColumnsRemainderHalf() - 10;
        @this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    void updateSelectionInfo()
    {
    }
    

    void updateInfo()
    {
    }
    

    PrimitiveLongUtil@ getPrimitiveLongUtil()
    {
        return this.primitiveLongUtil_SelectionHudPaintable;
    }
    

    void setAnimationInterface(Animation@ animationInterface)
    {
        @this.animationInterface_SelectionHudPaintable = animationInterface;
    }
    

    Animation@ getAnimationInterface()
    {
        return this.animationInterface_SelectionHudPaintable;
    }
    

    void setName(string name)
    {
        this.name_SelectionHudPaintable = name;
    }
    

    string getName()
    {
        return this.name_SelectionHudPaintable;
    }
    

    void setBasicColorP(BasicColor@ basicColor)
    {
        @this.basicColor_SelectionHudPaintable = basicColor;
        this.setColor(basicColor.intValue());
    }
    

    BasicColor@ getBasicColorP()
    {
        return this.basicColor_SelectionHudPaintable;
    }
    

    void setColor(int color)
    {
        this.color_SelectionHudPaintable = color;
    }
    

    int getColor()
    {
        return this.color_SelectionHudPaintable;
    }
    

    int getWidth()
    {
        return this.width_SelectionHudPaintable;
    }
    

    void setHeight(int height)
    {
        this.height_SelectionHudPaintable = height;
    }
    

    int getHeight()
    {
        return this.height_SelectionHudPaintable;
    }
    

    int getX()
    {
        return this.x_SelectionHudPaintable;
    }
    

    void paint(Graphics@ graphics)
    {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.backgroundColor_SelectionHudPaintable);
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight());
        graphics.setColor(this.getColor());
        graphics.drawString(this.getName(), this.textX, this.y, 0);
    }
}

