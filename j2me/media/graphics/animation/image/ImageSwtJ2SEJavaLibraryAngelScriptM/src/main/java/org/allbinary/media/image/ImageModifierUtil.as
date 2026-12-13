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

class ImageModifierUtil : JObjectBase
{
    LogUtil@ logUtil;
    ImageCopyUtil@ imageCopyUtil_ImageModifierUtil;
    Features@ features_ImageModifierUtil;

    // Java field initializers run after the super constructor
    void jfields_ImageModifierUtil()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.imageCopyUtil_ImageModifierUtil = ImageCopyUtil::getInstance();
    @this.features_ImageModifierUtil = Features::getInstance();
    }

    ImageModifierUtil@ jinit_ImageModifierUtil()
    {
        this.jfields_ImageModifierUtil();
        return this;
    }
    

    void setBasicColorP(BasicColor@ basicColor)
    {
    }
    

    void setColor(Image@ unusedOriginalImage, Image@ image, int imageIndex, BasicColor@ basicColor)
    {
        SwtImage@ newBufferedImage;
        if (image.isMutable()) {
            MicroemuSwtMutableImage@ swtImage = cast<MicroemuSwtMutableImage>(image);
            @newBufferedImage = cast<SwtImage>(swtImage.getImage());
        } else {
            MicroemuSwtImmutableImage@ swtImage = cast<MicroemuSwtImmutableImage>(image);
            @newBufferedImage = cast<SwtImage>(swtImage.getImage());
        }
        int16 r = basicColor.red;
        int16 g = basicColor.green;
        int16 b = basicColor.blue;
        int width = image.getWidth();
        int height = image.getHeight();
        SwtImageData@ imageData = newBufferedImage.getImageData();
        if (imageData.depth == 24) {
            int rx = 0;
            int gx = 0;
            int bx = 0;
            int index3 = 0;
            for (int index = 0; index < width; index++) {
                for (int index2 = 0; index2 < height; index2++) {
                    index3 = (index2 * imageData.bytesPerLine) + (index * 4);
                    rx = (imageData.data[index3] & 0xFF) << 16;
                    gx = (imageData.data[index3 + 1] & 0xFF) << 8;
                    bx = (imageData.data[index3 + 2] & 0xFF);
                    if (rx != 0 || gx != 0 || bx != 0) {
                        imageData.data[index3] = int8(r);
                        imageData.data[index3 + 1] = int8(g);
                        imageData.data[index3 + 2] = int8(b);
                    }
                }
            }
        }
    }
    

    void changeColor(Image@ unusedOriginalImage, Image@ image, int imageIndex, BasicColor@ basicColor)
    {
        if (this.features_ImageModifierUtil.isFeature(OpenGLFeatureFactory::getInstance().OPENGL)) {
            if (image.getType() >= OpenGLESImage::TYPE) {
                OpenGLESImage@ openGLESImage = SwtOpenGLESImageBridge::getOpenGLESImage(image);
                @openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor::getInstance();
                openGLESImage.openGLESImageProperties.redf = basicColor.getRedComponent();
                openGLESImage.openGLESImageProperties.greenf = basicColor.getGreenComponent();
                openGLESImage.openGLESImageProperties.bluef = basicColor.getBlueComponent();
                return;
            }
        }
        SwtImage@ newBufferedImage;
        if (image.isMutable()) {
            MicroemuSwtMutableImage@ swtImage = cast<MicroemuSwtMutableImage>(image);
            @newBufferedImage = cast<SwtImage>(swtImage.getImage());
        } else {
            MicroemuSwtImmutableImage@ swtImage = cast<MicroemuSwtImmutableImage>(image);
            @newBufferedImage = cast<SwtImage>(swtImage.getImage());
        }
        float MAX = 255.0f;
        float r = (float(basicColor.red)) / MAX;
        float g = (float(basicColor.green)) / MAX;
        float b = (float(basicColor.blue)) / MAX;
        int rx = 0;
        int gx = 0;
        int bx = 0;
        SwtImageData@ imageData = newBufferedImage.getImageData();
        if (imageData.depth == 24) {
            int size = int(imageData.data.length());
            for (int index = 0; index < size; index += 4) {
                rx = (imageData.data[index] & 0xFF) << 16;
                gx = (imageData.data[index + 1] & 0xFF) << 8;
                bx = (imageData.data[index + 2] & 0xFF);
                rx = int(jdoubleToInt(rx * r));
                gx = int(jdoubleToInt(gx * g));
                bx = int(jdoubleToInt(bx * b));
                imageData.data[index] = int8(rx);
                imageData.data[index + 1] = int8(gx);
                imageData.data[index + 2] = int8(bx);
            }
        }
    }
    

    void setAlpha(Image@ unusedOriginalImage, Image@ image, int imageIndex, int alphaInt)
    {
        if (this.features_ImageModifierUtil.isFeature(OpenGLFeatureFactory::getInstance().OPENGL)) {
            if (image.getType() >= OpenGLESImage::TYPE) {
                OpenGLESImage@ openGLESImage = SwtOpenGLESImageBridge::getOpenGLESImage(image);
                @openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor::getInstance();
                openGLESImage.openGLESImageProperties.alphaf = (float(alphaInt)) / 255.0f;
                return;
            }
        }
        this.setAlphaSWT(image, alphaInt);
    }
    

    void setAlphaSWT(Image@ image, int alphaInt)
    {
        int8 alpha = int8(alphaInt);
        SwtImage@ newBufferedImage;
        if (image.isMutable()) {
            MicroemuSwtMutableImage@ swtImage = cast<MicroemuSwtMutableImage>(image);
            @newBufferedImage = cast<SwtImage>(swtImage.getImage());
        } else {
            MicroemuSwtImmutableImage@ swtImage = cast<MicroemuSwtImmutableImage>(image);
            @newBufferedImage = cast<SwtImage>(swtImage.getImage());
        }
        newBufferedImage.getImageData().alpha = alpha;
    }
    

    Image@[]@ getImageArray(Image@[]@ originalImageArray)
    {
        try {
            Image@[]@ newImageArray = array<Image@>(int(originalImageArray.length()));
            int size = int(newImageArray.length());
            Image@ originalImage;
            for (int index = 0; index < size; index++) {
                @originalImage = originalImageArray[index];
                Image@ image = this.imageCopyUtil_ImageModifierUtil.createImage(originalImage);
                @newImageArray[index] = image;
            }
            return newImageArray;
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            PreLogUtil::putOE(commonStrings.EXCEPTION, this, "getImageArray", e);
            return originalImageArray;
            }
            else { jthrow(jex0); }
        }
        return null;
    }
    

    void handleImage(Image@[]@ imageArray, int index, Image@ image)
    {
    }
    

    void reset()
    {
    }
}

namespace ImageModifierUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ImageModifierUtil().jinit_ImageModifierUtil();
    }

    ImageModifierUtil@ jcell_instance;
    ImageModifierUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ImageModifierUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    ImageModifierUtil@ getInstanceOrCreate()
    {
        return ImageModifierUtil::instance;
    }
}

