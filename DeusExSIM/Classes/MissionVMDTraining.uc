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
		
		//TESTING!
		//Flags.SetBool('VMDTutorialFlag1', False);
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
			
			/*if (!VMP.bPromptedPhotosensitivity)
			{
				VMP.bPromptedPhotosensitivity = True;
				Player.InvokeUIScreen(class'VMDPhotosensitivityMessageBoxWindow');
			}
			else if (VMP.bEpilepsyReduction)
			{
				class'VMDPhotosensitivityMessageBoxWindow'.Static.EnablePhotosensitivity(VMP);
			}*/
			
			if (class'VMDStaticFunctions'.Static.IsPlayerDamaged(VMP))
			{
				VMP.HealPlayer(600);
			}
		}
		
		if (Flags.GetBool('VMDTutorialFlag1'))
		{
			forEach AllActors(class'Actor', A, 'SetTutorialFlag1')
			{
				A.Trigger(Player, Player);
			}
		}
		else
		{
			forEach AllActors(class'Actor', A, 'StartStandardConvo')
			{
				A.Trigger(Player, Player);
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
	
	//Super.Timer();
	
	// make sure our flags are initialized correctly
	if (flags == None)
	{
		InitStateMachine();
		
		//We cannot load savegames in VMD training, go crazy.
		if (player != None)
		{
			FirstFrame();
		}
	}
}

defaultproperties
{
     checkTime=0.350000
}
