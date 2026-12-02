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
// package org.allbinary.game.layer.hud

class LapInfo : JObjectBase
{
    int numberOfLaps_LapInfo;
    int totalLaps_LapInfo;
    

    LapInfo@ jinit_LapInfo(int totalLaps)
    {
        this.totalLaps_LapInfo = totalLaps;
        this.numberOfLaps_LapInfo = 1;
        return this;
    }
    

    void add()
    {
        this.numberOfLaps_LapInfo++;
    }
    

    int getCurrentLap()
    {
        return this.numberOfLaps_LapInfo;
    }
    

    int getTotalLaps()
    {
        return this.totalLaps_LapInfo;
    }
    

    bool isDone()
    {
        if (this.numberOfLaps_LapInfo >= this.totalLaps_LapInfo) {
            return true;
        }
        return false;
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("isDone: ");
        stringBuffer.appendboolean(this.isDone());
        stringBuffer.append(" CurrentLap: ");
        stringBuffer.appendint(this.getCurrentLap());
        stringBuffer.append(" Total Laps: ");
        stringBuffer.appendint(this.getTotalLaps());
        return stringBuffer.toString();
    }
}

namespace LapInfo
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_LAP_INFO = LapInfo().jinit_LapInfo(-1);
    }

    LapInfo@ jcell_NULL_LAP_INFO;
    LapInfo@ get_NULL_LAP_INFO() property { jclinit(); return jcell_NULL_LAP_INFO; }
    void set_NULL_LAP_INFO(LapInfo@ value) property { jclinit(); @jcell_NULL_LAP_INFO = value; }
}

