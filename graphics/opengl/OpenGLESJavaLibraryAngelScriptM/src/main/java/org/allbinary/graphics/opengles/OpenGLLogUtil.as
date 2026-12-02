// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

class OpenGLLogUtil : JObjectBase
{
    string MAX_TEXTURE_OpenGLLogUtil;
    string LOG_ERROR_OpenGLLogUtil;
    string IMAGE_OpenGLLogUtil;

    // Java field initializers run after the super constructor
    void jfields_OpenGLLogUtil()
    {
    this.MAX_TEXTURE_OpenGLLogUtil = " Max Texture Size: ";
    this.LOG_ERROR_OpenGLLogUtil = "logError";
    this.IMAGE_OpenGLLogUtil = " Image: ";
    }

    OpenGLLogUtil@ jinit_OpenGLLogUtil()
    {
        this.jfields_OpenGLLogUtil();
        return this;
    }
    

    void logError(GL10@ gl)
    {
        int error = gl.glGetError();
        if (error != GL10::GL_NO_ERROR) {
            StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
            stringBuffer.append(OpenGLStrings::getInstance().GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281) {
                stringBuffer.append(this.MAX_TEXTURE_OpenGLLogUtil);
                int[]@ maxTextureSize = array<int>(1);
                gl.glGetIntegerv(GL10::GL_MAX_TEXTURE_SIZE, maxTextureSize, 0);
                stringBuffer.appendint(maxTextureSize[0]);
            }
            if (error == 1280) {
                PreLogUtil::put(stringBuffer.toString(), this, OpenGLStrings::getInstance().SET);
            } else {
                ForcedLogUtil::log(stringBuffer.toString(), this);
            }
        }
    }
    

    void logError(GL10@ gl, Image@ image)
    {
        int error = gl.glGetError();
        if (error != GL10::GL_NO_ERROR) {
            StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
            stringBuffer.append(OpenGLStrings::getInstance().GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281) {
                stringBuffer.append(this.MAX_TEXTURE_OpenGLLogUtil);
                int[]@ maxTextureSize = array<int>(1);
                gl.glGetIntegerv(GL10::GL_MAX_TEXTURE_SIZE, maxTextureSize, 0);
                stringBuffer.appendint(maxTextureSize[0]);
            }
            stringBuffer.append(this.IMAGE_OpenGLLogUtil);
            stringBuffer.append(image.toString());
            PreLogUtil::put(stringBuffer.toString(), this, this.LOG_ERROR_OpenGLLogUtil);
        }
    }
}

namespace OpenGLLogUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLLogUtil().jinit_OpenGLLogUtil();
    }

    OpenGLLogUtil@ jcell_instance;
    OpenGLLogUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLLogUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLLogUtil@ getInstance()
    {
        return OpenGLLogUtil::instance;
    }
}

