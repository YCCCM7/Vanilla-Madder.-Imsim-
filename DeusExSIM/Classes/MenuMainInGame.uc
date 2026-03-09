//=============================================================================
// MenuMainInGame
// MADDERS: Return to menu instead of starting a new game. This fixes SO many bugs.
//=============================================================================
class MenuMainInGame extends MenuUIMenuWindow;

var string TitleForced;
var localized string TitleScreenMessage, VMDTrainingMessage;
var localized string GallowsSaveGameLabel, CondemnedSaveGameLabel, CondemnedLoadGameLabel, CondemnedNoLoadGameLabel;

// ----------------------------------------------------------------------
// InitWindow()
//
// Initialize the Window
// ----------------------------------------------------------------------

event InitWindow()
{
	Super.InitWindow();

	UpdateButtonStatus();
	ShowVersionInfo();
}

// ----------------------------------------------------------------------
// UpdateButtonStatus()
// ----------------------------------------------------------------------

function UpdateButtonStatus()
{
	local bool bSaveException;
	local string TarDir;
	local DeusExLevelInfo info;
	local VMDBufferPlayer VMP;
	
	info = player.GetLevelInfo();
	VMP = VMDBufferPlayer(Player);
	
	// Disable the "Save Game" and "Back to Game" menu choices
	// if the player's dead or we're on the logo map.
	//
	// Also don't allow the user to save if a DataLink is playing
	
   	// Don't disable in mp if dead.
	
	bSaveException = class'VMDStaticFunctions'.Static.VMDIsSaveExceptionMap(VMP);
	
	if ((info != None && info.MissionNumber < 0) || bSaveException || player.IsInState('Dying') || player.IsInState('Paralyzed') || player.IsInState('Interpolating'))
	{
      		if (Player.Level.NetMode == NM_Standalone)
      		{
         		winButtons[1].SetSensitivity(False);
         		//winButtons[8].SetSensitivity(False);
      		}
   	}
	else if ((VMP != None) && (class'VMDStaticFunctions'.Static.UseGallowsSaveGate(VMP)) && (VMP.GallowsSaveGateTime > 1000))
	{
		WinButtons[1].SetButtonText(CondemnedSaveGameLabel);
		WinButtons[1].SetSensitivity(False);
		TarDir = GetConfig("Core.System", "SavePath")$"/Save9999";
		if (class'VMDNative.VMDFileFinder'.Static.FindFileAt(TarDir))
		{
			WinButtons[2].SetButtonText(CondemnedLoadGameLabel);
			WinButtons[2].SetSensitivity(False);
		}
		else
		{
			WinButtons[2].SetButtonText(CondemnedNoLoadGameLabel);
			WinButtons[2].SetSensitivity(False);
		}
	}
	else if ((VMP != None) && (class'VMDStaticFunctions'.Static.UseGallowsSaveGate(VMP)) && (VMP.GallowsSaveGateTimer > 1.0))
	{
		WinButtons[1].SetButtonText(SprintF(GallowsSaveGameLabel, int(VMP.GallowsSaveGateTimer+0.99)));
		WinButtons[1].SetSensitivity(False);
	}
	
	if (Info != None)
	{
		if (Info.MapName ~= "00_TRAINING")
		{
			WinButtons[4].SetSensitivity(False);
		}
		else if (Info.MapName ~= "00_VMDTRAINING")
		{
			WinButtons[5].SetSensitivity(False);
		}
	}
	
   	// Disable the "Save Game", "New Game", "Intro", "Training" and "Load Game" menu choices if in multiplayer
   	if (player.Level.Netmode != NM_Standalone)
   	{
      		winButtons[0].SetSensitivity(False);
      		winButtons[1].SetSensitivity(False);
      		winButtons[2].SetSensitivity(False);
      		winButtons[4].SetSensitivity(False);
      		winButtons[5].SetSensitivity(False);
   	}
	
	// Don't allow saving if a datalink is playing
	//----------------------
	// MADDERS: Allow saving during datalink.
	//Update, 10/26/24: But not during the small period where bad stuff happens.
	if ((Player.DataLinkPlay != None) && (Player.DataLinkPlay.bStartTransmission || (Player.DataLinkPlay.bEndTransmission && Player.DataLinkPlay.DataLinkQueue[0] != None)))
	{
		WinButtons[1].SetSensitivity(False);
	}
	
	// DEUS_EX_DEMO - Uncomment when building demo
	//
	// Disable the "Play Intro" button for the demo
//	winButtons[5].SetSensitivity(False);
}

// ----------------------------------------------------------------------
// ShowVersionInfo()
// ----------------------------------------------------------------------

function ShowVersionInfo()
{
	local TextWindow version;

	version = TextWindow(NewChild(Class'TextWindow'));
	// version.SetTextMargins(0, 0);
	version.SetTextMargins(57, 6);
	// version.SetWindowAlignments(HALIGN_Right, VALIGN_Bottom);
	version.SetWindowAlignments(HALIGN_Left, VALIGN_Bottom,, -8);
	version.SetTextColorRGB(255, 255, 255);
	// version.SetTextAlignments(HALIGN_Right, VALIGN_Bottom);
	version.SetTextAlignments(HALIGN_Left, VALIGN_Bottom);
	// version.SetText(player.GetDeusExVersion());
	version.SetText("Using DX: Transcended" @ Human(player).BuildVersionString());
}

// ----------------------------------------------------------------------
// ----------------------------------------------------------------------

//MADDERS: Always, always, ALWAYS show our title at the start screen, regardless of localization.
function SetTitle(String newTitle)
{
	//winTitle.SetTitle(newTitle);
	winTitle.SetTitle(TitleForced);
}

function ProcessCustomMenuButton(string key)
{
	switch(key)
	{
		case "TITLE SCREEN":
			ConfirmTitleScreen();
		break;
		case "VMD TRAINING":
			ConfirmVMDTraining();
		break;
	}
}


// ----------------------------------------------------------------------
// ConfirmTitleScreen()
// ----------------------------------------------------------------------

//MADDERS: Always confirm with the player, b
function ConfirmTitleScreen()
{
	local DeusExLevelInfo info;
	
	info = player.GetLevelInfo();
	
	messageBoxMode = MB_AskToTrain;
	root.MessageBox(MessageBoxTitle, TitleScreenMessage, 0, False, Self);
}

function ConfirmVMDTraining()
{
	local DeusExLevelInfo info;
	
	info = player.GetLevelInfo();
	
	messageBoxMode = MB_JoinGameWarning;
	root.MessageBox(MessageBoxTitle, VMDTrainingMessage, 0, False, Self);
}

event bool BoxOptionSelected(Window button, int buttonNumber)
{
	// Destroy the msgbox!  
	root.PopWindow();

	switch(messageBoxMode)
	{
		case MB_Exit:
			if ( buttonNumber == 0 ) 
			{
				/* TODO: This is what Unreal Does,
				player.SaveConfig();
				if ( Level.Game != None )
					Level.Game.SaveConfig();
				*/

				root.ExitGame();
			}
		break;
		
		case MB_AskToTrain:
			if (buttonNumber == 0)
			{
				Player.ConsoleCommand("OPEN DXONLY");
			}
			/*if (buttonNumber == 0)
				player.StartTrainingMission();
			else
				root.InvokeMenuScreen(Class'MenuSelectDifficulty');*/
		break;
		case MB_JoinGameWarning:
			if (buttonNumber == 0)
			{
				GoToVMDTraining();
			}
		break;
		
		case MB_Training:
			if (buttonNumber == 0)
				player.StartTrainingMission();
		break;
		
		case MB_Intro:
			if (buttonNumber == 0)
				player.ShowIntro();
		break;
	}

	return true;
}

function DestroyWindow()
{
	if (VMDBufferPlayer(GetPlayerPawn()) != None) VMDBufferPlayer(GetPlayerPawn()).VMDCloseMainMenuHook();
	
	Super.DestroyWindow();
}

function GoToVMDTraining()
{
	local DeusExPlayer Player;
	
	Player = DeusExPlayer(GetPlayerPawn());
	
	if (Player != None)
	{
		Player.Level.Game.SendPlayer(Player, "00_VMDTraining");
	}
}

defaultproperties
{
     TitleScreenMessage="Return to Main Menu? All unsaved progress will be lost!"
     VMDTrainingMessage="The current game you are playing will be lost if you have not already saved it.  Do you still wish to enter VMD training?"
     GallowsSaveGameLabel="Save Game (%ds)"
     CondemnedSaveGameLabel="CONDEMNED"
     CondemnedLoadGameLabel="HAS SAVE"
     CondemnedNoLoadGameLabel="NO SAVE"
     
     ButtonNames(0)="Main Menu"
     ButtonNames(1)="Save Game"
     ButtonNames(2)="Load Game"
     ButtonNames(3)="Settings"
     ButtonNames(4)="Training"
     ButtonNames(5)="VMD Training"
     ButtonNames(6)="Play Intro"
     ButtonNames(7)="Credits"
     ButtonNames(8)="Back to Game"
     ButtonNames(9)="Exit"
     buttonXPos=7
     buttonWidth=245
     buttonDefaults(0)=(Y=13,Action=MA_Custom,Key="TITLE SCREEN")
     buttonDefaults(1)=(Y=49,Action=MA_MenuScreen,Invoke=Class'DeusEx.MenuScreenSaveGame')
     buttonDefaults(2)=(Y=85,Action=MA_MenuScreen,Invoke=Class'DeusEx.MenuScreenLoadGame')
     buttonDefaults(3)=(Y=121,Invoke=Class'DeusEx.MenuSettings')
     buttonDefaults(4)=(Y=157,Action=MA_Training)
     buttonDefaults(5)=(Y=193,Action=MA_Custom,Key="VMD TRAINING")
     buttonDefaults(6)=(Y=229,Action=MA_Intro)
     buttonDefaults(7)=(Y=265,Action=MA_MenuScreen,Invoke=Class'DeusEx.CreditsWindow')
     buttonDefaults(8)=(Y=301,Action=MA_Previous)
     buttonDefaults(9)=(Y=359,Action=MA_Quit)
     Title="Welcome to DEUS EX"
     TitleForced="Vanilla? Madder."
     ClientWidth=258
     ClientHeight=400
     verticalOffset=2
     clientTextures(0)=Texture'DeusExUI.UserInterface.MenuMainBackground_1'
     clientTextures(1)=Texture'DeusExUI.UserInterface.MenuMainBackground_2'
     clientTextures(2)=Texture'DeusExUI.UserInterface.MenuMainBackground_3'
     textureCols=2
}
