/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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

class RTSLayerUtil : JObjectBase
{
    LogUtil@ logUtil;
    GroupCommonFactory@ groupCommonFactory_RTSLayerUtil;
    int64 MAX_RELOAD_TIME_RTSLayerUtil;

    // Java field initializers run after the super constructor
    void jfields_RTSLayerUtil()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.groupCommonFactory_RTSLayerUtil = GroupCommonFactory::getInstance();
    this.MAX_RELOAD_TIME_RTSLayerUtil = int64(Integer::MAX_VALUE) / 100000;
    }

    RTSLayerUtil@ jinit_RTSLayerUtil()
    {
        this.jfields_RTSLayerUtil();
        return this;
    }
    

    WeaponProperties@ createWeaponProperties(WeaponProperties@ weaponProperties, int currentLevel, int lastLevel)
    {
        int64 reloadTime = weaponProperties.getReloadTime();
        if (lastLevel > currentLevel) {
            reloadTime = reloadTime + 50;
        } else if (lastLevel < currentLevel) {
            reloadTime = reloadTime - 50;
        }
        WeaponProperties@ newWeaponProperties = WeaponProperties().jinit_WeaponProperties(reloadTime, weaponProperties.getTargetingTime(), weaponProperties.getSpeed().getUnscaled(), weaponProperties.getDamage() / lastLevel * currentLevel, weaponProperties.getDissipation());
        return newWeaponProperties;
    }
    

    void downgrade(RTSLayer@ rtsLayer)
    {
        rtsLayer.setLevel(rtsLayer.getLevel() - 1);
        PartInterface@[]@ partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int size = int(partInterfaceArray.length());
        BasicWeaponPart@ partInterface;
        for (int index = size; --index >= 0; ) {
            @partInterface = cast<BasicWeaponPart>(partInterfaceArray[index]);
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), rtsLayer.getLevel() + 1));
        }
        rtsLayer.select();
    }
    

    void upgrade(RTSLayer@ rtsLayer)
    {
        rtsLayer.setLevel(rtsLayer.getLevel() + 1);
        PartInterface@[]@ partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int size = int(partInterfaceArray.length());
        BasicWeaponPart@ partInterface;
        for (int index = size; --index >= 0; ) {
            @partInterface = cast<BasicWeaponPart>(partInterfaceArray[index]);
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), rtsLayer.getLevel() - 1));
        }
        rtsLayer.select();
    }
    

    int64 getCostExponential(int64 cost)
    {
        return ((cost * cost * cost) / (cost * 1000));
    }
    

    int getWeaponPropertiesCost(WeaponProperties@ weaponProperties)
    {
        int64 cost = (int64(weaponProperties.getDamage() + weaponProperties.getRange()) + ((this.MAX_RELOAD_TIME_RTSLayerUtil / weaponProperties.getReloadTime()) >>> 1));
        cost = this.getCostExponential(cost);
        return int(cost);
    }
    

    int getCost(RTSLayer@ rtsLayer)
    {
        int total = 0;
        PartInterface@[]@ partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int size = int(partInterfaceArray.length());
        BasicWeaponPart@ partInterface;
        WeaponProperties@ weaponProperties;
        for (int index = size - 1; index >= 0; index--) {
            @partInterface = cast<BasicWeaponPart>(partInterfaceArray[index]);
            @weaponProperties = partInterface.getWeaponProperties();
            total += this.getWeaponPropertiesCost(weaponProperties);
        }
        return total;
    }
    

    int getDowngradeCost(RTSLayer@ rtsLayer)
    {
        PartInterface@[]@ partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int size = int(partInterfaceArray.length());
        int downgradeCost = 0;
        BasicWeaponPart@ partInterface;
        WeaponProperties@ weaponProperties;
        int downgradeWeaponCost = 0;
        int currentWeaponCost = 0;
        for (int index = size - 1; index >= 0; index--) {
            @partInterface = cast<BasicWeaponPart>(partInterfaceArray[index]);
            @weaponProperties = partInterface.getWeaponProperties();
            downgradeWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, rtsLayer.getLevel() - 1, rtsLayer.getLevel()));
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties);
            downgradeCost += (currentWeaponCost - downgradeWeaponCost);
        }
        downgradeCost = downgradeCost * 9 / 10;
        this.logUtil.putF(StringMaker().jinit_StringMaker().append("Total Cost: ").appendint(downgradeCost).toString(), this, "getDowngradeCost");
        return downgradeCost;
    }
    

    int getUpgradeCost(RTSLayer@ rtsLayer)
    {
        int upgradeCost = 0;
        PartInterface@[]@ partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int size = int(partInterfaceArray.length());
        BasicWeaponPart@ partInterface;
        WeaponProperties@ weaponProperties;
        int upgradedWeaponCost = 0;
        int currentWeaponCost = 0;
        for (int index = size - 1; index >= 0; index--) {
            @partInterface = cast<BasicWeaponPart>(partInterfaceArray[index]);
            @weaponProperties = partInterface.getWeaponProperties();
            upgradedWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, rtsLayer.getLevel() + 1, rtsLayer.getLevel()));
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties);
            upgradeCost += (upgradedWeaponCost - currentWeaponCost);
        }
        this.logUtil.putF(StringMaker().jinit_StringMaker().append("Total Cost: ").appendint(upgradeCost).toString(), this, "getUpgradeCost");
        return upgradeCost;
    }
    

    void destroyAndClear(BasicArrayList@ list)
    {
        RTSLayer@ rtsLayer;
        for (int index = list.size() - 1; index >= 0; index--) {
            @rtsLayer = cast<RTSLayer>(list.get(index));
            rtsLayer.setDestroyed(true);
        }
        list.clear();
    }
    

    ABHashtable@ createFakeRTSLayerHashtable(BaseRaceTrackGeographicMap@ baseRaceTrackGeographicMap)
    {
        ABHashtable@ hashtable = StdUtil::getInstance().createHashtable();
        FakeLayerManager@ layerManager = FakeLayerManager().jinit_FakeLayerManager(GameInfo::NONE);
        layerManager.setGeographicMapInterface(array<BasicGeographicMap@> = {baseRaceTrackGeographicMap});
        hashtable.put(AllBinaryGameLayerManager::ID, layerManager);
        hashtable.put(jbox(DirectionFactory::getInstance().NAME), DirectionFactory::getInstance().LEFT);
        hashtable.put(this.groupCommonFactory_RTSLayerUtil.ID, jboxRef(ref(@BasicGroupFactory::getInstance().NONE_ARRAY)));
        return hashtable;
    }
}

namespace RTSLayerUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = RTSLayerUtil().jinit_RTSLayerUtil();
    }

    RTSLayerUtil@ jcell_instance;
    RTSLayerUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(RTSLayerUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    RTSLayerUtil@ getInstance()
    {
        return RTSLayerUtil::instance;
    }
}

