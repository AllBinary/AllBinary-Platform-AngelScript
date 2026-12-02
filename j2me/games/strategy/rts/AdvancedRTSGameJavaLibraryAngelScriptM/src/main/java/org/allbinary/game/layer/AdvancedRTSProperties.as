/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

class AdvancedRTSProperties : JObjectBase
{
    ShakeAnimationListener@ shakeListener;
    AllBinaryVibrationME@ vibration;
    int duration;
    TickableInterface@ waypointBehaviorBase;
    

    AdvancedRTSProperties@ jinit_AdvancedRTSProperties(ShakeAnimationListener@ shakeListener, AllBinaryVibrationME@ vibration, int duration, TickableInterface@ waypointBehaviorBase)
    {
        @this.shakeListener = shakeListener;
        @this.vibration = vibration;
        this.duration = duration;
        @this.waypointBehaviorBase = waypointBehaviorBase;
        return this;
    }
}

namespace AdvancedRTSProperties
{
    

    AdvancedRTSProperties@ createPropertiesSimulated()
    {
        return AdvancedRTSProperties().jinit_AdvancedRTSProperties(NoShakeAnimationListener::NO_SHAKE_ANIMATION_LISTENER, AllBinaryNoVibration::NO_VIBRATION, 0, WaypointBehaviorBase().jinit_WaypointBehaviorBase());
    }
    

    AdvancedRTSProperties@ createProperties()
    {
        return AdvancedRTSProperties().jinit_AdvancedRTSProperties(ShakeAnimationListenerFactory::getInstance(), AllBinaryVibration::getInstance(), GameConfigurationCentral::getInstance().VIBRATION.getValue().intValue() * 100, WaypointBehaviorBase().jinit_WaypointBehaviorBase());
    }
}

