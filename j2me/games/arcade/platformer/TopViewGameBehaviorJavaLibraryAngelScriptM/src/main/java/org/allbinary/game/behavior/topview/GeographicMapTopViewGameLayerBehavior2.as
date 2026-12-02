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

class GeographicMapTopViewGameLayerBehavior2 : GeographicMapTopViewLayerBehavior
{
    GravityUtil@ gravityUtil_GeographicMapTopViewGameLayerBehavior2;
    MultiGeographicMapBehavior@ geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2;
    bool autoStepBlocks_GeographicMapTopViewGameLayerBehavior2;
    int offsetY_GeographicMapTopViewGameLayerBehavior2;
    GeographicMapCellPosition@ previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior2;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapTopViewGameLayerBehavior2()
    {
    @this.gravityUtil_GeographicMapTopViewGameLayerBehavior2 = GravityUtil::getInstance();
    @this.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2 = MultiGeographicMapBehavior().jinit_MultiGeographicMapBehavior();
    
    
    @this.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior2 = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    GeographicMapTopViewGameLayerBehavior2@ jinit_GeographicMapTopViewGameLayerBehavior2(int maxGravityActionIndex, bool autoStepBlocks, int offsetY)
    {
        this.jinit_GeographicMapTopViewLayerBehavior(maxGravityActionIndex);
        this.jfields_GeographicMapTopViewGameLayerBehavior2();
        this.autoStepBlocks_GeographicMapTopViewGameLayerBehavior2 = autoStepBlocks;
        this.offsetY_GeographicMapTopViewGameLayerBehavior2 = offsetY;
        return this;
    }
    

    void gravity(VelocityProperties@ velocityProperties, BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            this.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                this.gravityUtil_GeographicMapTopViewGameLayerBehavior2.process(velocityProperties, this.gravityUtil_GeographicMapTopViewGameLayerBehavior2.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravity();
            } else {
            }
        }
    }
    

    GeographicMapCellPosition@ getPositionTopLeft(BasicGeographicMap@[]@ geographicMapInterfaceArray, AllBinaryLayer@ layer, int x, int y)
    {
        int xCellPosition = layer.getXP() + -x;
        int yCellPosition = layer.getYP() + -y;
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition@ getPositionTopRight(BasicGeographicMap@[]@ geographicMapInterfaceArray, AllBinaryLayer@ layer, int x, int y)
    {
        int xCellPosition = layer.getXP() + -x + layer.getWidth();
        int yCellPosition = layer.getYP() + -y;
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition@ getPositionBottomLeft(BasicGeographicMap@[]@ geographicMapInterfaceArray, AllBinaryLayer@ layer, int x, int y)
    {
        int xCellPosition = layer.getXP() + -x;
        int yCellPosition = layer.getYP() + -y + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition@ getPositionBottomRight(BasicGeographicMap@[]@ geographicMapInterfaceArray, AllBinaryLayer@ layer, int x, int y)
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
        GeographicMapCellPosition@ geographicMapCellPosition = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        GeographicMapCellPosition@ topLeftGeographicMapCellPosition = this.getPositionTopLeft(geographicMapInterfaceArray, layer, x, y);
        @geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topLeftGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        GeographicMapCellPosition@ topRightGeographicMapCellPosition = this.getPositionTopRight(geographicMapInterfaceArray, layer, x, y);
        @geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topRightGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        GeographicMapCellPosition@ bottomLeftGeographicMapCellPosition = this.getPositionBottomLeft(geographicMapInterfaceArray, layer, x, y);
        @geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomLeftGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        GeographicMapCellPosition@ bottomRightGeographicMapCellPosition = this.getPositionBottomRight(geographicMapInterfaceArray, layer, x, y);
        @geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomRightGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
        } else {
        }
        return geographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getGeographicMapCellPositionIfNotSolidBlockOrOffMap(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, GeographicMapCellPosition@ geographicMapCellPosition, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition@ possibleStepGeographicMapCellPosition = geographicMapCellPosition;
            AllBinaryTiledLayer@ tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer();
            if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                this.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
                bool hasOffMap = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray);
                if (hasSolidBlock || hasOffMap) {
                    @this.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior2 = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                } else {
                    @this.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior2 = possibleStepGeographicMapCellPosition;
                    return possibleStepGeographicMapCellPosition;
                }
            }
        } else {
        }
        @this.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior2 = SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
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
            this.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks_GeographicMapTopViewGameLayerBehavior2) {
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
            this.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks_GeographicMapTopViewGameLayerBehavior2) {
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

