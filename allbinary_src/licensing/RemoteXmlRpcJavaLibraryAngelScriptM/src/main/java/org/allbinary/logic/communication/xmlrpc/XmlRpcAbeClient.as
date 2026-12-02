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
// package org.allbinary.logic.communication.xmlrpc

class XmlRpcAbeClient : JObjectBase
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings;
    string remoteMethod_XmlRpcAbeClient;
    AbeClientInformationInterface@ clientInfo_XmlRpcAbeClient;
    XmlRpcHandler@ client_XmlRpcAbeClient;
    int server_XmlRpcAbeClient;
    int start_XmlRpcAbeClient;
    int maxServers_XmlRpcAbeClient;
    bool isDone_XmlRpcAbeClient;
    string START_SERVER_XmlRpcAbeClient;
    string TRYING;
    string SEP;
    string CLIENT_INFO;
    string RESULT;
    string INVALID;
    string EXCEPTION_IN_CLIENT;
    string SERVER_REPORTED_ERROR;
    string UNKNOWN_ERROR;
    string TRYING_OTHER_SERVERS;
    string HOST_NOT_RESOLVED_MSG;
    string HOST_NOT_RESOLVED;
    MyRandomFactory@ myRandomFactory_XmlRpcAbeClient;

    // Java field initializers run after the super constructor
    void jfields_XmlRpcAbeClient()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings = CommonStrings::getInstance();
    
    
    @this.client_XmlRpcAbeClient = NullXmlRpcHandler::NULL_XML_RPC_HANDLER;
    
    
    
    
    this.START_SERVER_XmlRpcAbeClient = "Start With Server #";
    this.TRYING = "Trying Server #";
    this.SEP = CommonLabels::getInstance().COLON_SEP;
    this.CLIENT_INFO = "Client Info: \n";
    this.RESULT = CommonLabels::getInstance().RESULT_ + CommonSeps::getInstance().NEW_LINE;
    this.INVALID = "License data is Invalid Trying Other Servers";
    this.EXCEPTION_IN_CLIENT = "Exception in client";
    this.SERVER_REPORTED_ERROR = "Server reported error";
    this.UNKNOWN_ERROR = "Unknown License Retrieval Failure";
    this.TRYING_OTHER_SERVERS = "IOException Trying Other Servers";
    this.HOST_NOT_RESOLVED_MSG = "Not Trying Again Since Host Unresolved";
    this.HOST_NOT_RESOLVED = "Host is unresolved";
    @this.myRandomFactory_XmlRpcAbeClient = MyRandomFactory::getInstance();
    }
    

    XmlRpcAbeClient@ jinit_XmlRpcAbeClient(AbeClientInformationInterface@ clientInfo, string remoteMethod)
    {
        this.jfields_XmlRpcAbeClient();
        this.remoteMethod_XmlRpcAbeClient = remoteMethod;
        @this.clientInfo_XmlRpcAbeClient = clientInfo;
        if (clientInfo.getNumberOfLicenseServers() > 1) {
            this.maxServers_XmlRpcAbeClient = clientInfo.getNumberOfLicenseServers() - 2;
            this.start_XmlRpcAbeClient = this.myRandomFactory_XmlRpcAbeClient.getAbsoluteNextInt(this.maxServers_XmlRpcAbeClient) + 1;
        } else if (clientInfo.getNumberOfLicenseServers() == 1) {
            this.maxServers_XmlRpcAbeClient = 0;
            this.start_XmlRpcAbeClient = 0;
        }
        this.isDone_XmlRpcAbeClient = false;
        this.server_XmlRpcAbeClient = this.start_XmlRpcAbeClient;
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append(this.START_SERVER_XmlRpcAbeClient);
        stringBuffer.appendint(this.getServer());
        stringBuffer.append(this.SEP);
        stringBuffer.append(clientInfo.getLicenseServer(this.getServer()));
        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    JObject@ get(JObject@ anyType)
    {
        ForcedLogUtil::log(this.commonStrings.NOT_IMPLEMENTED, this);
        return NullUtil::getInstance().NULL_OBJECT;
    }
    

    JObject@ tryAnother(JObject@ anyType)
    {
        if (this.getServer() < this.getMaxServers()) {
            this.setServer(this.getServer() + 1);
        } else {
            this.setServer(0);
        }
        if (this.getServer() != this.getStart() && !this.isIsDone()) {
            return this.get(anyType);
        } else {
            this.setIsDone(true);
        }
        jthrow(Exception().jinit_Exception("Tried All Servers But Still Failed"));
        return null;
    }
    

    AbeClientInformationInterface@ getClientInfo()
    {
        return this.clientInfo_XmlRpcAbeClient;
    }
    

    XmlRpcHandler@ getClient()
    {
        return this.client_XmlRpcAbeClient;
    }
    

    void setClient(XmlRpcClient@ client)
    {
        @this.client_XmlRpcAbeClient = client;
    }
    

    int getServer()
    {
        return this.server_XmlRpcAbeClient;
    }
    

    void setServer(int server)
    {
        this.server_XmlRpcAbeClient = server;
    }
    

    int getStart()
    {
        return this.start_XmlRpcAbeClient;
    }
    

    void setStart(int start)
    {
        this.start_XmlRpcAbeClient = start;
    }
    

    int getMaxServers()
    {
        return this.maxServers_XmlRpcAbeClient;
    }
    

    void setMaxServers(int maxServers)
    {
        this.maxServers_XmlRpcAbeClient = maxServers;
    }
    

    bool isIsDone()
    {
        return this.isDone_XmlRpcAbeClient;
    }
    

    void setIsDone(bool isDone)
    {
        this.isDone_XmlRpcAbeClient = isDone;
    }
    

    string getRemoteMethod()
    {
        return this.remoteMethod_XmlRpcAbeClient;
    }
}

namespace XmlRpcAbeClient
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        jcell_isOnline = true;
    }

    bool jcell_isOnline;
    bool get_isOnline() property { jclinit(); return jcell_isOnline; }
    void set_isOnline(bool value) property { jclinit(); jcell_isOnline = value; }
}

