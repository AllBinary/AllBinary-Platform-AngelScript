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
// package org.allbinary.game.paint

//SwtToJ2ME
class FullScreenPaintable : Paintable, UpdateMyFontInterface
{
    DisplayInfoSingleton@ displayInfo_FullScreenPaintable;
    MyFontProcessor@ myFontProcessor_FullScreenPaintable;
    string FULLSCREEN_TEXT_FullScreenPaintable;
    int anchor_FullScreenPaintable;
    int Y_FullScreenPaintable;
    int beginWidth_FullScreenPaintable;

    // Java field initializers run after the super constructor
    void jfields_FullScreenPaintable()
    {
    @this.displayInfo_FullScreenPaintable = DisplayInfoSingleton::getInstance();
    @this.myFontProcessor_FullScreenPaintable = UpdateMyFontProcessor().jinit_UpdateMyFontProcessor(this);
    this.FULLSCREEN_TEXT_FullScreenPaintable = "F11 - Toggle Fullscreen";
    this.anchor_FullScreenPaintable = Anchor::TOP_LEFT;
    
    
    }
    

    FullScreenPaintable@ jinit_FullScreenPaintable()
    {
        this.jinit_Paintable();
        this.jfields_FullScreenPaintable();
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        Font@ font = graphics.getFont();
        this.Y_FullScreenPaintable = 4 * font.getHeight();
        this.beginWidth_FullScreenPaintable = (font.stringWidth(this.FULLSCREEN_TEXT_FullScreenPaintable) >>> 1);
        @this.myFontProcessor_FullScreenPaintable = MyFontProcessor::getInstance();
    }
    

    void paint(Graphics@ graphics)
    {
        this.myFontProcessor_FullScreenPaintable.process(graphics);
        int halfWidth = this.displayInfo_FullScreenPaintable.getLastHalfWidth();
        int height = this.displayInfo_FullScreenPaintable.getLastHeight();
        graphics.drawString(this.FULLSCREEN_TEXT_FullScreenPaintable, halfWidth - this.beginWidth_FullScreenPaintable, height - this.Y_FullScreenPaintable, this.anchor_FullScreenPaintable);
    }
}

namespace FullScreenPaintable
{
    

    FullScreenPaintable@ getInstance()
    {
        return FullScreenPaintable().jinit_FullScreenPaintable();
    }
}

