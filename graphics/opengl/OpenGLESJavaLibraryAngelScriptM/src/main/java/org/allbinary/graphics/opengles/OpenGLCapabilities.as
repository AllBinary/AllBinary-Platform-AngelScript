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
// package org.allbinary.graphics.opengles

class OpenGLCapabilities : JObjectBase
{
    LogUtil@ logUtil;
    bool CUSTOM_GL_SURFACE_VIEW;
    StringUtil@ stringUtil_OpenGLCapabilities;
    bool initialized_OpenGLCapabilities;
    string glVersionString_OpenGLCapabilities;
    string glShaderVersionString_OpenGLCapabilities;
    int shaderVersion;
    string glRenderer_OpenGLCapabilities;
    string glVendor_OpenGLCapabilities;
    string glExtensions_OpenGLCapabilities;
    bool possiblyAccelerated_OpenGLCapabilities;
    string acceleratedString_OpenGLCapabilities;
    int maxTextureSize;
    string VERSION_1_0;
    string VERSION_1_1;
    string VERSION_2_0;
    string VERSION_3_0;
    string VERSION_3_1;
    string VERSION_3_2;
    string VERSION_HIGHER_THAN_EXISTS;
    string VERSION_UNK;
    string GL_EXT_GPU_SHADER_100;
    string GL_EXT_GPU_SHADER4;
    string glVersion_OpenGLCapabilities;
    string glInstanceVersion;
    bool glExtensionDrawTexture_OpenGLCapabilities;
    bool glThreedDrawTexture_OpenGLCapabilities;
    bool glExtensionGPUShader4_OpenGLCapabilities;
    bool glExtensionGPUShader100_OpenGLCapabilities;
    bool vertexBufferObjectSupport_OpenGLCapabilities;

    // Java field initializers run after the super constructor
    void jfields_OpenGLCapabilities()
    {
    @this.logUtil = LogUtil::getInstance();
    this.CUSTOM_GL_SURFACE_VIEW = true;
    @this.stringUtil_OpenGLCapabilities = StringUtil::getInstance();
    this.initialized_OpenGLCapabilities = false;
    this.glVersionString_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
    this.glShaderVersionString_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
    this.shaderVersion = 0;
    this.glRenderer_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
    this.glVendor_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
    this.glExtensions_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
    
    this.acceleratedString_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
    this.maxTextureSize = 64;
    this.VERSION_1_0 = "1.0";
    this.VERSION_1_1 = "1.1";
    this.VERSION_2_0 = "2.0";
    this.VERSION_3_0 = "3.0";
    this.VERSION_3_1 = "3.1";
    this.VERSION_3_2 = "3.2";
    this.VERSION_HIGHER_THAN_EXISTS = "999.999";
    this.VERSION_UNK = "Unk";
    this.GL_EXT_GPU_SHADER_100 = "GL_ARB_shading_language_100";
    this.GL_EXT_GPU_SHADER4 = "GL_EXT_gpu_shader4";
    this.glVersion_OpenGLCapabilities = this.glVersionString_OpenGLCapabilities;
    this.glInstanceVersion = this.VERSION_UNK;
    
    
    
    
    
    }
    

    OpenGLCapabilities@ jinit_OpenGLCapabilities()
    {
        this.jfields_OpenGLCapabilities();
        return this;
    }
    

    bool isInitialized()
    {
        return this.initialized_OpenGLCapabilities;
    }
    

    void requireInitialization()
    {
    }
    

    void initCapabilities(GL10@ gl)
    {
        string METHOD_NAME = "initGLCapabilities";
        try {
            Features@ features = Features::getInstance();
            OpenGLFeatureFactory@ openGLFeatureFactory = OpenGLFeatureFactory::getInstance();
            OpenGLImageSpecificFactory@ openGLImageSpecificFactory = OpenGLImageSpecificFactory::getInstance();
            StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
            this.glVersionString_OpenGLCapabilities = gl.glGetString(GL10::GL_VERSION);
            int GL_SHADING_LANGUAGE_VERSION = 0x8b8c;
            this.glShaderVersionString_OpenGLCapabilities = gl.glGetString(GL_SHADING_LANGUAGE_VERSION);
            if (this.glShaderVersionString_OpenGLCapabilities.isEmpty()) {
                this.glShaderVersionString_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
            }
            try {
                if (!this.glShaderVersionString_OpenGLCapabilities.isEmpty() && String::indexOf(this.glShaderVersionString_OpenGLCapabilities, uint16('.')) >= 0) {
                    int startIndex = String::lastIndexOf(this.glShaderVersionString_OpenGLCapabilities, uint16(' '));
                    if (startIndex >= 0) {
                        this.glShaderVersionString_OpenGLCapabilities = String::substring(this.glShaderVersionString_OpenGLCapabilities, startIndex + 1);
                    }
                    this.shaderVersion = Integer::parseInt(String::replace(this.glShaderVersionString_OpenGLCapabilities, CommonSeps::getInstance().PERIOD, StringUtil::getInstance().EMPTY_STRING));
                }
            } catch {
                Throwable@ jex1 = jcatch();
                if (cast<Exception>(jex1) !is null) {
                    Exception@ e = cast<Exception>(jex1);
                CommonStrings@ commonStrings = CommonStrings::getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e);
                }
                else { jthrow(jex1); }
            }
            this.glRenderer_OpenGLCapabilities = gl.glGetString(GL10::GL_RENDERER);
            this.glVendor_OpenGLCapabilities = gl.glGetString(GL10::GL_VENDOR);
            this.glExtensions_OpenGLCapabilities = gl.glGetString(GL10::GL_EXTENSIONS);
            if (String::indexOf(this.glExtensions_OpenGLCapabilities, this.GL_EXT_GPU_SHADER_100) >= 0) {
                this.glExtensionGPUShader100_OpenGLCapabilities = true;
            } else {
                this.glExtensionGPUShader100_OpenGLCapabilities = false;
            }
            if (String::indexOf(this.glExtensions_OpenGLCapabilities, this.GL_EXT_GPU_SHADER4) >= 0) {
                this.glExtensionGPUShader4_OpenGLCapabilities = true;
            } else {
                this.glExtensionGPUShader4_OpenGLCapabilities = false;
            }
            if (this.glRenderer_OpenGLCapabilities.isEmpty()) {
                this.glRenderer_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
            }
            if (String::indexOf(String::toLowerCase(this.glRenderer_OpenGLCapabilities), "pixelflinger") >= 0) {
                this.acceleratedString_OpenGLCapabilities = "Probably Not for " + this.glRenderer_OpenGLCapabilities;
                this.possiblyAccelerated_OpenGLCapabilities = false;
            } else {
                this.acceleratedString_OpenGLCapabilities = "Probably for " + this.glRenderer_OpenGLCapabilities;
                this.possiblyAccelerated_OpenGLCapabilities = true;
            }
            this.glExtensionDrawTexture_OpenGLCapabilities = false;
            if (this.glVersionString_OpenGLCapabilities.isEmpty()) {
                this.glVersionString_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
                this.glVersion_OpenGLCapabilities = this.VERSION_UNK;
            } else if (String::indexOf(this.glVersionString_OpenGLCapabilities, " 1.0") >= 0) {
                this.glVersion_OpenGLCapabilities = this.VERSION_1_0;
            } else if (String::indexOf(this.glVersionString_OpenGLCapabilities, " 1.1") >= 0) {
                this.glVersion_OpenGLCapabilities = this.VERSION_1_1;
            } else {
                this.glVersion_OpenGLCapabilities = this.VERSION_UNK;
            }
            if ((cast<GL11>(gl) !is null)) {
                this.glInstanceVersion = this.VERSION_1_1;
            } else if ((cast<GL10>(gl) !is null)) {
                this.glInstanceVersion = this.VERSION_1_0;
            }
            if (this.glVendor_OpenGLCapabilities.isEmpty()) {
                this.glVendor_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
            }
            if (this.glExtensions_OpenGLCapabilities.isEmpty()) {
                this.glExtensions_OpenGLCapabilities = this.stringUtil_OpenGLCapabilities.EMPTY_STRING;
            }
            if (this.possiblyAccelerated_OpenGLCapabilities) {
                PreLogUtil::put(StringMaker().jinit_StringMaker().append("VBO:?").appendboolean((this.glInstanceVersion == this.VERSION_1_1)).append("||").appendboolean(this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)).toString(), this, METHOD_NAME);
                if ((this.glInstanceVersion == this.VERSION_1_1 || this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))) {
                    if (AndroidUtil::isAndroid()) {
                        PreLogUtil::put("VBO implementation was detected, but disabled by default for Android", this, METHOD_NAME);
                    } else {
                        PreLogUtil::put("VBO implementation was detected, but disabled for now", this, METHOD_NAME);
                    }
                }
            }
            StringUtil@ stringUtil = StringUtil::getInstance();
            if (features.isDefault(openGLFeatureFactory.OPENGL_AUTO_SELECT)) {
                if (this.vertexBufferObjectSupport_OpenGLCapabilities) {
                    openGLImageSpecificFactory.setImageFactory(OpenGLESGL11VBOImageFactory().jinit_OpenGLESGL11VBOImageFactory());
                } else {
                    stringBuffer.append("OpenGL is on but ");
                    stringBuffer.append(stringUtil.toString(openGLFeatureFactory.OPENGL_DRAW_TEXTURE));
                    stringBuffer.append(" was not available");
                    PreLogUtil::put(stringBuffer.toString(), this, METHOD_NAME);
                    openGLImageSpecificFactory.setImageFactory(OpenGLESGL10ImageFactory().jinit_OpenGLESGL10ImageFactory());
                }
            } else {
                stringBuffer.append(stringUtil.toString(openGLFeatureFactory.OPENGL_AUTO_SELECT));
                stringBuffer.append(" is not on");
                PreLogUtil::put(stringBuffer.toString(), this, METHOD_NAME);
                openGLImageSpecificFactory.setImageFactory(OpenGLESGL10ImageFactory().jinit_OpenGLESGL10ImageFactory());
            }
            int[]@ maxTextureSizeArray = array<int>(1);
            gl.glGetIntegerv(GL10::GL_MAX_TEXTURE_SIZE, maxTextureSizeArray, 0);
            this.maxTextureSize = maxTextureSizeArray[0];
            this.initialized_OpenGLCapabilities = true;
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e);
            }
            else { jthrow(jex0); }
        }
    }
    

    bool isExtension(OpenGLFeature@ gameFeature)
    {
        int index = String::indexOf(this.glExtensions_OpenGLCapabilities, gameFeature.getName());
        if (index >= 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isGlExtensionDrawTexture()
    {
        this.requireInitialization();
        return this.glExtensionDrawTexture_OpenGLCapabilities;
    }
    

    bool isGlExtensionGPUShader100()
    {
        return this.glExtensionGPUShader100_OpenGLCapabilities;
    }
    

    bool isGlExtensionGPUShader4()
    {
        this.requireInitialization();
        return this.glExtensionGPUShader4_OpenGLCapabilities;
    }
    

    string getGlVersion()
    {
        this.requireInitialization();
        return this.glVersion_OpenGLCapabilities;
    }
    

    string getGlVersionString()
    {
        this.requireInitialization();
        return this.glVersionString_OpenGLCapabilities;
    }
    

    string getGlShaderVersion()
    {
        this.requireInitialization();
        return this.glShaderVersionString_OpenGLCapabilities;
    }
    

    bool isGlThreedDrawTexture()
    {
        this.requireInitialization();
        return this.glThreedDrawTexture_OpenGLCapabilities;
    }
    

    string getGlRenderer()
    {
        this.requireInitialization();
        return this.glRenderer_OpenGLCapabilities;
    }
    

    bool isVertexBufferObjectSupport()
    {
        this.requireInitialization();
        return this.vertexBufferObjectSupport_OpenGLCapabilities;
    }
    

    bool isTextureSizeValid(int widthAndHeight)
    {
        this.requireInitialization();
        if (this.maxTextureSize >= widthAndHeight) {
            return true;
        }
        return false;
    }
    

    string toString()
    {
        CommonSeps@ commonSeps = CommonSeps::getInstance();
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        stringBuffer.append("GL_VERSION: ");
        stringBuffer.append(this.glVersionString_OpenGLCapabilities);
        stringBuffer.append(" GL_SHADING_LANGUAGE_VERSION: ");
        stringBuffer.append(this.glShaderVersionString_OpenGLCapabilities);
        stringBuffer.append(" GL_RENDERER: ");
        stringBuffer.append(this.glRenderer_OpenGLCapabilities);
        stringBuffer.append(" GL_VENDOR: ");
        stringBuffer.append(this.glVendor_OpenGLCapabilities);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" Is Accelerated: ");
        stringBuffer.append(this.acceleratedString_OpenGLCapabilities);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" VBO Support: ");
        stringBuffer.appendboolean(this.isVertexBufferObjectSupport());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" Max Texture Size: ");
        stringBuffer.appendint(this.maxTextureSize);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(" GL_EXTENSIONS: ");
        try {
            Tokenizer@ tokenizer = Tokenizer().jinit_Tokenizer(commonSeps.SPACE);
            BasicArrayList@ list = tokenizer.getTokensFromString(this.glExtensions_OpenGLCapabilities, BasicArrayListD().jinit_BasicArrayListD());
            int size = list.size();
            for (int index = 0; index < size; index++) {
                stringBuffer.append(commonSeps.NEW_LINE);
                stringBuffer.append(this.stringUtil_OpenGLCapabilities.toString(list.objectArray[index]));
            }
        } catch {
            Throwable@ jex2 = jcatch();
            if (cast<Exception>(jex2) !is null) {
                Exception@ e = cast<Exception>(jex2);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            PreLogUtil::putOE(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
            }
            else { jthrow(jex2); }
        }
        return stringBuffer.toString();
    }
}

namespace OpenGLCapabilities
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLCapabilities().jinit_OpenGLCapabilities();
    }

    OpenGLCapabilities@ jcell_instance;
    OpenGLCapabilities@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLCapabilities@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLCapabilities@ getInstance()
    {
        return OpenGLCapabilities::instance;
    }
}

