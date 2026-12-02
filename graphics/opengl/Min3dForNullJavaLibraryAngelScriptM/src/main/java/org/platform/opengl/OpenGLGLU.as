// Generated Code Do Not Modify
// package org.platform.opengl

class OpenGLGLU : JObjectBase
{

    OpenGLGLU@ jinit_OpenGLGLU()
    {
        return this;
    }
    

    void gluLookAt(GL10@ gl, float eyeX, float eyeY, float eyeZ, float centerX, float centerY, float centerZ, float upX, float upY, float upZ)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
    

    int gluProject(GL10@ gl, float objX, float objY, float objZ, float[]@ model, int modelOffset, float[]@ project, int projectOffset, int[]@ view, int viewOffset, float[]@ win, int winOffset)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    int gluUnProject(GL10@ gl, float winX, float winY, float winZ, float[]@ model, int modelOffset, float[]@ project, int projectOffset, int[]@ view, int viewOffset, float[]@ obj, int objOffset)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    void glFrustumf(GL10@ gl, float lt, float rt, float btm, float top, float zNear, float zFar)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
    }
}

namespace OpenGLGLU
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLGLU().jinit_OpenGLGLU();
    }

    OpenGLGLU@ jcell_instance;
    OpenGLGLU@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLGLU@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLGLU@ getInstance()
    {
        return OpenGLGLU::instance;
    }
}

