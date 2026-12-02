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
// package org.allbinary.game.state

class RaceGameStateFactory : JObjectBase
{
    GameState@ START_GAME_STATE;
    GameState@ YELLOW_LIGHT_GAME_STATE;
    GameState@ RED_LIGHT_GAME_STATE;

    // Java field initializers run after the super constructor
    void jfields_RaceGameStateFactory()
    {
    @this.START_GAME_STATE = GameStateFactory::getInstance().createGameState("START_GAME_STATE");
    @this.YELLOW_LIGHT_GAME_STATE = GameStateFactory::getInstance().createGameState("YELLOW_LIGHT_GAME_STATE");
    @this.RED_LIGHT_GAME_STATE = GameStateFactory::getInstance().createGameState("RED_LIGHT_GAME_STATE");
    }

    RaceGameStateFactory@ jinit_RaceGameStateFactory()
    {
        this.jfields_RaceGameStateFactory();
        return this;
    }
}

namespace RaceGameStateFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = NullUtil::getInstance().NULL_OBJECT;
    }

    JObject@ jcell_instance;
    JObject@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(JObject@ value) property { jclinit(); @jcell_instance = value; }
    

    RaceGameStateFactory@ getInstance()
    {
        if (RaceGameStateFactory::instance is NullUtil::getInstance().NULL_OBJECT) {
            @RaceGameStateFactory::instance = RaceGameStateFactory().jinit_RaceGameStateFactory();
        }
        return cast<RaceGameStateFactory>(RaceGameStateFactory::instance);
    }
}

