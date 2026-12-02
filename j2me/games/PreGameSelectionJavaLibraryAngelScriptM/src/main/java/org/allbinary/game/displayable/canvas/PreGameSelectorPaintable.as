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
// package org.allbinary.game.displayable.canvas

class PreGameSelectorPaintable : InitUpdatePaintable
{
    string title_PreGameSelectorPaintable;
    CanvasDrawLineString@ canvasDrawLineString_PreGameSelectorPaintable;
    PreGameScrollSelectionForm@ preGameScrollSelectionForm_PreGameSelectorPaintable;
    

    PreGameSelectorPaintable@ jinit_PreGameSelectorPaintable(string title, PreGameScrollSelectionForm@ preGameScrollSelectionForm)
    {
        this.jinit_InitUpdatePaintable();
        this.title_PreGameSelectorPaintable = title;
        DisplayInfoSingleton@ displayInfo = DisplayInfoSingleton::getInstance();
        @this.canvasDrawLineString_PreGameSelectorPaintable = CanvasDrawLineString().jinit_CanvasDrawLineString(displayInfo.getLastHalfWidth(), 0);
        @this.preGameScrollSelectionForm_PreGameSelectorPaintable = preGameScrollSelectionForm;
        return this;
    }
    

    void update()
    {
        DisplayInfoSingleton@ displayInfo = DisplayInfoSingleton::getInstance();
        @this.canvasDrawLineString_PreGameSelectorPaintable = CanvasDrawLineString().jinit_CanvasDrawLineString(displayInfo.getLastHalfWidth(), 0);
    }
    

    void paint(Graphics@ graphics)
    {
        graphics.setColor(BasicColorFactory::getInstance().WHITE.intValue());
        this.canvasDrawLineString_PreGameSelectorPaintable.paint(graphics, this.title_PreGameSelectorPaintable, 0);
        this.getPreGameSelectionForm().paint(graphics);
    }
    

    PreGameScrollSelectionForm@ getPreGameSelectionForm()
    {
        return this.preGameScrollSelectionForm_PreGameSelectorPaintable;
    }
}

