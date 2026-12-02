/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input

class SelectRTSLayerVisitorFactory : JObjectBase, SelectRTSLayerVisitorFactoryInterface
{
    

    SelectRTSLayerVisitorFactory@ jinit_SelectRTSLayerVisitorFactory()
    {
        return this;
    }
    

    Visitor@ create(SelectedRTSLayersPlayerGameInput@ selectedRTSLayersPlayerGameInput)
    {
        return SelectRTSLayerVisitor().jinit_SelectRTSLayerVisitor();
    }
}

namespace SelectRTSLayerVisitorFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = SelectRTSLayerVisitorFactory().jinit_SelectRTSLayerVisitorFactory();
    }

    SelectRTSLayerVisitorFactory@ jcell_instance;
    SelectRTSLayerVisitorFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(SelectRTSLayerVisitorFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    SelectRTSLayerVisitorFactory@ getInstance()
    {
        return SelectRTSLayerVisitorFactory::instance;
    }
}

