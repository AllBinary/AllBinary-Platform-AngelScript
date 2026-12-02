// Generated Code Do Not Modify
// package org.allbinary.image.opengles

class OpenGLStrings : JObjectBase
{
    string GL_ERROR_LABEL;
    string SET;

    // Java field initializers run after the super constructor
    void jfields_OpenGLStrings()
    {
    this.GL_ERROR_LABEL = "GLError: ";
    this.SET = "set(GL10)";
    }

    OpenGLStrings@ jinit_OpenGLStrings()
    {
        this.jfields_OpenGLStrings();
        return this;
    }
}

namespace OpenGLStrings
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLStrings().jinit_OpenGLStrings();
    }

    OpenGLStrings@ jcell_instance;
    OpenGLStrings@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLStrings@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLStrings@ getInstance()
    {
        return OpenGLStrings::instance;
    }
}

