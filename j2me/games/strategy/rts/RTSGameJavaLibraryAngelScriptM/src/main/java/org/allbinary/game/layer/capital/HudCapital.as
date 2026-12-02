/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer.capital

class HudCapital : Capital
{
    NumberStringHud@ capitalGraphic_HudCapital;
    

    HudCapital@ jinit_HudCapital(NumberStringHud@ moneyGraphic)
    {
        this.jinit_Capital();
        @this.capitalGraphic_HudCapital = moneyGraphic;
        return this;
    }
    

    void removeMoney(int points)
    {
        Capital::removeMoney(points);
        this.capitalGraphic_HudCapital.reduce(points);
    }
    

    int getTotalMoney()
    {
        return this.capitalGraphic_HudCapital.get();
    }
    

    void addMoney(int points)
    {
        Capital::addMoney(points);
        this.capitalGraphic_HudCapital.add(points);
    }
}

