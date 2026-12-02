/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

class SelectAdvancedRTSLayerVisitorFactory : JObjectBase, SelectRTSLayerVisitorFactoryInterface
{
    

    SelectAdvancedRTSLayerVisitorFactory@ jinit_SelectAdvancedRTSLayerVisitorFactory()
    {
        return this;
    }
    

    Visitor@ create(SelectedRTSLayersPlayerGameInput@ selectedRTSLayersPlayerGameInput)
    {
        return SelectAdvancedRTSLayerVisitor().jinit_SelectAdvancedRTSLayerVisitor(selectedRTSLayersPlayerGameInput);
    }
}

namespace SelectAdvancedRTSLayerVisitorFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = SelectAdvancedRTSLayerVisitorFactory().jinit_SelectAdvancedRTSLayerVisitorFactory();
    }

    SelectAdvancedRTSLayerVisitorFactory@ jcell_instance;
    SelectAdvancedRTSLayerVisitorFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(SelectAdvancedRTSLayerVisitorFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    SelectAdvancedRTSLayerVisitorFactory@ getInstance()
    {
        return SelectAdvancedRTSLayerVisitorFactory::instance;
    }
}

