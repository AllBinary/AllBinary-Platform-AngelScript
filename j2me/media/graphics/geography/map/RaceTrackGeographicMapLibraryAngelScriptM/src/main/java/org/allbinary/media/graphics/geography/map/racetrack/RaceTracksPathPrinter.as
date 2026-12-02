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

class RaceTracksPathPrinter : JObjectBase
{

    RaceTracksPathPrinter@ jinit_RaceTracksPathPrinter()
    {
        return this;
    }
    

    void printPath(BasicArrayList@ list)
    {
        int size = list.size();
        for (int index = 0; index < size; index++) {
            JObject@ anyType = list.get(index);
            PreLogUtil::put(StringMaker().jinit_StringMaker().append("pathList.add(cellPositionFactory.getInstance").append(anyType.toString()).append(");").toString(), this, "printPath");
        }
    }
    

    void printPaths(BasicArrayList@ list)
    {
        int size = list.size();
        for (int index = 0; index < size; index++) {
            System::out_println(StringMaker().jinit_StringMaker().append(" Path ").appendint(index).append(CommonLabels::getInstance().COLON_SEP).toString());
            this.printPath(cast<BasicArrayList>(list.get(index)));
        }
    }
}

