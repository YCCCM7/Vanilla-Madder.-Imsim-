//=============================================================================
// MissionHousing.
//=============================================================================
class MissionHousing extends MissionScript;

var int LastCredits;

function FirstFrame()
{
	Super.FirstFrame();
	
	if (VMDBufferPlayer(Player) != None)
	{
		VMDBufferPlayer(Player).bMSDisabledHungerStress = True;
	}
}

function PreTravel()
{
	Super.PreTravel();
}

function Timer()
{
	local int TCredits;
	
	Super.Timer();
	
	if (LastCredits == -99999)
	{
		TCredits = Flags.GetInt('VHLC');
		if (TCredits <= 0)
		{
			TCredits = Player.Credits;
			Flags.SetInt('VHLC', TCredits);
		}
		LastCredits = TCredits;
	}
	else
	{
		TCredits = Flags.GetInt('VHLC');
		
		if (LastCredits > TCredits)
		{
			TCredits = TCredits;
		}
		else if (TCredits > LastCredits)
		{
			TCredits = LastCredits;
			Flags.SetInt('VHLC', TCredits);
		}
		
		if (Player.Credits > TCredits)
		{
			Player.Credits = TCredits;
		}
	}
}

function VMDUpdateLastCredits(int NewCredits)
{
	LastCredits = NewCredits;
	Flags.SetInt('VHLC', NewCredits);
	Player.Credits = NewCredits;
}

defaultproperties
{
     LastCredits=-99999
     checkTime=0.0166666
}
