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

class ImageSwtRotationUtil : JObjectBase
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings_ImageSwtRotationUtil;
    ImageUtil@ imageUtil_ImageSwtRotationUtil;
    GameFeatureFactory@ gameFeatureFactory_ImageSwtRotationUtil;
    Features@ features_ImageSwtRotationUtil;
    string NO_COPY_ImageSwtRotationUtil;

    // Java field initializers run after the super constructor
    void jfields_ImageSwtRotationUtil()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings_ImageSwtRotationUtil = CommonStrings::getInstance();
    @this.imageUtil_ImageSwtRotationUtil = ImageUtil::getInstance();
    @this.gameFeatureFactory_ImageSwtRotationUtil = GameFeatureFactory::getInstance();
    @this.features_ImageSwtRotationUtil = Features::getInstance();
    this.NO_COPY_ImageSwtRotationUtil = "SWT should not copy images after initial loading as the alpha is not honored";
    }
    

    ImageSwtRotationUtil@ jinit_ImageSwtRotationUtil()
    {
        this.jfields_ImageSwtRotationUtil();
        return this;
    }
    

    SwtImage@ getRotatedImage(SwtImage@ bufferedImage, int totalAngle)
    {
        if (!this.features_ImageSwtRotationUtil.isFeature(this.gameFeatureFactory_ImageSwtRotationUtil.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY_ImageSwtRotationUtil, this, this.commonStrings_ImageSwtRotationUtil.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
    }
    

    SwtImage@ getRotatedImage2(SwtImage@ bufferedImage, SwtImage@ newBufferedImage, SwtGC@ gc, float angle)
    {
        if (!this.features_ImageSwtRotationUtil.isFeature(this.gameFeatureFactory_ImageSwtRotationUtil.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY_ImageSwtRotationUtil, this, this.commonStrings_ImageSwtRotationUtil.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
    }
    

    SwtImage@ rotateImage(SwtImage@ originalSwtImage, SwtImage@ newSwtImage, SwtGC@ gc, int totalAngle)
    {
        return this.getRotatedImage2(originalSwtImage, newSwtImage, gc, totalAngle);
    }
    

    SwtImage@ getRotatedImageSWT(SwtImage@ bufferedImage, SwtImage@ newSwtImage, SwtGC@ gc, int totalAngle)
    {
        return this.getRotatedImage2(bufferedImage, newSwtImage, gc, totalAngle);
    }
    

    SwtImage@[]@ getRotatedImages(SwtImage@ bufferedImage, int numberOfFrames, int totalAngle)
    {
        SwtImage@[]@ bufferedImageArray = array<SwtImage@>(numberOfFrames);
        int angle = 0;
        int size = int(bufferedImageArray.length());
        for (int index = 0; index < size; index++) {
            angle = (totalAngle / size) * index;
            @bufferedImageArray[index] = this.getRotatedImage(bufferedImage, angle);
        }
        return bufferedImageArray;
    }
    

    SwtImage@ createSpriteImage(SwtImage@[]@ bufferedImageArray)
    {
        int columns = 9;
        int rows = 0;
        int size = int(bufferedImageArray.length());
        if (size < columns) {
            columns = size;
        }
        rows = (size / columns);
        if (size % columns != 0) {
            rows++;
        }
        SwtImage@ firstBufferedImage = bufferedImageArray[0];
        SwtImageData@ imageData = firstBufferedImage.getImageData();
        SwtImage@ bufferedImage = this.imageUtil_ImageSwtRotationUtil.create(imageData.width * columns, imageData.height * rows);
        SwtGC@ gc = SwtGC().jinit_SwtGC(bufferedImage);
        gc.setAntialias(SwtSWT::ON);
        gc.setInterpolation(SwtSWT::HIGH);
        int columnIndex = 0;
        int rowIndex = 0;
        SwtImage@ nextBufferedImage;
        for (int index = 0; index < size; index++) {
            if (index / 9 != 0 && index % 9 == 0) {
                rowIndex++;
                columnIndex = 0;
            }
            @nextBufferedImage = bufferedImageArray[index];
            @imageData = nextBufferedImage.getImageData();
            gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, imageData.width * columnIndex, imageData.height * rowIndex, imageData.width, imageData.height);
            columnIndex++;
        }
        gc.dispose();
        return bufferedImage;
    }
}

namespace ImageSwtRotationUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ImageSwtRotationUtil().jinit_ImageSwtRotationUtil();
    }

    ImageSwtRotationUtil@ jcell_instance;
    ImageSwtRotationUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ImageSwtRotationUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    ImageSwtRotationUtil@ getInstance()
    {
        return ImageSwtRotationUtil::instance;
    }
}

