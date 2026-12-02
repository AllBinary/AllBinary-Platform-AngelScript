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

class LapWidget : BasicHud
{
    string LAP_STR_LapWidget;
    string OF_STR_LapWidget;
    string string__LapWidget;

    // Java field initializers run after the super constructor
    void jfields_LapWidget()
    {
    this.LAP_STR_LapWidget = "Lap ";
    this.OF_STR_LapWidget = " of ";
    this.string__LapWidget = StringUtil::getInstance().EMPTY_STRING;
    }
    

    LapWidget@ jinit_LapWidget(int location, int direction, BasicColor@ basicColor)
    {
        this.jinit_BasicHud(location, direction, 2, basicColor);
        this.jfields_LapWidget();
        this.updateMaxHeight = 15;
        this.updateMaxWidth = 40;
        return this;
    }
    

    void update(LapInfo@ lapInfo)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.delete(0, stringBuffer.length());
        stringBuffer.append(this.LAP_STR_LapWidget);
        stringBuffer.appendint(lapInfo.getCurrentLap());
        stringBuffer.append(this.OF_STR_LapWidget);
        stringBuffer.appendint(lapInfo.getTotalLaps());
        this.string__LapWidget = stringBuffer.toString();
    }
    

    void paint(Graphics@ graphics)
    {
        BasicHud::paintString(graphics, this.string__LapWidget);
    }
}

