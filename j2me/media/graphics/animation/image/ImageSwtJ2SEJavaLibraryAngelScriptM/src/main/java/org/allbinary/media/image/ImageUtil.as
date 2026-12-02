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

class ImageUtil : JObjectBase
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings_ImageUtil;
    CommonSeps@ commonSeps_ImageUtil;
    string IIOIMAGE_POOL_NAME_ImageUtil;
    string CREATE_BUFFERED_IMAGE_ImageUtil;

    // Java field initializers run after the super constructor
    void jfields_ImageUtil()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings_ImageUtil = CommonStrings::getInstance();
    @this.commonSeps_ImageUtil = CommonSeps::getInstance();
    this.IIOIMAGE_POOL_NAME_ImageUtil = "IIOIMAGE_POOL_NAME";
    this.CREATE_BUFFERED_IMAGE_ImageUtil = "createBufferedImage";
    }
    

    ImageUtil@ jinit_ImageUtil()
    {
        this.jfields_ImageUtil();
        try {
            this.logUtil.putF(this.commonStrings_ImageUtil.START, this, this.commonStrings_ImageUtil.CONSTRUCTOR);
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings_ImageUtil.EXCEPTION, this, this.commonStrings_ImageUtil.CONSTRUCTOR, e);
            }
            else { jthrow(jex0); }
        }
        return this;
    }
    

    SwtImage@ create(int width, int height)
    {
        SwtDisplay@ display = MicroemuBareMain::shell.getDisplay();
        return SwtImage().jinit_SwtImage(display, width, height);
    }
    

    SwtImage@[]@ createBufferedImage(SwtImage@[]@ bufferedImageArray, int percent, bool scale)
    {
        int size = int(bufferedImageArray.length());
        SwtImage@[]@ scaledBufferedImageArray = array<SwtImage@>(size);
        SwtImage@ bufferedImage;
        SwtImageData@ imageData;
        for (int index = 0; index < size; index++) {
            @bufferedImage = bufferedImageArray[index];
            @imageData = bufferedImage.getImageData();
            int newWidth = (imageData.width * percent / 100);
            int newHeight = (imageData.height * percent / 100);
            @scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }
    

    SwtImage@[]@ createBufferedImage2(SwtImage@[]@ bufferedImageArray, float percent, bool scale)
    {
        int size = int(bufferedImageArray.length());
        SwtImage@[]@ scaledBufferedImageArray = array<SwtImage@>(size);
        SwtImage@ bufferedImage;
        SwtImageData@ imageData;
        for (int index = 0; index < size; index++) {
            @bufferedImage = bufferedImageArray[index];
            @imageData = bufferedImage.getImageData();
            int newWidth = int(jdoubleToInt((float(imageData.width) * percent)));
            int newHeight = int(jdoubleToInt((float(imageData.height) * percent)));
            @scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }
    

    SwtImage@[]@ createBufferedImage3(SwtImage@[]@ bufferedImageArray, int width, int height, bool scale)
    {
        int size = int(bufferedImageArray.length());
        SwtImage@[]@ scaledBufferedImageArray = array<SwtImage@>(size);
        for (int index = 0; index < size; index++) {
            @scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImageArray[index], width, height, scale);
        }
        return scaledBufferedImageArray;
    }
    

    SwtImage@ createBufferedImage4(SwtImage@ bufferedImage, int newWidth, int newHeight)
    {
        return this.createBufferedImage5(bufferedImage, newWidth, newHeight, true);
    }
    

    SwtImage@ createBufferedImage5(SwtImage@ bufferedImage, int newWidth, int newHeight, bool scale)
    {
        return this.createBufferedImage6(bufferedImage, newWidth, newHeight, scale, false);
    }
    

    SwtImage@ createBufferedImage6(SwtImage@ bufferedImage, int newWidth, int newHeight, bool scale, bool allowTranslate)
    {
        SwtImageData@ imageData = bufferedImage.getImageData();
        float width = float(imageData.width);
        float height = float(imageData.height);
        float d_newWidth = float(newWidth);
        float d_newHeight = float(newHeight);
        float widthRatio = d_newWidth / width;
        float heightRatio = d_newHeight / height;
        float ratioX = 1.0f;
        float ratioY = 1.0f;
        if (scale) {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        this.logUtil.putF(StringMaker().jinit_StringMaker().appendfloat(width).append(this.commonSeps_ImageUtil.FORWARD_SLASH).appendfloat(height).append(this.commonSeps_ImageUtil.COLON).appendint(newWidth).append(this.commonSeps_ImageUtil.FORWARD_SLASH).appendint(newHeight).append(this.commonSeps_ImageUtil.COLON).appendfloat(widthRatio).append(this.commonSeps_ImageUtil.FORWARD_SLASH).appendfloat(heightRatio).toString(), this, this.CREATE_BUFFERED_IMAGE_ImageUtil);
        float dx = 0.0f;
        float dy = 0.0f;
        if (!scale && allowTranslate) {
            dx = (float(newWidth) - width) / 2.0f;
            dy = (float(newHeight) - height) / 2.0f;
            this.logUtil.putF(StringMaker().jinit_StringMaker().append("Translate dx: ").appendfloat(dx).append(" dy: ").appendfloat(dy).toString(), this, this.CREATE_BUFFERED_IMAGE_ImageUtil);
        }
        SwtImage@ newBufferedImage = SwtImage().jinit_SwtImage(MicroemuBareMain::shell.getDisplay(), newWidth, newHeight);
        SwtGC@ gc = SwtGC().jinit_SwtGC(newBufferedImage);
        SwtTransform@ affineTransform = SwtTransform().jinit_SwtTransform(gc.getDevice());
        affineTransform.scale(ratioX, ratioY);
        affineTransform.translate(dx, dy);
        gc.setTransform(affineTransform);
        gc.setAntialias(SwtSWT::ON);
        gc.setInterpolation(SwtSWT::HIGH);
        gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, 0, 0, newWidth, newHeight);
        gc.dispose();
        return newBufferedImage;
    }
    

    SwtCanvas@ drawTransformedImage(SwtImage@ image, SwtComposite@ parent, int dx, int dy, int width, int height)
    {
        SwtCanvas@ imageCanvas = SwtCanvas().jinit_SwtCanvas(parent, SwtSWT::NONE);
        imageCanvas.addPaintListener(ImageUtil_j1().jinit_ImageUtil_j1(this, dx, dy, image, width, height));
        return imageCanvas;
    }
    

    string toString(SwtImage@ bufferedImage)
    {
        CommonLabels@ commonLabels = CommonLabels::getInstance();
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        SwtImageData@ imageData = bufferedImage.getImageData();
        stringBuffer.append(" org.eclipse.swt.graphics.Image: ");
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(imageData.width);
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(imageData.height);
        stringBuffer.append(" Type: ");
        stringBuffer.appendint(imageData.type);
        return stringBuffer.toString();
    }
}

namespace ImageUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ImageUtil().jinit_ImageUtil();
    }

    ImageUtil@ jcell_instance;
    ImageUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ImageUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    ImageUtil@ getInstance()
    {
        return ImageUtil::instance;
    }
}

class ImageUtil_j1 : JObjectBase, SwtPaintListener
{
    ImageUtil@ jouter;
    int dx;
    int dy;
    SwtImage@ image;
    int width;
    int height;

    ImageUtil_j1@ jinit_ImageUtil_j1(ImageUtil@ jouter, int dx, int dy, SwtImage@ image, int width, int height)
    {
        @this.jouter = jouter;
        this.dx = dx;
        this.dy = dy;
        @this.image = image;
        this.width = width;
        this.height = height;
        return this;
    }


            void paintControl(SwtPaintEvent@ event)
            {
                SwtGC@ gc = event.gc;
                SwtTransform@ affineTransform = SwtTransform().jinit_SwtTransform(gc.getDevice());
                affineTransform.translate(this.dx, this.dy);
                gc.setAntialias(SwtSWT::ON);
                gc.setInterpolation(SwtSWT::HIGH);
                gc.drawImage(this.image, 0, 0, this.image.getBounds().width, this.image.getBounds().height, 0, 0, this.width, this.height);
            }
}

