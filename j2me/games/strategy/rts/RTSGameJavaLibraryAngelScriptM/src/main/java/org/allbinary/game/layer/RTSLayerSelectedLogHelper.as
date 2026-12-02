/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

class RTSLayerSelectedLogHelper : RTSLayerLogHelper
{
    LogUtil@ logUtil;
    CommonSeps@ commonSeps_RTSLayerSelectedLogHelper;
    PositionStrings@ positionStrings_RTSLayerSelectedLogHelper;
    string TRACKTO_TURNTO_RTSLayerSelectedLogHelper;

    // Java field initializers run after the super constructor
    void jfields_RTSLayerSelectedLogHelper()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonSeps_RTSLayerSelectedLogHelper = CommonSeps::getInstance();
    @this.positionStrings_RTSLayerSelectedLogHelper = PositionStrings::getInstance();
    this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper = "trackTo:turnTo";
    }

    RTSLayerSelectedLogHelper@ jinit_RTSLayerSelectedLogHelper()
    {
        this.jinit_RTSLayerLogHelper();
        this.jfields_RTSLayerSelectedLogHelper();
        return this;
    }
    

    void setClosestGeographicMapCellHistory(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, BasicArrayList@ pathsList)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_RTSLayerSelectedLogHelper.SPACE);
        stringBuffer.append(CommonLabels::getInstance().START);
        stringBuffer.appendint(pathsList.size());
        stringBuffer.append(" -> ");
        stringBuffer.append(StringUtil::getInstance().toString(pathsList));
        this.logUtil.putF(stringBuffer.toString(), this, "selected: setClosestGeographicMapCellHistory");
    }
    

    void trackTo(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, GeographicMapCellPosition@ nextUnvisitedPathGeographicMapCellPosition, int dx, int dy, string reason)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(this.commonSeps_RTSLayerSelectedLogHelper.SPACE);
        stringBuffer.append(StringUtil::getInstance().toString(nextUnvisitedPathGeographicMapCellPosition));
        stringBuffer.append(this.positionStrings_RTSLayerSelectedLogHelper.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps_RTSLayerSelectedLogHelper.SPACE);
        stringBuffer.append(this.positionStrings_RTSLayerSelectedLogHelper.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(this.commonSeps_RTSLayerSelectedLogHelper.SPACE);
        stringBuffer.append(reason);
        this.logUtil.putF(stringBuffer.toString(), this, "selected: trackTo");
    }
    

    void turnTo(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, int dx, int dy, AngleInfo@ angleInfo, int angle, NamedAngle@ movementAngle, bool evading, int targetAngle)
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append(" steering - ");
        stringBuffer.append(this.positionStrings_RTSLayerSelectedLogHelper.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps_RTSLayerSelectedLogHelper.SPACE);
        stringBuffer.append(this.positionStrings_RTSLayerSelectedLogHelper.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(" angle: ");
        stringBuffer.appendint(angle);
        stringBuffer.append(" movementAngle: ");
        stringBuffer.append(movementAngle.name);
        stringBuffer.append(this.commonSeps_RTSLayerSelectedLogHelper.FORWARD_SLASH);
        stringBuffer.appendshort(movementAngle.getValue());
        if (angleInfo !is null) {
            int16 angleIncrement = angleInfo.getAngleIncrementInfo().getAngleIncrement();
            stringBuffer.append(" angleIncrement: ");
            stringBuffer.appendshort(angleIncrement);
        }
        stringBuffer.append(" Evading: ");
        stringBuffer.appendboolean(evading);
        this.logUtil.putF(stringBuffer.toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void doneMoving(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - done moving 0,0").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void closeEnough(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - close enough").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void movingLeft(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingLeft").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void movingRight(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingRight").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void movingUp(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingUp").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void movingDown(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingDown").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void currentMoveEnded(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - correct angle, but movement not needed for current deltas so reseting movement angle").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void evade(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - evade").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void rotateLeft(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating left").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void rotateRight(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating right").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void handle(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, NamedAngle@ movementAngle)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - movementAngle: ").append(movementAngle.name).append(this.commonSeps_RTSLayerSelectedLogHelper.FORWARD_SLASH).appendshort(movementAngle.getValue()).toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void noRotation(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer)
    {
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - Do not rotate").toString(), this, this.TRACKTO_TURNTO_RTSLayerSelectedLogHelper);
    }
    

    void notOnPath(PathFindingLayerInterface@ associatedAdvancedRTSGameLayer, GeographicMapCellHistory@ geographicMapCellHistory, GeographicMapCellPosition@ currentGeographicMapCellPosition, BasicArrayList@ pathList)
    {
        StringUtil@ stringUtil = StringUtil::getInstance();
        this.logUtil.putF(StringMaker().jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(CommonSeps::getInstance().SPACE).appendint(geographicMapCellHistory.getTotalVisited()).append(CommonSeps::getInstance().SPACE).append(stringUtil.toString(currentGeographicMapCellPosition)).append(" - trying to move but not on path: ").append(stringUtil.toString(pathList)).toString(), this, "turnTo");
    }
}

namespace RTSLayerSelectedLogHelper
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instanceC = RTSLayerSelectedLogHelper().jinit_RTSLayerSelectedLogHelper();
    }

    RTSLayerSelectedLogHelper@ jcell_instanceC;
    RTSLayerSelectedLogHelper@ get_instanceC() property { jclinit(); return jcell_instanceC; }
    void set_instanceC(RTSLayerSelectedLogHelper@ value) property { jclinit(); @jcell_instanceC = value; }
    

    RTSLayerSelectedLogHelper@ getInstance()
    {
        return RTSLayerSelectedLogHelper::instanceC;
    }
}

