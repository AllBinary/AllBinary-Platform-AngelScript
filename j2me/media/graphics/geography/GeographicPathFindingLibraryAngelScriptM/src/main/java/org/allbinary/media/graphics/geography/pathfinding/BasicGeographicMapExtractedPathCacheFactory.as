// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding

class BasicGeographicMapExtractedPathCacheFactory : BaseBasicArrayListCache
{
    int maxConcurrentPaths_BasicGeographicMapExtractedPathCacheFactory;
    int maxPaths_BasicGeographicMapExtractedPathCacheFactory;
    

    BasicGeographicMapExtractedPathCacheFactory@ jinit_BasicGeographicMapExtractedPathCacheFactory()
    {
        this.jinit_BaseBasicArrayListCache();
        return this;
    }
    

    void init(int maxConcurrentPaths, int maxPaths)
    {
        if (maxConcurrentPaths != this.maxConcurrentPaths_BasicGeographicMapExtractedPathCacheFactory) {
            for (int index = maxConcurrentPaths; index >= this.maxConcurrentPaths_BasicGeographicMapExtractedPathCacheFactory; index--) {
                this.list.add(BasicArrayListS().jinit_BasicArrayListS(maxPaths));
            }
            this.maxConcurrentPaths_BasicGeographicMapExtractedPathCacheFactory = maxConcurrentPaths;
        }
        this.maxPaths_BasicGeographicMapExtractedPathCacheFactory = maxPaths;
    }
    

    BasicArrayList@ getPath()
    {
        if (this.list.size() > 0) {
            return cast<BasicArrayList>(this.list.removeAt(0));
        } else {
            return BasicArrayListS().jinit_BasicArrayListS(this.maxPaths_BasicGeographicMapExtractedPathCacheFactory);
        }
        return null;
    }
    

    void release(BasicArrayList@ list)
    {
        list.clear();
        this.list.add(list);
    }
}

namespace BasicGeographicMapExtractedPathCacheFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = BasicGeographicMapExtractedPathCacheFactory().jinit_BasicGeographicMapExtractedPathCacheFactory();
    }

    BasicGeographicMapExtractedPathCacheFactory@ jcell_instance;
    BasicGeographicMapExtractedPathCacheFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(BasicGeographicMapExtractedPathCacheFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    BasicGeographicMapExtractedPathCacheFactory@ getInstance()
    {
        return BasicGeographicMapExtractedPathCacheFactory::instance;
    }
}

