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
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

class SelectBuildingSound : CompositeSound
{
    

    SelectBuildingSound@ jinit_SelectBuildingSound()
    {
        this.jinit_CompositeSound("resource:/wav/select_building.wav");
        return this;
    }
}

namespace SelectBuildingSound
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_soundInterface = SelectBuildingSound().jinit_SelectBuildingSound();
    }

    Sound@ jcell_soundInterface;
    Sound@ get_soundInterface() property { jclinit(); return jcell_soundInterface; }
    void set_soundInterface(Sound@ value) property { jclinit(); @jcell_soundInterface = value; }
    

    Sound@ getInstance()
    {
        return SelectBuildingSound::soundInterface;
    }
}

