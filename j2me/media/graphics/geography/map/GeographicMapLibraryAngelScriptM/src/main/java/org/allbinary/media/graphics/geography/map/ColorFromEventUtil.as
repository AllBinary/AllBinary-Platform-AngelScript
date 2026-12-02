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
// package org.allbinary.media.graphics.geography.map

class ColorFromEventUtil : JObjectBase
{
    BasicColor@ YELLOW_ColorFromEventUtil;
    int COLOR_INT;

    // Java field initializers run after the super constructor
    void jfields_ColorFromEventUtil()
    {
    @this.YELLOW_ColorFromEventUtil = BasicColorFactory::getInstance().YELLOW;
    this.COLOR_INT = this.YELLOW_ColorFromEventUtil.intValue();
    }

    ColorFromEventUtil@ jinit_ColorFromEventUtil()
    {
        this.jfields_ColorFromEventUtil();
        return this;
    }
    

    BasicColor@ getForegroundColor(AllBinaryGameCanvas@ gameCanvasInterface)
    {
        BasicColor@ color = this.YELLOW_ColorFromEventUtil;
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(gameCanvasInterface.getLayerManager());
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        if (geographicMapInterface !is null) {
            BasicColor@ foregroundBasicColor = geographicMapInterface.getForegroundBasicColor();
            @color = foregroundBasicColor;
        }
        return color;
    }
}

namespace ColorFromEventUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ColorFromEventUtil().jinit_ColorFromEventUtil();
    }

    ColorFromEventUtil@ jcell_instance;
    ColorFromEventUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ColorFromEventUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    ColorFromEventUtil@ getInstance()
    {
        return ColorFromEventUtil::instance;
    }
}

