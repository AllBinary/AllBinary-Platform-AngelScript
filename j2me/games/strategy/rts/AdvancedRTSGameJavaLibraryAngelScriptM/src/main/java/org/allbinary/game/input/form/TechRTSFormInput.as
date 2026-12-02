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
// package org.allbinary.game.input.form

class TechRTSFormInput : RTSFormInput
{
    AllBinaryEventObject@ EVENT_TechRTSFormInput;
    GameNotificationEvent@ noMoneyGameNotificationEvent;

    // Java field initializers run after the super constructor
    void jfields_TechRTSFormInput()
    {
    @this.EVENT_TechRTSFormInput = AllBinaryEventObject().jinit_AllBinaryEventObject(this);
    
    }
    

    TechRTSFormInput@ jinit_TechRTSFormInput(Group@[]@ groupInterface)
    {
        this.jinit_RTSFormInput(groupInterface);
        this.jfields_TechRTSFormInput();
        BasicColorFactory@ basicColorFactory = BasicColorFactory::getInstance();
        @this.noMoneyGameNotificationEvent = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().NO_MONEY, SmallIntegerSingletonFactory::getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory::getInstance().FALSE);
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        RTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(allBinaryGameLayerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    void processGameSpecific(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, ABCustomItem@ item, int itemIndex)
    {
        RTSFormInput::process(layerManager);
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        StringMaker@ stringMaker = StringMaker().jinit_StringMaker();
        TechnologyRTSInterfaceImageItem@ technologyRTSInterfaceImageItem = cast<TechnologyRTSInterfaceImageItem>(item);
        RTSInterface@ rtsInterface = technologyRTSInterfaceImageItem.getRtsInterface();
        this.logUtil.putF(stringMaker.append("isUpgradeable: ").appendboolean(rtsInterface.isUpgradeable()).toString(), this, commonStrings.PROCESS);
        if (rtsInterface.isUpgradeable()) {
            int cost = rtsInterface.getUpgradeCost();
            Capital@ capital = rtsPlayerLayerInterface.getCapital();
            stringMaker.delete(0, stringMaker.length());
            this.logUtil.putF(stringMaker.appendint(cost).append("<=").appendint(capital.getTotalMoney()).toString(), this, commonStrings.PROCESS);
            if (cost <= capital.getTotalMoney()) {
                rtsPlayerLayerInterface.add(BuildingSound::getInstance());
                capital.removeMoney(cost);
                rtsInterface.upgrade();
                technologyRTSInterfaceImageItem.update();
                TechEventHandler::getInstance().fireEvent(this.EVENT_TechRTSFormInput);
            } else {
                rtsPlayerLayerInterface.add(ErrorSound::getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler::getInstance().fireEvent(this.noMoneyGameNotificationEvent);
                }
            }
        }
    }
}

