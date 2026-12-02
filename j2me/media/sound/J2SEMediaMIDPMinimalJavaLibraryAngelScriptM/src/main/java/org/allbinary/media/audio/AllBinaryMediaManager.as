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

//J2SEMediaMIDPMinimalJavaLibrary
class AllBinaryMediaManager : JObjectBase
{
    

    AllBinaryMediaManager@ jinit_AllBinaryMediaManager()
    {
        return this;
    }
}

namespace AllBinaryMediaManager
{
    const string THIS = "AllBinaryMediaManagerPC";
    const string CREATE_PLAYER = "createPlayer";
    

    bool isMuted()
    {
        return false;
    }
    

    void setMuted(bool aMuted)
    {
    }
    

    bool update()
    {
        return true;
    }
    

    void init(SoundsFactoryInterface@ soundsFactoryInterface)
    {
        LogUtil@ logUtil = LogUtil::getInstance();
        CommonStrings@ commonString = CommonStrings::getInstance();
        logUtil.putF(commonString.START, jbox(AllBinaryMediaManager::THIS), commonString.INIT);
        ProgressCanvasFactory::getInstance().addNormalPortion(50, "Media Manager");
        Sounds().jinit_Sounds(soundsFactoryInterface).init();
    }
    

    void shutdown(SoundsFactoryInterface@ soundsFactoryInterface)
    {
        Sounds().jinit_Sounds(soundsFactoryInterface).stopAll();
        Sounds().jinit_Sounds(soundsFactoryInterface).closeAll();
        TsUtil::getInstance().gc();
    }
    

    Player@ createPlayer(string resource)
    {
        if (String::startsWith(resource, Manager::TONE_DEVICE_LOCATOR)) {
            return AllBinaryMediaManager::createPlayerFromInputStream(ByteArrayInputStream().jinit_ByteArrayInputStream(NullUtil::getInstance().NULL_BYTE_ARRAY), AudioContentTypeDataFactory::getInstance().MIME_AUDIO_TONE.getName());
        } else if (Features::getInstance().isFeature(GameFeatureFactory::getInstance().SOUND)) {
            try {
                InputStream@ inputStream = ResourceUtil::getInstance().getResourceAsStream(resource);
                BufferedInputStream@ bufferedInputStream = BufferedInputStream().jinit_BufferedInputStream(inputStream);
                return PCClipWavPlayer().jinit_PCClipWavPlayer(bufferedInputStream);
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                LogUtil@ logUtil = LogUtil::getInstance();
                CommonStrings@ commonString = CommonStrings::getInstance();
                logUtil.put(commonString.EXCEPTION, jbox(AllBinaryMediaManager::THIS), AllBinaryMediaManager::CREATE_PLAYER, e);
                return NoPlayer::NO_PLAYER;
                }
                else { jthrow(jex0); }
            }
        } else {
            return NoPlayer::NO_PLAYER;
        }
        return null;
    }
    

    Player@ createPlayerFromInputStream(InputStream@ stream, string type)
    {
        jthrow(MediaException().jinit_MediaException("No Impl"));
        return null;
    }
    

    void playTone(int frequency, int time, int volume)
    {
        jthrow(MediaException().jinit_MediaException("No Impl"));
    }
    

    bool isInitialized()
    {
        return true;
    }
}

