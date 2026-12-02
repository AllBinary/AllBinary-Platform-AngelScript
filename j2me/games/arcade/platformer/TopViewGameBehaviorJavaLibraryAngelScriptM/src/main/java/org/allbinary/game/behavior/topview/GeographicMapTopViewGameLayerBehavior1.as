/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

class GeographicMapTopViewGameLayerBehavior1 : GeographicMapTopViewLayerBehavior
{
    LogUtil@ logUtil;
    GravityUtil@ gravityUtil_GeographicMapTopViewGameLayerBehavior1;
    MultiGeographicMapBehavior@ geographicMapBehavior_GeographicMapTopViewGameLayerBehavior1;
    bool autoStepBlocks_GeographicMapTopViewGameLayerBehavior1;
    int offsetY_GeographicMapTopViewGameLayerBehavior1;
    GeographicMapCellPosition@ previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior1;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapTopViewGameLayerBehavior1()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.gravityUtil_GeographicMapTopViewGameLayerBehavior1 = GravityUtil::getInstance();
    @this.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior1 = MultiGeographicMapBehavior().jinit_MultiGeographicMapBehavior();
    
    
    @this.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior1 = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    GeographicMapTopViewGameLayerBehavior1@ jinit_GeographicMapTopViewGameLayerBehavior1(int maxGravityActionIndex, bool autoStepBlocks, int offsetY)
    {
        this.jinit_GeographicMapTopViewLayerBehavior(maxGravityActionIndex);
        this.jfields_GeographicMapTopViewGameLayerBehavior1();
        this.autoStepBlocks_GeographicMapTopViewGameLayerBehavior1 = autoStepBlocks;
        this.offsetY_GeographicMapTopViewGameLayerBehavior1 = offsetY;
        return this;
    }
    

    void gravity(VelocityProperties@ velocityProperties, BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            this.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior1.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                this.gravityUtil_GeographicMapTopViewGameLayerBehavior1.process(velocityProperties, this.gravityUtil_GeographicMapTopViewGameLayerBehavior1.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravity();
            } else {
            }
        }
    }
    

    GeographicMapCellPosition@ getPosition(BasicGeographicMap@[]@ geographicMapInterfaceArray, AllBinaryLayer@ layer, int x, int y)
    {
        int xCellPosition = layer.getXP() + -x + layer.getWidth();
        int yCellPosition = layer.getYP() + -y + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition@ getLeftPosition(BasicGeographicMap@[]@ geographicMapInterfaceArray, AllBinaryLayer@ layer)
    {
        int xCellPosition = layer.getXP();
        int yCellPosition = layer.getYP() + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition@ getRightPosition(BasicGeographicMap@[]@ geographicMapInterfaceArray, AllBinaryLayer@ layer)
    {
        int xCellPosition = layer.getXP() + layer.getWidth();
        int yCellPosition = layer.getYP() + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition@ getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer, int x, int y)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.getPosition(geographicMapInterfaceArray, layer, x, y);
        if (this.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior1 !is geographicMapCellPosition && geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition@ possibleStepGeographicMapCellPosition = geographicMapCellPosition;
            AllBinaryTiledLayer@ tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer();
            if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                this.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior1.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
                if (hasSolidBlock) {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                    @this.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior1 = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                } else {
                    @this.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior1 = possibleStepGeographicMapCellPosition;
                    return possibleStepGeographicMapCellPosition;
                }
            }
        }
        @this.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior1 = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    void moveAndLand(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, GeographicMapCellPosition@ geographicMapCellPosition, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer, int x, int y)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            TopViewCharacterInterface@ topViewCharacterInterface = (cast<TopViewCharacterInterface>(layer));
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }
    

    bool move(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer, int x, int y)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    void left(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition@ possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior1.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks_GeographicMapTopViewGameLayerBehavior1) {
                    TopViewCharacterInterface@ topViewCharacterInterface = (cast<TopViewCharacterInterface>(layer));
                    topViewCharacterInterface.leftp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                TopViewCharacterInterface@ topViewCharacterInterface = (cast<TopViewCharacterInterface>(layer));
                topViewCharacterInterface.leftp();
            }
        }
    }
    

    void right(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition@ possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior1.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks_GeographicMapTopViewGameLayerBehavior1) {
                    TopViewCharacterInterface@ topViewCharacterInterface = (cast<TopViewCharacterInterface>(layer));
                    topViewCharacterInterface.rightp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                TopViewCharacterInterface@ topViewCharacterInterface = (cast<TopViewCharacterInterface>(layer));
                topViewCharacterInterface.rightp();
            }
        }
    }
}

