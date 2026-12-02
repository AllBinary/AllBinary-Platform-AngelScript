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
// package org.allbinary.game.input.form

class PlayersSingletonFactory : JObjectBase
{

    PlayersSingletonFactory@ jinit_PlayersSingletonFactory()
    {
        return this;
    }
}

namespace PlayersSingletonFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        
    }

    int jcell_total;
    int get_total() property { jclinit(); return jcell_total; }
    void set_total(int value) property { jclinit(); jcell_total = value; }
    int jpostAdd_total(int delta) { jclinit(); int old = jcell_total; jcell_total = int(old + delta); return old; }
}

