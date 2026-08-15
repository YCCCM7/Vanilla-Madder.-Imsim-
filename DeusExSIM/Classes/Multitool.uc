//=============================================================================
// Multitool.
//=============================================================================
class Multitool extends SkilledTool;

var float MaxRange, HackPotency;
var int HandSkinIndex;
var MultitoolKeypadOverlayManager LastKeypadManager;
var Actor LastHackTarget;

function GenerateSkilledBreak(float HackValue)
{
	HackValue = (1.0 - HackValue);
	if ((VMDHasSkillAugment('ElectronicsSpeed')))
	{
		HackValue = HackValue ** 2;
	}
	
	PlaySound(Sound'Beep6', SLOT_Misc,,,, VMDGetMiscPitch2());
	Owner.AISendEvent('MegaFutz', EAITYPE_Audio, 5.0, 600 * Sqrt(HackValue));
	Owner.AISendEvent('LoudNoise', EAITYPE_Audio, 5.0, 1200 * Sqrt(HackValue));
}

//MADDERS: Use render of overlays to show JC hands.
simulated event RenderOverlays( Canvas Can )
{
	local bool bFemale;
	local byte OldFatness;
	local int i;
	local Texture TTex, NonHandTex[8];
	local VMDBufferPlayer VMBP;
	
 	//Object load annoying. Do this instead.
 	VMBP = VMDBufferPlayer(Owner);
	if (VMBP != None)
 	{
		bFemale = VMBP.bAssignedFemale;
	}
	
 	//Object load annoying. Do this instead.
 	if ((HandSkinIndex > -1) && (DeusExPlayer(Owner) != None) && (!VMDOwnerIsCloaked()))
 	{
  		switch (DeusExPlayer(Owner).PlayerSkin)
  		{
   			case 0: //White
				if (bFemale)
				{
					TTex = Texture'NewHand01Female';
				}
				else
				{
    					TTex = Texture'NewHand01';
				}
   			break;
   			case 1: //Black
				if (bFemale)
				{
					TTex = Texture'NewHand02Female';
				}
				else
				{
    					TTex = Texture'NewHand02';
				}
   			break;
   			case 2: //Brown
				if (bFemale)
				{
					TTex = Texture'NewHand03Female';
				}
				else
				{
    					TTex = Texture'NewHand03';
				}
   			break;
   			case 3: //Redhead
				if (bFemale)
				{
					TTex = Texture'NewHand04Female';
				}
				else
				{
    					TTex = Texture'NewHand04';
				}
   			break;
   			case 4: //Pale
				if (bFemale)
				{
					TTex = Texture'NewHand05Female';
				}
				else
				{
    					TTex = Texture'NewHand05';
				}
   			break;
  		}
  		
		OldFatness = Fatness;
		if (bFemale)
		{
			Fatness = Max(0, Fatness - 3);
		}
		
		for(i=0; i<ArrayCount(Multiskins); i++)
		{
			NonHandTex[i] = Multiskins[i];
			Multiskins[i] = Texture'PinkMaskTex';
		}
  		MultiSkins[HandSkinIndex] = TTex;
  		Super.RenderOverlays(Can);
		
		Fatness = OldFatness;
		for(i=0; i<ArrayCount(Multiskins); i++)
		{
			Multiskins[i] = NonHandTex[i];
		}
   		MultiSkins[HandSkinIndex] = Texture'PinkMaskTex';
 		Super.RenderOverlays(Can);
  		
  		MultiSkins[HandSkinIndex] = Default.Multiskins[HandSkinIndex];
 	}
 	else
 	{
  		Super.RenderOverlays(Can);
 	}
}

// ----------------------------------------------------------------------
// TestMPBeltSpot()
// Returns true if the suggested belt location is ok for the object in mp.
// ----------------------------------------------------------------------

simulated function bool TestMPBeltSpot(int BeltSpot)
{
   	return (BeltSpot == 8);
}

simulated function PreBeginPlay()
{
	Super.PreBeginPlay();

	// If this is a netgame, then override defaults
	if ( Level.NetMode != NM_StandAlone )
		MaxCopies = 5;
}

function UseOnce()
{
	local float HackValue;
	local DeusExPlayer Player;
	
	Player = DeusExPlayer(Owner);
	if (HackableDevices(LastHackTarget) != None)
	{
		if ((HackableDevices(LastHackTarget).bAltHacking) && (!(HackableDevices(LastHackTarget).HackStrength ~= 0.0)))
		{
			HackValue = 0.1;
			if ((Player != None) && (Player.SkillSystem != None))
			{
				HackValue = Player.SkillSystem.GetSkillLevelValue(class'SkillTech');
			}
			GenerateSkilledBreak(HackValue);
			
			HackableDevices(LastHackTarget).bAltHacking = false;
		}
	}
	LastHackTarget = None;
	
	Super.UseOnce();
}

function float GetHackPotency(Actor RelTar)
{
 	local float Ret, SM, SV;
 	local int SL, i, CC, AC;
	local DeusExPlayer Player;
	
	Ret = 0.1;
	
	if ((DeusExPlayer(Owner) != None) && (DeusExPlayer(Owner).SkillSystem != None))
	{
		Ret = DeusExPlayer(Owner).SkillSystem.GetSkillLevelValue(class'SkillTech');
	}
	if ((Keypad(RelTar) != None) && (VMDHasSkillAugment('ElectronicsKeypads')))
	{
		//MADDERS, 7/24/23: This talent has been overhauled now.
		//Ret *= 1.35;
	}
	
	return Ret;
}

//MADDERS: Scale multitool count upwards with the relevant skill augment.
function int VMDConfigureMaxCopies()
{
	local int Ret;
	
	Ret = MaxCopies;
	if (VMDHasSkillAugment('TagTeamInvaderCapacity'))
	{
		Ret += 10;
	}
	return Ret;
}

defaultproperties
{
     SelectTilt(0)=(X=20.000000,Y=10.000000)
     SelectTilt(1)=(X=25.000000,Y=5.000000)
     SelectTiltIndices=2
     SelectTiltTimer(0)=0.000000
     SelectTiltTimer(1)=0.500000
     
     DownTilt(0)=(X=7.500000,Y=-20.000000)
     DownTilt(1)=(X=2.500000,Y=-25.000000)
     DownTiltIndices=2
     DownTiltTimer(0)=0.000000
     DownTiltTimer(1)=0.350000
     
     UseLoopTilt(0)=(X=-5.000000,Y=-2.500000)
     UseLoopTilt(1)=(X=5.000000,Y=-2.500000)
     UseLoopTilt(2)=(X=-5.000000,Y=-2.500000)
     UseLoopTilt(3)=(X=3.750000,Y=8.125000)
     UseLoopTilt(4)=(X=-5.000000,Y=-2.500000)
     UseLoopTilt(5)=(X=6.250000,Y=10.833000)
     UseLoopTiltIndices=6
     UseLoopTiltTimer(0)=0.000000
     UseLoopTiltTimer(1)=0.150000
     UseLoopTiltTimer(2)=0.300000
     UseLoopTiltTimer(3)=0.450000
     UseLoopTiltTimer(4)=0.650000
     UseLoopTiltTimer(5)=0.850000
     
     UseBeginTilt(0)=(X=-10.000000,Y=5.000000)
     UseBeginTilt(1)=(X=-2.500000,Y=5.000000)
     UseBeginTiltIndices=2
     UseBeginTiltTimer(0)=0.000000
     UseBeginTiltTimer(1)=0.500000
     
     UseEndTilt(0)=(X=10.000000,Y=-5.000000)
     UseEndTilt(1)=(X=2.500000,Y=-5.000000)
     UseEndTiltIndices=2
     UseEndTiltTimer(0)=0.000000
     UseEndTiltTimer(1)=0.450000
     
     MsgCopiesAdded="You found %d %ss"
     
     HackPotency=0.003000
     MaxRange=112 //EQUAL TO FROB DISTANCE!
     HandSkinIndex=5
     UseSound=Sound'DeusExSounds.Generic.MultitoolUse'
     //MADDERS: Nerfing this by 10, since the augment can increase by 10.
     maxCopies=10
     bCanHaveMultipleCopies=True
     ItemName="Multitool"
     PlayerViewOffset=(X=30.000000,Y=12.000000,Z=-18.000000)
     PlayerViewMesh=LodMesh'DeusExItems.MultitoolPOV'
     LeftPlayerViewMesh=LodMesh'MultitoolPOVLeft'
     PickupViewMesh=LodMesh'DeusExItems.Multitool'
     ThirdPersonMesh=LodMesh'DeusExItems.Multitool3rd'
     LeftThirdPersonMesh=LodMesh'Multitool3rdLeft'
     LandSound=Sound'DeusExSounds.Generic.PlasticHit2'
     Icon=Texture'DeusExUI.Icons.BeltIconMultitool'
     largeIcon=Texture'DeusExUI.Icons.LargeIconMultitool'
     largeIconWidth=28
     largeIconHeight=46
     Description="A disposable electronics tool. By using electromagnetic resonance detection and frequency modulation to dynamically alter the flow of current through a circuit, skilled agents can use the multitool to manipulate code locks, cameras, autogun turrets, alarms, or other security systems."
     beltDescription="MULTITOOL"
     Mesh=LodMesh'DeusExItems.Multitool'
     CollisionRadius=4.800000
     CollisionHeight=0.860000
     Mass=1.000000 //MADDERS: There's 0% chance this shit weighs 20 lbs per 1 lockpick. Likely, this is 1 lb in a stack of 20.
     Buoyancy=0.500000
}
