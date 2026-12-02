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
// package org.allbinary.graphics.opengles.renderer

class EmulatorCustomRenderer : JObjectBase
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings;
    RendererStrings@ renderStrings;

    // Java field initializers run after the super constructor
    void jfields_EmulatorCustomRenderer()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings = CommonStrings::getInstance();
    @this.renderStrings = RendererStrings::getInstance();
    }

    EmulatorCustomRenderer@ jinit_EmulatorCustomRenderer()
    {
        this.jfields_EmulatorCustomRenderer();
        return this;
    }
    

    void onSurfaceCreated(GL10@ gl, EGLConfig@ eglConfig)
    {
        this.logUtil.putF(this.commonStrings.START, this, this.renderStrings.ON_SURFACE_CREATED);
        InitEmulatorFactory@ initEmulatorFactory = InitEmulatorFactory::getInstance();
        if (!initEmulatorFactory.isInitEmulator()) {
            try {
                string WAIT_FOR_EMULATOR = "Waiting on Emulator Initialization";
                while (!initEmulatorFactory.isInitEmulator()) {
                    PreLogUtil::put(WAIT_FOR_EMULATOR, this, this.renderStrings.ON_SURFACE_CREATED);
                    Thread::sleep(180);
                }
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
                }
                else { jthrow(jex0); }
            }
        }
    }
}

