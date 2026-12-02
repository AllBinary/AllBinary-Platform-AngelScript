// Generated Code Do Not Modify
// package org.platform.graphics

class OpenGLImageUtil : OpenGLImageUtilBase
{

    OpenGLImageUtil@ jinit_OpenGLImageUtil()
    {
        this.jinit_OpenGLImageUtilBase();
        return this;
    }
}

namespace OpenGLImageUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLImageUtil().jinit_OpenGLImageUtil();
    }

    OpenGLImageUtil@ jcell_instance;
    OpenGLImageUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLImageUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLImageUtil@ getInstance()
    {
        return OpenGLImageUtil::instance;
    }
}

