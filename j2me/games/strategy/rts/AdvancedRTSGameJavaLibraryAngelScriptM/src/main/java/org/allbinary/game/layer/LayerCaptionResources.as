/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer

class LayerCaptionResources : JObjectBase
{
    string RESOURCE;

    // Java field initializers run after the super constructor
    void jfields_LayerCaptionResources()
    {
    this.RESOURCE = "/unit_message_bubbled_box.png";
    }
    

    LayerCaptionResources@ jinit_LayerCaptionResources()
    {
        this.jfields_LayerCaptionResources();
        return this;
    }
}

namespace LayerCaptionResources
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = LayerCaptionResources().jinit_LayerCaptionResources();
    }

    LayerCaptionResources@ jcell_instance;
    LayerCaptionResources@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(LayerCaptionResources@ value) property { jclinit(); @jcell_instance = value; }
    

    LayerCaptionResources@ getInstance()
    {
        return LayerCaptionResources::instance;
    }
}

