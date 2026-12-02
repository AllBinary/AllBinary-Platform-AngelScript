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
// package org.allbinary.game.layer.geographic.map

class ImageMiniMapLayer : MiniMapLayer
{
    Image@ image_ImageMiniMapLayer;
    int anchor_ImageMiniMapLayer;

    // Java field initializers run after the super constructor
    void jfields_ImageMiniMapLayer()
    {
    @this.image_ImageMiniMapLayer = NullImage::NULL_IMAGE;
    this.anchor_ImageMiniMapLayer = Anchor::TOP_LEFT;
    }
    

    ImageMiniMapLayer@ jinit_ImageMiniMapLayer(BasicGeographicMap@ geographicMapInterface, ViewPositionBase@ viewPosition)
    {
        this.jinit_MiniMapLayer(geographicMapInterface, viewPosition);
        this.jfields_ImageMiniMapLayer();
        return this;
    }
    

    void init()
    {
        int aWidth = this.allBinaryTiledLayer.getWidth();
        int aHeight = this.allBinaryTiledLayer.getHeight();
        @this.image_ImageMiniMapLayer = PaintableToImageUtil::getImage(this.allBinaryTiledLayer, aWidth, aHeight);
    }
    

    void paint(Graphics@ graphics)
    {
        graphics.drawImage(this.image_ImageMiniMapLayer, this.x, this.y, this.anchor_ImageMiniMapLayer);
        this.paintDots(graphics);
    }
}

