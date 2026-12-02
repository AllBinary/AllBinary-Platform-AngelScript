// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding

class BasicGeographicMapExtractedPathsCacheFactory : BaseBasicArrayListCache
{
    int maxConcurrentPaths_BasicGeographicMapExtractedPathsCacheFactory;
    int maxPaths_BasicGeographicMapExtractedPathsCacheFactory;
    

    BasicGeographicMapExtractedPathsCacheFactory@ jinit_BasicGeographicMapExtractedPathsCacheFactory()
    {
        this.jinit_BaseBasicArrayListCache();
        return this;
    }
    

    void init(int maxConcurrentPaths, int maxPaths)
    {
        if (maxConcurrentPaths != this.maxConcurrentPaths_BasicGeographicMapExtractedPathsCacheFactory) {
            for (int index = maxConcurrentPaths; index >= this.maxConcurrentPaths_BasicGeographicMapExtractedPathsCacheFactory; index--) {
                this.list.add(BasicArrayListS().jinit_BasicArrayListS(maxPaths));
            }
            this.maxConcurrentPaths_BasicGeographicMapExtractedPathsCacheFactory = maxConcurrentPaths;
        }
        this.maxPaths_BasicGeographicMapExtractedPathsCacheFactory = maxPaths;
    }
    

    BasicArrayList@ getPaths()
    {
        if (this.list.size() > 0) {
            return cast<BasicArrayList>(this.list.removeAt(0));
        } else {
            return BasicArrayListS().jinit_BasicArrayListS(this.maxPaths_BasicGeographicMapExtractedPathsCacheFactory);
        }
        return null;
    }
    

    void release(BasicArrayList@ list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            BasicGeographicMapExtractedPathCacheFactory::getInstance().release(cast<BasicArrayList>(list.get(index)));
        }
        list.clear();
        this.list.add(list);
    }
}

namespace BasicGeographicMapExtractedPathsCacheFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = BasicGeographicMapExtractedPathsCacheFactory().jinit_BasicGeographicMapExtractedPathsCacheFactory();
    }

    BasicGeographicMapExtractedPathsCacheFactory@ jcell_instance;
    BasicGeographicMapExtractedPathsCacheFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(BasicGeographicMapExtractedPathsCacheFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    BasicGeographicMapExtractedPathsCacheFactory@ getInstance()
    {
        return BasicGeographicMapExtractedPathsCacheFactory::instance;
    }
}

