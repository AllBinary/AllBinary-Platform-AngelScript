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
// package org.allbinary.game.layer

class PlayerOwnedRTSLayers : JObjectBase
{
    BasicArrayList@ rtsLayerList;

    // Java field initializers run after the super constructor
    void jfields_PlayerOwnedRTSLayers()
    {
    @this.rtsLayerList = BasicArrayListD().jinit_BasicArrayListD();
    }

    PlayerOwnedRTSLayers@ jinit_PlayerOwnedRTSLayers()
    {
        this.jfields_PlayerOwnedRTSLayers();
        return this;
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("All: ");
        stringBuffer.appendint(this.rtsLayerList.size());
        return stringBuffer.toString();
    }
}

