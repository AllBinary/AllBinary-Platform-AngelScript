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
// package org.allbinary.game.displayable.canvas

class PreGameLockableFormPaintableFactory : ItemPaintableFactory
{
    int lockedIndex_PreGameLockableFormPaintableFactory;
    

    PreGameLockableFormPaintableFactory@ jinit_PreGameLockableFormPaintableFactory(int lockedIndex)
    {
        this.jinit_ItemPaintableFactory();
        this.lockedIndex_PreGameLockableFormPaintableFactory = lockedIndex;
        return this;
    }
    

    ItemPaintable@ getInstanceItemPaintable(PaintableForm@ paintableForm)
    {
        return PreGameLockablePaintable().jinit_PreGameLockablePaintable(cast<ScrollCurrentSelectionForm>(paintableForm), this.lockedIndex_PreGameLockableFormPaintableFactory);
    }
}

