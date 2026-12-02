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

//ImageCacheOpenGLESJavaLibrary
class OpenGLImageCache : ImageCache
{
    ImageCache@ imageCache_OpenGLImageCache;
    PreResourceImageUtil@ preResourceImageUtil_OpenGLImageCache;
    GL10@ gl_OpenGLImageCache;
    SynchObject@ lock_OpenGLImageCache;
    BasicArrayList@ list_OpenGLImageCache;
    AllBinaryRendererBase3@ renderer_OpenGLImageCache;

    // Java field initializers run after the super constructor
    void jfields_OpenGLImageCache()
    {
    @this.imageCache_OpenGLImageCache = ImageCacheFactory::getInstance();
    @this.preResourceImageUtil_OpenGLImageCache = PreResourceImageUtil::getInstance();
    @this.gl_OpenGLImageCache = NullGL10::NULL_GL10;
    @this.lock_OpenGLImageCache = SynchObject().jinit_SynchObject();
    @this.list_OpenGLImageCache = BasicArrayListD().jinit_BasicArrayListD();
    @this.renderer_OpenGLImageCache = AllBinaryRendererBase3().jinit_AllBinaryRendererBase3();
    }
    

    OpenGLImageCache@ jinit_OpenGLImageCache()
    {
        this.jinit_ImageCache();
        this.jfields_OpenGLImageCache();
        return this;
    }
    

    void addListener(JObject@ renderer)
    {
        @this.renderer_OpenGLImageCache = cast<AllBinaryRendererBase3>(renderer);
    }
    

    void update(GL10@ gl)
    {
        @this.gl_OpenGLImageCache = gl;
        {
            for (int index = this.list_OpenGLImageCache.size() - 1; index >= 0; index--) {
                OpenGLESImage@ openGLESImage = (cast<OpenGLESImage>(this.list_OpenGLImageCache.objectArray[index]));
                if (openGLESImage !is OpenGLESImage::NULL_OPENGL_IMAGE) {
                    openGLESImage.set(gl);
                }
            }
        }
    }
    

    Image@ createImage(string caller, int width, int height)
    {
        int textureSize = width;
        if (height > width) {
            textureSize = height;
        }
        while ((textureSize % 4) != 0) {
            textureSize++;
        }
        width = textureSize;
        height = textureSize;
        Image@ image2 = this.imageCache_OpenGLImageCache.get(caller, width, height);
        Image@ image = this.preResourceImageUtil_OpenGLImageCache.encapsulate(image2);
        {
            if (image !is NullImage::NULL_IMAGE) {
                this.list_OpenGLImageCache.add(image);
            }
        }
        return image;
    }
    

    Image@ createImageFromInputStream(JObject@ key, InputStream@ inputStream)
    {
        Image@ cachedImage = this.imageCache_OpenGLImageCache.getWithKey(key);
        Image@ image = this.preResourceImageUtil_OpenGLImageCache.encapsulate(cachedImage);
        {
            if (image !is NullImage::NULL_IMAGE) {
                this.list_OpenGLImageCache.add(image);
            }
        }
        return image;
    }
    

    GL10@ getGlP()
    {
        return this.gl_OpenGLImageCache;
    }
    

    void init(Image@ image)
    {
        try {
            {
                if (this.list_OpenGLImageCache.contains(image)) {
                    jthrow(RuntimeException().jinit_RuntimeException());
                }
                this.list_OpenGLImageCache.add(image);
            }
            this.renderer_OpenGLImageCache.add(image);
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            }
            else { jthrow(jex0); }
        }
    }
}

