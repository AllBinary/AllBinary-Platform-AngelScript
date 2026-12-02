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
// package org.allbinary.game.layer.building

class BuildingInfoHudPaintable : SelectionHudPaintable
{
    LogUtil@ logUtil;
    string HEALTH_BuildingInfoHudPaintable;
    NumberStringHud@ productivityHud_BuildingInfoHudPaintable;
    NumberStringHud@ efficiencyHud_BuildingInfoHudPaintable;
    NumberStringHud@ healthHud_BuildingInfoHudPaintable;
    NumberStringHud@ maxHealthHud_BuildingInfoHudPaintable;
    PathFindingLayerInterface@ rtsLayer_BuildingInfoHudPaintable;
    int currentHealth_BuildingInfoHudPaintable;

    // Java field initializers run after the super constructor
    void jfields_BuildingInfoHudPaintable()
    {
    @this.logUtil = LogUtil::getInstance();
    this.HEALTH_BuildingInfoHudPaintable = "Health:";
    
    
    
    
    @this.rtsLayer_BuildingInfoHudPaintable = NullPathFindingLayer::NULL_PATH_FINDING_LAYER;
    this.currentHealth_BuildingInfoHudPaintable = 0;
    }
    

    BuildingInfoHudPaintable@ jinit_BuildingInfoHudPaintable()
    {
        this.jinit_SelectionHudPaintable();
        this.jfields_BuildingInfoHudPaintable();
        NumberStringHudFactory@ numberStringHudFactory = NumberStringHudFactory::getInstance();
        NumberStringHud@ productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud@ efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud@ healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud@ maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        try {
            BasicHudFactory@ basicHudFactory = BasicHudFactory::getInstance();
            BasicColor@ basicColor = this.getBasicColorP();
            int textX = this.textX;
            int y = this.y;
            @productivityHud = BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, true);
            @efficiencyHud = BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, false);
            @healthHud = BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud(this.HEALTH_BuildingInfoHudPaintable, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true);
            @maxHealthHud = BuildingInfoHudPaintable_BuildingNumberHud().jinit_BuildingInfoHudPaintable_BuildingNumberHud("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, int(this.HEALTH_BuildingInfoHudPaintable.length()) + 1, false);
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else { jthrow(jex0); }
        }
        @this.productivityHud_BuildingInfoHudPaintable = productivityHud;
        @this.efficiencyHud_BuildingInfoHudPaintable = efficiencyHud;
        @this.healthHud_BuildingInfoHudPaintable = healthHud;
        @this.maxHealthHud_BuildingInfoHudPaintable = maxHealthHud;
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        Font@ font = graphics.getFont();
        int totalLength = int(this.HEALTH_BuildingInfoHudPaintable.length()) + MathUtil::getInstance().getTotalDigits(this.currentHealth_BuildingInfoHudPaintable);
        this.maxHealthHud_BuildingInfoHudPaintable.setX(this.textX + MyFontProcessor::defaultStringWidth(font, totalLength));
        @this.myFontProcessor = MyFontProcessor::getInstance();
    }
    

    void setBasicColorP(BasicColor@ basicColor)
    {
        SelectionHudPaintable::setBasicColorP(basicColor);
        this.productivityHud_BuildingInfoHudPaintable.setBasicColorP(basicColor);
        this.efficiencyHud_BuildingInfoHudPaintable.setBasicColorP(basicColor);
        this.healthHud_BuildingInfoHudPaintable.setBasicColorP(basicColor);
        this.maxHealthHud_BuildingInfoHudPaintable.setBasicColorP(basicColor);
    }
    

    void paint(Graphics@ graphics)
    {
        SelectionHudPaintable::paint(graphics);
        this.myFontProcessor.process(graphics);
        this.productivityHud_BuildingInfoHudPaintable.paint(graphics);
        this.efficiencyHud_BuildingInfoHudPaintable.paint(graphics);
        this.healthHud_BuildingInfoHudPaintable.paint(graphics);
        this.maxHealthHud_BuildingInfoHudPaintable.paint(graphics);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
    }
    

    void updateSelectionInfo()
    {
        BuildingLayer@ buildingLayer = cast<BuildingLayer>(this.rtsLayer_BuildingInfoHudPaintable);
        this.setName(buildingLayer.getName());
        this.setAnimationInterface(buildingLayer.getVerticleBuildAnimationInterface());
        this.productivityHud_BuildingInfoHudPaintable.set(buildingLayer.getProductivity());
        this.efficiencyHud_BuildingInfoHudPaintable.set(buildingLayer.getEfficiency() / 100);
        this.currentHealth_BuildingInfoHudPaintable = buildingLayer.getHealthInterface().getHealth();
        this.healthHud_BuildingInfoHudPaintable.set(this.currentHealth_BuildingInfoHudPaintable);
        @this.myFontProcessor = this.updateMyFontProcessor;
        this.maxHealthHud_BuildingInfoHudPaintable.set(buildingLayer.getHealthInterface().getMaxHealth());
    }
    

    void setRtsLayer(PathFindingLayerInterface@ rtsLayer)
    {
        @this.rtsLayer_BuildingInfoHudPaintable = rtsLayer;
    }
}

namespace BuildingInfoHudPaintable
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = BuildingInfoHudPaintable().jinit_BuildingInfoHudPaintable();
    }

    BuildingInfoHudPaintable@ jcell_instance;
    BuildingInfoHudPaintable@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(BuildingInfoHudPaintable@ value) property { jclinit(); @jcell_instance = value; }
    

    BuildingInfoHudPaintable@ getInstance()
    {
        return BuildingInfoHudPaintable::instance;
    }
}

class BuildingInfoHudPaintable_BuildingNumberHud : NumberStringHud
{
    int baseTextX_BuildingNumberHud;
    int baseY_BuildingNumberHud;
    int row_BuildingNumberHud;
    int prefixLength_BuildingNumberHud;
    bool positionBeforeMeasurement_BuildingNumberHud;
        

        BuildingInfoHudPaintable_BuildingNumberHud@ jinit_BuildingInfoHudPaintable_BuildingNumberHud(string label, int maximum, BasicHudFactory@ basicHudFactory, BasicColor@ basicColor, int baseTextX, int baseY, int row, int prefixLength, bool positionBeforeMeasurement)
        {
            this.jinit_NumberStringHud(label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor);
            this.baseTextX_BuildingNumberHud = baseTextX;
            this.baseY_BuildingNumberHud = baseY;
            this.row_BuildingNumberHud = row;
            this.prefixLength_BuildingNumberHud = prefixLength;
            this.positionBeforeMeasurement_BuildingNumberHud = positionBeforeMeasurement;
            return this;
        }
        

        void updateMeasurement(Graphics@ graphics)
        {
            if (!this.positionBeforeMeasurement_BuildingNumberHud) {
                NumberStringHud::updateMeasurement(graphics);
            }
            Font@ font = graphics.getFont();
            this.updateMaxWidth = this.baseTextX_BuildingNumberHud + this.prefixLength_BuildingNumberHud * font.getHeight();
            this.updateMaxHeight = this.baseY_BuildingNumberHud + this.row_BuildingNumberHud * font.getHeight();
            if (this.positionBeforeMeasurement_BuildingNumberHud) {
                NumberStringHud::updateMeasurement(graphics);
            }
        }
}

