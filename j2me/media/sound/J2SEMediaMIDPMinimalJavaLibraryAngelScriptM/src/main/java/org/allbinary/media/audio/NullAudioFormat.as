/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.media.audio

class NullAudioFormat : JObjectBase
{

    NullAudioFormat@ jinit_NullAudioFormat()
    {
        return this;
    }
}

namespace NullAudioFormat
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_AUDIO_FORMAT = AudioFormat().jinit_AudioFormat(AudioFormat::Encoding.PCM_UNSIGNED, 0.0f, 0, 0, 0, 0.0f, false);
    }

    AudioFormat@ jcell_NULL_AUDIO_FORMAT;
    AudioFormat@ get_NULL_AUDIO_FORMAT() property { jclinit(); return jcell_NULL_AUDIO_FORMAT; }
    void set_NULL_AUDIO_FORMAT(AudioFormat@ value) property { jclinit(); @jcell_NULL_AUDIO_FORMAT = value; }
}

