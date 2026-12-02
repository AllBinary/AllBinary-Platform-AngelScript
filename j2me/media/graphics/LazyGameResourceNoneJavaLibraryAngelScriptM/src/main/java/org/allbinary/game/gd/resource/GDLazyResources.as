/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.gd.resource

class GDLazyResources : JObjectBase
{
    int[]@ imageResourceWidthArray;
    int[]@ imageResourceHeightArray;
    string[]@ requiredResourcesBeforeLoadingArray;

    // Java field initializers run after the super constructor
    void jfields_GDLazyResources()
    {
    @this.imageResourceWidthArray = array<int> = {};
    @this.imageResourceHeightArray = array<int> = {};
    @this.requiredResourcesBeforeLoadingArray = array<string> = {};
    }

    GDLazyResources@ jinit_GDLazyResources()
    {
        this.jfields_GDLazyResources();
        return this;
    }
}

namespace GDLazyResources
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDLazyResources().jinit_GDLazyResources();
    }

    GDLazyResources@ jcell_instance;
    GDLazyResources@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDLazyResources@ value) property { jclinit(); @jcell_instance = value; }
    

    GDLazyResources@ getInstance()
    {
        return GDLazyResources::instance;
    }
}

