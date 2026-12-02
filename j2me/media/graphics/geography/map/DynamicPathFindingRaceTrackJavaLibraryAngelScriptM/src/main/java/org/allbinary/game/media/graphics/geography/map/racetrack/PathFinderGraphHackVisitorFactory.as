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

class PathFinderGraphHackVisitorFactory : PathFinderGraphVisitorFactoryBase
{
    int edgeMinimum_PathFinderGraphHackVisitorFactory;
    int minPathWeight_PathFinderGraphHackVisitorFactory;
    int maxPathWeight_PathFinderGraphHackVisitorFactory;
    

    PathFinderGraphHackVisitorFactory@ jinit_PathFinderGraphHackVisitorFactory(int edgeMinimum, int minPathWeight, int maxPathWeight)
    {
        this.jinit_PathFinderGraphVisitorFactoryBase();
        this.edgeMinimum_PathFinderGraphHackVisitorFactory = edgeMinimum;
        this.minPathWeight_PathFinderGraphHackVisitorFactory = minPathWeight;
        this.maxPathWeight_PathFinderGraphHackVisitorFactory = maxPathWeight;
        return this;
    }
    

    PathFinderGraphVisitorBase@ getInstance(BasicGeographicMap@ geographicMapInterface)
    {
        return PathFinderGraphHackVisitor().jinit_PathFinderGraphHackVisitor(geographicMapInterface, this.edgeMinimum_PathFinderGraphHackVisitorFactory, this.minPathWeight_PathFinderGraphHackVisitorFactory, this.maxPathWeight_PathFinderGraphHackVisitorFactory);
    }
}

