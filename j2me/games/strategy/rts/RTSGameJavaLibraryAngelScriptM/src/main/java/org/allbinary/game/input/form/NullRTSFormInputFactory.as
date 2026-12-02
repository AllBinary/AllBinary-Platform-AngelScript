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
// package org.allbinary.game.input.form

class NullRTSFormInputFactory : JObjectBase
{

    NullRTSFormInputFactory@ jinit_NullRTSFormInputFactory()
    {
        return this;
    }
}

namespace NullRTSFormInputFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_SINGLETON = RTSFormInput().jinit_RTSFormInput(BasicGroupFactory::getInstance().NONE_ARRAY);
    }

    RTSFormInput@ jcell_SINGLETON;
    RTSFormInput@ get_SINGLETON() property { jclinit(); return jcell_SINGLETON; }
    void set_SINGLETON(RTSFormInput@ value) property { jclinit(); @jcell_SINGLETON = value; }
    

    RTSFormInput@ getInstance()
    {
        return NullRTSFormInputFactory::SINGLETON;
    }
}

