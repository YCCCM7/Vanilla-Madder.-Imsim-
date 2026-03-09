//=============================================================================
// Speech Bubble. We give sweet tips during training.
//=============================================================================
class VMDSpeechBubble extends VMDInformationDevices;

var bool bBobDown;
var float SpinRate, BobRate, BobHeight, CurBobHeight;

var localized string TipsHeaders[32], Tips[32], OverrideNames[32];
var() int TipIndex; //MADDERS: So we can both localize and diversify from one class.

//MADDERS: Put some dressing on our shameless nature by which we spawn inside
//the player's view on a couple of occasions.
function SpawnExplosionEffect()
{
	local ExplosionLight light;
	local int i;
	local Rotator rot;
	local SphereEffect sphere;
   	local ExplosionSmall expeffect;
	
	PlaySound(Sound'EMPGrenadeExplode');
	
	// draw a pretty explosion
	light = Spawn(class'ExplosionLight',,, Location);
	if (light != None)
	{
         	light.RemoteRole = ROLE_None;
		light.size = 8;
		light.LightHue = 128;
		light.LightSaturation = 96;
		light.LightEffect = LE_Shell;
	}

	expeffect = Spawn(class'ExplosionSmall',,, Location);
   	if (expeffect != None)
      		expeffect.RemoteRole = ROLE_None;
	
	// draw a cool light sphere
	sphere = Spawn(class'SphereEffect',,, Location);
	if (sphere != None)
   	{
         	sphere.RemoteRole = ROLE_None;
		sphere.size = 256 / 32.0;
   	}
}

function PostBeginPlay()
{
	Super.PostBeginPlay();
	
	UpdateWrittenData();
}

function UpdateWrittenData()
{
	TipIndex = Clamp(TipIndex, 0, ArrayCount(Tips)-1);
	
	TextHeader = TipsHeaders[TipIndex];
	Text = Tips[TipIndex];
}

function Tick(float DT)
{
	local Rotator R;
	local Vector V;
	local float UseRate;
	
	R.Yaw = SpinRate*DT;
	SetRotation(Rotation + R);
	
	if (AReader != None)
	{
		ScaleGlow = Default.ScaleGlow * 0.125;
	}
	else
	{
		ScaleGlow = Default.ScaleGlow;
	}
	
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
	
	Super.Tick(DT);
}

function string VMDGetItemName()
{
	return OverrideNames[TipIndex];
}

defaultproperties
{
     TipsHeaders(0)="NOTE FOR MODERN PLAYERS:"
     TipsHeaders(1)="NOTE FOR MODERN PLAYERS:"
     Tips(0)="In VMD, many default keys have been changed, and the DX devs did the opposite of future proofing for that. Things such as right mouse to use scopes, or F to interact. You can check the new defaults (and change them) in the escape menu, under Settings > Keyboard/Mouse."
     Tips(1)="In VMD, many default keys have been changed, Things such as right mouse to use scopes, or F to interact. You can check the new defaults (and change them) in the escape menu, under Settings > Keyboard/Mouse."
     OverrideNames(0)="Read Me (Press F)"
     OverrideNames(1)="Read Me (Press F)"
     SpinRate=24576
     BobRate=18.000000
     BobHeight=6.000000
     DrawScale=1.000000
     Physics=PHYS_None
     bAddToDataVault=True
     bInvincible=True
     bCanBeBase=False
     ItemName="Hallucination[?]"
     Mesh=LodMesh'VMDSpeechBubble'
     CollisionRadius=12.000000
     CollisionHeight=10.000000
     Mass=2.000000
     Buoyancy=3.000000
     ScaleGlow=1.500000
     bUnlit=True
}
