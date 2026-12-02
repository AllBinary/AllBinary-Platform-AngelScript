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
// package org.allbinary

class DisposalUtil : JObjectBase
{
    CommonStrings@ commonStrings_DisposalUtil;

    // Java field initializers run after the super constructor
    void jfields_DisposalUtil()
    {
    @this.commonStrings_DisposalUtil = CommonStrings::getInstance();
    }

    DisposalUtil@ jinit_DisposalUtil()
    {
        this.jfields_DisposalUtil();
        return this;
    }
    

    void disposeImage(Image@ image)
    {
        if (image is null) {
            return;
        }
        if (image.isMutable()) {
            MicroemuSwtMutableImage@ mutableImage = cast<MicroemuSwtMutableImage>(image);
            this.disposeResource(cast<SwtResource>(mutableImage.getImage()));
        } else {
        }
    }
    

    void disposeResource(SwtResource@ resource)
    {
        if (!resource.isDisposed()) {
            System::out_println(this.commonStrings_DisposalUtil.CLOSE);
            resource.dispose();
        }
    }
}

namespace DisposalUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = DisposalUtil().jinit_DisposalUtil();
    }

    DisposalUtil@ jcell_instance;
    DisposalUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(DisposalUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    DisposalUtil@ getInstance()
    {
        return DisposalUtil::instance;
    }
}

