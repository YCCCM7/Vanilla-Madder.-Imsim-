//=============================================================================
// Hallucination.
// Do a bunch of fancy, trippy shit, because we are not of this world.
// Even as a non-stoner, I fucking love this thing.
//=============================================================================
class VMDHallucination extends VMDSurrealDeco;

#exec OBJ LOAD FILE=VMDDrugFX

var bool bBobDown;
var float SpinRate, BobRate, BobHeight, CurBobHeight;

var bool bFatnessIn;
var byte FatnessMin, FatnessMax;
var float CurFatness, FatnessChangeRate;

var bool bLODShiftingIn, bLODShiftingOut;
var int LODChangePoint;
var float LODChangeRate;

// Toggle in-world status, so we can be talked to.
function Trigger(Actor Other, Pawn Instigator)
{
	PutInWorld(!bInWorld);
}

function PutInWorld(bool NewInWorld)
{
	Super.PutInWorld(NewInWorld);
	
	if (NewInWorld)
	{
		bLODShiftingIn = True;
		LODBias = 0.001000;
		DrawScale = Sqrt(LODBias);
		LODChangeRate = 0.0;
	}
}

function ApplySpecialStats()
{
	//MADDERS, 1/11/21: Packing this up for early release. We'll appear again once we're properly relevant.
	//Destroy();
	
	Super.ApplySpecialStats();
}

function Tick(float DT)
{
	HalliTickHook(DT);
	
	Super.Tick(DT);
}

state Conversation
{
	event Tick(float deltaTime)
	{
		Super.Tick(DeltaTime);
		
		HalliTickHook(DeltaTime);
	}
}

function HalliTickHook(float DT)
{
	local Rotator R;
	local Vector V;
	local float UseRate;
	
	//----------------------------
	//MADDERS: Spin behavior!
	R.Yaw = SpinRate*DT;
	SetRotation(Rotation + R);
	
	//----------------------------
	//MADDERS: Bob behavior!
	UseRate = BobHeight*DT;
	if (BobHeight - CurBobHeight < BobHeight / 6 || CurBobHeight < BobHeight / 6) UseRate /= 2;
	if (BobHeight - CurBobHeight < BobHeight / 12 || CurBobHeight < BobHeight / 12) UseRate /= 2;
	if (BobHeight - CurBobHeight < BobHeight / 24 || CurBobHeight < BobHeight / 24) UseRate /= 2;
	
	if (!bBobDown)
	{
		if (CurBobHeight < BobHeight)
		{
			CurBobHeight += UseRate;
			V = Vect(0,0,1) * UseRate;
			if (CurBobHeight > BobHeight)
			{
				V.Z -= (CurBobHeight - BobHeight);
				CurBobHeight = BobHeight;
				bBobDown = true;
			}
			SetLocation(Location + V);
 		}
 	}
	else
	{
		if (CurBobHeight > 0)
		{
			CurBobHeight -= UseRate;
			V = Vect(0,0,1) * UseRate;
			if (CurBobHeight < 0)
			{
				V.Z -= (CurBobHeight);
				CurBobHeight = 0;
				bBobDown = false;
			}
			SetLocation(Location - V);
		}
	}
	
	//----------------------------
	//MADDERS: Fatness behavior!
	if (bFatnessIn)
	{
		if (CurFatness > FatnessMin)
		{
			CurFatness -= FatnessChangeRate * DT;
			Fatness = byte(CurFatness);
		}
		else
		{
			bFatnessIn = false;
		}
	}
	else
	{
		if (CurFatness < FatnessMax)
		{
			CurFatness += FatnessChangeRate * DT;
			Fatness = byte(CurFatness);
		}
		else
		{
			bFatnessIn = true;
		}
	}
	
	if (bLODShiftingIn)
	{
		if (LODBias < 1.0)
		{
			if (LODBias <= 0.0)
			{
				PlaySound(Sound'VMDPortalOpen');
			}
			
			LODChangeRate += DT * 0.25;
			
			UseRate = Sqrt(LODChangeRate);
			
			LODBias += UseRate * 0.016 * 0.25;
			DrawScale = Sqrt(LODBias);
		}
		else
		{
			bLODShiftingIn = False;
			LODChangeRate = 0.0;
			LODBias = 1.0;
			DrawScale = 1.0;
		}
	}
	else if (bLODShiftingOut)
	{
		if (LODBias > 0)
		{
			if (LODBias >= 1.0)
			{
				PlaySound(Sound'VMDPortalClose');
			}
			
			LODChangeRate += DT * 0.5;
			
			UseRate = Sqrt(LODChangeRate);
			
			LODBias -= UseRate * 0.016 * 0.5;
			DrawScale = LODBias * LODBias;
		}
		else
		{
			bLODShiftingOut = False;
			LODChangeRate = 0.0;
			LODBias = 0.0;
			DrawScale = 0.0;
			PutInWorld(False);
		}
	}
}	

defaultproperties
{
     bLODShiftingIn=False
     bLODShiftingOut=False
     
     BindName=VMDHallucination
     FatnessMin=40
     FatnessMax=216
     FatnessChangeRate=240.000000
     CurFatness=128.000000
     SpinRate=24576
     BobRate=18.000000
     BobHeight=3.000000
     Physics=PHYS_None
     bInvincible=True
     bCanBeBase=False
     bPushable=False
     Style=STY_Masked
     FamiliarName="Training Hologram"
     UnfamiliarName="Training Hologram"
     ItemName="Training Hologram"
     Mesh=LodMesh'VMDHallucination'
     CollisionRadius=10.000000
     CollisionHeight=10.000000
     Mass=2.000000
     Buoyancy=3.000000
     ScaleGlow=1.500000
     DrawScale=1.2500000
     //Texture=FireTexture'VMDDrugFX.Effects.ZymeDrugEffect'
     Texture=Texture'ZymeBaseTexture'
}
