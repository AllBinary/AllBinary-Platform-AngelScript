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

class TechnologyRTSInterfaceImageItem : ABCustomImageItem, UpdateMyFontInterface
{
    RTSInterface@ rtsInterface_TechnologyRTSInterfaceImageItem;
    PrimitiveLongUtil@ primitiveLongUtil_TechnologyRTSInterfaceImageItem;
    string LEVEL_TechnologyRTSInterfaceImageItem;
    string COST_TechnologyRTSInterfaceImageItem;
    string DOLLAR_TechnologyRTSInterfaceImageItem;
    MyFontProcessor@ myFontProcessor_TechnologyRTSInterfaceImageItem;
    uint16[]@ costString_TechnologyRTSInterfaceImageItem;
    int costLength_TechnologyRTSInterfaceImageItem;
    uint16[]@ levelString_TechnologyRTSInterfaceImageItem;
    int levelLength_TechnologyRTSInterfaceImageItem;
    int adjustedCostLabelY_TechnologyRTSInterfaceImageItem;
    int adjustedCostX_TechnologyRTSInterfaceImageItem;
    int adjustedCostY_TechnologyRTSInterfaceImageItem;
    int adjustedLevelX_TechnologyRTSInterfaceImageItem;
    int adjustedLevelY_TechnologyRTSInterfaceImageItem;

    // Java field initializers run after the super constructor
    void jfields_TechnologyRTSInterfaceImageItem()
    {
    
    @this.primitiveLongUtil_TechnologyRTSInterfaceImageItem = PrimitiveLongUtil::createPowerOfTen(10000);
    this.LEVEL_TechnologyRTSInterfaceImageItem = "Level";
    this.COST_TechnologyRTSInterfaceImageItem = "Cost";
    this.DOLLAR_TechnologyRTSInterfaceImageItem = "$";
    @this.myFontProcessor_TechnologyRTSInterfaceImageItem = UpdateMyFontProcessor().jinit_UpdateMyFontProcessor(this);
    @this.costString_TechnologyRTSInterfaceImageItem = CharArrayFactory::getInstance().getZeroCharArray();
    
    @this.levelString_TechnologyRTSInterfaceImageItem = CharArrayFactory::getInstance().getZeroCharArray();
    
    
    
    
    
    
    }
    

    TechnologyRTSInterfaceImageItem@ jinit_TechnologyRTSInterfaceImageItem(string label, Image@ img, int layout, string altText, BasicColor@ basicColor, RTSInterface@ rtsInterface)
    {
        this.jinit_ABCustomImageItem(label, img, layout, altText, basicColor, 0);
        this.jfields_TechnologyRTSInterfaceImageItem();
        @this.rtsInterface_TechnologyRTSInterfaceImageItem = rtsInterface;
        this.update();
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        Font@ font = graphics.getFont();
        int fontHeight = font.getHeight();
        int imageHeight = 0;
        Image@ image = this.getImage();
        if (image !is NullImage::NULL_IMAGE) {
            imageHeight = image.getHeight();
        }
        this.adjustedCostLabelY_TechnologyRTSInterfaceImageItem = -this.yOffset + imageHeight - (3 * fontHeight);
        this.adjustedCostY_TechnologyRTSInterfaceImageItem = -this.yOffset + imageHeight - (2 * fontHeight);
        this.adjustedCostX_TechnologyRTSInterfaceImageItem = 2 + (int(this.DOLLAR_TechnologyRTSInterfaceImageItem.length()) * (fontHeight - 1));
        this.adjustedLevelY_TechnologyRTSInterfaceImageItem = -this.yOffset + imageHeight - fontHeight;
        this.adjustedLevelX_TechnologyRTSInterfaceImageItem = 2 + (int(this.LEVEL_TechnologyRTSInterfaceImageItem.length()) * (fontHeight - 1));
        @this.myFontProcessor_TechnologyRTSInterfaceImageItem = MyFontProcessor::getInstance();
    }
    

    RTSInterface@ getRtsInterface()
    {
        return this.rtsInterface_TechnologyRTSInterfaceImageItem;
    }
    

    void update()
    {
        @this.costString_TechnologyRTSInterfaceImageItem = this.primitiveLongUtil_TechnologyRTSInterfaceImageItem.getCharArray(this.getRtsInterface().getUpgradeCost());
        @this.levelString_TechnologyRTSInterfaceImageItem = this.primitiveLongUtil_TechnologyRTSInterfaceImageItem.getCharArray(this.getRtsInterface().getLevel());
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        this.myFontProcessor_TechnologyRTSInterfaceImageItem.process(graphics);
        ABCustomImageItem::paintXY(graphics, x, y);
        int xa = x + 2;
        graphics.drawString(this.COST_TechnologyRTSInterfaceImageItem, xa, y + this.adjustedCostLabelY_TechnologyRTSInterfaceImageItem, 0);
        graphics.drawString(this.DOLLAR_TechnologyRTSInterfaceImageItem, xa, y + this.adjustedCostY_TechnologyRTSInterfaceImageItem, 0);
        graphics.drawChars(this.costString_TechnologyRTSInterfaceImageItem, 0, this.costLength_TechnologyRTSInterfaceImageItem, x + this.adjustedCostX_TechnologyRTSInterfaceImageItem, y + this.adjustedCostY_TechnologyRTSInterfaceImageItem, 0);
        graphics.drawString(this.LEVEL_TechnologyRTSInterfaceImageItem, xa, y + this.adjustedLevelY_TechnologyRTSInterfaceImageItem, 0);
        graphics.drawChars(this.levelString_TechnologyRTSInterfaceImageItem, 0, this.levelLength_TechnologyRTSInterfaceImageItem, x + this.adjustedLevelX_TechnologyRTSInterfaceImageItem, y + this.adjustedLevelY_TechnologyRTSInterfaceImageItem, 0);
    }
}

