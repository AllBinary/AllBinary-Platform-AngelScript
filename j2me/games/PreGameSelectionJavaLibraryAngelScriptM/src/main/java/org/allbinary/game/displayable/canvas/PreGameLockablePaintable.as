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

class PreGameLockablePaintable : LockablePaintable
{
    int halfWidth_PreGameLockablePaintable;
    ScrollCurrentSelectionForm@ paintableForm_PreGameLockablePaintable;
    

    PreGameLockablePaintable@ jinit_PreGameLockablePaintable(ScrollCurrentSelectionForm@ paintableForm, int lockedIndex)
    {
        this.jinit_LockablePaintable(lockedIndex);
        @this.paintableForm_PreGameLockablePaintable = paintableForm;
        this.halfWidth_PreGameLockablePaintable = GameFeatureImageCacheFactory::getInstance().getWithKey(jbox(LockedResources::getInstance().LOCKED_DEMO_GAME_FEATURE_RESOURCE)).getWidth() / 2;
        return this;
    }
    

    void paint(Graphics@ graphics, int currentIndex, int x, int y)
    {
        if (LockedUtil::getInstance().isLocked() && this.getPaintableForm().getSelectedIndex() >= this.getLockedIndex()) {
            this.getAnimation().paintXY(graphics, this.getPaintableForm().getDx() - this.halfWidth_PreGameLockablePaintable, this.getPaintableForm().getDy() + 34);
        }
    }
    

    ScrollCurrentSelectionForm@ getPaintableForm()
    {
        return this.paintableForm_PreGameLockablePaintable;
    }
}

