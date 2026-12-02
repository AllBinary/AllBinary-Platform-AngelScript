/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.image

class ImageJ2MEScaleUtil : JObjectBase
{
    

    ImageJ2MEScaleUtil@ jinit_ImageJ2MEScaleUtil()
    {
        return this;
    }
    

    Image@[]@ scaleArray(Image@[]@ images, int width, int height)
    {
        Image@[]@ scaledImages = array<Image@>(int(images.length()));
        for (int index = int(images.length()); --index >= 0; ) {
            @scaledImages[index] = this.scale(images[index], width, height);
        }
        return scaledImages;
    }
    

    Image@ scale(Image@ image, int width, int height)
    {
        Image@ scaledImage = ImageCopyUtil::getInstance().createImageWH(image, width, height, true);
        return scaledImage;
    }
}

namespace ImageJ2MEScaleUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ImageJ2MEScaleUtil().jinit_ImageJ2MEScaleUtil();
    }

    ImageJ2MEScaleUtil@ jcell_instance;
    ImageJ2MEScaleUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ImageJ2MEScaleUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    ImageJ2MEScaleUtil@ getInstance()
    {
        return ImageJ2MEScaleUtil::instance;
    }
}

