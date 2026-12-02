/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input.form

class UnitRTSFormInput : RTSFormInput
{
    GameNotificationEvent@ noMoneyGameNotificationEvent;
    GameNotificationEvent@ newUnitGameNotificationEvent;
    

    UnitRTSFormInput@ jinit_UnitRTSFormInput(Group@[]@ groupInterface)
    {
        this.jinit_RTSFormInput(groupInterface);
        SmallIntegerSingletonFactory@ smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
        BasicColorFactory@ basicColorFactory = BasicColorFactory::getInstance();
        @this.noMoneyGameNotificationEvent = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory::getInstance().FALSE);
        @this.newUnitGameNotificationEvent = GameNotificationEvent().jinit_GameNotificationEvent(this, RTSGameStrings::getInstance().NEW_UNIT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory::getInstance().FALSE);
        this.getHashtable().put(WorkWaypoint::ID, smallIntegerSingletonFactory.getAt(50));
        return this;
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        RTSFormInput::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(allBinaryGameLayerManager);
        BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.newUnitGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    void processGameSpecific(CollidableDestroyableDamageableLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, ABCustomItem@ item, int itemIndex)
    {
        RTSFormInput::process(layerManager);
        RTSLayer@ associatedRtsLayer2 = cast<RTSLayer>(associatedRtsLayer);
        GeographicMapCellPositionAreaBase@ geographicMapCellPositionArea = associatedRtsLayer2.geographicMapCellPositionAreaBase;
        GeographicMapCellPosition@ geographicMapCellPosition = geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition();
        this.getHashtable().put(ABLayer::ID, associatedRtsLayer);
        this.getHashtable().put(UnitRTSFormInput::DECAL_ID, (cast<AdvancedRTSPlayerLayerInterface>(rtsPlayerLayerInterface)).getDecalBasicColor());
        if (this.newUnconstructedRTSLayerInterfaceArray[itemIndex] is CollidableDestroyableDamageableLayer::getNullInstance()) {
            @this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, item, geographicMapCellPosition);
        } else {
            GPoint@ selectedCellPoint = geographicMapCellPosition.getPoint();
            RTSLayer@ positionedLayer = cast<RTSLayer>(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]);
            positionedLayer.setPosition(selectedCellPoint.getX(), selectedCellPoint.getY(), positionedLayer.getZP());
            GeographicMapCompositeInterface@ geographicMapCompositeInterface = cast<GeographicMapCompositeInterface>(positionedLayer.allBinaryGameLayerManagerP);
            BasicGeographicMap@ geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        }
        GPoint@ cellPoint = geographicMapCellPosition.getMidPoint();
        RTSLayer@ rtsLayer = cast<RTSLayer>(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]);
        rtsLayer.setPosition(cellPoint.getX() - rtsLayer.getHalfWidth(), cellPoint.getY() - rtsLayer.getHalfHeight(), rtsLayer.getZP());
        this.attemptBuild(associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, cast<RTSLayer>(rtsLayer), itemIndex);
    }
    

    void attemptBuild(RTSLayer@ associatedRtsLayer, RTSPlayerLayerInterface@ rtsPlayerLayerInterface, AllBinaryLayerManager@ layerManager, RTSLayer@ layerInterface, int itemIndex)
    {
        int cost = layerInterface.getCost();
        Capital@ capital = rtsPlayerLayerInterface.getCapital();
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("Trying to Build: ");
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" for: $");
        stringBuffer.appendint(cost);
        stringBuffer.append(" with ");
        stringBuffer.appendint(capital.getTotalMoney());
        this.logUtil.putF(stringBuffer.toString(), this, "attemptBuild");
        if (cost <= capital.getTotalMoney()) {
            layerInterface.construct(rtsPlayerLayerInterface);
            @this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer::getNullInstance();
            rtsPlayerLayerInterface.add(BuildingSound::getInstance());
            capital.removeMoney(cost);
            AssignWaypointsUtil::getInstance().set(cast<UnitLayer>(layerInterface), cast<AdvancedRTSGameLayer>(associatedRtsLayer));
            layerManager.appendAt(layerInterface, PlayersSingletonFactory::total);
            AdvancedRTSPlayerLayerInterface@ advancedRTSPlayerLayerInterface = cast<AdvancedRTSPlayerLayerInterface>(rtsPlayerLayerInterface);
            AdvancedPlayerOwnedRTSLayers@ advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers();
            advancedPlayerOwnedRTSLayers.addUnit(layerInterface);
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.newUnitGameNotificationEvent);
            }
        } else {
            rtsPlayerLayerInterface.add(ErrorSound::getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler::getInstance().fireEvent(this.noMoneyGameNotificationEvent);
            }
        }
    }
}

namespace UnitRTSFormInput
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_DECAL_ID = SmallIntegerSingletonFactory::getInstance().getAt(23);
    }

    JInteger@ jcell_DECAL_ID;
    JInteger@ get_DECAL_ID() property { jclinit(); return jcell_DECAL_ID; }
    void set_DECAL_ID(JInteger@ value) property { jclinit(); @jcell_DECAL_ID = value; }
}

