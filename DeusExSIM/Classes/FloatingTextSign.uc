//=============================================================================
// FloatingTextSign.
//=============================================================================
class FloatingTextSign extends VMDBufferDeco;

var() float FadeTime;
var() localized string TextContent;

var bool bFadingIn, bFadingOut;
var Mesh TextMeshes[26];
var localized string MeshKeys[26];

function BeginPlay()
{
	Super.BeginPlay();
	
	UpdateTextMesh();
	if (ScaleGlow < 0.01)
	{
		Style = STY_Translucent;
	}
}

function SetText(string NewText)
{
	TextContent = NewText;
	
	UpdateTextMesh();
}

function UpdateTextMesh()
{
	local int i;
	
	for(i=0; i<ArrayCount(TextMeshes); i++)
	{
		if (MeshKeys[i] ~= TextContent)
		{
			Mesh = TextMeshes[i];
			break;
		}
	}
}

function Tick(float DT)
{
	Super.Tick(DT);
	
	if (bFadingIn)
	{
		if (ScaleGlow < 1.0)
		{
			Style = STY_Translucent;
			ScaleGlow += DT / FadeTime;
		}
		else
		{
			Style = STY_Normal;
			ScaleGlow = 1.0;
			bFadingIn = False;
		}
	}
	else if (bFadingOut)
	{
		if (ScaleGlow > 0)
		{
			Style = STY_Translucent;
			ScaleGlow -= DT / FadeTime;
		}
		else
		{
			Style = STY_Translucent;
			ScaleGlow = 0.0;
			bFadingOut = False;
		}
	}
}

function string VMDGetItemName()
{
	return ItemName @ "(" $ TextContent $ ")";
}

defaultproperties
{
     FadeTime=1.000000
     TextMeshes(0)=LodMesh'FloatingASign'
     MeshKeys(0)="A"
     TextMeshes(1)=LodMesh'FloatingBSign'
     MeshKeys(1)="B"
     TextMeshes(2)=LodMesh'FloatingCSign'
     MeshKeys(2)="C"
     TextMeshes(3)=LodMesh'FloatingDSign'
     MeshKeys(3)="D"
     TextMeshes(4)=LodMesh'FloatingESign'
     MeshKeys(4)="E"
     TextMeshes(5)=LodMesh'FloatingFSign'
     MeshKeys(5)="F"
     TextMeshes(6)=LodMesh'FloatingGSign'
     MeshKeys(6)="G"
     TextMeshes(7)=LodMesh'FloatingHSign'
     MeshKeys(7)="H"
     TextMeshes(8)=LodMesh'FloatingISign'
     MeshKeys(8)="I"
     TextMeshes(9)=LodMesh'FloatingJSign'
     MeshKeys(9)="J"
     TextMeshes(10)=LodMesh'FloatingKSign'
     MeshKeys(10)="K"
     TextMeshes(11)=LodMesh'FloatingLSign'
     MeshKeys(11)="L"
     TextMeshes(12)=LodMesh'FloatingMSign'
     MeshKeys(12)="M"
     TextMeshes(13)=LodMesh'FloatingNSign'
     MeshKeys(13)="N"
     TextMeshes(14)=LodMesh'FloatingOSign'
     MeshKeys(14)="O"
     TextMeshes(15)=LodMesh'FloatingPSign'
     MeshKeys(15)="P"
     TextMeshes(16)=LodMesh'FloatingQSign'
     MeshKeys(16)="Q"
     TextMeshes(17)=LODMesh'FloatingRSign'
     MeshKeys(17)="R"
     TextMeshes(18)=LodMesh'FloatingSSign'
     MeshKeys(18)="S"
     TextMeshes(19)=LodMesh'FloatingTSign'
     MeshKeys(19)="T"
     TextMeshes(20)=LodMesh'FloatingUSign'
     MeshKeys(20)="U"
     TextMeshes(21)=LodMesh'FloatingVSign'
     MeshKeys(21)="V"
     TextMeshes(22)=LodMesh'FloatingWSign'
     MeshKeys(22)="W"
     TextMeshes(23)=LodMesh'FloatingXSign'
     MeshKeys(23)="X"
     TextMeshes(24)=LodMesh'FloatingYSign'
     MeshKeys(24)="Y"
     TextMeshes(25)=LodMesh'FloatingZSign'
     MeshKeys(25)="Z"
     TextContent="G"
     LODBias=20.000000
     
     bInvincible=True
     ItemName="Sign"
     bPushable=False
     Physics=PHYS_None
     Mesh=LodMesh'FloatingGSign'
     CollisionRadius=10.000000
     CollisionHeight=10.000000
     bCollideWorld=False
     bBlockActors=False
     Mass=5.000000
     Buoyancy=2.000000
}
