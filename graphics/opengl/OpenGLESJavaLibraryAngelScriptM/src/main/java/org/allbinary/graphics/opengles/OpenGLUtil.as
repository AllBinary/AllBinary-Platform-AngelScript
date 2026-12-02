// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

class OpenGLUtil : JObjectBase
{
    LogUtil@ logUtil;
    CommonStrings@ commonStrings_OpenGLUtil;
    RendererStrings@ renderStrings_OpenGLUtil;
    CanvasStrings@ canvasStrings;
    DisplayInfoSingleton@ displayInfoSingleton;
    PreResourceImageUtil@ preResourceImageUtil_OpenGLUtil;
    SynchObject@ lockObject_OpenGLUtil;
    SynchObject@ anyType_OpenGLUtil;
    BasicArrayList@ list_OpenGLUtil;
    BasicArrayList@ runnableList;
    bool created_OpenGLUtil;
    bool surfaceCreatedAndInitialized_OpenGLUtil;

    // Java field initializers run after the super constructor
    void jfields_OpenGLUtil()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.commonStrings_OpenGLUtil = CommonStrings::getInstance();
    @this.renderStrings_OpenGLUtil = RendererStrings::getInstance();
    @this.canvasStrings = CanvasStrings::getInstance();
    @this.displayInfoSingleton = DisplayInfoSingleton::getInstance();
    @this.preResourceImageUtil_OpenGLUtil = PreResourceImageUtil::getInstance();
    @this.lockObject_OpenGLUtil = SynchObject().jinit_SynchObject();
    @this.anyType_OpenGLUtil = SynchObject().jinit_SynchObject();
    @this.list_OpenGLUtil = BasicArrayListD().jinit_BasicArrayListD();
    @this.runnableList = BasicArrayListD().jinit_BasicArrayListD();
    this.created_OpenGLUtil = false;
    this.surfaceCreatedAndInitialized_OpenGLUtil = false;
    }

    OpenGLUtil@ jinit_OpenGLUtil()
    {
        this.jfields_OpenGLUtil();
        return this;
    }
    

    void onSurfaceCreated(GL10@ gl)
    {
        try {
            if (!this.created_OpenGLUtil) {
                this.created_OpenGLUtil = true;
                PreLogUtil::put(CommonLabels::getInstance().START_LABEL + OpenGLCapabilities::getInstance().toString(), this, this.renderStrings_OpenGLUtil.ON_SURFACE_CREATED);
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings_OpenGLUtil.EXCEPTION, this, this.renderStrings_OpenGLUtil.ON_SURFACE_CREATED, e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void onSurfaceCreated(GL10@ gl, LoadTextures@ loadTextures)
    {
        try {
            loadTextures.load(gl);
            OpenGLLogUtil::getInstance().logError(gl);
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<Exception>(jex1) !is null) {
                Exception@ e = cast<Exception>(jex1);
            this.logUtil.put(this.commonStrings_OpenGLUtil.EXCEPTION, this, this.renderStrings_OpenGLUtil.ON_SURFACE_CREATED, e);
            }
            else { jthrow(jex1); }
        }
    }
    

    void onSurfaceChanged(GL10@ gl, OpenGLESGraphics@ graphics)
    {
        if (!this.surfaceCreatedAndInitialized_OpenGLUtil) {
            graphics.init();
            this.surfaceCreatedAndInitialized_OpenGLUtil = true;
        }
        graphics.update();
        ProgressCanvas@ progressCanvas = ProgressCanvasFactory::getInstance();
        progressCanvas.update(graphics);
        (cast<OpenGLImageCache>(OpenGLImageCacheFactory::getInstance())).update(gl);
        this.processRunnables();
        this.set(gl);
    }
    

    Image@ addImage(Image@ image)
    {
        Image@ encapsulateImage = this.preResourceImageUtil_OpenGLUtil.encapsulate(image);
        if (encapsulateImage !is image) {
            {
                this.list_OpenGLUtil.add(encapsulateImage);
            }
            return encapsulateImage;
        }
        return image;
    }
    

    void clear()
    {
        {
            this.list_OpenGLUtil.clear();
        }
    }
    

    void addRunnable(Runnable@ runnable)
    {
        {
            if (!this.runnableList.contains(runnable)) {
                this.runnableList.add(runnable);
                this.displayInfoSingleton.add(this.canvasStrings.SCALED_IMAGES);
            }
        }
    }
    

    void processRunnables()
    {
        {
            Runnable@ runnable;
            int size = this.runnableList.size();
            for (int index = 0; index < size; index++) {
                @runnable = cast<Runnable>(this.runnableList.get(index));
                runnable.run();
            }
            this.runnableList.clear();
        }
    }
    

    void set(GL10@ gl)
    {
        int size = this.list_OpenGLUtil.size();
        OpenGLESImage@ image;
        for (int index2 = 0; index2 < size; index2++) {
            @image = cast<OpenGLESImage>(this.list_OpenGLUtil.get(index2));
            image.set(gl);
        }
    }
}

namespace OpenGLUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OpenGLUtil().jinit_OpenGLUtil();
    }

    OpenGLUtil@ jcell_instance;
    OpenGLUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OpenGLUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    OpenGLUtil@ getInstance()
    {
        return OpenGLUtil::instance;
    }
}

