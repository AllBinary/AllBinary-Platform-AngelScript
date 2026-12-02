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
// package org.allbinary.media.graphics.geography.map

class GeographicMapDirectionUtil : JObjectBase
{
    string MESSAGE_GeographicMapDirectionUtil;
    string ERROR_GeographicMapDirectionUtil;
    string EQUAL_GeographicMapDirectionUtil;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapDirectionUtil()
    {
    this.MESSAGE_GeographicMapDirectionUtil = "Cell Position should have been cached!!!";
    this.ERROR_GeographicMapDirectionUtil = "Error: ";
    this.EQUAL_GeographicMapDirectionUtil = " == ";
    }
    

    GeographicMapDirectionUtil@ jinit_GeographicMapDirectionUtil()
    {
        this.jfields_GeographicMapDirectionUtil();
        return this;
    }
    

    Direction@ getDirectionFromCellPositionToAdjacentCellPosition(GeographicMapCellPosition@ fromGeographicMapCellPosition, GeographicMapCellPosition@ toGeographicMapCellPosition)
    {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory@ directionFactory = DirectionFactory::getInstance();
        if (fromColumn - 1 == goColumn) {
            return directionFactory.LEFT;
        } else if (fromColumn + 1 == goColumn) {
            return directionFactory.RIGHT;
        } else if (fromRow - 1 == goRow) {
            return directionFactory.UP;
        } else if (fromRow + 1 == goRow) {
            return directionFactory.DOWN;
        } else if (fromGeographicMapCellPosition is toGeographicMapCellPosition) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow && fromColumn == goColumn) {
            jthrow(Exception().jinit_Exception(this.MESSAGE_GeographicMapDirectionUtil));
        }
        return directionFactory.NOT_BORDERED_WITH;
    }
    

    Direction@ getEightDirectionFromCellPositionToAdjacentCellPosition(GeographicMapCellPosition@ fromGeographicMapCellPosition, GeographicMapCellPosition@ toGeographicMapCellPosition)
    {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory@ directionFactory = DirectionFactory::getInstance();
        if (fromRow == goRow) {
            if (fromColumn - 1 == goColumn) {
                return directionFactory.LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.RIGHT;
            }
        } else if (fromRow - 1 == goRow) {
            if (fromColumn == goColumn) {
                return directionFactory.UP;
            }
            if (fromColumn - 1 == goColumn) {
                return directionFactory.UP_LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.UP_RIGHT;
            }
        } else if (fromRow + 1 == goRow) {
            if (fromColumn == goColumn) {
                return directionFactory.DOWN;
            }
            if (fromColumn - 1 == goColumn) {
                return directionFactory.DOWN_LEFT;
            } else if (fromColumn + 1 == goColumn) {
                return directionFactory.DOWN_RIGHT;
            }
        } else if (fromGeographicMapCellPosition is toGeographicMapCellPosition) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow && fromColumn == goColumn) {
            jthrow(Exception().jinit_Exception(this.MESSAGE_GeographicMapDirectionUtil));
        }
        return directionFactory.NOT_BORDERED_WITH;
    }
    

    Direction@ getDirectionFromCellPositionToCellPosition(GeographicMapCellPosition@ fromGeographicMapCellPosition, GeographicMapCellPosition@ toGeographicMapCellPosition)
    {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory@ directionFactory = DirectionFactory::getInstance();
        if (fromColumn > goColumn) {
            return directionFactory.LEFT;
        } else if (fromColumn < goColumn) {
            return directionFactory.RIGHT;
        } else if (fromRow > goRow) {
            return directionFactory.UP;
        } else if (fromRow < goRow) {
            return directionFactory.DOWN;
        }
        StringMaker@ stringMaker = StringMaker().jinit_StringMaker();
        string string_ = stringMaker.append(CellPosition::toStringCellPosition(fromGeographicMapCellPosition)).append(" == ").append(CellPosition::toStringCellPosition(toGeographicMapCellPosition)).toString();
        stringMaker.delete(0, stringMaker.length());
        jthrow(Exception().jinit_Exception(stringMaker.append("Error: ").append(string_).toString()));
        return null;
    }
    

    Direction@ getEightDirectionFromCellPositionToCellPosition(GeographicMapCellPosition@ fromGeographicMapCellPosition, GeographicMapCellPosition@ toGeographicMapCellPosition)
    {
        int fromColumn = fromGeographicMapCellPosition.getColumn();
        int fromRow = fromGeographicMapCellPosition.getRow();
        int goColumn = toGeographicMapCellPosition.getColumn();
        int goRow = toGeographicMapCellPosition.getRow();
        DirectionFactory@ directionFactory = DirectionFactory::getInstance();
        if (fromGeographicMapCellPosition is toGeographicMapCellPosition) {
            return directionFactory.NO_DIRECTION;
        } else if (fromRow == goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.RIGHT;
            }
        } else if (fromRow > goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.UP_LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.UP_RIGHT;
            } else if (fromColumn == goColumn) {
                return directionFactory.UP;
            }
        } else if (fromRow < goRow) {
            if (fromColumn > goColumn) {
                return directionFactory.DOWN_LEFT;
            } else if (fromColumn < goColumn) {
                return directionFactory.DOWN_RIGHT;
            } else if (fromColumn == goColumn) {
                return directionFactory.DOWN;
            }
        }
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(this.ERROR_GeographicMapDirectionUtil);
        stringBuffer.append(CellPosition::toStringCellPosition(fromGeographicMapCellPosition));
        stringBuffer.append(this.EQUAL_GeographicMapDirectionUtil);
        stringBuffer.append(CellPosition::toStringCellPosition(toGeographicMapCellPosition));
        jthrow(Exception().jinit_Exception(stringBuffer.toString()));
        return null;
    }
}

namespace GeographicMapDirectionUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GeographicMapDirectionUtil().jinit_GeographicMapDirectionUtil();
    }

    GeographicMapDirectionUtil@ jcell_instance;
    GeographicMapDirectionUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GeographicMapDirectionUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    GeographicMapDirectionUtil@ getInstance()
    {
        return GeographicMapDirectionUtil::instance;
    }
}

