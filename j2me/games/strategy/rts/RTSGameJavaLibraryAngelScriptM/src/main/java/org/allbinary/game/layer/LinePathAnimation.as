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

class LinePathAnimation : JObjectBase
{

    LinePathAnimation@ jinit_LinePathAnimation()
    {
        return this;
    }
    

    void paint(Graphics@ graphics, GPoint@ point, GPoint@ nextPoint, ABLayer@ tiledLayer)
    {
        graphics.drawLine(nextPoint.getX(), nextPoint.getY(), point.getX(), point.getY());
    }
}

namespace LinePathAnimation
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = LinePathAnimation().jinit_LinePathAnimation();
    }

    LinePathAnimation@ jcell_instance;
    LinePathAnimation@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(LinePathAnimation@ value) property { jclinit(); @jcell_instance = value; }
    

    LinePathAnimation@ getInstance()
    {
        return LinePathAnimation::instance;
    }
}

