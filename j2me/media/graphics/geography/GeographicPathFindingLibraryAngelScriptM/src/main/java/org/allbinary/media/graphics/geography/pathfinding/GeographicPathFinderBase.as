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

class GeographicPathFinderBase : JObjectBase
{
    CommonStrings@ commonStrings;

    // Java field initializers run after the super constructor
    void jfields_GeographicPathFinderBase()
    {
    @this.commonStrings = CommonStrings::getInstance();
    }

    GeographicPathFinderBase@ jinit_GeographicPathFinderBase()
    {
        this.jfields_GeographicPathFinderBase();
        return this;
    }
    

    BasicArrayList@ searchTotalPath(BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList, int totalPaths)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
    

    BasicArrayList@ searchTotalPathN(BasicArrayList@ startPathFindingNodeList, BasicArrayList@ endPathFindingNodeList, int totalPaths, MultipassState@ multipassState)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
}

namespace GeographicPathFinderBase
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE = GeographicPathFinderBase().jinit_GeographicPathFinderBase();
    }

    GeographicPathFinderBase@ jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE;
    GeographicPathFinderBase@ get_NULL_GEOGRAPHIC_PATH_FINDER_BASE() property { jclinit(); return jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE; }
    void set_NULL_GEOGRAPHIC_PATH_FINDER_BASE(GeographicPathFinderBase@ value) property { jclinit(); @jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE = value; }
}

