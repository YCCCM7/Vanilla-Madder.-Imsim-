//=============================================================================
// VMDPhotosensitivityMessageBoxWindow
//=============================================================================
class VMDPhotosensitivityMessageBoxWindow extends MenuUIWindow;

// ----------------------------------------------------------------------
// Local Variables
// ----------------------------------------------------------------------

var int TextBorderX, TextBorderY;

var Color ColTextMessage;

var MenuUIActionButtonWindow BtnNo, BtnYes;
var MenuUIHeaderWindow WinText;

var localized string BtnLabelNo, BtnLabelYes;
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
	BtnYes = winButtonBar.AddButton(BtnLabelYes, HALIGN_Right);
	BtnNo = winButtonBar.AddButton(BtnLabelNo, HALIGN_Right);
	SetFocusWindow(BtnNo);
	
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
		case BtnNo:
			DisablePhotosensitivity();
			AddTimer(0.01, False,, 'DoPop');
		break;
		case BtnYes:
			EnablePhotosensitivity(VMDBufferPlayer(GetPlayerPawn()));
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

function DisablePhotosensitivity()
{
	local VMDBufferPlayer VMP;
	
	VMP = VMDBufferPlayer(GetPlayerPawn());
	if (VMP != None)
	{
		VMP.bEpilepsyReduction = False;
		VMP.SaveConfig();
	}
}

static function EnablePhotosensitivity(VMDBufferPlayer VMP)
{
	local Actor A;
	
	if (VMP != None)
	{
		VMP.bEpilepsyReduction = True;
		VMP.SaveConfig();
		
		forEach VMP.AllActors(class'Actor', A, 'Photosensitive')
		{
			A.Trigger(VMP, VMP);
		}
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
     BtnLabelNo="No"
     BtnLabelYes="Yes"
     TipTitle="One More Thing"
     TipBody="This tutorial may contain flashing lights. Are you photosensitive? This setting can be changed later."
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
