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
// package org.allbinary.game.media.graphics.geography.map.racetrack

class SimplePathFinderGraphVisitorFactory : PathFinderGraphVisitorFactoryBase
{
    int edgeMinimum_SimplePathFinderGraphVisitorFactory;
    int minPathWeight_SimplePathFinderGraphVisitorFactory;
    int maxPathWeight_SimplePathFinderGraphVisitorFactory;
    

    SimplePathFinderGraphVisitorFactory@ jinit_SimplePathFinderGraphVisitorFactory(int edgeMinimum, int minPathWeight, int maxPathWeight)
    {
        this.jinit_PathFinderGraphVisitorFactoryBase();
        this.edgeMinimum_SimplePathFinderGraphVisitorFactory = edgeMinimum;
        this.minPathWeight_SimplePathFinderGraphVisitorFactory = minPathWeight;
        this.maxPathWeight_SimplePathFinderGraphVisitorFactory = maxPathWeight;
        return this;
    }
    

    PathFinderGraphVisitorBase@ getInstance(BasicGeographicMap@ geographicMapInterface)
    {
        return BasePathFinderGraphVisitor().jinit_BasePathFinderGraphVisitor(geographicMapInterface, this.edgeMinimum_SimplePathFinderGraphVisitorFactory, this.minPathWeight_SimplePathFinderGraphVisitorFactory, this.maxPathWeight_SimplePathFinderGraphVisitorFactory);
    }
}

