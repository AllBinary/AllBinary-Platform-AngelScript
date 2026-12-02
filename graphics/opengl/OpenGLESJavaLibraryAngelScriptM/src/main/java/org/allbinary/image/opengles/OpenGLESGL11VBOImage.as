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

//This is not actually VBO impl
class OpenGLESGL11VBOImage : OpenGLESImage
{
    GLUtil@ glUtil_OpenGLESGL11VBOImage;
    FloatBuffer@ textureVertexFloatBuffer_OpenGLESGL11VBOImage;
    float[]@ regionRectangleFloatArray;
    FloatBuffer@ regionRectangleVertexFloatBuffer;
    float[]@ regionTextureRectangleFloatArray_OpenGLESGL11VBOImage;
    FloatBuffer@ regionTextureVertexFloatBuffer_OpenGLESGL11VBOImage;

    // Java field initializers run after the super constructor
    void jfields_OpenGLESGL11VBOImage()
    {
    @this.glUtil_OpenGLESGL11VBOImage = GLUtil::getInstance();
    @this.textureVertexFloatBuffer_OpenGLESGL11VBOImage = ByteBuffer::allocateDirect(4 * 4 * 2).order(ByteOrder::nativeOrder()).asFloatBuffer();
    @this.regionRectangleFloatArray = array<float> = {0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f};
    @this.regionRectangleVertexFloatBuffer = ByteBuffer::allocateDirect(4 * 4 * 3).order(ByteOrder::nativeOrder()).asFloatBuffer();
    @this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage = array<float>(8);
    @this.regionTextureVertexFloatBuffer_OpenGLESGL11VBOImage = ByteBuffer::allocateDirect(4 * 4 * 2).order(ByteOrder::nativeOrder()).asFloatBuffer();
    }
    

    OpenGLESGL11VBOImage@ jinit_OpenGLESGL11VBOImage(Image@ image, PlatformBitmapBaseFactory@ bitmapFactory, PlatformTextureBaseFactory@ textureFactory)
    {
        this.jinit_OpenGLESImage(image, bitmapFactory, textureFactory);
        this.jfields_OpenGLESGL11VBOImage();
        this.initVertices();
        this.regionRectangleVertexFloatBuffer.put(FloatBuffer::wrap(this.regionRectangleFloatArray));
        this.regionTextureVertexFloatBuffer_OpenGLESGL11VBOImage.put(FloatBuffer::wrap(this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage));
        return this;
    }
    

    void initVertices()
    {
        this.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(0.0f);
        this.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(1.0f);
        this.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(1.0f);
        this.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(1.0f);
        this.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(0.0f);
        this.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(0.0f);
        this.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(1.0f);
        this.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(0.0f);
        this.textureVertexFloatBuffer_OpenGLESGL11VBOImage.rewind();
    }
    

    void set(GL@ gl)
    {
        GL10@ gl10 = cast<GL10>(gl);
        if (OpenGLESImage::initTexture(gl10)) {
            this.textureFactory.load(gl10, GL10::GL_TEXTURE_2D, 0, this, 0, true);
            gl10.glDisable(GL10::GL_TEXTURE_2D);
            OpenGLLogUtil::getInstance().logError(gl10, this);
        }
    }
    

    void drawRegion(GL10@ gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
    {
        this.regionRectangleFloatArray[0] = float(x);
        this.regionRectangleFloatArray[7] = float(viewHeight - y);
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height;
        this.regionRectangleFloatArray[3] = float(x) + width;
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[6] = float(x);
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[0] = x_src / float(this.getWidth());
        this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[1] = (y_src + height) / float(this.getHeight());
        this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[2] = (x_src + width) / float(this.getWidth());
        this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[3] = this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[1];
        this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[4] = this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[0];
        this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[5] = y_src / float(this.getHeight());
        this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[6] = this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[2];
        this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[7] = this.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[5];
        this.glUtil_OpenGLESGL11VBOImage.position(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer(3, GL10::GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState(GL10::GL_VERTEX_ARRAY);
        gl.glEnable(GL10::GL_TEXTURE_2D);
        gl.glBindTexture(GL10::GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        gl.glEnableClientState(GL10::GL_TEXTURE_COORD_ARRAY);
        this.glUtil_OpenGLESGL11VBOImage.position(this.regionTextureVertexFloatBuffer_OpenGLESGL11VBOImage, 0);
        gl.glTexCoordPointer(2, GL10::GL_FLOAT, 0, this.regionTextureVertexFloatBuffer_OpenGLESGL11VBOImage);
        gl.glDrawArrays(GL10::GL_TRIANGLE_STRIP, 0, 4);
        gl.glDisableClientState(GL10::GL_VERTEX_ARRAY);
        gl.glDisableClientState(GL10::GL_TEXTURE_COORD_ARRAY);
        gl.glDisable(GL10::GL_TEXTURE_2D);
    }
    

    void draw(GL10@ gl, int x, int y, int z)
    {
        this.regionRectangleFloatArray[0] = float(x);
        this.regionRectangleFloatArray[7] = float((DisplayInfoSingleton::getInstance().getLastHeight() - y));
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - float(this.getHeight());
        this.regionRectangleFloatArray[3] = float((x + this.getWidth()));
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1];
        this.regionRectangleFloatArray[6] = float(x);
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3];
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7];
        this.glUtil_OpenGLESGL11VBOImage.position(this.regionRectangleVertexFloatBuffer, 0);
        gl.glVertexPointer(3, GL10::GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer);
        gl.glEnableClientState(GL10::GL_VERTEX_ARRAY);
        gl.glEnable(GL10::GL_TEXTURE_2D);
        gl.glBindTexture(GL10::GL_TEXTURE_2D, this.openGLESImageProperties.textureID);
        gl.glEnableClientState(GL10::GL_TEXTURE_COORD_ARRAY);
        this.glUtil_OpenGLESGL11VBOImage.position(this.textureVertexFloatBuffer_OpenGLESGL11VBOImage, 0);
        gl.glTexCoordPointer(2, GL10::GL_FLOAT, 0, this.textureVertexFloatBuffer_OpenGLESGL11VBOImage);
        gl.glDrawArrays(GL10::GL_TRIANGLE_STRIP, 0, 4);
        gl.glDisableClientState(GL10::GL_VERTEX_ARRAY);
        gl.glDisableClientState(GL10::GL_TEXTURE_COORD_ARRAY);
        gl.glDisable(GL10::GL_TEXTURE_2D);
    }
}

