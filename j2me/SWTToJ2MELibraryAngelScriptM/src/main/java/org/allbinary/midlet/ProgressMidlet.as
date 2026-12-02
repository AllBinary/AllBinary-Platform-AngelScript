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
// package org.allbinary.midlet

//SWTForJ2ME
class ProgressMidlet : AllBinaryMidlet
{
    // logUtil is the field of AllBinaryMidlet
    AbeClientInformationInterface@ abeClientInformation;

    // Java field initializers run after the super constructor
    void jfields_ProgressMidlet()
    {
    @this.logUtil = LogUtil::getInstance();
    
    }
    

    ProgressMidlet@ jinit_ProgressMidlet(ClientInformationFactory@ clientInformationFactory)
    {
        this.jinit_AllBinaryMidlet();
        this.jfields_ProgressMidlet();
        this.preInit();
        @this.abeClientInformation = clientInformationFactory.getInstance();
        return this;
    }
    

    void preInit()
    {
    }
    

    void exitProgress(bool isProgress)
    {
        Processor@ processor = MidletExitProcessorFactory::getInstance().getExitInstance(this);
        try {
            ThreadPool@ primaryThreadPool = PrimaryThreadPool::getInstance();
            Runnable@ runnable = ExitRunnable().jinit_ExitRunnable(this, processor, isProgress);
            primaryThreadPool.runTask(runnable);
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "exit", e);
            try {
                processor.process();
            } catch {
                Throwable@ jex1 = jcatch();
                if (cast<Exception>(jex1) !is null) {
                    Exception@ e2 = cast<Exception>(jex1);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "exit", e);
                }
                else { jthrow(jex1); }
            }
            }
            else { jthrow(jex0); }
        }
    }
}

