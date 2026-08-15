//=============================================================================
// MissionIntro.
//=============================================================================
class MissionIntro extends MissionScript;

var bool bDidSecondFrame; //MADDERS, 6/16/26: Avoids looping convos, in theory.
var byte savedSoundVolume;

// ----------------------------------------------------------------------
// InitStateMachine()
// ----------------------------------------------------------------------

function InitStateMachine()
{
	Super.InitStateMachine();
	
	// Destroy all flags!
	flags.DeleteAllFlags();
	
	// Set the PlayerTraveling flag (always want it set for 
	// the intro and endgames)
	flags.SetBool('PlayerTraveling', True, True, 0);
}

// ----------------------------------------------------------------------
// FirstFrame()
// 
// Stuff to check at first frame
// ----------------------------------------------------------------------

function FirstFrame()
{
	local BobPage bob;

	Super.FirstFrame();

	if (player != None)
	{
		// Make sure all the flags are deleted.
		DeusExRootWindow(Player.rootWindow).ResetFlags();
		
		// Find our buddy Bob, because he has the conversation!
		/*foreach AllActors(class'BobPage', bob)
			break;
		
		if (bob != None)
		{
			// Start the conversation
			player.StartConversationByName('Intro', bob, False, True);
		}*/
		
		// turn down the sound so we can hear the speech
		savedSoundVolume = SoundVolume;
		SoundVolume = 32;
		Player.SetInstantSoundVolume(SoundVolume);
	}
}

function VMDSecondFrame()
{
	local BobPage bob;
	
	if (bDidSecondFrame) return;
	
	bDidSecondFrame = True;
	
	if (player != None)
	{
		// Find our buddy Bob, because he has the conversation!
		foreach AllActors(class'BobPage', bob)
			break;
		
		if (bob != None)
		{
			// Start the conversation
			player.StartConversationByName('Intro', bob, False, True);
		}
	}
}

// ----------------------------------------------------------------------
// PreTravel()
// 
// Set flags upon exit of a certain map
// ----------------------------------------------------------------------

function PreTravel()
{
	// restore the sound volume
	SoundVolume = savedSoundVolume;
	if (Player != None)
	{
		Player.SetInstantSoundVolume(SoundVolume);
	}
	Super.PreTravel();
}

// ----------------------------------------------------------------------
// Timer()
//
// Main state machine for the mission
// ----------------------------------------------------------------------

function Timer()
{
	//MADDERS, 4/1/26: Delay bob page talking by one more timer iteration,
	//hopefully defeating the load time line interruption.
	if (Flags != None)
	{
		VMDSecondFrame();
	}
	
	Super.Timer();
	
	// After the Intro conversation is over, tell the player to go on
	// to the next map (which will either be the main menu map or 
	// the first game mission if we're starting a new game.
	
	if (flags.GetBool('Intro_Played'))
	{
		flags.SetBool('Intro_Played', False,, 1);
		if (Player != None)
		{
			player.PostIntro();
		}
	}
}

// ----------------------------------------------------------------------
// ----------------------------------------------------------------------

defaultproperties
{
}
