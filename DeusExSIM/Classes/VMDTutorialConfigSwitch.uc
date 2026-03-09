//=============================================================================
// VMDTutorialConfigSwitch.
//=============================================================================
class VMDTutorialConfigSwitch extends VMDBufferDeco;

var() bool bInteger, bFloat;
var() int PropCap;
var() float FloatIncrement, FloatStartPoint, FloatEndPoint, PropSetSoundPitches[16];
var() string PropName;
var() Sound PropSetSounds[16];
var() localized string PropDisplayName, PropDisplayValues[16];

var() Texture BoolTexture;
var Texture IntTextures[16];

function ApplySpecialStats()
{
	Super.ApplySpecialStats();
	
	UpdateSkin();
}

function PostPostBeginPlay()
{
	Super.PostPostBeginPlay();
	
	UpdateSkin();
}

function Frob(Actor Frobber, Inventory frobWith)
{
	local bool BoolVal;
	local int IntVal;
	local float FloatVal;
	local string GetVal;
	local PlayerPawn TPawn;
	local VMDBufferPlayer VMP;
	
	Super.Frob(Frobber, frobWith);
	
	TPawn = GetPlayerPawn();
	VMP = VMDBufferPlayer(TPawn);
	if (TPawn != None)
	{
		GetVal = TPawn.GetPropertyText(PropName);
		if (bFloat)
		{
			FloatVal = (Float(GetVal) + FloatIncrement);
			if (FloatVal > FloatEndPoint)
			{
				FloatVal = FloatStartPoint;
			}
			
			IntVal = (FloatVal - FloatStartPoint) / FloatIncrement;
			if (PropSetSounds[IntVal] != None)
			{
				PlaySound(PropSetSounds[IntVal],,,,, PropSetSoundPitches[IntVal]);
			}
			
			TPawn.SetPropertyText(PropName, String(FloatVal));
			if (VMP != None)
			{
				VMP.ShowHUD(True);
			}
			TPawn.SaveConfig();
			
			UpdateSkin();
		}
		else if (bInteger)
		{
			IntVal = (Int(GetVal) + 1) % PropCap;
			if (PropSetSounds[IntVal] != None)
			{
				PlaySound(PropSetSounds[IntVal],,,,, PropSetSoundPitches[IntVal]);
			}
			
			TPawn.SetPropertyText(PropName, String(IntVal));
			if (VMP != None)
			{
				if (PropName ~= "BarfAugDisplayVisibility")
				{
					VMP.bHUDShowAllAugs = true;
					VMP.bAugDisplayVisible = true;
					if (VMP.BarfAugDisplayVisibility == 2)
					{
						VMP.bAugDisplayVisible = false;
					}
					if (VMP.BarfAugDisplayVisibility > 0)
					{
						VMP.bHUDShowAllAugs = false;
					}
					if (VMP.AugmentationSystem != None)
					{
						VMP.AugmentationSystem.RefreshAugDisplay();
					}
				}
				else if (PropName ~= "FOVLevelBarf")
				{
					VMP.ConsoleCommand("FOV"@string(75+VMP.FOVLevelBarf*5));
				}
				else if (PropName ~= "BarfDodgeClickTime")
				{
					VMP.DodgeClickTime = (VMP.BarfDodgeClickTime * 0.025);
				}
				else if (PropName ~= "BarfTacticalRollTime")
				{
					VMP.TacticalRollTime = (VMP.BarfTacticalRollTime * 0.025) + 0.1;
				}
				VMP.ShowHUD(True);
			}
			TPawn.SaveConfig();
			
			UpdateSkin();
		}
		else
		{
			BoolVal = !Bool(GetVal);
			if (PropSetSounds[int(BoolVal)] != None)
			{
				PlaySound(PropSetSounds[int(BoolVal)],,,,, PropSetSoundPitches[int(BoolVal)]);
			}
			
			TPawn.SetPropertyText(PropName, String(BoolVal));
			if (VMP != None)
			{
				if (PropName ~= "bUseGunplayVersionTwo")
				{
					VMP.UpdateItemRefsualGP2();
				}
				VMP.ShowHUD(True);
			}
			
			TPawn.SaveConfig();
			
			UpdateSkin();
		}
	}
}

function UpdateSkin()
{
	local bool BoolVal;
	local int IntVal;
	local float FloatVal;
	local string GetVal;
	local PlayerPawn TPawn;
	local VMDBufferPlayer VMP;
	
	TPawn = GetPlayerPawn();
	VMP = VMDBufferPlayer(TPawn);
	if (TPawn != None)
	{
		GetVal = TPawn.GetPropertyText(PropName);
		if (bFloat)
		{
			FloatVal = Float(GetVal);
			
			IntVal = (FloatVal - FloatStartPoint) / FloatIncrement;
			Multiskins[0] = IntTextures[IntVal];
			
			if (IntVal == 0)
			{
				PlayAnim('Off');
			}
			else
			{
				PlayAnim('On');
			}
		}
		else if (bInteger)
		{
			IntVal = Int(GetVal);
			
			if (VMP != None)
			{
				if (PropName ~= "FOVLevelBarf")
				{
					IntVal = int((VMP.DefaultFOV - 75) * 0.2);
					VMP.FOVLevelBarf = IntVal;
				}
				else if (PropName ~= "BarfDodgeClickTime")
				{
					IntVal = Round(VMP.DodgeClickTime / 0.025);
					VMP.BarfDodgeClickTime = IntVal;
				}
				else if (PropName ~= "BarfTacticalRollTime")
				{
					IntVal = Round((VMP.TacticalRollTime - 0.1) / 0.025);
					VMP.BarfTacticalRollTime = IntVal;
				}
			}
			
			Multiskins[0] = IntTextures[IntVal];
			
			if (IntVal == 0)
			{
				PlayAnim('Off');
			}
			else
			{
				PlayAnim('On');
			}
		}
		else
		{
			BoolVal = Bool(GetVal);
			
			Multiskins[0] = BoolTexture;
			if (BoolVal)
			{
				PlayAnim('On');
			}
			else
			{
				PlayAnim('Off');
			}
		}
	}
}

function int Round(float In)
{
	local int Cast;
	
	Cast = int(In);
	if (float(Cast) == In) return int(In);
	
	if (In-Cast >= 0.5)
	{
		return int(In)+1;
	}
	else
	{
		return int(In);
	}
}

function string VMDGetItemName()
{
	local int TVal;
	local PlayerPawn TPawn;
	
	TPawn = GetPlayerPawn();
	if (TPawn == None)
	{
		return ItemName;
	}
	else
	{
		if (bFloat)
		{
			TVal = (float(TPawn.GetPropertyText(PropName)) - FloatStartPoint) / FloatIncrement;
		}
		else if (bInteger)
		{
			TVal = int(TPawn.GetPropertyText(PropName));
		}
		else
		{
			if (bool(TPawn.GetPropertyText(PropName)))
			{
				TVal = 1;
			}
		}
		return PropDisplayName @ "("$PropDisplayValues[TVal]$")";
	}
}

defaultproperties
{
     bAlwaysDisplayName=True
     
     PropSetSoundPitches(0)=1.000000
     PropSetSoundPitches(1)=1.000000
     PropSetSoundPitches(2)=1.000000
     PropSetSoundPitches(3)=1.000000
     PropSetSoundPitches(4)=1.000000
     PropSetSoundPitches(5)=1.000000
     PropSetSoundPitches(6)=1.000000
     PropSetSoundPitches(7)=1.000000
     PropSetSoundPitches(8)=1.000000
     PropSetSoundPitches(9)=1.000000
     PropSetSoundPitches(10)=1.000000
     PropSetSoundPitches(11)=1.000000
     PropSetSoundPitches(12)=1.000000
     PropSetSoundPitches(13)=1.000000
     PropSetSoundPitches(14)=1.000000
     PropSetSoundPitches(15)=1.000000
     BoolTexture=Texture'VMDTutorialConfigSwitchTex1'
     IntTextures(0)=Texture'VMDTutorialConfigSwitchTex1Int0'
     IntTextures(1)=Texture'VMDTutorialConfigSwitchTex1Int1'
     IntTextures(2)=Texture'VMDTutorialConfigSwitchTex1Int2'
     IntTextures(3)=Texture'VMDTutorialConfigSwitchTex1Int3'
     IntTextures(4)=Texture'VMDTutorialConfigSwitchTex1Int4'
     IntTextures(5)=Texture'VMDTutorialConfigSwitchTex1Int5'
     IntTextures(6)=Texture'VMDTutorialConfigSwitchTex1Int6'
     IntTextures(7)=Texture'VMDTutorialConfigSwitchTex1Int7'
     IntTextures(8)=Texture'VMDTutorialConfigSwitchTex1Int8'
     IntTextures(9)=Texture'VMDTutorialConfigSwitchTex1Int9'
     IntTextures(10)=Texture'VMDTutorialConfigSwitchTex1Int10'
     IntTextures(11)=Texture'VMDTutorialConfigSwitchTex1Int11'
     IntTextures(12)=Texture'VMDTutorialConfigSwitchTex1Int12'
     IntTextures(13)=Texture'VMDTutorialConfigSwitchTex1Int13'
     IntTextures(14)=Texture'VMDTutorialConfigSwitchTex1Int14'
     IntTextures(15)=Texture'VMDTutorialConfigSwitchTex1Int15'
     PropDisplayValues(0)="Disabled"
     PropDisplayValues(1)="Enabled"
     Multiskins(0)=Texture'VMDTutorialConfigSwitchTex1'
     
     bInvincible=True
     ItemName="ERR"
     bPushable=False
     Physics=PHYS_None
     Mesh=LodMesh'DeusExDeco.Switch1'
     DrawScale=2.000000
     CollisionRadius=5.260000
     CollisionHeight=5.940000
     Mass=10.000000
     Buoyancy=12.000000
}
