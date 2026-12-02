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
// package org.allbinary.media.graphics.geography.map.racetrack

class BasePathFindingInfoFactory : JObjectBase
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_BasePathFindingInfoFactory()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    BasePathFindingInfoFactory@ jinit_BasePathFindingInfoFactory()
    {
        this.jfields_BasePathFindingInfoFactory();
        return this;
    }
    

    void init(BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int[]@[]@ mapArray)
    {
        /* Java local class RaceTrackGeographicMapCellPositionFactoryInitVisitor is not converted */
        geographicMapInterface.getGeographicMapCellPositionFactory().visit(BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor().jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor(this, this, geographicMapInterface, pathFindingInfo, mapArray));
    }
    

    void addStartPathFindingNode(PathFindingInfo@ pathFindingInfo, GeographicMapCellPosition@ startGeographicMapCellPosition)
    {
        pathFindingInfo.addStartPathFindingNode(PathFindingNode().jinit_PathFindingNode(NullUtil::getInstance().NULL_OBJECT, startGeographicMapCellPosition));
    }
    

    void addEndPathFindingNode(PathFindingInfo@ pathFindingInfo, GeographicMapCellPosition@ endGeographicMapCellPosition)
    {
        pathFindingInfo.addEndPathFindingNode(PathFindingNode().jinit_PathFindingNode(NullUtil::getInstance().NULL_OBJECT, endGeographicMapCellPosition));
    }
    

    PathFindingInfo@ getInstancePathFindingInfo(BasicGeographicMap@ geographicMapInterface, int[]@[]@ graphArray)
    {
        jthrow(RuntimeException().jinit_RuntimeException());
        return null;
    }
}

class BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor : JObjectBase, GeographicMapCellPositionFactoryInitVisitorInterface
{
    BasePathFindingInfoFactory@ jouter_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor;
    int startLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor;
    int finishLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor;
    BasePathFindingInfoFactory@ pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor;
    BasicGeographicMap@ geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor;
    PathFindingInfo@ pathFindingInfo_RaceTrackGeographicMapCellPositionFactoryInitVisitor;
    int[]@[]@ mapArray_RaceTrackGeographicMapCellPositionFactoryInitVisitor;
            

            BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor@ jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor(BasePathFindingInfoFactory@ jouter, BasePathFindingInfoFactory@ pathFindingInfoFactory, BasicGeographicMap@ geographicMapInterface, PathFindingInfo@ pathFindingInfo, int[]@[]@ mapArray)
            {
                @this.jouter_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor = jouter;
                @this.pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor = pathFindingInfoFactory;
                @this.geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor = geographicMapInterface;
                @this.pathFindingInfo_RaceTrackGeographicMapCellPositionFactoryInitVisitor = pathFindingInfo;
                @this.mapArray_RaceTrackGeographicMapCellPositionFactoryInitVisitor = mapArray;
                GeographicMapCellTypeFactory@ raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory();
                this.startLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor = raceTrackGeographicMapCellTypeFactory.getStartType();
                this.finishLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor = raceTrackGeographicMapCellTypeFactory.getEndType();
                return this;
            }
            

            void visit(AllBinaryTiledLayer@ tiledLayer, GeographicMapCellPosition@ cellPosition)
            {
                int row = cellPosition.getRow();
                int column = cellPosition.getColumn();
                try {
                    int cellTypeId = this.mapArray_RaceTrackGeographicMapCellPositionFactoryInitVisitor[row][column];
                    int geographicCellType = this.geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor.getCellTypeFromMapCellTypeInt(cellTypeId);
                    if (geographicCellType == this.startLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor) {
                        this.pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.addStartPathFindingNode(this.pathFindingInfo_RaceTrackGeographicMapCellPositionFactoryInitVisitor, cellPosition);
                    }
                    if (geographicCellType == this.finishLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor) {
                        if (geographicCellType == this.startLineId_RaceTrackGeographicMapCellPositionFactoryInitVisitor) {
                            this.pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.addEndPathFindingNode(this.pathFindingInfo_RaceTrackGeographicMapCellPositionFactoryInitVisitor, this.geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor.getGeographicMapCellPositionFactoryInterface().getInstance(this.geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor, cellPosition.getColumn(), cellPosition.getRow(), tiledLayer.getColumns(), tiledLayer.getRows(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight()));
                        } else {
                            this.pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.addEndPathFindingNode(this.pathFindingInfo_RaceTrackGeographicMapCellPositionFactoryInitVisitor, cellPosition);
                        }
                    }
                    GeographicMapCellTypeFactory@ raceTrackGeographicMapCellTypeFactory = this.geographicMapInterface_RaceTrackGeographicMapCellPositionFactoryInitVisitor.getGeographicMapCellTypeFactory();
                    GeographicMapCellTypeFactory@ geographicMapCellTypeFactory = GeographicMapCellTypeFactory::getInstance();
                    if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory.get(geographicCellType))) {
                        RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance().track(cellPosition);
                    } else {
                    }
                } catch {
                    Throwable@ jex0 = jcatch();
                    if (cast<Exception>(jex0) !is null) {
                        Exception@ e = cast<Exception>(jex0);
                    CommonSeps@ commonSeps = CommonSeps::getInstance();
                    this.pathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.logUtil.put(StringMaker().jinit_StringMaker().append(commonSeps.BRACKET_OPEN).appendint(row).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(column).append("] in [").appendint(int(this.mapArray_RaceTrackGeographicMapCellPositionFactoryInitVisitor.length())).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(int(this.mapArray_RaceTrackGeographicMapCellPositionFactoryInitVisitor[0].length())).append(commonSeps.BRACKET_CLOSE).toString(), this, "visit", e);
                    jthrow(e);
                    }
                    else { jthrow(jex0); }
                }
            }
}

