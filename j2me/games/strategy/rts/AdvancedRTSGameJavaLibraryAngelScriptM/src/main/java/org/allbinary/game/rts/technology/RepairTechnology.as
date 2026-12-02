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
// package org.allbinary.game.rts.technology

class RepairTechnology : JObjectBase, RTSInterface
{
    int level_RepairTechnology;
    int maxLevel_RepairTechnology;
    

    RepairTechnology@ jinit_RepairTechnology(int maxLevel)
    {
        this.maxLevel_RepairTechnology = maxLevel;
        return this;
    }
    

    bool isCompleted()
    {
        return false;
    }
    

    int getPercentComplete()
    {
        return 0;
    }
    

    int getLevel()
    {
        return this.level_RepairTechnology;
    }
    

    int getMaxLevel()
    {
        return this.maxLevel_RepairTechnology;
    }
    

    int getCost()
    {
        return 0;
    }
    

    void downgrade()
    {
    }
    

    int getDowngradeCost()
    {
        return 0;
    }
    

    bool isDowngradeable()
    {
        return false;
    }
    

    int getUpgradeCost()
    {
        return (this.getLevel() * this.getLevel()) * 1000;
    }
    

    bool isUpgradeable()
    {
        if (this.getLevel() < this.getMaxLevel()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void upgrade()
    {
        this.level_RepairTechnology++;
        UnitTechnologySingletonFactory@ unitTechnologySingletonFactory = UnitTechnologySingletonFactory::getInstance();
        unitTechnologySingletonFactory.setRepair(unitTechnologySingletonFactory.getRepair() + (this.getLevel() * 10));
    }
    

    bool isSelfUpgradeable()
    {
        return false;
    }
}

