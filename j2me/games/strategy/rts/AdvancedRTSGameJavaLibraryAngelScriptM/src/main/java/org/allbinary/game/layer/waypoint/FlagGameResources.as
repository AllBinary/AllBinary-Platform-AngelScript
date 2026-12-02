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
// package org.allbinary.game.layer.waypoint

class FlagGameResources : BasicGameResources
{
    string NAME;
    string RESOURCE_ICON_ANIMATION;
    string RESOURCE_ICON_BUILD;
    string RESOURCE_ICON;
    string ICON_SIZE_FlagGameResources;

    // Java field initializers run after the super constructor
    void jfields_FlagGameResources()
    {
    this.NAME = StringUtil::getInstance().EMPTY_STRING;
    this.RESOURCE_ICON_ANIMATION = StringUtil::getInstance().EMPTY_STRING;
    this.RESOURCE_ICON_BUILD = StringUtil::getInstance().EMPTY_STRING;
    this.RESOURCE_ICON = StringUtil::getInstance().EMPTY_STRING;
    this.ICON_SIZE_FlagGameResources = "_64_by_64.png";
    }
    

    FlagGameResources@ jinit_FlagGameResources()
    {
        this.jinit_BasicGameResources();
        this.jfields_FlagGameResources();
        return this;
    }
    

    void append(string ROOT, string sizeString)
    {
        BasicGameResources::append(ROOT, sizeString);
        string string_ = GameGraphicsResourceUtil::getInstance().getName();
        BasicGameResources::stringBuffer.delete(0, BasicGameResources::stringBuffer.length());
        BasicGameResources::stringBuffer.append(ROOT);
        BasicGameResources::stringBuffer.append(FlagGameResources::DESTROY);
        BasicGameResources::stringBuffer.append(string_);
        BasicGameResources::stringBuffer.append(sizeString);
        this.RESOURCE_DESTROY = BasicGameResources::stringBuffer.toString();
        BasicGameResources::stringBuffer.delete(0, BasicGameResources::stringBuffer.length());
        BasicGameResources::stringBuffer.append(FlagGameResources::ICON);
        BasicGameResources::stringBuffer.append(ROOT);
        this.RESOURCE_ICON_ANIMATION = BasicGameResources::stringBuffer.toString();
        BasicGameResources::stringBuffer.delete(0, BasicGameResources::stringBuffer.length());
        BasicGameResources::stringBuffer.append(ROOT);
        BasicGameResources::stringBuffer.append(FlagGameResources::ICON);
        BasicGameResources::stringBuffer.append(string_);
        BasicGameResources::stringBuffer.append(this.ICON_SIZE_FlagGameResources);
        this.RESOURCE_ICON = BasicGameResources::stringBuffer.toString();
        BasicGameResources::stringBuffer.delete(0, BasicGameResources::stringBuffer.length());
        BasicGameResources::stringBuffer.append(ROOT);
        BasicGameResources::stringBuffer.append(FlagGameResources::ICON_BUILD);
        BasicGameResources::stringBuffer.append(string_);
        BasicGameResources::stringBuffer.append(this.ICON_SIZE_FlagGameResources);
        this.RESOURCE_ICON_BUILD = BasicGameResources::stringBuffer.toString();
    }
}

namespace FlagGameResources
{
    const string ICON = "_icon";
    const string BUILD = "_build";
    const string DESTROY = "_destroy";

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        
        
        
        jcell_ICON_BUILD = "_icon" + FlagGameResources::BUILD;
    }

    string jcell_ICON_BUILD;
    string get_ICON_BUILD() property { jclinit(); return jcell_ICON_BUILD; }
    void set_ICON_BUILD(string value) property { jclinit(); jcell_ICON_BUILD = value; }
}

