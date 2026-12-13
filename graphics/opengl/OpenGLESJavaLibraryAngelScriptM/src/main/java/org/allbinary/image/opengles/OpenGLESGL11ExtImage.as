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
// package org.allbinary.image.opengles

//Many devices don't support this even though it is supposed to
class OpenGLESGL11ExtImage : OpenGLESImage
{
    LogUtil@ logUtil_OpenGLESGL11ExtImage;
    int a_OpenGLESGL11ExtImage;
    int[]@ rectangle_OpenGLESGL11ExtImage;

    // Java field initializers run after the super constructor
    void jfields_OpenGLESGL11ExtImage()
    {
    @this.logUtil_OpenGLESGL11ExtImage = LogUtil::getInstance();
    
    
    }
    

    OpenGLESGL11ExtImage@ jinit_OpenGLESGL11ExtImage(Image@ image, PlatformBitmapBaseFactory@ bitmapFactory, PlatformTextureBaseFactory@ textureFactory)
    {
        this.jinit_OpenGLESImage(image, bitmapFactory, textureFactory);
        this.jfields_OpenGLESGL11ExtImage();
        this.onDisplayChangeEvent(DisplayInfoSingleton::getInstance().displayChangeEvent);
        @this.rectangle_OpenGLESGL11ExtImage = array<int> = {0, this.getHeight(), this.getWidth(), -this.getHeight()};
        return this;
    }
    

    void onDisplayChangeEvent(DisplayChangeEvent@ displayChangeEvent)
    {
        try {
            this.logUtil_OpenGLESGL11ExtImage.putF(this.commonStrings.START, this, "onResize");
            this.a_OpenGLESGL11ExtImage = DisplayInfoSingleton::getInstance().getLastHeight() - this.getHeight();
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil_OpenGLESGL11ExtImage.put(this.commonStrings.EXCEPTION, this, "onResize", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void set(GL@ gl)
    {
        this.onDisplayChangeEvent(DisplayInfoSingleton::getInstance().displayChangeEvent);
        GL11@ gl11 = cast<GL11>(gl);
        if (OpenGLESImage::initTexture(gl11)) {
            this.textureFactory.load(gl11, GL10::GL_TEXTURE_2D, 0, this, 0, true);
            gl11.glTexParameteriv(GL10::GL_TEXTURE_2D, GL11Ext::GL_TEXTURE_CROP_RECT_OES, this.rectangle_OpenGLESGL11ExtImage, 0);
            gl11.glDisable(GL10::GL_TEXTURE_2D);
            OpenGLLogUtil::getInstance().logError(gl11, this);
        }
    }
    

    void draw(GL10@ gl, int x, int y, int z)
    {
        gl.glEnable(GL10::GL_TEXTURE_2D);
        gl.glBindTexture(GL10::GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        GL11Ext@ gl11Ext = cast<GL11Ext>(gl);
        gl11Ext.glDrawTexfOES(float(x), float((this.a_OpenGLESGL11ExtImage - y)), float(z), float(this.getWidth()), float(this.getHeight()));
        gl.glDisable(GL10::GL_TEXTURE_2D);
    }
}

