//=============================================================================
// VMDGenderMessageBoxWindow
//=============================================================================
class VMDGenderMessageBoxWindow extends MenuUIWindow;

// ----------------------------------------------------------------------
// Local Variables
// ----------------------------------------------------------------------

var int TextBorderX, TextBorderY;

var Color ColTextMessage;

var MenuUIActionButtonWindow BtnMale, BtnFemale;
var MenuUIHeaderWindow WinText;

var localized string BtnLabelMale, BtnLabelFemale;
var localized string TipTitle, TipBody;

event InitWindow()
{
	Super.InitWindow();
	
	// Force the title bar to be a certain width;
	winTitle.MinTitleWidth = 250;
	WinTitle.SetTitle(TipTitle);
	
	CreateTextWindow();
	
	SetMessageText(TipBody);
	SetMode();
}

function CreateTextWindow()
{
	WinText = CreateMenuHeader(21, 13, "", WinClient);
	WinText.SetTextAlignments(HALIGN_Center, VALIGN_Center);
	WinText.SetFont(Font'DXRFontMenuHeaders_DS');
	WinText.SetWindowAlignments(HALIGN_Full, VALIGN_Full, TextBorderX, TextBorderY);
}

function SetMessageText(String MsgText)
{
	winText.SetText(MsgText);
	
	AskParentForReconfigure();
}

function SetMode()
{
	btnFemale = winButtonBar.AddButton(BtnLabelFemale, HALIGN_Right);
	btnMale = winButtonBar.AddButton(BtnLabelMale, HALIGN_Right);
	SetFocusWindow(BtnMale);
	
	// Tell the shadow which bitmap to use
	if (WinShadow != None)
	{
		MenuUIMessageBoxShadowWindow(winShadow).SetButtonCount(2);
	}
}

function int GetNumButtons()
{
	return 2;
}

function bool ButtonActivated( Window buttonPressed )
{
	local bool bHandled;
	
	bHandled = True;
	
	Super.ButtonActivated(buttonPressed);
	
	switch( buttonPressed )
	{
		case BtnMale:
			MakePlayerMale(VMDBufferPlayer(GetPlayerPawn()));
			AddTimer(0.01, False,, 'DoPop');
		break;
		case BtnFemale:
			MakePlayerFemale(VMDBufferPlayer(GetPlayerPawn()));
			AddTimer(0.01, False,, 'DoPop');
		break;
		
		default:
			bHandled = False;
		break;
	}
	
	return bHandled;
}

event bool MouseButtonReleased(float pointX, float pointY, EInputKey button, int numClicks)
{
	return True;
}

event bool VirtualKeyPressed(EInputKey key, bool bRepeat)
{
	return True;
}

event bool RawKeyPressed(EInputKey key, EInputState iState, bool bRepeat)
{
	return True;
}

static function MakePlayerMale(VMDBufferPlayer VMP)
{
	if (VMP != None)
	{
		VMP.bPreferFemaleTutorial = False;
		VMP.SaveConfig();
		
		VMP.bAssignedFemale = False;
		VMP.bIsFemale = False;
		VMP.Mesh = LODMesh'VMDGM_Trench';
		VMP.Multiskins[0] = Texture'JCDentonTex0';
		VMP.Multiskins[3] = Texture'JCDentonTex0';
		VMP.DefabricatePlayerAppearance();
		
 		VMP.FlagBase.SetBool('LayDDentonDetected', False, True, 0);
  		VMP.FlagBase.SetBool('LDDPJCIsFemale', False, True, 0);
  		VMP.FlagBase.SetBool('PlayerIsFemale', False, True, 0);
		
		DeusExRootWindow(VMP.RootWindow).HUD.Hit.InitWindow();
	}
}

static function MakePlayerFemale(VMDBufferPlayer VMP)
{
	if (VMP != None)
	{
		VMP.bPreferFemaleTutorial = True;
		VMP.SaveConfig();
		
		VMP.bAssignedFemale = True;
		VMP.bIsFemale = True;
		VMP.Mesh = LODMesh'VMDGFM_Trench';
		VMP.Multiskins[0] = Texture'JCDentonFemaleTex0';
		VMP.Multiskins[3] = Texture'JCDentonFemaleTex0';
		VMP.DefabricatePlayerAppearance();
		
 		VMP.FlagBase.SetBool('LayDDentonDetected', True, True, 0);
  		VMP.FlagBase.SetBool('LDDPJCIsFemale', True, True, 0);
  		VMP.FlagBase.SetBool('PlayerIsFemale', True, True, 0);
		
		DeusExRootWindow(VMP.RootWindow).HUD.Hit.InitWindow();
	}
}

function DoPop()
{
	Root.PopWindow();
}

// ----------------------------------------------------------------------
// ----------------------------------------------------------------------

defaultproperties
{
     TextBorderX=20
     TextBorderY=14
     BtnLabelMale="Male"
     BtnLabelFemale="Female"
     TipTitle="Preference"
     TipBody="In VMD, you have access to playing both male and female characters. Select the option you feel is right for you."
     ClientWidth=280
     ClientHeight=85
     clientTextures(0)=Texture'DeusExUI.UserInterface.MenuMessageBoxBackground_1'
     clientTextures(1)=Texture'DeusExUI.UserInterface.MenuMessageBoxBackground_2'
     textureRows=1
     textureCols=2
     bActionButtonBarActive=True
     bUsesHelpWindow=False
     winShadowClass=Class'DeusEx.MenuUIMessageBoxShadowWindow'
}
