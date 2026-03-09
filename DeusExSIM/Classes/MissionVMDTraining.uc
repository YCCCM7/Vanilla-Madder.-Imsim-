//=============================================================================
// MissionVMDTraining.
//=============================================================================
class MissionVMDTraining extends MissionScript;

// ----------------------------------------------------------------------
// FirstFrame()
// 
// Stuff to check at first frame
// ----------------------------------------------------------------------

function FirstFrame()
{
	local Actor A;
	local VMDBufferPlayer VMP;
	
	Super.FirstFrame();
	
	// zero the player's skill points
	Player.SkillPointsTotal = 0;
	Player.SkillPointsAvail = 0;
	
	if (localURL == "00_VMDTRAINING")
	{
		VMP = VMDBufferPlayer(Player);
		
		if (VMP != None)
		{
			if (!VMP.bPromptedFemaleTutorial)
			{
				VMP.bPromptedFemaleTutorial = True;
				VMP.SaveConfig();
				Player.InvokeUIScreen(class'VMDGenderMessageBoxWindow');
			}
			else
			{
				if (VMP.bPreferFemaleTutorial)
				{
					class'VMDGenderMessageBoxWindow'.Static.MakePlayerFemale(VMP);
				}
				else
				{
					class'VMDGenderMessageBoxWindow'.Static.MakePlayerMale(VMP);
				}
			}
		}
		
		Flags.SetBool('VMDTutorialFlag1', class'VMDStaticFunctions'.Static.GetPhase2Flag(Self, "Did Tutorial"));
		Flags.SetBool('VMDTutorialFlag2', class'VMDStaticFunctions'.Static.GetPhase2Flag(Self, "Asked Own Nature"));
		Flags.SetBool('VMDTutorialFlag3', class'VMDStaticFunctions'.Static.GetPhase2Flag(Self, "Did New Game"));
		Flags.SetBool('VMDTutorialFlag4', class'VMDStaticFunctions'.Static.GetPhase2Flag(Self, "25 Infamy"));
		Flags.SetBool('VMDTutorialFlag5', class'VMDStaticFunctions'.Static.GetPhase2Flag(Self, "Beat Nightmare+"));
		Flags.SetBool('VMDTutorialFlag6', class'VMDStaticFunctions'.Static.GetPhase2Flag(Self, "Killed Revenant"));
		Flags.SetBool('VMDTutorialFlag7', class'VMDStaticFunctions'.Static.GetPhase2Flag(Self, "Beat Condemned (No Cheats)"));
		Flags.SetBool('VMDTutorialFlag8', class'VMDStaticFunctions'.Static.GetPhase2Flag(Self, "Shepherd Left"));
		Flags.SetBool('VMDTutorialFlag9', class'VMDStaticFunctions'.Static.GetPhase2Flag(Self, "Cheater"));
		Flags.SetBool('VMDTutorialFlag10', class'VMDStaticFunctions'.Static.GetPhase2Flag(Self, "???"));
		
		//TESTING!
		//Flags.SetBool('VMDTutorialFlag1', False);
		//Flags.SetBool('VMDTutorialFlag2', False);
		Flags.SetBool('VMDTutorialFlag3', False);
		Flags.SetBool('VMDTutorialFlag4', False);
		Flags.SetBool('VMDTutorialFlag5', False);
		Flags.SetBool('VMDTutorialFlag6', False);
		Flags.SetBool('VMDTutorialFlag7', False);
		Flags.SetBool('VMDTutorialFlag8', False);
		Flags.SetBool('VMDTutorialFlag9', False);
		Flags.SetBool('VMDTutorialFlag10', False);
		
		if (Flags.GetBool('VMDTutorialFlag1'))
		{
			forEach AllActors(class'Actor', A)
			{
				if (A.Tag == 'StopDoorJitter')
				{
					A.Trigger(Player, Player);
				}
				else if (A.Tag == 'FastStartDispatcher')
				{
					A.Trigger(Player, Player);
				}
			}
		}
		
		if ((Flags.GetBool('VMDTutorialFlag2') && !Flags.GetBool('VMDTutorialFlag3')) || Flags.GetBool('VMDTutorialFlag8'))
		{
			forEach AllActors(class'Actor', A)
			{
				if (A.Tag == 'RevealPortals')
				{
					A.Trigger(Player, Player);
				}
			}
		}
	}
}

// ----------------------------------------------------------------------
// ----------------------------------------------------------------------

function Timer()
{
	local Actor A;
	local Object TObject;
	local VMDBufferPlayer VMP;
	
	if (Flags != None)
	{
		VMP = VMDBufferPlayer(Player);
		if (VMP != None)
		{
			VMP.Energy = VMP.EnergyMax;
			
			if (!VMP.bPromptedPhotosensitivity)
			{
				VMP.bPromptedPhotosensitivity = True;
				Player.InvokeUIScreen(class'VMDPhotosensitivityMessageBoxWindow');
			}
			else if (VMP.bEpilepsyReduction)
			{
				class'VMDPhotosensitivityMessageBoxWindow'.Static.EnablePhotosensitivity(VMP);
			}
			
			if (class'VMDStaticFunctions'.Static.IsPlayerDamaged(VMP))
			{
				VMP.HealPlayer(600);
			}
		}
		
		if (Flags.GetBool('VMDTutorialFlag1'))
		{
			forEach AllObjects(class'Object', TObject)
			{
				if (HUDBaseWindow(TObject) != None)
				{
					HUDBaseWindow(TObject).StyleChanged();
				}
				else if (HUDObjectSlot(TObject) != None)
				{
					HUDObjectSlot(TObject).StyleChanged();
				}
			}
		}
	}
	
	forEach AllActors(class'Actor', A)
	{
		if (A.Location.Z > -799) continue;
		if (SuperSoyFood(A) != None) continue;
		
		if (Carcass(A) != None)
		{
			Carcass(A).bUnlit = True;
			Carcass(A).ScaleGlow = 5.0;
		}
		
		if (Fragment(A) != None || Inventory(A) != None || Carcass(A) != None)
		{
			if ((A.Owner == None) && (A.Lifespan <= 0))
			{
				A.Lifespan = 10.0;
			}
			else if ((A.Owner != None) && (A.Lifespan > 0))
			{
				A.Lifespan = 0.0;
			}
		}
	}
	
	Super.Timer();
}

defaultproperties
{
}
