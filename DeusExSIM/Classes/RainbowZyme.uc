//=============================================================================
// RainbowZyme.
//=============================================================================
class RainbowZyme extends DeusExPickup;

var localized string SnortTip;

function string VMDGetItemName()
{
	return SnortTip;
}

function StartTutorial(VMDBufferPlayer VMP)
{
	local Actor A;
	
	VMP.bDidVMDTraining = True;
	VMP.SaveConfig();
	
	foreach AllActors(class 'Actor', A, 'TutorialStartDispatcher')
	{
		A.Trigger(Self, VMP);
	}
}

function SkipTutorial(VMDBufferPlayer VMP)
{
	local Actor A;
	
	VMP.bDidVMDTraining = True;
	VMP.SaveConfig();
	
	foreach AllActors(class 'Actor', A, 'SkipTutorial')
	{
		A.Trigger(Self, VMP);
	}
}

simulated function BreakItSmashIt(class<fragment> FragType, float size) 
{
	Super.BreakItSmashIt(FragType, Size);
	
	SkipTutorial(VMDBufferPlayer(GetPlayerPawn()));
}

state Activated
{
	function Activate()
	{
		// can't turn it off
	}
	
	function BeginState()
	{
		local VMDBufferplayer VMP;
		
		Super.BeginState();
		
		VMP = VMDBufferPlayer(Owner);
		if (VMP != None)
		{
			StartTutorial(VMP);
			VMP.PlaySound(sound'ZymeSnort', SLOT_None,,, 512);
		}
		
		UseOnce();
	}
Begin:
}

defaultproperties
{
     HungerValue=-1
     bIsFood=True
     bBreakable=True
     bFragile=True
     SnortTip="Snort Me (Left Mouse)"
     M_Activated="You snort the %s"
     MsgCopiesAdded="You found %d %ss"
     
     maxCopies=1
     bCanHaveMultipleCopies=True
     bActivatable=True
     ItemName="???"
     ItemArticle="some"
     PlayerViewOffset=(X=30.000000,Z=-12.000000)
     PlayerViewMesh=LodMesh'DeusExItems.VialCrack'
     PickupViewMesh=LodMesh'DeusExItems.VialCrack'
     ThirdPersonMesh=LodMesh'DeusExItems.VialCrack'
     LandSound=Sound'DeusExSounds.Generic.GlassHit1'
     Icon=Texture'DeusExUI.Icons.BeltIconVial_Crack'
     largeIcon=Texture'DeusExUI.Icons.LargeIconVial_Crack'
     largeIconWidth=24
     largeIconHeight=43
     Description="What... IS this? You feel it needs a try."
     beltDescription="???"
     Mesh=LodMesh'DeusExItems.VialCrack'
     Multiskins(0)=Texture'RainbowZymeTex1'
     CollisionRadius=1.820000
     CollisionHeight=2.820000
     Mass=0.500000
     Buoyancy=0.750000
     PlayerViewScale=2.000000
     PickupViewScale=2.000000
     ThirdPersonScale=2.000000
     DrawScale=2.000000
     
     LightBrightness=255
     LightHue=221
     LightCone=128
     LightEffect=LE_NonIncidence
     LightPeriod=32
     LightRadius=2
     LightType=LT_Pulse
     VolumeBrightness=64
}
