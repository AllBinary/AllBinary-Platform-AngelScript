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

class GeographicMapCellHistory : JObjectBase, UpdateMyFontInterface
{
    LogUtil@ logUtil;
    BooleanFactory@ booleanFactory_GeographicMapCellHistory;
    BasicArrayList@ list_GeographicMapCellHistory;
    BasicArrayList@ visitedList_GeographicMapCellHistory;
    string MISSED_INFO_GeographicMapCellHistory;
    Animation@ animation_GeographicMapCellHistory;
    MyFontProcessor@ myFontProcessor_GeographicMapCellHistory;
    int totalVisited_GeographicMapCellHistory;
    int halfWidth_GeographicMapCellHistory;
    int fontHeight_GeographicMapCellHistory;
    int RED_GeographicMapCellHistory;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapCellHistory()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.booleanFactory_GeographicMapCellHistory = BooleanFactory::getInstance();
    
    
    this.MISSED_INFO_GeographicMapCellHistory = "Missed";
    @this.animation_GeographicMapCellHistory = TextAnimation().jinit_TextAnimation(this.MISSED_INFO_GeographicMapCellHistory, AnimationBehavior::getInstance());
    @this.myFontProcessor_GeographicMapCellHistory = UpdateMyFontProcessor().jinit_UpdateMyFontProcessor(this);
    
    this.halfWidth_GeographicMapCellHistory = 0;
    this.fontHeight_GeographicMapCellHistory = 0;
    this.RED_GeographicMapCellHistory = BasicColorFactory::getInstance().RED.intValue();
    }
    

    GeographicMapCellHistory@ jinit_GeographicMapCellHistory()
    {
        this.jfields_GeographicMapCellHistory();
        @this.list_GeographicMapCellHistory = BasicArrayListD().jinit_BasicArrayListD();
        @this.visitedList_GeographicMapCellHistory = BasicArrayListD().jinit_BasicArrayListD();
        this.init();
        return this;
    }
    

    void updateMeasurement(Graphics@ graphics)
    {
        Font@ font = graphics.getFont();
        this.fontHeight_GeographicMapCellHistory = font.getHeight();
        @this.myFontProcessor_GeographicMapCellHistory = MyFontProcessor::getInstance();
    }
    

    int getTotalVisited()
    {
        return this.totalVisited_GeographicMapCellHistory;
    }
    

    int getTotalNotVisited()
    {
        return this.getSize() - this.totalVisited_GeographicMapCellHistory;
    }
    

    int getSize()
    {
        return this.list_GeographicMapCellHistory.size();
    }
    

    void trackAll(BasicArrayList@ list)
    {
        int size = list.size();
        this.list_GeographicMapCellHistory.ensureCapacity(size);
        this.visitedList_GeographicMapCellHistory.ensureCapacity(size);
        GeographicMapCellPosition@ geographicMapCellPosition;
        for (int index = 0; index < size; index++) {
            @geographicMapCellPosition = cast<GeographicMapCellPosition>(list.get(index));
            this.track(geographicMapCellPosition);
        }
    }
    

    void track(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        if (!this.list_GeographicMapCellHistory.contains(geographicMapCellPosition)) {
            this.list_GeographicMapCellHistory.add(geographicMapCellPosition);
            this.visitedList_GeographicMapCellHistory.add(this.booleanFactory_GeographicMapCellHistory.FALSE);
        }
    }
    

    BasicArrayList@ getTracked()
    {
        return this.list_GeographicMapCellHistory;
    }
    

    BasicArrayList@ getVisited()
    {
        return this.visitedList_GeographicMapCellHistory;
    }
    

    GeographicMapCellPosition@ getAfterIfNotLast(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        BasicArrayList@ localList = this.list_GeographicMapCellHistory;
        int index = localList.indexOf(geographicMapCellPosition);
        if (localList.size() > index + 1) {
            return cast<GeographicMapCellPosition>(localList.get(index + 1));
        }
        return geographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getFirstUnvisited()
    {
        BasicArrayList@ localList = this.list_GeographicMapCellHistory;
        BasicArrayList@ localVisitedList = this.visitedList_GeographicMapCellHistory;
        int size = localVisitedList.size();
        JBoolean@ value;
        for (int index = 0; index < size; index++) {
            @value = cast<JBoolean>(this.visitedList_GeographicMapCellHistory.get(index));
            if (value is this.booleanFactory_GeographicMapCellHistory.FALSE) {
                return cast<GeographicMapCellPosition>(localList.get(index));
            }
        }
        return cast<GeographicMapCellPosition>(localList.get(0));
    }
    

    int getFirstUnvisitedIndex()
    {
        BasicArrayList@ localVisitedList = this.visitedList_GeographicMapCellHistory;
        int size = localVisitedList.size();
        JBoolean@ value;
        for (int index = 0; index < size; index++) {
            @value = cast<JBoolean>(this.visitedList_GeographicMapCellHistory.get(index));
            if (value is this.booleanFactory_GeographicMapCellHistory.FALSE) {
                return index;
            }
        }
        return 0;
    }
    

    BasicArrayList@ getInPathButNotTracked(BasicArrayList@ pathList)
    {
        BasicArrayList@ inPathButNotTrackedList = BasicArrayListD().jinit_BasicArrayListD();
        BasicArrayList@ localList = this.list_GeographicMapCellHistory;
        int size = pathList.size();
        GeographicMapCellPosition@ geographicMapCellPosition;
        for (int index = 0; index < size; index++) {
            @geographicMapCellPosition = cast<GeographicMapCellPosition>(pathList.get(index));
            if (!localList.contains(geographicMapCellPosition)) {
                inPathButNotTrackedList.add(geographicMapCellPosition);
            }
        }
        return inPathButNotTrackedList;
    }
    

    bool isVisited(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        int index = this.list_GeographicMapCellHistory.indexOf(geographicMapCellPosition);
        if (index != -1) {
            JBoolean@ value = cast<JBoolean>(this.visitedList_GeographicMapCellHistory.get(index));
            if (value is this.booleanFactory_GeographicMapCellHistory.TRUE) {
                return true;
            }
        } else {
        }
        return false;
    }
    

    bool visit(GeographicMapCellPosition@ geographicMapCellPosition)
    {
        int index = this.list_GeographicMapCellHistory.indexOf(geographicMapCellPosition);
        JBoolean@ value;
        if (index != -1) {
            @value = cast<JBoolean>(this.visitedList_GeographicMapCellHistory.get(index));
            JBoolean@ TRUE = this.booleanFactory_GeographicMapCellHistory.TRUE;
            if (value !is TRUE) {
                this.visitedList_GeographicMapCellHistory.set(index, TRUE);
                this.totalVisited_GeographicMapCellHistory++;
                return true;
            }
        } else {
        }
        return false;
    }
    

    bool isAllVisited()
    {
        if (this.totalVisited_GeographicMapCellHistory == this.getSize() - 1) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isAllVisited2()
    {
        if (this.totalVisited_GeographicMapCellHistory == this.getSize()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isPortionVisited(BasicDecimal@ basicDecimal)
    {
        int size = this.getSize();
        int numberRequired = (size << basicDecimal.getScaledFactor()) / int(basicDecimal.getUnscaled());
        int numberNotVisited = this.getSize() - 1 - this.totalVisited_GeographicMapCellHistory;
        if (size - numberNotVisited > numberRequired) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void reset()
    {
        BasicArrayList@ localVisitedList = this.visitedList_GeographicMapCellHistory;
        JBoolean@ localFalseBoolean = this.booleanFactory_GeographicMapCellHistory.FALSE;
        int size = localVisitedList.size();
        for (int index = size - 1; index >= 0; index--) {
            localVisitedList.set(index, localFalseBoolean);
        }
        this.totalVisited_GeographicMapCellHistory = 0;
    }
    

    void paintNotVisitedRelativeToPoint(Graphics@ graphics, AllBinaryTiledLayer@ tiledLayer, GPoint@ point)
    {
        int x = point.getX() - tiledLayer.getXP();
        int y = point.getY() - tiledLayer.getYP();
        if (this.halfWidth_GeographicMapCellHistory == 0) {
            this.halfWidth_GeographicMapCellHistory = (graphics.getFont().stringWidth(this.MISSED_INFO_GeographicMapCellHistory) >>> 1);
        }
        int height = 2 * this.fontHeight_GeographicMapCellHistory;
        this.animation_GeographicMapCellHistory.paintXY(graphics, x + this.halfWidth_GeographicMapCellHistory, y + (height));
    }
    

    void paintNotVisited(Graphics@ graphics, BasicGeographicMap@ geographicMapInterface)
    {
        try {
            this.myFontProcessor_GeographicMapCellHistory.process(graphics);
            graphics.setColor(this.RED_GeographicMapCellHistory);
            BasicArrayList@ localVisitedList = this.visitedList_GeographicMapCellHistory;
            int size = localVisitedList.size();
            GeographicMapCellPosition@ geographicMapCellPosition;
            JBoolean@ isCellVisitedBoolean;
            for (int index = size; --index >= 0; ) {
                @geographicMapCellPosition = cast<GeographicMapCellPosition>(this.list_GeographicMapCellHistory.get(index));
                @isCellVisitedBoolean = cast<JBoolean>(localVisitedList.get(index));
                if (!isCellVisitedBoolean.booleanValue()) {
                    this.paintNotVisitedRelativeToPoint(graphics, geographicMapInterface.getAllBinaryTiledLayer(), geographicMapCellPosition.getPoint());
                }
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "paintNotVisited", e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void init()
    {
        this.list_GeographicMapCellHistory.clear();
        this.visitedList_GeographicMapCellHistory.clear();
        this.totalVisited_GeographicMapCellHistory = 0;
    }
}

namespace GeographicMapCellHistory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = array<GeographicMapCellHistory@>(0);
    }

    GeographicMapCellHistory@[]@ jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY;
    GeographicMapCellHistory@[]@ get_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY() property { jclinit(); return jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY; }
    void set_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(GeographicMapCellHistory@[]@ value) property { jclinit(); @jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = value; }
}

