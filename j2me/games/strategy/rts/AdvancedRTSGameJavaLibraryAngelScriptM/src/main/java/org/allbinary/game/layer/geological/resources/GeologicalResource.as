/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.geological.resources

class GeologicalResource : JObjectBase
{
    int total_GeologicalResource;
    int initTotal_GeologicalResource;
    

    GeologicalResource@ jinit_GeologicalResource(int initTotal)
    {
        this.initTotal_GeologicalResource = initTotal;
        this.init();
        return this;
    }
    

    void init()
    {
        this.setTotal(this.initTotal_GeologicalResource);
    }
    

    void add(int value)
    {
        int max = Integer::MAX_VALUE;
        if (this.getTotal() + value > max) {
            this.setTotal(max);
        } else {
            this.setTotal(this.getTotal() + value);
        }
    }
    

    void remove(int value)
    {
        if (this.getTotal() - value < 0) {
            this.setTotal(0);
        } else {
            this.setTotal(this.getTotal() - value);
        }
    }
    

    int getTotal()
    {
        return this.total_GeologicalResource;
    }
    

    void setTotal(int total)
    {
        this.total_GeologicalResource = total;
    }
}

