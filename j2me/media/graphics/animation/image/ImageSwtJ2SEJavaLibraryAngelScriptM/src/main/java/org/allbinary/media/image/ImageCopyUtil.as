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

class ImageCopyUtil : JObjectBase
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings_ImageCopyUtil;
    GameFeatureFactory@ gameFeatureFactory_ImageCopyUtil;
    Features@ features_ImageCopyUtil;
    OpenGLFeatureFactory@ openGLFeatureFactory_ImageCopyUtil;
    OpenGLUtil@ openGLUtil_ImageCopyUtil;
    OpenGLESImageExclusionUtil@ openGLESImageExclusionUtil_ImageCopyUtil;
    string NO_COPY_ImageCopyUtil;
    string UNABLE_ImageCopyUtil;
    string INFORMATION_ImageCopyUtil;
    string LEADERBOARD_ImageCopyUtil;

    // Java field initializers run after the super constructor
    void jfields_ImageCopyUtil()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings_ImageCopyUtil = CommonStrings::getInstance();
    @this.gameFeatureFactory_ImageCopyUtil = GameFeatureFactory::getInstance();
    @this.features_ImageCopyUtil = Features::getInstance();
    @this.openGLFeatureFactory_ImageCopyUtil = OpenGLFeatureFactory::getInstance();
    @this.openGLUtil_ImageCopyUtil = OpenGLUtil::getInstance();
    @this.openGLESImageExclusionUtil_ImageCopyUtil = OpenGLESImageExclusionUtil::getInstance();
    this.NO_COPY_ImageCopyUtil = "SWT should not copy images after initial loading as the alpha is not honored";
    this.UNABLE_ImageCopyUtil = "Unable to scale image without dimensions";
    this.INFORMATION_ImageCopyUtil = "about_";
    this.LEADERBOARD_ImageCopyUtil = "leaderboard";
    }
    

    ImageCopyUtil@ jinit_ImageCopyUtil()
    {
        this.jfields_ImageCopyUtil();
        return this;
    }
    

    Image@ createImageForRotation(Image@ originalImage)
    {
        if (this.features_ImageCopyUtil.isFeature(this.openGLFeatureFactory_ImageCopyUtil.OPENGL)) {
            Image@ image = originalImage;
            @image = SwtOpenGLESImageBridge::addImage(this.openGLUtil_ImageCopyUtil, image);
            return image;
        } else {
            return this.createImage(originalImage);
        }
        return null;
    }
    

    Image@ createImage(Image@ originalImage)
    {
        if (!this.features_ImageCopyUtil.isFeature(this.gameFeatureFactory_ImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY_ImageCopyUtil, this, this.commonStrings_ImageCopyUtil.CONSTRUCTOR);
            return originalImage;
        }
        Image@ originalImage2 = originalImage;
        if (this.features_ImageCopyUtil.isFeature(this.openGLFeatureFactory_ImageCopyUtil.OPENGL)) {
            if (originalImage.getType() >= OpenGLESImage::TYPE) {
                OpenGLESImage@ openGLESImage = SwtOpenGLESImageBridge::getOpenGLESImage(originalImage);
                @originalImage2 = SwtOpenGLESImageBridge::getBitmapImage(openGLESImage);
            }
        }
        Image@ image = null;
        if (originalImage2.isMutable()) {
            MicroemuSwtMutableImage@ originalMutableImage = cast<MicroemuSwtMutableImage>(originalImage2);
            @image = MicroemuSwtMutableImage().jinit_MicroemuSwtMutableImage(MicroemuSwtDeviceComponent::createImage(originalMutableImage.image.getImageData()));
        } else {
            MicroemuSwtImmutableImage@ originalImmutableImage = cast<MicroemuSwtImmutableImage>(originalImage2);
            @image = MicroemuSwtMutableImage().jinit_MicroemuSwtMutableImage(MicroemuSwtDeviceComponent::createImage(originalImmutableImage.image.getImageData()));
        }
        @image = SwtOpenGLESImageBridge::addImage(this.openGLUtil_ImageCopyUtil, image);
        return image;
    }
    

    Image@ createImageWH(Image@ originalImage, int width, int height, bool mutable)
    {
        Image@ originalImage2 = originalImage;
        if (!this.features_ImageCopyUtil.isFeature(this.gameFeatureFactory_ImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY_ImageCopyUtil, this, this.commonStrings_ImageCopyUtil.CONSTRUCTOR);
            return originalImage;
        }
        if (this.features_ImageCopyUtil.isFeature(this.openGLFeatureFactory_ImageCopyUtil.OPENGL)) {
            if (SwtOpenGLESImageBridge::isCustomScaling(this.openGLESImageExclusionUtil_ImageCopyUtil, originalImage)) {
                return this.createImage2(originalImage, width, height, mutable);
            }
            if (originalImage.getType() >= OpenGLESImage::TYPE) {
                OpenGLESImage@ openGLESImage = SwtOpenGLESImageBridge::getOpenGLESImage(originalImage);
                @originalImage2 = SwtOpenGLESImageBridge::getBitmapImage(openGLESImage);
            }
        }
        Image@ image = null;
        if (originalImage2.isMutable() && mutable) {
            MicroemuSwtMutableImage@ originalMutableImage = cast<MicroemuSwtMutableImage>(originalImage2);
            if (originalMutableImage.getImage() !is null) {
                SwtImageData@ imageData2 = originalMutableImage.image.getImageData();
                SwtImageData@ imageData = imageData2.scaledTo(width, height);
                @image = MicroemuSwtMutableImage().jinit_MicroemuSwtMutableImage(MicroemuSwtDeviceComponent::createImage(imageData));
            } else {
                @image = MicroemuSwtMutableImage().jinit_MicroemuSwtMutableImage(originalMutableImage.getName(), MicroemuPostLoadSwtMutableImageProcessor().jinit_MicroemuPostLoadSwtMutableImageProcessor(originalMutableImage));
            }
        } else {
            MicroemuSwtImmutableImage@ originalImmutableImage = cast<MicroemuSwtImmutableImage>(originalImage2);
            if (originalImmutableImage.getImage() !is null) {
                SwtImageData@ imageData2 = originalImmutableImage.image.getImageData();
                if (width > 0 && height > 0) {
                    SwtImageData@ imageData = imageData2.scaledTo(width, height);
                    @image = MicroemuSwtImmutableImage().jinit_MicroemuSwtImmutableImage(originalImage.getName(), MicroemuSwtDeviceComponent::createImage(imageData));
                } else {
                    this.logUtil.putF(this.UNABLE_ImageCopyUtil, this, this.commonStrings_ImageCopyUtil.CONSTRUCTOR);
                    @image = MicroemuSwtImmutableImage().jinit_MicroemuSwtImmutableImage(originalImmutableImage.getName(), MicroemuPostLoadSwtImmutableImageProcessor().jinit_MicroemuPostLoadSwtImmutableImageProcessor(originalImmutableImage));
                }
            } else {
                @image = MicroemuSwtImmutableImage().jinit_MicroemuSwtImmutableImage(originalImmutableImage.getName(), MicroemuPostLoadSwtImmutableImageProcessor().jinit_MicroemuPostLoadSwtImmutableImageProcessor(originalImmutableImage));
            }
        }
        @image = SwtOpenGLESImageBridge::addImage(this.openGLUtil_ImageCopyUtil, image);
        return image;
    }
    

    Image@ createImage2(Image@ originalImage, int width, int height, bool mutable)
    {
        Image@ originalImage2 = originalImage;
        if (!this.features_ImageCopyUtil.isFeature(this.gameFeatureFactory_ImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY_ImageCopyUtil, this, this.commonStrings_ImageCopyUtil.CONSTRUCTOR);
            return originalImage;
        }
        Image@ image = null;
        if (this.features_ImageCopyUtil.isFeature(this.openGLFeatureFactory_ImageCopyUtil.OPENGL)) {
            DisplayInfoSingleton@ displayInfoSingleton = DisplayInfoSingleton::getInstance();
            if (originalImage.getType() >= OpenGLESImage::TYPE) {
                OpenGLESImage@ openGLESImage = SwtOpenGLESImageBridge::getOpenGLESImage(originalImage);
                OpenGLESImageProperties@ openGLESImageProperties = openGLESImage.openGLESImageProperties;
                int openGLWidth = openGLESImage.openGLBitmap.getWidth();
                int openGLHeight = openGLESImage.openGLBitmap.getHeight();
                openGLESImageProperties.scaleX2 = ((float(width)) / float(openGLWidth));
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = ((float(height)) / float(openGLHeight));
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75f;
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75f;
                if (originalImage.getHeight() % 2 != 0) {
                    openGLESImageProperties.scaleX2 += 1.0f / float(openGLWidth);
                    openGLESImageProperties.scaleY2 += 1.0f / float(openGLHeight);
                }
                @image = SwtOpenGLESImageBridge::asImage(openGLESImage);
            } else {
                @image = originalImage;
                OpenGLESImage@ openGLESImage = SwtOpenGLESImageBridge::getOpenGLESImage(SwtOpenGLESImageBridge::addImage(this.openGLUtil_ImageCopyUtil, image));
                OpenGLESImageProperties@ openGLESImageProperties = openGLESImage.openGLESImageProperties;
                openGLESImageProperties.scaleX2 = ((float(width)) / float(openGLESImage.getWidth()));
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = ((float(height)) / float(openGLESImage.getHeight()));
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                if (String::startsWith(image.getName(), this.INFORMATION_ImageCopyUtil)) {
                    @openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate().jinit_OpenGLESDeviceImageTranslate();
                    OpenGLESDeviceImageTranslate@ openGLESDeviceImageTranslate = cast<OpenGLESDeviceImageTranslate>(openGLESImage.openGLESImageTranslate);
                    openGLESDeviceImageTranslate.translateX = float(displayInfoSingleton.getLastWidth()) / 1.4f / openGLESImageProperties.scaleX;
                    openGLESDeviceImageTranslate.translateY = float(displayInfoSingleton.getLastHeight() / 4) / openGLESImageProperties.scaleY;
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.25f;
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.25f;
                } else {
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75f;
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75f;
                    if (String::startsWith(image.getName(), this.LEADERBOARD_ImageCopyUtil)) {
                        @openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate().jinit_OpenGLESDeviceImageTranslate();
                        OpenGLESDeviceImageTranslate@ openGLESDeviceImageTranslate = cast<OpenGLESDeviceImageTranslate>(openGLESImage.openGLESImageTranslate);
                        openGLESDeviceImageTranslate.translateX = float(-displayInfoSingleton.getLastWidth() / 40) / openGLESImageProperties.scaleX;
                    }
                    if (String::startsWith(image.getName(), this.LEADERBOARD_ImageCopyUtil)) {
                    } else {
                        openGLESImageProperties.scaleX = 1.0f;
                        openGLESImageProperties.scaleY = 1.0f;
                    }
                }
                @image = SwtOpenGLESImageBridge::asImage(openGLESImage);
            }
        } else {
            if (originalImage2.isMutable() && mutable) {
                MicroemuSwtMutableImage@ originalMutableImage = cast<MicroemuSwtMutableImage>(originalImage2);
                if (originalMutableImage.getImage() !is null) {
                    SwtImageData@ imageData2 = originalMutableImage.image.getImageData();
                    SwtImageData@ imageData = imageData2.scaledTo(width, height);
                    @image = MicroemuSwtMutableImage().jinit_MicroemuSwtMutableImage(MicroemuSwtDeviceComponent::createImage(imageData));
                } else {
                    @image = MicroemuSwtMutableImage().jinit_MicroemuSwtMutableImage(originalMutableImage.getName(), MicroemuPostLoadSwtMutableImageProcessor().jinit_MicroemuPostLoadSwtMutableImageProcessor(originalMutableImage));
                }
            } else {
                MicroemuSwtImmutableImage@ originalImmutableImage = cast<MicroemuSwtImmutableImage>(originalImage2);
                if (originalImmutableImage.getImage() !is null) {
                    SwtImageData@ imageData2 = originalImmutableImage.image.getImageData();
                    SwtImageData@ imageData = imageData2.scaledTo(width, height);
                    @image = MicroemuSwtImmutableImage().jinit_MicroemuSwtImmutableImage(originalImage.getName(), MicroemuSwtDeviceComponent::createImage(imageData));
                } else {
                    @image = MicroemuSwtImmutableImage().jinit_MicroemuSwtImmutableImage(originalImmutableImage.getName(), MicroemuPostLoadSwtImmutableImageProcessor().jinit_MicroemuPostLoadSwtImmutableImageProcessor(originalImmutableImage));
                }
            }
            @image = SwtOpenGLESImageBridge::addImage(this.openGLUtil_ImageCopyUtil, image);
        }
        return image;
    }
    

    Image@ createImageScale(Image@ originalImage, float canvasScale, bool resize)
    {
        if (!this.features_ImageCopyUtil.isFeature(this.gameFeatureFactory_ImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY_ImageCopyUtil, this, this.commonStrings_ImageCopyUtil.CONSTRUCTOR);
            return originalImage;
        }
        int newWidth = int(jdoubleToInt((float(originalImage.getWidth()) * canvasScale)));
        int newHeight = int(jdoubleToInt((float(originalImage.getHeight()) * canvasScale)));
        if (resize) {
            if (newWidth < newHeight) {
                newWidth = newHeight;
            }
            if (newHeight < newWidth) {
                newHeight = newWidth;
            }
        }
        Image@ image = this.createImageWH(originalImage, newWidth, newHeight, true);
        if (image.isMutable()) {
            SwtImageData@ originalImageData = (cast<SwtImage>(originalImage.getImage())).getImageData();
            MicroemuSwtMutableImage@ mutableImage2 = cast<MicroemuSwtMutableImage>(image);
            int halfWidthDelta = (newWidth - originalImage.getWidth()) / 2;
            int halfHeightDelta = (newHeight - originalImage.getHeight()) / 2;
            int[]@ originalPixelArray = array<int>(originalImage.getWidth() * originalImage.getHeight());
            int[]@ newPixelArray = array<int>(image.getWidth() * image.getHeight());
            int width = originalImage.getWidth();
            int height = originalImage.getHeight();
            for (int i = 0; i < height; i++) {
                originalImageData.getPixels(0, i, width, originalPixelArray, (i * width));
            }
            for (int index = halfWidthDelta; index < width; index++) {
                for (int index2 = halfHeightDelta; index2 < height; index2++) {
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)];
                }
            }
            (cast<SwtImage>(mutableImage2.getImage())).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0);
            return image;
        } else {
            MicroemuSwtImmutableImage@ originalImmutableImage = cast<MicroemuSwtImmutableImage>(image);
            SwtImageData@ originalImageData = (cast<SwtImage>(originalImage.getImage())).getImageData();
            int halfWidthDelta = (newWidth - originalImage.getWidth()) / 2;
            int halfHeightDelta = (newHeight - originalImage.getHeight()) / 2;
            int[]@ originalPixelArray = array<int>(originalImage.getWidth() * originalImage.getHeight());
            int[]@ newPixelArray = array<int>(image.getWidth() * image.getHeight());
            int width = originalImage.getWidth();
            int height = originalImage.getHeight();
            for (int i = 0; i < height; i++) {
                originalImageData.getPixels(0, i, width, originalPixelArray, (i * width));
            }
            for (int index = halfWidthDelta; index < width; index++) {
                for (int index2 = halfHeightDelta; index2 < height; index2++) {
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)];
                }
            }
            (cast<SwtImage>(originalImmutableImage.getImage())).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0);
            return image;
        }
        return null;
    }
}

namespace ImageCopyUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ImageCopyUtil().jinit_ImageCopyUtil();
    }

    ImageCopyUtil@ jcell_instance;
    ImageCopyUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ImageCopyUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    ImageCopyUtil@ getInstance()
    {
        return ImageCopyUtil::instance;
    }
}

