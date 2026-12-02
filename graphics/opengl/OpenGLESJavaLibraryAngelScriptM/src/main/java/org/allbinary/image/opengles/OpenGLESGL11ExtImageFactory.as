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

class OpenGLESGL11ExtImageFactory : OpenGLImageFactory
{

    OpenGLESGL11ExtImageFactory@ jinit_OpenGLESGL11ExtImageFactory()
    {
        this.jinit_OpenGLImageFactory();
        return this;
    }
    

    Image@ getInstance(Image@ image, PlatformBitmapBaseFactory@ bitmapFactory, PlatformTextureBaseFactory@ textureFactory)
    {
        return OpenGLESGL11ExtImage().jinit_OpenGLESGL11ExtImage(image, bitmapFactory, textureFactory);
    }
}

