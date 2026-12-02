// Generated Code Do Not Modify
// package org.allbinary.animation

class FixedPoint : JObjectBase
{
    int ONE;

    // Java field initializers run after the super constructor
    void jfields_FixedPoint()
    {
    this.ONE = 1 << 16;
    }

    FixedPoint@ jinit_FixedPoint()
    {
        this.jfields_FixedPoint();
        return this;
    }
    

    int toFixed(double val)
    {
        return int(jdoubleToInt((val * 65536.0)));
    }
    

    int toFixed(float val)
    {
        return int(jdoubleToInt((val * 65536.0f)));
    }
    

    int mul(int a, int b)
    {
        return int(((int64(a) * int64(b)) >>> 16));
    }
    

    int div(int a, int b)
    {
        return int((((int64(a)) << 16) / int64(b)));
    }
    

    int toInt(int fixed)
    {
        return fixed >>> 16;
    }
}

namespace FixedPoint
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = FixedPoint().jinit_FixedPoint();
    }

    FixedPoint@ jcell_instance;
    FixedPoint@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(FixedPoint@ value) property { jclinit(); @jcell_instance = value; }
    

    FixedPoint@ getInstance()
    {
        return FixedPoint::instance;
    }
}

