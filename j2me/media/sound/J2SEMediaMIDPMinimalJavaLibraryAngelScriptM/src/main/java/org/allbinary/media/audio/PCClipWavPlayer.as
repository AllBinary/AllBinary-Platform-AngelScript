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
// package org.allbinary.media.audio

class PCClipWavPlayer : BasicPlayer, LineListener
{
    LogUtil@ logUtil;
    AudioInputStream@ audioInputStream_PCClipWavPlayer;
    Clip@ clip_PCClipWavPlayer;

    // Java field initializers run after the super constructor
    void jfields_PCClipWavPlayer()
    {
    @this.logUtil = LogUtil::getInstance();
    
    
    }
    

    PCClipWavPlayer@ jinit_PCClipWavPlayer(InputStream@ inputStream)
    {
        this.jinit_BasicPlayer();
        this.jfields_PCClipWavPlayer();
        AudioInputStream@ audioInputStream = AudioInputStream().jinit_AudioInputStream(ByteArrayInputStream().jinit_ByteArrayInputStream(NullUtil::getInstance().NULL_BYTE_ARRAY), NullAudioFormat::NULL_AUDIO_FORMAT, 0);
        Clip@ clip = NullClip().jinit_NullClip();
        try {
            @audioInputStream = AudioSystem::getAudioInputStream(inputStream);
            @clip = this.create(audioInputStream);
            if (clip is null) {
                this.logUtil.put("Clip was null", this, this.commonStrings.CONSTRUCTOR, Exception().jinit_Exception());
                jthrow(RuntimeException().jinit_RuntimeException());
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            else { jthrow(jex0); }
        }
        @this.audioInputStream_PCClipWavPlayer = audioInputStream;
        @this.clip_PCClipWavPlayer = clip;
        return this;
    }
    

    void close()
    {
        MusicThreadPool::getInstance().runTask(PCClipWavPlayer_j1().jinit_PCClipWavPlayer_j1(this));
    }
    

    void close2()
    {
        this.clip_PCClipWavPlayer.drain();
        this.clip_PCClipWavPlayer.flush();
        this.clip_PCClipWavPlayer.close();
    }
    

    string getContentType()
    {
        return StringUtil::getInstance().EMPTY_STRING;
    }
    

    void start()
    {
        MusicThreadPool::getInstance().runTask(PCClipWavPlayer_j2().jinit_PCClipWavPlayer_j2(this));
    }
    

    void start2()
    {
        this.clip_PCClipWavPlayer.setFramePosition(0);
        this.clip_PCClipWavPlayer.loop(this.getLoopCount());
        this.clip_PCClipWavPlayer.start();
        BasicPlayer::start();
    }
    

    Clip@ create(AudioInputStream@ audioInputStream)
    {
        Clip@ clip = AudioSystem::getClip();
        clip.addLineListener(this);
        clip.open(audioInputStream);
        return clip;
    }
    

    void stop()
    {
        MusicThreadPool::getInstance().runTask(PCClipWavPlayer_j3().jinit_PCClipWavPlayer_j3(this));
    }
    

    void stop2()
    {
        this.clip_PCClipWavPlayer.stop();
        BasicPlayer::stop();
    }
    

    Control@ getControl(string controlType)
    {
        return NullControl().jinit_NullControl();
    }
    

    Control@[]@ getControls()
    {
        return array<Control@>(0);
    }
    

    void setVolume(int leftVolume, int rightVolume)
    {
        this.setVolumeF((float(leftVolume)) / 100.0f);
    }
    

    float getVolume()
    {
        FloatControl@ masterGainFloatControl = cast<FloatControl>(this.clip_PCClipWavPlayer.getControl(FloatControl::Type.MASTER_GAIN));
        return float(Math::pow(10.0f, masterGainFloatControl.getValue() / 20.0f));
    }
    

    void setVolumeF(float volume)
    {
        if (volume < 0.0f || volume > 1.0f) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Volume: " + jstr(volume)));
        }
        FloatControl@ masterGainFloatControl = cast<FloatControl>(this.clip_PCClipWavPlayer.getControl(FloatControl::Type.MASTER_GAIN));
        masterGainFloatControl.setValue(20.0f * float(Math::log10(volume)));
    }
    

    int64 getDuration()
    {
        return this.clip_PCClipWavPlayer.getMicrosecondLength() / 1000;
    }
    

    void update(LineEvent@ event)
    {
        if (event.getType().equals(LineEvent::Type.STOP)) {
            int size = this.listenersList.size();
            for (int index = 0; index < size; index++) {
                PlayerListener@ listener = cast<PlayerListener>(this.listenersList.get(size));
                listener.playerUpdate(this, PlayerListener::END_OF_MEDIA, null);
            }
        }
    }
}

class PCClipWavPlayer_j1 : ARunnable
{
    PCClipWavPlayer@ jouter;

    PCClipWavPlayer_j1@ jinit_PCClipWavPlayer_j1(PCClipWavPlayer@ jouter)
    {
        @this.jouter = jouter;
        this.jinit_ARunnable();
        return this;
    }


            void run()
            {
                try {
                    this.jouter.close2();
                } catch {
                    Throwable@ jex1 = jcatch();
                    if (cast<Exception>(jex1) !is null) {
                        Exception@ e = cast<Exception>(jex1);
                    PreLogUtil::putOE(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.PROCESS, e);
                    }
                    else { jthrow(jex1); }
                }
            }
}

class PCClipWavPlayer_j2 : ARunnable
{
    PCClipWavPlayer@ jouter;

    PCClipWavPlayer_j2@ jinit_PCClipWavPlayer_j2(PCClipWavPlayer@ jouter)
    {
        @this.jouter = jouter;
        this.jinit_ARunnable();
        return this;
    }


            void run()
            {
                try {
                    this.jouter.start2();
                } catch {
                    Throwable@ jex2 = jcatch();
                    if (cast<Exception>(jex2) !is null) {
                        Exception@ e = cast<Exception>(jex2);
                    PreLogUtil::putOE(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.PROCESS, e);
                    }
                    else { jthrow(jex2); }
                }
            }
}

class PCClipWavPlayer_j3 : ARunnable
{
    PCClipWavPlayer@ jouter;

    PCClipWavPlayer_j3@ jinit_PCClipWavPlayer_j3(PCClipWavPlayer@ jouter)
    {
        @this.jouter = jouter;
        this.jinit_ARunnable();
        return this;
    }


            void run()
            {
                try {
                    this.jouter.stop2();
                } catch {
                    Throwable@ jex3 = jcatch();
                    if (cast<Exception>(jex3) !is null) {
                        Exception@ e = cast<Exception>(jex3);
                    PreLogUtil::putOE(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.PROCESS, e);
                    }
                    else { jthrow(jex3); }
                }
            }
}

