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

class NullClip : JObjectBase, Clip
{

    NullClip@ jinit_NullClip()
    {
        return this;
    }
    

    void open(AudioFormat@ format, int8[]@ data, int offset, int bufferSize)
    {
    }
    

    void open(AudioInputStream@ stream)
    {
    }
    

    int getFrameLength()
    {
        return 0;
    }
    

    int64 getMicrosecondLength()
    {
        return 0;
    }
    

    void setFramePosition(int frames)
    {
    }
    

    void setMicrosecondPosition(int64 microseconds)
    {
    }
    

    void setLoopPoints(int start, int end)
    {
    }
    

    void loop(int count)
    {
    }
    

    void drain()
    {
    }
    

    void flush()
    {
    }
    

    void start()
    {
    }
    

    void stop()
    {
    }
    

    bool isRunning()
    {
        return false;
    }
    

    bool isActive()
    {
        return false;
    }
    

    AudioFormat@ getFormat()
    {
        return NullAudioFormat::NULL_AUDIO_FORMAT;
    }
    

    int getBufferSize()
    {
        return 0;
    }
    

    int available()
    {
        return 0;
    }
    

    int getFramePosition()
    {
        return 0;
    }
    

    int64 getLongFramePosition()
    {
        return int64(0);
    }
    

    int64 getMicrosecondPosition()
    {
        return int64(0);
    }
    

    float getLevel()
    {
        return 0.0f;
    }
    

    DataLine_Info@ getLineInfo()
    {
        return DataLine_Info().jinit_DataLine_Info(jClassName(this), NullAudioFormat::NULL_AUDIO_FORMAT);
    }
    

    void open()
    {
    }
    

    void close()
    {
    }
    

    bool isOpen()
    {
        return false;
    }
    

    SampledControl@[]@ getControls()
    {
        return array<SampledControl@>(0);
    }
    

    bool isControlSupported(Control_Type@ control)
    {
        return false;
    }
    

    SampledControl@ getControl(Control_Type@ control)
    {
        return NullClip::NULL_CONTROL;
    }
    

    void addLineListener(LineListener@ listener)
    {
    }
    

    void removeLineListener(LineListener@ listener)
    {
    }
}

namespace NullClip
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_CONTROL = NullJ2SEControl().jinit_NullJ2SEControl(BooleanControl::Type.MUTE);
    }

    NullJ2SEControl@ jcell_NULL_CONTROL;
    NullJ2SEControl@ get_NULL_CONTROL() property { jclinit(); return jcell_NULL_CONTROL; }
    void set_NULL_CONTROL(NullJ2SEControl@ value) property { jclinit(); @jcell_NULL_CONTROL = value; }
}

