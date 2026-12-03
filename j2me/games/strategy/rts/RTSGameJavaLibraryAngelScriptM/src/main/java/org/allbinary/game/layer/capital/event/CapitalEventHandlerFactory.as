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
// package org.allbinary.game.layer.capital.event

class CapitalEventHandlerFactory : JObjectBase
{

    CapitalEventHandlerFactory@ jinit_CapitalEventHandlerFactory()
    {
        return this;
    }
}

namespace CapitalEventHandlerFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_capitalEventHandlerArray = array<CapitalEventHandler@>(10);
        {
        for (int index = int(CapitalEventHandlerFactory::capitalEventHandlerArray.length()) - 1; index >= 0; index--) {
            @CapitalEventHandlerFactory::capitalEventHandlerArray[index] = CapitalEventHandler().jinit_CapitalEventHandler();
        }
        }
    }

    CapitalEventHandler@[]@ jcell_capitalEventHandlerArray;
    CapitalEventHandler@[]@ get_capitalEventHandlerArray() property { jclinit(); return jcell_capitalEventHandlerArray; }
    void set_capitalEventHandlerArray(CapitalEventHandler@[]@ value) property { jclinit(); @jcell_capitalEventHandlerArray = value; }
    
    

    CapitalEventHandler@ getInstance(Group@ groupInterface)
    {
        int groupId = int(groupInterface.getGroupId());
        return CapitalEventHandlerFactory::capitalEventHandlerArray[groupId];
    }
    

    void removeAll()
    {
        for (int index = int(CapitalEventHandlerFactory::capitalEventHandlerArray.length()) - 1; index >= 0; index--) {
            CapitalEventHandlerFactory::capitalEventHandlerArray[index].removeAllListeners();
        }
    }
}

