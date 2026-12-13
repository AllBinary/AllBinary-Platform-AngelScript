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

class OpenGLESGL10Image : OpenGLESImage
{
    FloatBuffer@ textureVertexFloatBuffer_OpenGLESGL10Image;
    OpenGLESImageDraw@ realOpenGLESImageDraw_OpenGLESGL10Image;
    OpenGLESImageDraw@ openGLESImageDraw_OpenGLESGL10Image;

    // Java field initializers run after the super constructor
    void jfields_OpenGLESGL10Image()
    {
    @this.textureVertexFloatBuffer_OpenGLESGL10Image = ByteBuffer::allocateDirect(4 * 4 * 2).order(ByteOrder::nativeOrder()).asFloatBuffer();
    @this.realOpenGLESImageDraw_OpenGLESGL10Image = OpenGLESGL10Image_j1().jinit_OpenGLESGL10Image_j1(this);
    @this.openGLESImageDraw_OpenGLESGL10Image = OpenGLESImageDraw::getInstance();
    }
    

    OpenGLESGL10Image@ jinit_OpenGLESGL10Image(Image@ image, PlatformBitmapBaseFactory@ bitmapFactory, PlatformTextureBaseFactory@ textureFactory)
    {
        this.jinit_OpenGLESImage(image, bitmapFactory, textureFactory);
        this.jfields_OpenGLESGL10Image();
        this.initVertices();
        return this;
    }
    

    void initVertices()
    {
        this.textureVertexFloatBuffer_OpenGLESGL10Image.put(0.0f);
        this.textureVertexFloatBuffer_OpenGLESGL10Image.put(1.0f);
        this.textureVertexFloatBuffer_OpenGLESGL10Image.put(1.0f);
        this.textureVertexFloatBuffer_OpenGLESGL10Image.put(1.0f);
        this.textureVertexFloatBuffer_OpenGLESGL10Image.put(0.0f);
        this.textureVertexFloatBuffer_OpenGLESGL10Image.put(0.0f);
        this.textureVertexFloatBuffer_OpenGLESGL10Image.put(1.0f);
        this.textureVertexFloatBuffer_OpenGLESGL10Image.put(0.0f);
        this.textureVertexFloatBuffer_OpenGLESGL10Image.rewind();
    }
    

    void set(GL@ gl)
    {
        GL10@ gl10 = cast<GL10>(gl);
        if (OpenGLESImage::initTexture(gl10)) {
            this.textureFactory.load(gl10, GL10::GL_TEXTURE_2D, 0, this, 0, true);
            gl10.glDisable(GL10::GL_TEXTURE_2D);
            @this.openGLESImageDraw_OpenGLESGL10Image = this.realOpenGLESImageDraw_OpenGLESGL10Image;
            OpenGLLogUtil::getInstance().logError(gl10, this);
        }
    }
    

    void drawRegion(GL10@ gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
    {
        this.openGLESImageDraw_OpenGLESGL10Image.drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z);
    }
    

    void draw(GL10@ gl, int x, int y, int z)
    {
        this.openGLESImageDraw_OpenGLESGL10Image.draw(gl, x, y, z);
    }
}

class OpenGLESGL10Image_j1 : OpenGLESImageDraw
{
    OpenGLESGL10Image@ jouter;
    GLUtil@ glUtil;
    DisplayInfoSingleton@ displayInfoSingleton;
    FloatBuffer@ textureVertexFloatBuffer_OpenGLESGL10Image;
    float[]@ regionTextureRectangleFloatArray;
    FloatBuffer@ regionTextureVertexFloatBuffer;
    float[]@ regionRectangleFloatArray;
    FloatBuffer@ regionRectangleVertexFloatBuffer;
    OpenGLESImageProperties@ openGLESImageProperties;

    OpenGLESGL10Image_j1@ jinit_OpenGLESGL10Image_j1(OpenGLESGL10Image@ jouter)
    {
        @this.jouter = jouter;
        this.jinit_OpenGLESImageDraw();
        @this.glUtil = GLUtil::getInstance();
        @this.displayInfoSingleton = DisplayInfoSingleton::getInstance();
        @this.textureVertexFloatBuffer_OpenGLESGL10Image = this.jouter.textureVertexFloatBuffer_OpenGLESGL10Image;
        @this.regionTextureRectangleFloatArray = array<float>(8);
        @this.regionTextureVertexFloatBuffer = ByteBuffer::allocateDirect(4 * 4 * 2).order(ByteOrder::nativeOrder()).asFloatBuffer();
        @this.regionRectangleFloatArray = array<float> = {0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f};
        @this.regionRectangleVertexFloatBuffer = ByteBuffer::allocateDirect(4 * 4 * 3).order(ByteOrder::nativeOrder()).asFloatBuffer();
        @this.openGLESImageProperties = this.jouter.openGLESImageProperties;
        return this;
    }


        void drawRegion(GL10@ gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
        {
            int imageWidth = this.jouter.getWidth();
            int imageHeight = this.jouter.getHeight();
            this.regionRectangleFloatArray[7] = float(viewHeight);
            this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
            this.regionRectangleFloatArray[3] = width;
            this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
            this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
            this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
            this.regionTextureRectangleFloatArray[0] = x_src / float(imageWidth);
            this.regionTextureRectangleFloatArray[1] = (y_src + height) / float(imageHeight);
            this.regionTextureRectangleFloatArray[2] = (x_src + width) / float(imageWidth);
            this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1];
            this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0];
            this.regionTextureRectangleFloatArray[5] = y_src / float(imageHeight);
            this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2];
            this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5];
            float u_center = (this.regionTextureRectangleFloatArray[0] + this.regionTextureRectangleFloatArray[2]) / 2.0f;
            float v_center = (this.regionTextureRectangleFloatArray[5] + this.regionTextureRectangleFloatArray[1]) / 2.0f;
            this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, float(-this.openGLESImageProperties.angle), u_center, v_center);
            gl.glPushMatrix();
            OpenGLESImageProcessor@ imageProcessor = this.jouter.imageProcessor;
            this.jouter.openGLESImageTranslate.translate(gl, this.jouter, float(x), float(-y));
            imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY);
            imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf);
            this.jouter.openGLESImageTranslate.translate2(gl, this.jouter);
            this.regionRectangleVertexFloatBuffer.put(this.regionRectangleFloatArray);
            this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
            gl.glVertexPointer(3, GL10::GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
            gl.glEnableClientState(GL10::GL_VERTEX_ARRAY);
            gl.glEnable(GL10::GL_TEXTURE_2D);
            gl.glBindTexture(GL10::GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
            gl.glEnableClientState(GL10::GL_TEXTURE_COORD_ARRAY);
            this.regionTextureVertexFloatBuffer.put(this.regionTextureRectangleFloatArray);
            this.glUtil.position(this.regionTextureVertexFloatBuffer, 0);
            gl.glTexCoordPointer(2, GL10::GL_FLOAT, 0, this.regionTextureVertexFloatBuffer);
            gl.glDrawArrays(GL10::GL_TRIANGLE_STRIP, 0, 4);
            gl.glDisableClientState(GL10::GL_VERTEX_ARRAY);
            gl.glDisableClientState(GL10::GL_TEXTURE_COORD_ARRAY);
            gl.glDisable(GL10::GL_TEXTURE_2D);
            gl.glPopMatrix();
        }


        void draw(GL10@ gl, int x, int y, int z)
        {
            int width = this.jouter.getWidth();
            int height = this.jouter.getHeight();
            this.regionRectangleFloatArray[7] = float(this.displayInfoSingleton.getLastHeight());
            this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
            this.regionRectangleFloatArray[3] = float(width);
            this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
            this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
            this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
            this.regionTextureRectangleFloatArray[0] = 0.0f;
            this.regionTextureRectangleFloatArray[1] = 1.0f;
            this.regionTextureRectangleFloatArray[2] = 1.0f;
            this.regionTextureRectangleFloatArray[3] = 1.0f;
            this.regionTextureRectangleFloatArray[4] = 0.0f;
            this.regionTextureRectangleFloatArray[5] = 0.0f;
            this.regionTextureRectangleFloatArray[6] = 1.0f;
            this.regionTextureRectangleFloatArray[7] = 0.0f;
            gl.glPushMatrix();
            this.jouter.openGLESImageTranslate.translate(gl, this.jouter, float(x), float(-y));
            OpenGLESImageProcessor@ imageProcessor = this.jouter.imageProcessor;
            imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY);
            imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf);
            this.jouter.openGLESImageTranslate.translate2(gl, this.jouter);
            this.regionRectangleVertexFloatBuffer.put(this.regionRectangleFloatArray);
            this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0);
            gl.glVertexPointer(3, GL10::GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
            gl.glEnableClientState(GL10::GL_VERTEX_ARRAY);
            gl.glEnable(GL10::GL_TEXTURE_2D);
            gl.glBindTexture(GL10::GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
            gl.glEnableClientState(GL10::GL_TEXTURE_COORD_ARRAY);
            this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, float(-this.openGLESImageProperties.angle), 0.5f, 0.5f);
            this.glUtil.position(this.textureVertexFloatBuffer_OpenGLESGL10Image, 0);
            this.textureVertexFloatBuffer_OpenGLESGL10Image.put(this.regionTextureRectangleFloatArray);
            this.glUtil.position(this.textureVertexFloatBuffer_OpenGLESGL10Image, 0);
            gl.glTexCoordPointer(2, GL10::GL_FLOAT, 0, this.textureVertexFloatBuffer_OpenGLESGL10Image);
            gl.glDrawArrays(GL10::GL_TRIANGLE_STRIP, 0, 4);
            gl.glDisableClientState(GL10::GL_VERTEX_ARRAY);
            gl.glDisableClientState(GL10::GL_TEXTURE_COORD_ARRAY);
            gl.glDisable(GL10::GL_TEXTURE_2D);
            gl.glPopMatrix();
        }
}

