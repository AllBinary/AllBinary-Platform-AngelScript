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

class RTSScrollSelectionFormFactory : JObjectBase
{

    RTSScrollSelectionFormFactory@ jinit_RTSScrollSelectionFormFactory()
    {
        return this;
    }
}

namespace RTSScrollSelectionFormFactory
{
    

    ScrollSelectionForm@ getInstance(string formLabel, ABCustomItem@[]@ items)
    {
        BasicColorFactory@ basicColorFactory = BasicColorFactory::getInstance();
        TouchButtonLocationHelper@ touchButtonLocationHelper = TouchButtonLocationHelper().jinit_TouchButtonLocationHelper();
        DisplayInfoSingleton@ displayInfo = DisplayInfoSingleton::getInstance();
        int menuX = CommonButtons::getInstance().STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf();
        int width = displayInfo.getLastWidth() - (menuX * 2);
        Rectangle@ menuRectangle = Rectangle().jinit_Rectangle(PointFactory::getInstance().createXY(menuX, 16), width, CommonButtons::getInstance().STANDARD_BUTTON_SIZE);
        return MultipleScrollSelectionHorizontalForm::createForm(formLabel, items, menuRectangle, FormTypeFactory::getInstance().HORIZONTAL_FORM, 0, basicColorFactory.BLACK, basicColorFactory.WHITE);
    }
}

