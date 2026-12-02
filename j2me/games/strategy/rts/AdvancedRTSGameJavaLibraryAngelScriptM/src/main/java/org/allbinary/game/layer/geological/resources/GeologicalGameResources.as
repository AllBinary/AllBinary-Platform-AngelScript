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
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources

class GeologicalGameResources : BasicGameResources
{
    

    GeologicalGameResources@ jinit_GeologicalGameResources()
    {
        this.jinit_BasicGameResources();
        string ROOT = "/resource";
        string SMALL = "_20_by_20.png";
        string MEDIUM = SMALL;
        string SIZE_FOUR = SMALL;
        string SIZE_FIVE = SMALL;
        string SIZE_SIX = SMALL;
        string[]@ SIZE = array<string> = {SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX};
        BasicGameResources::init(ROOT, SIZE);
        return this;
    }
    

    void append(string ROOT, string sizeString)
    {
        BasicGameResources::append(ROOT, sizeString);
    }
    

    string getString()
    {
        if (AndroidUtil::isAndroid()) {
            return GameGraphicsResourceUtil::getInstance().getStringForFeature(GraphicsFeatureFactory::getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS);
        } else {
            return BasicGameResources::getString();
        }
        return "";
    }
}

namespace GeologicalGameResources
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
    

    BasicGameResources@ getInstance()
    {
        if (GeologicalGameResources::instance is NullUtil::getInstance().NULL_OBJECT) {
            @GeologicalGameResources::instance = GeologicalGameResources().jinit_GeologicalGameResources();
        }
        return cast<GeologicalGameResources>(GeologicalGameResources::instance);
    }
}

