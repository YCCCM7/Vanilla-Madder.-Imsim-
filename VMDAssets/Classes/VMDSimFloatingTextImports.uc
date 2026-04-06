//=============================================================================
// VMDSimFloatingTextImports
//=============================================================================
class VMDSimFloatingTextImports extends VMDSimImportsParent abstract;

//=============================
//FloatingASign
//=============================

/*#exec MESH IMPORT MESH=FloatingASign ANIVFILE=MODELS\FloatingASign_a.3d DATAFILE=MODELS\FloatingASign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingASign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingASign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingASign SEQ=FloatingASign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingASign MESH=FloatingASign
#exec MESHMAP SCALE MESHMAP=FloatingASign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingASign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingBSign
//=============================

#exec MESH IMPORT MESH=FloatingBSign ANIVFILE=MODELS\FloatingBSign_a.3d DATAFILE=MODELS\FloatingBSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingBSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingBSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingBSign SEQ=FloatingBSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingBSign MESH=FloatingBSign
#exec MESHMAP SCALE MESHMAP=FloatingBSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingBSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingCSign
//=============================

#exec MESH IMPORT MESH=FloatingCSign ANIVFILE=MODELS\FloatingCSign_a.3d DATAFILE=MODELS\FloatingCSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingCSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingCSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingCSign SEQ=FloatingCSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingCSign MESH=FloatingCSign
#exec MESHMAP SCALE MESHMAP=FloatingCSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingCSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingDSign
//=============================

#exec MESH IMPORT MESH=FloatingDSign ANIVFILE=MODELS\FloatingDSign_a.3d DATAFILE=MODELS\FloatingDSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingDSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingDSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingDSign SEQ=FloatingDSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingDSign MESH=FloatingDSign
#exec MESHMAP SCALE MESHMAP=FloatingDSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingDSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingESign
//=============================

#exec MESH IMPORT MESH=FloatingESign ANIVFILE=MODELS\FloatingESign_a.3d DATAFILE=MODELS\FloatingESign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingESign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingESign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingESign SEQ=FloatingESign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingESign MESH=FloatingESign
#exec MESHMAP SCALE MESHMAP=FloatingESign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingESign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingFSign
//=============================

#exec MESH IMPORT MESH=FloatingFSign ANIVFILE=MODELS\FloatingFSign_a.3d DATAFILE=MODELS\FloatingFSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingFSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingFSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingFSign SEQ=FloatingFSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingFSign MESH=FloatingFSign
#exec MESHMAP SCALE MESHMAP=FloatingFSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingFSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingGSign
//=============================

#exec MESH IMPORT MESH=FloatingGSign ANIVFILE=MODELS\FloatingGSign_a.3d DATAFILE=MODELS\FloatingGSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingGSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingGSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingGSign SEQ=FloatingGSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingGSign MESH=FloatingGSign
#exec MESHMAP SCALE MESHMAP=FloatingGSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingGSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingHSign
//=============================

#exec MESH IMPORT MESH=FloatingHSign ANIVFILE=MODELS\FloatingHSign_a.3d DATAFILE=MODELS\FloatingHSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingHSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingHSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingHSign SEQ=FloatingHSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingHSign MESH=FloatingHSign
#exec MESHMAP SCALE MESHMAP=FloatingHSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingHSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingISign
//=============================

#exec MESH IMPORT MESH=FloatingISign ANIVFILE=MODELS\FloatingISign_a.3d DATAFILE=MODELS\FloatingISign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingISign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingISign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingISign SEQ=FloatingISign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingISign MESH=FloatingISign
#exec MESHMAP SCALE MESHMAP=FloatingISign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingISign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingJSign
//=============================

#exec MESH IMPORT MESH=FloatingJSign ANIVFILE=MODELS\FloatingJSign_a.3d DATAFILE=MODELS\FloatingJSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingJSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingJSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingJSign SEQ=FloatingJSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingJSign MESH=FloatingJSign
#exec MESHMAP SCALE MESHMAP=FloatingJSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingJSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingKSign
//=============================

#exec MESH IMPORT MESH=FloatingKSign ANIVFILE=MODELS\FloatingKSign_a.3d DATAFILE=MODELS\FloatingKSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingKSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingKSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingKSign SEQ=FloatingKSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingKSign MESH=FloatingKSign
#exec MESHMAP SCALE MESHMAP=FloatingKSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingKSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingLSign
//=============================

#exec MESH IMPORT MESH=FloatingLSign ANIVFILE=MODELS\FloatingLSign_a.3d DATAFILE=MODELS\FloatingLSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingLSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingLSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingLSign SEQ=FloatingLSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingLSign MESH=FloatingLSign
#exec MESHMAP SCALE MESHMAP=FloatingLSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingLSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingMSign
//=============================

#exec MESH IMPORT MESH=FloatingMSign ANIVFILE=MODELS\FloatingMSign_a.3d DATAFILE=MODELS\FloatingMSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingMSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingMSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingMSign SEQ=FloatingMSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingMSign MESH=FloatingMSign
#exec MESHMAP SCALE MESHMAP=FloatingMSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingMSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingNSign
//=============================

#exec MESH IMPORT MESH=FloatingNSign ANIVFILE=MODELS\FloatingNSign_a.3d DATAFILE=MODELS\FloatingNSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingNSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingNSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingNSign SEQ=FloatingNSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingNSign MESH=FloatingNSign
#exec MESHMAP SCALE MESHMAP=FloatingNSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingNSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingOSign
//=============================

#exec MESH IMPORT MESH=FloatingOSign ANIVFILE=MODELS\FloatingOSign_a.3d DATAFILE=MODELS\FloatingOSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingOSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingOSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingOSign SEQ=FloatingOSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingOSign MESH=FloatingOSign
#exec MESHMAP SCALE MESHMAP=FloatingOSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingOSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingPSign
//=============================

#exec MESH IMPORT MESH=FloatingPSign ANIVFILE=MODELS\FloatingPSign_a.3d DATAFILE=MODELS\FloatingPSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingPSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingPSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingPSign SEQ=FloatingPSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingPSign MESH=FloatingPSign
#exec MESHMAP SCALE MESHMAP=FloatingPSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingPSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingQSign
//=============================

#exec MESH IMPORT MESH=FloatingQSign ANIVFILE=MODELS\FloatingQSign_a.3d DATAFILE=MODELS\FloatingQSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingQSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingQSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingQSign SEQ=FloatingQSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingQSign MESH=FloatingQSign
#exec MESHMAP SCALE MESHMAP=FloatingQSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingQSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingRSign
//=============================

#exec MESH IMPORT MESH=FloatingRSign ANIVFILE=MODELS\FloatingRSign_a.3d DATAFILE=MODELS\FloatingRSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingRSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingRSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingRSign SEQ=FloatingRSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingRSign MESH=FloatingRSign
#exec MESHMAP SCALE MESHMAP=FloatingRSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingRSign NUM=0 TEXTURE=SolidRed

//=============================
//FloatingSSign
//=============================

#exec MESH IMPORT MESH=FloatingSSign ANIVFILE=MODELS\FloatingSSign_a.3d DATAFILE=MODELS\FloatingSSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingSSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingSSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingSSign SEQ=FloatingSSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingSSign MESH=FloatingSSign
#exec MESHMAP SCALE MESHMAP=FloatingSSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingSSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingTSign
//=============================

#exec MESH IMPORT MESH=FloatingTSign ANIVFILE=MODELS\FloatingTSign_a.3d DATAFILE=MODELS\FloatingTSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingTSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingTSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingTSign SEQ=FloatingTSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingTSign MESH=FloatingTSign
#exec MESHMAP SCALE MESHMAP=FloatingTSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingTSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingUSign
//=============================

#exec MESH IMPORT MESH=FloatingUSign ANIVFILE=MODELS\FloatingUSign_a.3d DATAFILE=MODELS\FloatingUSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingUSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingUSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingUSign SEQ=FloatingUSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingUSign MESH=FloatingUSign
#exec MESHMAP SCALE MESHMAP=FloatingUSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingUSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingVSign
//=============================

#exec MESH IMPORT MESH=FloatingVSign ANIVFILE=MODELS\FloatingVSign_a.3d DATAFILE=MODELS\FloatingVSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingVSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingVSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingVSign SEQ=FloatingVSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingVSign MESH=FloatingVSign
#exec MESHMAP SCALE MESHMAP=FloatingVSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingVSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingWSign
//=============================

#exec MESH IMPORT MESH=FloatingWSign ANIVFILE=MODELS\FloatingWSign_a.3d DATAFILE=MODELS\FloatingWSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingWSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingWSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingWSign SEQ=FloatingWSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingWSign MESH=FloatingWSign
#exec MESHMAP SCALE MESHMAP=FloatingWSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingWSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingXSign
//=============================

#exec MESH IMPORT MESH=FloatingXSign ANIVFILE=MODELS\FloatingXSign_a.3d DATAFILE=MODELS\FloatingXSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingXSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingXSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingXSign SEQ=FloatingXSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingXSign MESH=FloatingXSign
#exec MESHMAP SCALE MESHMAP=FloatingXSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingXSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingYSign
//=============================

#exec MESH IMPORT MESH=FloatingYSign ANIVFILE=MODELS\FloatingYSign_a.3d DATAFILE=MODELS\FloatingYSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingYSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingYSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingYSign SEQ=FloatingYSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingYSign MESH=FloatingYSign
#exec MESHMAP SCALE MESHMAP=FloatingYSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingYSign NUM=0 TEXTURE=SolidGreen

//=============================
//FloatingZSign
//=============================

#exec MESH IMPORT MESH=FloatingZSign ANIVFILE=MODELS\FloatingZSign_a.3d DATAFILE=MODELS\FloatingZSign_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=FloatingZSign X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=FloatingZSign SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=FloatingZSign SEQ=FloatingZSign STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=FloatingZSign MESH=FloatingZSign
#exec MESHMAP SCALE MESHMAP=FloatingZSign X=0.0902372625 Y=0.0902372625 Z=0.0902372625

#exec MESHMAP SETTEXTURE MESHMAP=FloatingZSign NUM=0 TEXTURE=SolidGreen*/

defaultproperties
{
}
