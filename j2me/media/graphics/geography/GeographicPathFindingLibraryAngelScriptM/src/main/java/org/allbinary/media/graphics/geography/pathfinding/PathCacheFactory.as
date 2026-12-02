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
// package org.allbinary.media.graphics.geography.pathfinding

class PathCacheFactory : JObjectBase
{
    BasicArrayListUtil@ basicArrayListUtil_PathCacheFactory;
    ABHashtable@ hashtable_PathCacheFactory;

    // Java field initializers run after the super constructor
    void jfields_PathCacheFactory()
    {
    @this.basicArrayListUtil_PathCacheFactory = BasicArrayListUtil::getInstance();
    @this.hashtable_PathCacheFactory = StdUtil::getInstance().createHashtable();
    }
    

    PathCacheFactory@ jinit_PathCacheFactory()
    {
        this.jfields_PathCacheFactory();
        return this;
    }
    

    int getSize()
    {
        return this.hashtable_PathCacheFactory.size();
    }
    

    void add(JInteger@ pathId, BasicArrayList@ list)
    {
        this.hashtable_PathCacheFactory.put(pathId, list);
    }
    

    void remove(JInteger@ pathId)
    {
        this.hashtable_PathCacheFactory.remove(pathId);
    }
    

    void removeAll()
    {
        this.hashtable_PathCacheFactory.clear();
        if (this.hashtable_PathCacheFactory.size() > 0) {
            jthrow(Exception().jinit_Exception("Did not clear"));
        }
    }
    

    BasicArrayList@ getOrCreate(JInteger@ pathIdInteger)
    {
        JObject@ listCanBeNull = this.hashtable_PathCacheFactory.get(pathIdInteger);
        if (listCanBeNull is null) {
            @listCanBeNull = this.basicArrayListUtil_PathCacheFactory.getImmutableInstance();
        }
        return cast<BasicArrayList>(listCanBeNull);
    }
}

namespace PathCacheFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_pathFactory = PathCacheFactory().jinit_PathCacheFactory();
    }

    PathCacheFactory@ jcell_pathFactory;
    PathCacheFactory@ get_pathFactory() property { jclinit(); return jcell_pathFactory; }
    void set_pathFactory(PathCacheFactory@ value) property { jclinit(); @jcell_pathFactory = value; }
    

    PathCacheFactory@ getInstance()
    {
        return PathCacheFactory::pathFactory;
    }
}

