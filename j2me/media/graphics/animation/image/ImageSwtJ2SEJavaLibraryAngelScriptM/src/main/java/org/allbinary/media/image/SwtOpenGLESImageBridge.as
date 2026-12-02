// Generated Code Do Not Modify
// package org.allbinary.media.image

// Shares image operations between the SWT and OpenGL implementations. 
class SwtOpenGLESImageBridge : JObjectBase
{
    

    SwtOpenGLESImageBridge@ jinit_SwtOpenGLESImageBridge()
    {
        return this;
    }
}

namespace SwtOpenGLESImageBridge
{
    

    Image@ addImage(OpenGLUtil@ util, Image@ image)
    {
        return util.addImage(image);
    }
    

    bool isCustomScaling(OpenGLESImageExclusionUtil@ util, Image@ image)
    {
        return util.isCustomScaling(image);
    }
    

    OpenGLESImage@ getOpenGLESImage(Image@ image)
    {
        return cast<OpenGLESImage>(image);
    }
    

    Image@ getBitmapImage(OpenGLESImage@ image)
    {
        return image.openGLBitmap.getImage();
    }
    

    Image@ asImage(OpenGLESImage@ image)
    {
        return image;
    }
}

