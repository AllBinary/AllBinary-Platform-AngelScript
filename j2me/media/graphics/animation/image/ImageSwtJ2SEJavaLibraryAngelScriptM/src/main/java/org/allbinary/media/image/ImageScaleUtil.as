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
// package org.allbinary.media.image

class ImageScaleUtil : JObjectBase
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings_ImageScaleUtil;
    ImageCopyUtil@ imageCopyUtil_ImageScaleUtil;
    GameFeatureFactory@ gameFeatureFactory_ImageScaleUtil;
    Features@ features_ImageScaleUtil;
    string NO_COPY_ImageScaleUtil;

    // Java field initializers run after the super constructor
    void jfields_ImageScaleUtil()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings_ImageScaleUtil = CommonStrings::getInstance();
    @this.imageCopyUtil_ImageScaleUtil = ImageCopyUtil::getInstance();
    @this.gameFeatureFactory_ImageScaleUtil = GameFeatureFactory::getInstance();
    @this.features_ImageScaleUtil = Features::getInstance();
    this.NO_COPY_ImageScaleUtil = "SWT should not copy images after initial loading as the alpha is not honored";
    }
    

    ImageScaleUtil@ jinit_ImageScaleUtil()
    {
        this.jfields_ImageScaleUtil();
        return this;
    }
    

    Image@ createImage2(ImageCache@ imageCache, Image@ originalImage, float scaleNominatorX, float scaleDenominatorX, float scaleNominatorY, float scaleDenominatorY, bool cached)
    {
        return this.createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true);
    }
    

    Image@ createImage3(ImageCache@ imageCache, Image@ originalImage, float scaleNominatorX, float scaleDenominatorX, float scaleNominatorY, float scaleDenominatorY, bool cached, bool mutable)
    {
        if (!this.features_ImageScaleUtil.isFeature(this.gameFeatureFactory_ImageScaleUtil.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY_ImageScaleUtil, this, this.commonStrings_ImageScaleUtil.CONSTRUCTOR);
            return originalImage;
        }
        int width = originalImage.getWidth();
        int height = originalImage.getHeight();
        float scaleX = scaleNominatorX / scaleDenominatorX;
        float scaleY = scaleNominatorY / scaleDenominatorY;
        Image@ scaledImage = this.imageCopyUtil_ImageScaleUtil.createImageWH(originalImage, int(jdoubleToInt((scaleX * float(width)))), int(jdoubleToInt((scaleY * float(height)))), mutable);
        return scaledImage;
    }
    

    void scale2(Image@ originalImage, Image@[]@ originalImageArray, Image@[]@ ximageToShowArray, int unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY)
    {
        this.scale(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true);
    }
    

    void scale(Image@ originalImage, Image@[]@ originalImageArray, Image@[]@ ximageToShowArray, int unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY, bool mutable)
    {
        int width = originalImage.getWidth();
        int height = originalImage.getHeight();
        Image@ scaledImage = this.imageCopyUtil_ImageScaleUtil.createImageWH(originalImage, int(jdoubleToInt((scaleX * float(width)))), int(jdoubleToInt((scaleY * float(height)))), mutable);
        @originalImageArray[0] = scaledImage;
    }
}

namespace ImageScaleUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ImageScaleUtil().jinit_ImageScaleUtil();
    }

    ImageScaleUtil@ jcell_instance;
    ImageScaleUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ImageScaleUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    ImageScaleUtil@ getInstance()
    {
        return ImageScaleUtil::instance;
    }
}

