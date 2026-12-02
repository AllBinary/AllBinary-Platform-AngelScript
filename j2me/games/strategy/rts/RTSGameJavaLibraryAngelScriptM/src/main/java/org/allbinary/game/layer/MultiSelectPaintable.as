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

class MultiSelectPaintable : SelectionHudPaintable
{
    BasicArrayList@ rootNameList_MultiSelectPaintable;
    uint16[]@ totalCharArray_MultiSelectPaintable;
    string rootNamesString_MultiSelectPaintable;
    string TOTAL_MultiSelectPaintable;
    int backgroundColor_MultiSelectPaintable;
    int totalWidth_MultiSelectPaintable;
    int textLine2Y_MultiSelectPaintable;

    // Java field initializers run after the super constructor
    void jfields_MultiSelectPaintable()
    {
    @this.rootNameList_MultiSelectPaintable = BasicArrayListD().jinit_BasicArrayListD();
    @this.totalCharArray_MultiSelectPaintable = NullUtil::getInstance().NULL_CHAR_ARRAY;
    this.rootNamesString_MultiSelectPaintable = StringUtil::getInstance().EMPTY_STRING;
    this.TOTAL_MultiSelectPaintable = "Total Selected: ";
    this.backgroundColor_MultiSelectPaintable = BasicColorFactory::getInstance().GREY.intValue();
    
    
    }
    

    MultiSelectPaintable@ jinit_MultiSelectPaintable()
    {
        this.jinit_SelectionHudPaintable();
        this.jfields_MultiSelectPaintable();
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        SelectionHudPaintable::updateMeasurement(graphics);
        Font@ font = graphics.getFont();
        this.totalWidth_MultiSelectPaintable = font.stringWidth(this.TOTAL_MultiSelectPaintable);
        this.textLine2Y_MultiSelectPaintable = (this.y + font.getHeight());
    }
    

    void update(BasicArrayList@ list)
    {
        this.clear();
        int size = list.size();
        @this.totalCharArray_MultiSelectPaintable = this.getPrimitiveLongUtil().getCharArray(size);
        for (int index = list.size() - 1; index >= 0; index--) {
            RTSLayer@ rtsLayer = cast<RTSLayer>(list.get(index));
            if (!this.rootNameList_MultiSelectPaintable.contains(jbox(rtsLayer.getRootName()))) {
                this.rootNameList_MultiSelectPaintable.add(jbox(rtsLayer.getRootName()));
            }
        }
        string COMMA_SEP = CommonSeps::getInstance().COMMA_SEP;
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        for (int index = this.rootNameList_MultiSelectPaintable.size() - 1; index >= 0; index--) {
            string rootName = jstringOf(this.rootNameList_MultiSelectPaintable.get(index));
            stringBuffer.append(rootName);
            if (index != 0) {
                stringBuffer.append(COMMA_SEP);
            }
        }
        this.rootNamesString_MultiSelectPaintable = stringBuffer.toString();
    }
    

    void clear()
    {
        this.rootNameList_MultiSelectPaintable.clear();
    }
    

    void paint(Graphics@ graphics)
    {
        graphics.setColor(this.backgroundColor_MultiSelectPaintable);
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight());
        graphics.setColor(this.getColor());
        graphics.drawString(this.TOTAL_MultiSelectPaintable, this.textX, this.y, 0);
        graphics.drawChars(this.totalCharArray_MultiSelectPaintable, 0, this.getPrimitiveLongUtil().getCurrentTotalDigits(), this.textX + this.totalWidth_MultiSelectPaintable, this.y, 0);
        graphics.drawString(this.rootNamesString_MultiSelectPaintable, this.textX, this.textLine2Y_MultiSelectPaintable, 0);
    }
}

