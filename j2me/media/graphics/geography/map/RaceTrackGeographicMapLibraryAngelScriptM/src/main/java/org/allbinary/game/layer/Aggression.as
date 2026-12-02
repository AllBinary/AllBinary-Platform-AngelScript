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
// package org.allbinary.game.layer

class Aggression : JObjectBase
{
    JInteger@ ram_Aggression;
    JInteger@ projectile_Aggression;
    JInteger@ drops_Aggression;

    // Java field initializers run after the super constructor
    void jfields_Aggression()
    {
    @this.ram_Aggression = SmallIntegerSingletonFactory::getInstance().getAt(0);
    @this.projectile_Aggression = SmallIntegerSingletonFactory::getInstance().getAt(0);
    @this.drops_Aggression = SmallIntegerSingletonFactory::getInstance().getAt(0);
    }
    

    Aggression@ jinit_Aggression(JInteger@ ram, JInteger@ projectile, JInteger@ drops)
    {
        this.jfields_Aggression();
        this.setRam(ram);
        this.setProjectile(projectile);
        this.setDrops(drops);
        return this;
    }
    

    JInteger@ getRam()
    {
        return this.ram_Aggression;
    }
    

    void setRam(JInteger@ ram)
    {
        @this.ram_Aggression = ram;
    }
    

    JInteger@ getProjectile()
    {
        return this.projectile_Aggression;
    }
    

    void setProjectile(JInteger@ projectile)
    {
        @this.projectile_Aggression = projectile;
    }
    

    JInteger@ getDrops()
    {
        return this.drops_Aggression;
    }
    

    void setDrops(JInteger@ drops)
    {
        @this.drops_Aggression = drops;
    }
}

