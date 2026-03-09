//=============================================================================
// VMDInformationDevices.
//=============================================================================
class VMDInformationDevices extends VMDBufferDeco
          abstract;

//MADDERS: Huge shout out to my boi Atrey on developing this for me in the day.
//This is some really fantastic tech.

var String textHeader; //Without this, the text is just one long line...
var() string text; //The device's information text, what you want the player to know.
var int ScreenHeight; //used for calculating the window size and location

var transient HUDSharedBorderWindow winTile; // Window to display the information in
var transient TextWindow winText;				// Last text window we added
var() Bool bAddToDataVault;					// Do we need to add this text to the DataVault?
var DeusExPlayer aReader;				// who is reading this?
var() String msgNoText; //If there is no text on the device, let the player know.

var int TargetHeight, TargetWidth, TextMarginX, TextMarginY;

// ----------------------------------------------------------------------
// Destroyed()
//
// If the item is destroyed, make sure we also destroy the window
// if it happens to be visible!
// ----------------------------------------------------------------------

function Destroyed()
{
	DestroyWindow();
	
	Super.Destroyed();
}

// ----------------------------------------------------------------------
// DestroyWindow()
// ----------------------------------------------------------------------

function DestroyWindow()
{
	// restore the crosshairs and the other hud elements
	if (aReader != None)
	{
		DeusExRootWindow(aReader.rootWindow).hud.cross.SetCrosshair(aReader.bCrosshairVisible && (VMDBufferPlayer(aReader) == None || VMDBufferPlayer(aReader).bHUDVisible));
		DeusExRootWindow(aReader.rootWindow).hud.frobDisplay.Show();
	}
	
	if (winTile != None)
		winTile.Hide();
	
    	winTile = None;
	winText.SetText("");
	winText = None;
	aReader = None;
}

// ----------------------------------------------------------------------
// Tick()
//
// Only display the window while the player is in front of the object
// ----------------------------------------------------------------------

function Tick(float deltaTime)
{
	// if the reader strays too far from the object, kill the text window
	if ((aReader != None) && (winTile !=None))
		if (aReader.FrobTarget != Self)
			DestroyWindow();
}

// ----------------------------------------------------------------------
// Frob()
// ----------------------------------------------------------------------

function Frob(Actor Frobber, Inventory frobWith)
{
	local DeusExPlayer player;
	
	//Super.Frob(Frobber, frobWith);
	
	player = DeusExPlayer(Frobber);
	
	if (player != None)
	{
		if (winTile == None)
		{
       			DeusExRootWindow(areader.rootWindow).hud.cross.SetCrosshair(False);
	   		DeusExRootWindow(areader.rootWindow).hud.frobDisplay.Hide();
			aReader = player;
			
	  		if  (text == "")
			{
				areader.ClientMessage(msgNoText);
				DestroyWindow();
				return;
			}
			else
		    		CreateInfoWindow();
        	}
	}
}

// ----------------------------------------------------------------------
// CreateInfoWindow()
// ----------------------------------------------------------------------

function CreateInfoWindow()
{
	local int StartX, StartY, UIScale, RootWidth, RootHeight;
	local string GetReso, ConStr;
	local DeusExRootWindow rootWindow;
    	
	ConStr = "|p1"$TextHeader$"|n"$"|cdfdfdf"$text;
	TargetHeight = 14 + (1 + int(float(Len(ConStr)) / 55.0)) * 14;
	
	RootWidth = aReader.RootWindow.WinClipRect.ClipWidth;
	RootHeight = aReader.RootWindow.WinClipRect.ClipHeight;
	
	StartX = ((RootWidth * 0.5) - (TargetWidth * 0.5));
	StartY = ((RootHeight * 0.5) - (TargetHeight * 0.5));
	
    	rootWindow = DeusExRootWindow(areader.rootWindow);
    	
    	winTile = HUDSharedBorderWindow(rootWindow.NewChild(class'HUDSharedBorderWindow',True));
    	winText = TextWindow(rootWindow.NewChild(class'TextWindow', True));
    	
     	if (winTile != None)
      	{
       		winTile.InitWindow();
       		
     		if (winText != None)
     		{
      			winText.InitWindow();
      			winText.SetText(ConStr);
      			winText.SetTextAlignments(HALIGN_Center,VALIGN_Center);
      			winText.SetSize(TargetWidth - TextMarginX, TargetHeight - TextMarginY);
      			winText.SetWordWrap(True);
      			winText.SetFont(Font'DXRFontMenuSmall_DS');
      			winText.SetLines(1, 3);
      			winText.SetPos(StartX + TextMarginX, StartY + TextMarginY);
     		}
     		
     		if (bAddToDataVault)
      		{
       			bAddToDataVault = False;
       			aReader.NoteAdd(text);
			areader.ClientMessage("Notes Recieved - Check Datavault for Details.");
			DeusExRootWindow(areader.rootWindow).hud.msgLog.PlayLogSound(Sound'LogNoteAdded');              
       		}      
		
    		winTile.SetSize(TargetWidth, TargetHeight); 
       		winTile.SetPos(StartX, StartY);                         
      	}
}

defaultproperties
{
     TargetHeight=0
     TargetWidth=300
     TextMarginX=10
     TextMarginY=10
     
     bInvincible=True
     bPushable=False
}
