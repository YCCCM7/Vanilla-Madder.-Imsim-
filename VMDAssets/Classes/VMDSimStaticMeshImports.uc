//=============================================================================
// VMDSimStaticMeshImports
//=============================================================================
class VMDSimStaticMeshImports extends VMDSimImportsParent abstract;

//=============================
//Hologram Projector
//=============================
#exec OBJ LOAD FILE=Constructor

#exec TEXTURE IMPORT NAME="UC_Panel_03Looped" FILE="Textures\UC_Panel_03Looped.pcx" GROUP=Metal

#exec MESH IMPORT MESH=StaticHologramProjector ANIVFILE=MODELS\StaticHologramProjector_a.3d DATAFILE=MODELS\StaticHologramProjector_d.3d X=0 Y=0 Z=0
#exec MESH ORIGIN MESH=StaticHologramProjector X=0 Y=0 Z=0 PITCH=0 ROLL=0 YAW=0

#exec MESH SEQUENCE MESH=StaticHologramProjector SEQ=All              STARTFRAME=0 NUMFRAMES=1
#exec MESH SEQUENCE MESH=StaticHologramProjector SEQ=StaticHologramProjector STARTFRAME=0 NUMFRAMES=1

#exec MESHMAP NEW   MESHMAP=StaticHologramProjector MESH=StaticHologramProjector
#exec MESHMAP SCALE MESHMAP=StaticHologramProjector X=0.0030500000 Y=0.0030500000 Z=0.0030500000

#exec MESHMAP SETTEXTURE MESHMAP=StaticHologramProjector NUM=0 TEXTURE=UC_Panel_03Looped
#exec MESHMAP SETTEXTURE MESHMAP=StaticHologramProjector NUM=1 TEXTURE=VBC_Hlgram_01
#exec MESHMAP SETTEXTURE MESHMAP=StaticHologramProjector NUM=2 TEXTURE=VBC_Hlgram_02

defaultproperties
{
}
