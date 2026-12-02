/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.image

class ImageSwtUtil : JObjectBase
{

    ImageSwtUtil@ jinit_ImageSwtUtil()
    {
        return this;
    }
}

namespace ImageSwtUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ImageSwtUtil().jinit_ImageSwtUtil();
    }

    ImageSwtUtil@ jcell_instance;
    ImageSwtUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ImageSwtUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    ImageSwtUtil@ getInstance()
    {
        return ImageSwtUtil::instance;
    }
}

