// Generated Code Do Not Modify
// package org.platform.opengl

class OpenGLTextureFactory : PlatformTextureBaseFactory
{
    OpenGLGLUUtils@ gluUtils_OpenGLTextureFactory;

    // Java field initializers run after the super constructor
    void jfields_OpenGLTextureFactory()
    {
    @this.gluUtils_OpenGLTextureFactory = OpenGLGLUUtils::getInstance();
    }
    

    OpenGLTextureFactory@ jinit_OpenGLTextureFactory()
    {
        this.jinit_PlatformTextureBaseFactory();
        this.jfields_OpenGLTextureFactory();
        return this;
    }
    

    void load(GL10@ gl, int target, int level, Image@ image, int border, bool flip)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
}

namespace OpenGLTextureFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLTextureFactory().jinit_OpenGLTextureFactory();
    }

    OpenGLTextureFactory@ jcell_instance;
    OpenGLTextureFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLTextureFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLTextureFactory@ getInstance()
    {
        return OpenGLTextureFactory::instance;
    }
}

