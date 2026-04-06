//=============================================================================
//VMDPawnOverlay. High tech and fancy.
//=============================================================================
class VMDPawnOverlay extends Effects
	abstract;

var bool bFadeOverTime;
var float BrightnessMult;

simulated function Tick(float deltaTime)
{
	local int i;
	
	Super.Tick(deltaTime);
	
	if (bFadeOvertime)
	{
		ScaleGlow = (LifeSpan/Default.LifeSpan) * BrightnessMult;
	}
	
	if (Owner == None)
	{
		Destroy();
	}
	else
	{
		DrawScale = Owner.DrawScale;
		Fatness = Owner.Fatness;
		PrePivot = Owner.PrePivot;
		//Texture = Owner.Texture;
		SetLocation(Owner.Location);
		
		for(i=0; i<4; i++)
		{
		    BlendAnimSequence[i] = Owner.BlendAnimSequence[i];
		    BlendAnimFrame[i] = Owner.BlendAnimFrame[i];
		    BlendAnimRate[i] = Owner.BlendAnimRate[i];
		    BlendTweenRate[i] = Owner.BlendTweenRate[i];
		    BlendAnimLast[i] = Owner.BlendAnimLast[i];
		    BlendAnimMinRate[i] = Owner.BlendAnimMinRate[i];
		    OldBlendAnimRate[i] = Owner.OldBlendAnimRate[i];
		    SimBlendAnim[i] = Owner.SimBlendAnim[i];
		}
	}
}

function ApplyOverlayTexture(Texture TTex)
{
	local int i;
	
	Texture = TTex;
	Skin = TTex;
	
	//don't draw masked stuff, blackmasktex will be completely translucent
	for(i=0; i<ArrayCount(Multiskins); i++)
	{
		switch(Owner.Multiskins[i])
		{
			case None:
			case Texture'BlackMaskTex':
			case Texture'PinkMaskTex':
			case Texture'GrayMaskTex':
				Multiskins[i] = Texture'BlackMaskTex'; //Don't show masked stuff
			break;
			default:
				MultiSkins[i] = TTex;
			break;
		}
	}
	
	//don't draw glasses, they don't look good with their material settings and the firetexture
	switch(Mesh.Name)
	{
		case 'GM_DressShirt_B':
		case 'TransGM_DressShirt_B':
			MultiSkins[4] = Texture'BlackMaskTex';
		break;
		case 'GFM_TShirtPants':
		case 'TransGFM_TShirtPants':
			MultiSkins[3]= Texture'BlackMaskTex';
			MultiSkins[4] = Texture'BlackMaskTex';
		break;
		case 'GM_DressShirt':
		case 'GM_DressShirt_F':
		case 'GM_DressShirt_S':
		case 'GMK_DressShirt':
		case 'GMK_DressShirt_F':
		case 'TransGM_DressShirt':
		case 'TransGM_DressShirt_F':
		case 'TransGM_DressShirt_S':
		case 'TransGMK_DressShirt':
		case 'TransGMK_DressShirt_F':
		case 'GM_Trench':
		case 'VMDGM_Trench':
		case 'VMDTransGM_Trench':
		case 'GM_Trench_F':
		case 'VMDGM_Trench_F':
		case 'VMDTransGM_Trench_F':
		case 'GFM_Trench':
		case 'VMDGFM_Trench':
		case 'VMDTransGFM_Trench':
		case 'GM_TrenchLeft':
		case 'VMDGM_TrenchLeft':
		case 'GM_Trench_FLeft':
		case 'GFM_TrenchLeft':
		case 'VMDGFM_TrenchLeft':
		case 'TransGM_Trench':
		case 'TransGM_Trench_F':
		case 'TransGFM_Trench':
		case 'GFM_SuitSkirt':
		case 'GFM_SuitSkirt_F':
		case 'TransGFM_SuitSkirt':
		case 'TransGFM_SuitSkirt_F':
			MultiSkins[6] = Texture'BlackMaskTex';
			MultiSkins[7] = Texture'BlackMaskTex';
		break;
		case 'GM_Jumpsuit':
		case 'MP_Jumpsuit':
		case 'VMDMP_Jumpsuit':
		case 'TransGM_Jumpsuit':
		case 'VMDTransGM_Jumpsuit':
			MultiSkins[5] = Texture'BlackMaskTex';
		break;
		case 'GM_Suit':
		case 'TransGM_Suit':
			MultiSkins[5] = Texture'BlackMaskTex';
			MultiSkins[6] = Texture'BlackMaskTex';
		break;
		default: //GFM_Dress?
		break;
	}
}

simulated function PostBeginPlay()
{
	Super.PostBeginPlay();
	
	Mesh = Owner.Mesh;
	DrawScale = Owner.DrawScale;
	
	Fatness = Owner.Fatness;
	Prepivot = Owner.Prepivot;
	
	ApplyOverlayTexture(Texture);
	
	bTrailerSameRotation = true;
	bAnimByOwner = true;
	
	SetBase(Owner);
}

defaultproperties
{
     BrightnessMult=1.000000
     
     bTravel=True
     Physics=PHYS_Trailer
     DrawType=DT_Mesh
     Style=STY_Translucent
     ScaleGlow=0.700000
     bUnlit=True
     bOwnerNoSee=True
}