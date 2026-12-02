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

class PreGameScrollSelectionForm : ScrollCurrentSelectionForm
{
    

    PreGameScrollSelectionForm@ jinit_PreGameScrollSelectionForm(string title, ABCustomItem@[]@ items, ItemPaintableFactory@ formPaintableFactory, BasicColor@ backgroundBasicColor, BasicColor@ foregroundBasicColor)
    {
        this.jinit_ScrollCurrentSelectionForm(title, items, formPaintableFactory, 0, 3, false, backgroundBasicColor, foregroundBasicColor);
        return this;
    }
    

    void init(Rectangle@ rectangle)
    {
        ScrollCurrentSelectionForm::init(rectangle, FormTypeFactory::getInstance().TEMP_HORIZONTAL_FORM);
    }
}

