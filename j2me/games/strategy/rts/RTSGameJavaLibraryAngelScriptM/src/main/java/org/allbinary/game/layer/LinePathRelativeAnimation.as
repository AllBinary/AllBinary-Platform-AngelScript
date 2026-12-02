/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

class LinePathRelativeAnimation : LinePathAnimation
{

    LinePathRelativeAnimation@ jinit_LinePathRelativeAnimation()
    {
        this.jinit_LinePathAnimation();
        return this;
    }
    

    void paint(Graphics@ graphics, GPoint@ point, GPoint@ nextPoint, ABLayer@ tiledLayer)
    {
        graphics.drawLine(nextPoint.getX() - tiledLayer.getXP(), nextPoint.getY() - tiledLayer.getYP(), point.getX() - tiledLayer.getXP(), point.getY() - tiledLayer.getYP());
    }
}

namespace LinePathRelativeAnimation
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instanceC = LinePathRelativeAnimation().jinit_LinePathRelativeAnimation();
    }

    LinePathRelativeAnimation@ jcell_instanceC;
    LinePathRelativeAnimation@ get_instanceC() property { jclinit(); return jcell_instanceC; }
    void set_instanceC(LinePathRelativeAnimation@ value) property { jclinit(); @jcell_instanceC = value; }
    

    LinePathAnimation@ getInstance()
    {
        return LinePathRelativeAnimation::instanceC;
    }
}

