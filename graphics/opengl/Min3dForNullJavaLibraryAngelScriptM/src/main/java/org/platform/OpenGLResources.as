// Generated Code Do Not Modify
// package org.platform

class OpenGLResources : JObjectBase
{

    OpenGLResources@ jinit_OpenGLResources()
    {
        return this;
    }
    

    void init()
    {
    }
    

    bool isExcluded(string name)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return false;
    }
    

    int getIdentifier(string name, string defType, string defPackage)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return 0;
    }
    

    InputStream@ openRawResource(int id)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    InputStream@ openRawResourceFromName(string resourceName)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    InputStream@ getResourceAsStream(string resourceName)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    string getPackageName()
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return "";
    }
}

namespace OpenGLResources
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLResources().jinit_OpenGLResources();
    }

    OpenGLResources@ jcell_instance;
    OpenGLResources@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLResources@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLResources@ getInstance()
    {
        return OpenGLResources::instance;
    }
}

