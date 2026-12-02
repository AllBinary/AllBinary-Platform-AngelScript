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

//super.paint(graphics, positionString, currentPostString, offset2, offset);
class PositionWidget : BasicHud
{
    int position_PositionWidget;
    string positionString_PositionWidget;

    // Java field initializers run after the super constructor
    void jfields_PositionWidget()
    {
    
    this.positionString_PositionWidget = StringUtil::getInstance().EMPTY_STRING;
    }
    

    PositionWidget@ jinit_PositionWidget(int position, int location, int direction, BasicColor@ basicColor)
    {
        this.jinit_BasicHud(location, direction, 2, basicColor);
        this.jfields_PositionWidget();
        this.updateMaxHeight = 10;
        this.updateMaxWidth = 40;
        return this;
    }
    

    int get()
    {
        return this.position_PositionWidget;
    }
    

    void set(int position)
    {
        this.position_PositionWidget = position;
        this.positionString_PositionWidget = PositionWidget::toString_jstatic(this.get());
    }
    

    void paint(Graphics@ graphics)
    {
        BasicHud::paintString(graphics, this.positionString_PositionWidget);
    }
}

namespace PositionWidget
{
    

    string toString_jstatic(int position)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(Integer::toString(position));
        if (position == 1) {
            stringBuffer.append("st");
        } else if (position == 2) {
            stringBuffer.append("nd");
        } else if (position == 3) {
            stringBuffer.append("rd");
        } else {
            stringBuffer.append("th");
        }
        return stringBuffer.toString();
    }
}

