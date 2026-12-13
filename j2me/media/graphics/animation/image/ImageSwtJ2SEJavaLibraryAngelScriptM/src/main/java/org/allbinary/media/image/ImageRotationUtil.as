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

class ImageRotationUtil : JObjectBase
{
    ImageSwtRotationUtil@ imageSwtRotationUtil_ImageRotationUtil;
    Features@ features_ImageRotationUtil;

    // Java field initializers run after the super constructor
    void jfields_ImageRotationUtil()
    {
    @this.imageSwtRotationUtil_ImageRotationUtil = ImageSwtRotationUtil::getInstance();
    @this.features_ImageRotationUtil = Features::getInstance();
    }
    

    ImageRotationUtil@ jinit_ImageRotationUtil()
    {
        this.jfields_ImageRotationUtil();
        return this;
    }
    

    void rotateImage(Image@ originalImage, Image@ image, int totalAngle)
    {
        Image@ originalImage2 = originalImage;
        if (this.features_ImageRotationUtil.isFeature(OpenGLFeatureFactory::getInstance().OPENGL)) {
            if (image.getType() >= OpenGLESImage::TYPE) {
                OpenGLESImage@ openGLESImage = SwtOpenGLESImageBridge::getOpenGLESImage(image);
                openGLESImage.openGLESImageProperties.angle = totalAngle;
                return;
            } else {
                PreLogUtil::put("OpenGL but image is: " + jstr(image) + " type: " + jstr(image.getType()), this, "rotateImage");
            }
        }
        SwtImage@ originalSwtImage = (cast<SwtImage>(originalImage2.getImage()));
        SwtGC@ gc = null;
        SwtImage@ copySwtImage = null;
        if (image.isMutable()) {
            MicroemuSwtMutableImage@ swtImage = cast<MicroemuSwtMutableImage>(image);
            @copySwtImage = cast<SwtImage>(swtImage.getImage());
            @gc = swtImage.getGc();
            this.imageSwtRotationUtil_ImageRotationUtil.rotateImage(originalSwtImage, copySwtImage, gc, totalAngle);
        } else {
            PreLogUtil::put("No rotation for: " + image.toString(), this, "rotateImage");
        }
    }
    

    Image@ createRotatedImage(Image@ originalImage, int rotationInDegrees)
    {
        return originalImage;
    }
}

namespace ImageRotationUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ImageRotationUtil().jinit_ImageRotationUtil();
    }

    ImageRotationUtil@ jcell_instance;
    ImageRotationUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ImageRotationUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    ImageRotationUtil@ getInstance()
    {
        return ImageRotationUtil::instance;
    }
}

