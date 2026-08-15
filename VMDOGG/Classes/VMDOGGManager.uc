//=============================================================================
// VMDOGGManager. Limit our hard dependency on DXOGG.
//=============================================================================
class VMDOGGManager extends VMDOGGManagerStub;

var DXOGGMusicManager LastManager;

function SpawnDXOGG()
{
	if (LastManager == None)
	{
		LastManager = Spawn(class'DXOGGMusicManager');
	}
}

function VMDSetDXOGG(string NewMusic)
{
	local PlayerPawn TPawn;
	local DXOggMusicManager TOGG;
	
	TPawn = GetPlayerPawn();
	if (TPawn == None) return;
	
	forEach AllActors(class'DXOggMusicManager', TOgg)
	{
		SetOGGMusic(TOGG, NewMusic);
	}
}

function RebootRetroOGGMusic(Actor TempTether)
{
	local DXOggMusicManager TOGG;
	
	if (TempTether == None) return;
	
	forEach TempTether.AllActors(class'DXOggMusicManager', TOgg)
	{
		TOgg.bRetroLoad = True;
		TOgg.UnPause();
	}
	VMDPauseOgg();
	VMDUnpauseOgg();
}

function SetOGGMusic(DXOGGMusicManager TarOgg, string NewMusic)
{
	local VMDBufferPlayer VMP;
	
	VMP = VMDBufferPlayer(GetPlayerPawn());
	
	if (TarOGG == None) return;
	
	TarOgg.bRetroLoad = True;
	TarOgg.SetPropertyText("AmbientIntroOGGFile", NewMusic);
	TarOgg.SetPropertyText("AmbientOGGFile", NewMusic);
	TarOgg.SetPropertyText("CombatIntroOGGFile", NewMusic);
	TarOgg.SetPropertyText("CombatOGGFile", NewMusic);
	TarOgg.SetPropertyText("ConversationIntroOGGFile", NewMusic);
	TarOgg.SetPropertyText("ConversationOGGFile", NewMusic);
	TarOgg.SetPropertyText("OutroOGGFile", NewMusic);
	TarOgg.SetPropertyText("DeathOGGFile", NewMusic);
	TarOgg.SetPropertyText("bRetroLoad", "True");
	if ((NewMusic != "") && (CAPS(NewMusic) != "NOTHING.OGG"))
	{
		TarOgg.SetPropertyText("MusicMode", "MUS_Combat");
		if (VMP != None)
		{
			VMP.ClientSetMusic(None, 5, 255, MTRAN_FastFade);
		}
	}
	else
	{
		TarOgg.SetPropertyText("MusicMode", "MUS_Conversation");				
	}
	TarOgg.CheckPaths();
	TarOgg.UnPause();
}

function VMDPauseOGG()
{
	local PlayerPawn TPawn;
	local DXOggMusicManager TOGG;
	
	TPawn = GetPlayerPawn();
	if (TPawn == None) return;
	
	forEach AllActors(class'DXOggMusicManager', TOgg)
	{
		TOgg.Pause();
	}
}

function VMDUnpauseOGG()
{
	local PlayerPawn TPawn;
	local DXOggMusicManager TOGG;
	
	TPawn = GetPlayerPawn();
	if (TPawn == None) return;
	
	forEach AllActors(class'DXOggMusicManager', TOgg)
	{
		TOgg.UnPause();
	}
}

function string GetMusicMode()
{
	local PlayerPawn TPawn;
	local DXOggMusicManager TOGG;
	
	TPawn = GetPlayerPawn();
	if (TPawn == None) return "";
	
	forEach AllActors(class'DXOggMusicManager', TOgg)
	{
		return TOgg.GetPropertyText("MusicMode");
	}
}

defaultproperties
{
}
