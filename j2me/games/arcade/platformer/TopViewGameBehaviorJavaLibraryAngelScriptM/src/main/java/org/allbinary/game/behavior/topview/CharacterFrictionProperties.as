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
// package org.allbinary.game.behavior.topview

class CharacterFrictionProperties : FrictionProperties
{
    int WATER_FRICTION_NOMINATOR_CharacterFrictionProperties;
    int AIR_FRICTION_NOMINATOR_CharacterFrictionProperties;
    int COLLISION_FRICTION_NOMINATOR_CharacterFrictionProperties;
    

    CharacterFrictionProperties@ jinit_CharacterFrictionProperties(int airFriction, int waterFriction, int collisionFriction)
    {
        this.jinit_FrictionProperties();
        this.AIR_FRICTION_NOMINATOR_CharacterFrictionProperties = FrictionData::getFrictionDenominator() - airFriction;
        this.COLLISION_FRICTION_NOMINATOR_CharacterFrictionProperties = FrictionData::getFrictionDenominator() - collisionFriction;
        this.WATER_FRICTION_NOMINATOR_CharacterFrictionProperties = FrictionData::getFrictionDenominator() - waterFriction;
        return this;
    }
    

    int getWATER_FRICTION_NOMINATOR()
    {
        return this.WATER_FRICTION_NOMINATOR_CharacterFrictionProperties;
    }
    

    int getAIR_FRICTION_NOMINATOR()
    {
        return this.AIR_FRICTION_NOMINATOR_CharacterFrictionProperties;
    }
    

    int getCOLLISION_FRICTION_NOMINATOR()
    {
        return this.COLLISION_FRICTION_NOMINATOR_CharacterFrictionProperties;
    }
}

