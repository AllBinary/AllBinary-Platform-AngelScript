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
// package org.allbinary.image

class ChoiceGroupImageUtil : JObjectBase
{

    ChoiceGroupImageUtil@ jinit_ChoiceGroupImageUtil()
    {
        return this;
    }
    

    void init()
    {
        Features@ features = Features::getInstance();
        ChoiceGroupImageFactory@ choiceGroupFactory = ChoiceGroupImageFactory::getInstance();
        Image@[]@ imageArray = choiceGroupFactory.getImageArray();
        if (features.isDefault(OpenGLFeatureFactory::getInstance().OPENGL)) {
            PreResourceImageUtil@ preResourceImageUtil = PreResourceImageUtil::getInstance();
            int size = int(imageArray.length());
            for (int index = 0; index < size; index++) {
                @imageArray[index] = preResourceImageUtil.encapsulate(imageArray[index]);
            }
            choiceGroupFactory.init(imageArray);
        }
    }
    

    void update(GL@ gl)
    {
        Features@ features = Features::getInstance();
        ChoiceGroupImageFactory@ choiceGroupFactory = ChoiceGroupImageFactory::getInstance();
        Image@[]@ imageArray = choiceGroupFactory.getImageArray();
        if (features.isDefault(OpenGLFeatureFactory::getInstance().OPENGL)) {
            PreResourceImageUtil@ preResourceImageUtil = PreResourceImageUtil::getInstance();
            int size = int(imageArray.length());
            for (int index = 0; index < size; index++) {
                preResourceImageUtil.updateGL(gl, imageArray[index]);
            }
        }
        choiceGroupFactory.init(imageArray);
    }
    

    void update(Graphics@ graphics)
    {
        Features@ features = Features::getInstance();
        ChoiceGroupImageFactory@ choiceGroupFactory = ChoiceGroupImageFactory::getInstance();
        Image@[]@ imageArray = choiceGroupFactory.getImageArray();
        if (features.isDefault(OpenGLFeatureFactory::getInstance().OPENGL)) {
            PreResourceImageUtil@ preResourceImageUtil = PreResourceImageUtil::getInstance();
            int size = int(imageArray.length());
            for (int index = 0; index < size; index++) {
                preResourceImageUtil.update(graphics, imageArray[index]);
            }
        }
        choiceGroupFactory.init(imageArray);
    }
}

namespace ChoiceGroupImageUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ChoiceGroupImageUtil().jinit_ChoiceGroupImageUtil();
    }

    ChoiceGroupImageUtil@ jcell_instance;
    ChoiceGroupImageUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ChoiceGroupImageUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    ChoiceGroupImageUtil@ getInstance()
    {
        return ChoiceGroupImageUtil::instance;
    }
}

