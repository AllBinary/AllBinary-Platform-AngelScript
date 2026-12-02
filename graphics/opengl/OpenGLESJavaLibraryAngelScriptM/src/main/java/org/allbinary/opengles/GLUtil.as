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
// package org.allbinary.opengles

class GLUtil : JObjectBase
{
    int BYTES_PER_FLOAT_GLUtil;
    FloatBuffer@ NULL_FLOAT_BUFFER;

    // Java field initializers run after the super constructor
    void jfields_GLUtil()
    {
    this.BYTES_PER_FLOAT_GLUtil = 4;
    @this.NULL_FLOAT_BUFFER = ByteBuffer::allocateDirect(0).asFloatBuffer();
    }

    GLUtil@ jinit_GLUtil()
    {
        this.jfields_GLUtil();
        return this;
    }
    

    FloatBuffer@ makeFloatBuffer3(float p_a, float p_b, float p_c)
    {
        ByteBuffer@ b = ByteBuffer::allocateDirect(3 * this.BYTES_PER_FLOAT_GLUtil);
        b.order(ByteOrder::nativeOrder());
        FloatBuffer@ buffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        this.position(buffer, 0);
        return buffer;
    }
    

    FloatBuffer@ makeFloatBuffer4(float p_a, float p_b, float p_c, float p_d)
    {
        ByteBuffer@ b = ByteBuffer::allocateDirect(4 * this.BYTES_PER_FLOAT_GLUtil);
        b.order(ByteOrder::nativeOrder());
        FloatBuffer@ buffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        buffer.put(p_d);
        this.position(buffer, 0);
        return buffer;
    }
    

    FloatBuffer@ makeFloatBuffer(ByteBuffer@ byteBuffer)
    {
        ByteBuffer@ b = ByteBuffer::allocateDirect(byteBuffer.limit() * this.BYTES_PER_FLOAT_GLUtil);
        b.order(ByteOrder::nativeOrder());
        FloatBuffer@ buffer = b.asFloatBuffer();
        int unsigned = 0;
        float v = 0.0f;
        while (byteBuffer.hasRemaining()) {
            unsigned = (int(byteBuffer.get())) & 0xFF;
            v = (float(unsigned)) / 255.0f;
            buffer.put(v);
        }
        this.position(buffer, 0);
        return buffer;
    }
    

    Buffer@ position(Buffer@ buffer, int newPosition)
    {
        return buffer.position(newPosition);
    }
    

    void rotateUVs(float[]@ uvs, float angleDegrees, float pivotU, float pivotV)
    {
        double angleRad = Math::toRadians(double(angleDegrees));
        double cosA = Math::cos(angleRad);
        double sinA = Math::sin(angleRad);
        for (int i = 0; i < int(uvs.length()); i += 2) {
            float u = uvs[i];
            float v = uvs[i + 1];
            float du = u - pivotU;
            float dv = v - pivotV;
            float ru = float((double(du) * cosA - double(dv) * sinA)) + pivotU;
            float rv = float((double(du) * sinA + double(dv) * cosA)) + pivotV;
            uvs[i] = ru;
            uvs[i + 1] = rv;
        }
    }
}

namespace GLUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GLUtil().jinit_GLUtil();
    }

    GLUtil@ jcell_instance;
    GLUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GLUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    GLUtil@ getInstance()
    {
        return GLUtil::instance;
    }
}

