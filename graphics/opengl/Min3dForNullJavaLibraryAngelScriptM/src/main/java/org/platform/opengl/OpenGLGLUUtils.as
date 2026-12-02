// Generated Code Do Not Modify
// package org.platform.opengl

class OpenGLGLUUtils : JObjectBase
{

    OpenGLGLUUtils@ jinit_OpenGLGLUUtils()
    {
        return this;
    }
    

    ByteBuffer@ makeByteBuffer(OpenGLBitmap@ bmp, bool flip)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    void texImage2D(GL10@ gl, string glVersion, int target, int level, bool generateMipMap, OpenGLESImage@ openGLESImage, int border, bool flip)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    void texImage2D(GL10@ gl, string glVersion, int target, int level, bool generateMipMap, OpenGLBitmap@ bitmap, int border, bool flip)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
}

namespace OpenGLGLUUtils
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLGLUUtils().jinit_OpenGLGLUUtils();
    }

    OpenGLGLUUtils@ jcell_instance;
    OpenGLGLUUtils@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLGLUUtils@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLGLUUtils@ getInstance()
    {
        return OpenGLGLUUtils::instance;
    }
}

