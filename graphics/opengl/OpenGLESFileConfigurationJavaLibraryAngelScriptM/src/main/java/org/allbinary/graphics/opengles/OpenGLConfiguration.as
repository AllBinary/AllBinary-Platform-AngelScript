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

class OpenGLConfiguration : JObjectBase
{
    LogUtil@ logUtil;
    string FILE_OpenGLConfiguration;
    CommonStrings@ commonStrings_OpenGLConfiguration;
    TsUtil@ tsUtil_OpenGLConfiguration;
    bool opengl_OpenGLConfiguration;
    OpenGLFeature@ type_OpenGLConfiguration;
    OpenGLFeature@ imageColor_OpenGLConfiguration;
    OpenGLFeature@ color_OpenGLConfiguration;
    OpenGLFeature@ versionSelector_OpenGLConfiguration;

    // Java field initializers run after the super constructor
    void jfields_OpenGLConfiguration()
    {
    @this.logUtil = LogUtil::getInstance();
    this.FILE_OpenGLConfiguration = "OpenGLConfiguration.dat";
    @this.commonStrings_OpenGLConfiguration = CommonStrings::getInstance();
    @this.tsUtil_OpenGLConfiguration = TsUtil::getInstance();
    this.opengl_OpenGLConfiguration = false;
    @this.type_OpenGLConfiguration = OpenGLFeatureFactory::getInstance().OPENGL_AS_GAME_THREAD;
    @this.imageColor_OpenGLConfiguration = OpenGLFeatureFactory::getInstance().IMAGE_COLOR_DEPTH_4444;
    @this.color_OpenGLConfiguration = OpenGLFeatureFactory::getInstance().IMAGE_COLOR_DEPTH_4444;
    @this.versionSelector_OpenGLConfiguration = OpenGLFeatureFactory::getInstance().OPENGL_AUTO_SELECT;
    }
    

    OpenGLConfiguration@ jinit_OpenGLConfiguration()
    {
        this.jfields_OpenGLConfiguration();
        try {
            if (FileFactory::getInstance_jstatic().isFile(this.FILE_OpenGLConfiguration)) {
                this.read();
            } else {
                this.write();
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings_OpenGLConfiguration.EXCEPTION, this, this.commonStrings_OpenGLConfiguration.CONSTRUCTOR, e);
            }
            else { jthrow(jex0); }
        }
        return this;
    }
    

    void read()
    {
        OpenGLFeatureFactory@ openGLFeatureFactory = OpenGLFeatureFactory::getInstance();
        FileStreamFactory@ fileInputStreamFactory = FileStreamFactory::getInstance();
        InputStream@ fileInputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil::getInstance().EMPTY_STRING, this.FILE_OpenGLConfiguration);
        DataInputStream@ dataInputStream = DataInputStream().jinit_DataInputStream(fileInputStream);
        int openGLValue = dataInputStream.readInt();
        if (openGLValue == 0) {
            this.setOpenGL(false);
        } else if (openGLValue == 1) {
            this.setOpenGL(true);
        } else {
            jthrow(Exception().jinit_Exception("Invalid OpenGL Setting"));
        }
        string version = dataInputStream.readUTF();
        if (this.tsUtil_OpenGLConfiguration.compareTo(version, openGLFeatureFactory.OPENGL_AUTO_SELECT.getName()) == 0) {
            this.setVersionSelector(openGLFeatureFactory.OPENGL_AUTO_SELECT);
        } else if (this.tsUtil_OpenGLConfiguration.compareTo(version, openGLFeatureFactory.OPENGL_MINIMUM.getName()) == 0) {
            this.setVersionSelector(openGLFeatureFactory.OPENGL_MINIMUM);
        } else {
            jthrow(Exception().jinit_Exception("OpenGLConfiguration: Error reading version selector: " + version));
        }
        string type = dataInputStream.readUTF();
        if (this.tsUtil_OpenGLConfiguration.compareTo(type, openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName()) == 0) {
            this.setType(openGLFeatureFactory.OPENGL_AS_GAME_THREAD);
        } else if (this.tsUtil_OpenGLConfiguration.compareTo(type, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName()) == 0) {
            this.setType(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS);
        } else {
            jthrow(Exception().jinit_Exception("OpenGLConfiguration: Error reading image color"));
        }
        string imageColor = dataInputStream.readUTF();
        if (this.tsUtil_OpenGLConfiguration.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else if (this.tsUtil_OpenGLConfiguration.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else if (this.tsUtil_OpenGLConfiguration.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else {
            jthrow(Exception().jinit_Exception("OpenGLConfiguration: Error reading image color: " + imageColor));
        }
        string color = dataInputStream.readUTF();
        if (this.tsUtil_OpenGLConfiguration.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444.getName()) == 0) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444);
        } else if (this.tsUtil_OpenGLConfiguration.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565.getName()) == 0) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565);
        } else if (this.tsUtil_OpenGLConfiguration.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888.getName()) == 0) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888);
        } else {
            jthrow(Exception().jinit_Exception("OpenGLConfiguration: Error reading color: " + color));
        }
        PreLogUtil::put("Read Configuration: " + this.toString(), this, "read");
    }
    

    void write()
    {
        Closeable@ closeable = NullCloseable::NULL_CLOSEABLE;
        {
            Throwable@ jfinally1;
            try {
                try {
            PreLogUtil::put("Write Configuration: " + this.toString(), this, "write");
            FileStreamFactory@ fileInputStreamFactory = FileStreamFactory::getInstance();
            OutputStream@ fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil::getInstance().EMPTY_STRING, this.FILE_OpenGLConfiguration);
            AbDataOutputStream@ dataOutputStream = AbDataOutputStream().jinit_AbDataOutputStream(fileOutputStream);
            @closeable = dataOutputStream;
            if (this.isOpenGL()) {
                dataOutputStream.writeInt(1);
            } else {
                dataOutputStream.writeInt(0);
            }
            dataOutputStream.writeUTF(this.getVersionSelector().getName());
            dataOutputStream.writeUTF(this.getType().getName());
            dataOutputStream.writeUTF(this.getImageColor().getName());
            dataOutputStream.writeUTF(this.getColor().getName());
            dataOutputStream.flush();
                } catch {
                    Throwable@ jex1 = jcatch();
                    if (cast<Exception>(jex1) !is null) {
                        Exception@ e = cast<Exception>(jex1);
            jthrow(e);
                    }
                    else { jthrow(jex1); }
                }
            } catch {
                @jfinally1 = jcatch();
            }
            StreamUtil::getInstance().close(closeable);
            if (jfinally1 !is null) { jthrow(jfinally1); }
        }
    }
    

    void init()
    {
        Features@ features = Features::getInstance();
        if (ChangedGameFeatureListener::getInstance().isChangedFeature(MainFeatureFactory::getInstance().STATIC)) {
            OpenGLFeatureFactory@ openGLFeatureFactory = OpenGLFeatureFactory::getInstance();
            if (this.isOpenGL()) {
                if (features.isFeature(openGLFeatureFactory.OPENGL_2D) || features.isFeature(openGLFeatureFactory.OPENGL_3D) || features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D)) {
                    if (!features.isDefault(OpenGLFeatureFactory::getInstance().OPENGL)) {
                        this.logUtil.putF("Turning on OpenGL as Default", this, this.commonStrings_OpenGLConfiguration.INIT);
                        features.addDefault(OpenGLFeatureFactory::getInstance().OPENGL);
                        this.logUtil.putF("Using OpenGL Type Feature: " + jstr(this.getType()), this, this.commonStrings_OpenGLConfiguration.INIT);
                        features.addDefault(this.getType());
                        this.logUtil.putF("Using OpenGL ImageColor Feature: " + jstr(this.getImageColor()), this, this.commonStrings_OpenGLConfiguration.INIT);
                        features.addDefault(this.getImageColor());
                        this.logUtil.putF("Using OpenGL Color Feature: " + jstr(this.getColor()), this, this.commonStrings_OpenGLConfiguration.INIT);
                        features.addDefault(this.getColor());
                        this.logUtil.putF("Using OpenGL Version Selector Feature: " + jstr(this.getVersionSelector()), this, this.commonStrings_OpenGLConfiguration.INIT);
                        features.addDefault(this.getVersionSelector());
                    }
                } else {
                    this.logUtil.putF("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, this.commonStrings_OpenGLConfiguration.INIT);
                }
            } else {
                this.logUtil.putF("OpenGL is Off", this, this.commonStrings_OpenGLConfiguration.INIT);
            }
        } else {
            if (this.isOpenGL() && !features.isDefault(OpenGLFeatureFactory::getInstance().OPENGL)) {
                PreLogUtil::put("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, this.commonStrings_OpenGLConfiguration.INIT);
            }
        }
        PreLogUtil::put(this.toString(), this, this.commonStrings_OpenGLConfiguration.INIT);
    }
    

    void update(Feature@ gameFeature, bool colorLocked)
    {
        Features@ features = Features::getInstance();
        OpenGLFeatureFactory@ openGLFeatureFactory = OpenGLFeatureFactory::getInstance();
        bool modified = false;
        if (gameFeature is openGLFeatureFactory.OPENGL) {
            if (features.isFeature(gameFeature)) {
                if (!this.isOpenGL()) {
                    this.setOpenGL(true);
                    modified = true;
                }
            } else {
                if (this.isOpenGL()) {
                    this.setOpenGL(false);
                    modified = true;
                }
            }
        }
        if (gameFeature is openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS || gameFeature is openGLFeatureFactory.OPENGL_AS_GAME_THREAD) {
            if (features.isFeature(gameFeature)) {
                if (gameFeature !is this.getType()) {
                    this.setType(cast<OpenGLFeature>(gameFeature));
                    modified = true;
                }
            }
        }
        if (gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444 || gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_565 || gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888) {
            if (features.isFeature(gameFeature)) {
                if (this.getImageColor() !is gameFeature) {
                    this.setImageColor(cast<OpenGLFeature>(gameFeature));
                    if (colorLocked) {
                        if (gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444);
                        } else if (gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_565) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565);
                        } else if (gameFeature is openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888);
                        }
                    }
                    modified = true;
                }
            }
        }
        if (gameFeature is openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444 || gameFeature is openGLFeatureFactory.OPENGL_COLOR_DEPTH_565 || gameFeature is openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888) {
            if (features.isFeature(gameFeature)) {
                if (this.getColor() !is gameFeature) {
                    this.setColor(cast<OpenGLFeature>(gameFeature));
                    modified = true;
                }
            }
        }
        if (gameFeature is openGLFeatureFactory.OPENGL_AUTO_SELECT || gameFeature is openGLFeatureFactory.OPENGL_MINIMUM) {
            if (features.isFeature(gameFeature)) {
                this.setVersionSelector(cast<OpenGLFeature>(gameFeature));
            }
            modified = true;
        }
        if (modified) {
            this.write();
        }
    }
    

    void setOpenGL(bool opengl)
    {
        this.opengl_OpenGLConfiguration = opengl;
    }
    

    bool isOpenGL()
    {
        return this.opengl_OpenGLConfiguration;
    }
    

    void setImageColor(OpenGLFeature@ imageColor)
    {
        @this.imageColor_OpenGLConfiguration = imageColor;
    }
    

    OpenGLFeature@ getImageColor()
    {
        return this.imageColor_OpenGLConfiguration;
    }
    

    void setColor(OpenGLFeature@ color)
    {
        @this.color_OpenGLConfiguration = color;
    }
    

    OpenGLFeature@ getColor()
    {
        return this.color_OpenGLConfiguration;
    }
    

    void setVersionSelector(OpenGLFeature@ versionSelector)
    {
        @this.versionSelector_OpenGLConfiguration = versionSelector;
    }
    

    OpenGLFeature@ getVersionSelector()
    {
        return this.versionSelector_OpenGLConfiguration;
    }
    

    void setType(OpenGLFeature@ type)
    {
        @this.type_OpenGLConfiguration = type;
    }
    

    OpenGLFeature@ getType()
    {
        return this.type_OpenGLConfiguration;
    }
    

    string toString()
    {
        StringMaker@ stringBuffer = StringMaker().jinit_StringMaker();
        StringUtil@ stringUtil = StringUtil::getInstance();
        stringBuffer.append(" isOpenGL: ");
        stringBuffer.appendboolean(this.isOpenGL());
        stringBuffer.append(" VersionSelector: ");
        stringBuffer.append(stringUtil.toString(this.getVersionSelector()));
        stringBuffer.append(" Type: ");
        stringBuffer.append(stringUtil.toString(this.getType()));
        stringBuffer.append(" Image Color: ");
        stringBuffer.append(stringUtil.toString(this.getImageColor()));
        stringBuffer.append(" Color: ");
        stringBuffer.append(stringUtil.toString(this.getColor()));
        return stringBuffer.toString();
    }
}

namespace OpenGLConfiguration
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = NullUtil::getInstance().NULL_OBJECT;
    }

    JObject@ jcell_instance;
    JObject@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(JObject@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLConfiguration@ getInstance()
    {
        if (OpenGLConfiguration::instance is NullUtil::getInstance().NULL_OBJECT) {
            @OpenGLConfiguration::instance = OpenGLConfiguration().jinit_OpenGLConfiguration();
        }
        return cast<OpenGLConfiguration>(OpenGLConfiguration::instance);
    }
}

