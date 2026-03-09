//=============================================================================
// VMDTutorialRespecSwitch.
//=============================================================================
class VMDTutorialRespecSwitch extends VMDBufferDeco;

var() bool bFullRespec;
var() float LastPressedTime;
var() localized string ModeNames[2];

function Tick(float DT)
{
	Super.Tick(DT);
	
	UpdateSkin();
}

function Frob(Actor Frobber, Inventory frobWith)
{
	local VMDBufferPlayer VMP;
	
	Super.Frob(Frobber, frobWith);
	
	VMP = GetLastVMP();
	if (VMP != None)
	{
		LastPressedTime = Level.TimeSeconds;
		
		if (bFullRespec)
		{
			LastPressedTime = 0;
			if (VMP.SkillSystem != None)
			{
				VMP.SkillSystem.ResetSkills();
			}
			VMP.SkillPointsSpent = 0;
		}
		VMP.ResetSkillAugments();
		VMP.FormatSkillAugmentPointsLeft();
	}
}

function UpdateSkin()
{
	//MADDERS, 2/22/26: Imagine using the Level.TimeSeconds quirk for positive reasons.
	if (((Level.TimeSeconds - LastPressedTime) < 5) && (LastPressedTime != 0))
	{
		if (!bFullRespec)
		{
			bFullRespec = True;
			PlayAnim('On');
		}
	}
	else
	{
		if (bFullRespec)
		{
			bFullRespec = False;
			PlayAnim('Off');
		}
	}
}

function string VMDGetItemName()
{
	if (bFullRespec)
	{
		return ItemName @ "("$ModeNames[1]$")";
	}
	else
	{
		return ItemName @ "("$ModeNames[0]$")";
	}
}

defaultproperties
{
     ModeNames(0)="Talents"
     ModeNames(1)="ALL"
     Multiskins(0)=Texture'VMDTutorialRespecSwitchTex1'
     
     bInvincible=True
     ItemName="Respec?"
     bPushable=False
     Physics=PHYS_None
     Mesh=LodMesh'DeusExDeco.Switch1'
     DrawScale=2.000000
     CollisionRadius=5.260000
     CollisionHeight=5.940000
     Mass=10.000000
     Buoyancy=12.000000
}
