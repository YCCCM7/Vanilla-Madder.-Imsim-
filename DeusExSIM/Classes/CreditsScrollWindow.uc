//=============================================================================
// CreditsScrollWindow
//=============================================================================
class CreditsScrollWindow extends DeusExBaseWindow;

var TileWindow   winScroll;
var Window       winFadeBottom;
var Window       winFadeTop;
var String       ScrollMusicString;
var int		     savedSongSection;
var Bool         bRenderingEnabled;
var Float        currentScrollSpeed;
var Bool         bBold;
var bool         bLoadIntro;
var bool         bScrolling;

// Defaults
var Name         textName;
var Float        scrollSpeed;
var Float        minScrollSpeed;
var Float        maxScrollSpeed;
var Float        speedAdjustment;
var Int          blankLineHeight;
var Int          maxTileWidth;
var Int          maxTextWidth;
var Font         fontHeader;
var Font         fontText;
var Color        colHeader;
var Color        colText;

// ----------------------------------------------------------------------
// InitWindow()
//
// Initialize the Window
// ----------------------------------------------------------------------

event InitWindow()
{
	Super.InitWindow();

	SetWindowAlignments(HALIGN_Full, VALIGN_Full);
	SetBackgroundStyle(DSTY_Normal);
	SetBackground(Texture'Solid');
	SetTileColor(colBlack);

	StopRendering();
	CreateControls();
	StartMusic();
	
	//MADDERS, 2/24/21: Late addition, I hate to admit. Didn't expect so many last minute flexes from Hawk, G-Flex, and similar.
	if (CreditsWindow(Self) != None) // Not QuotesWindow, from DXT, pasted in finally at 5/24/23.
	{
		TransVMDCredits();
		RevisionCredits();
	}
	ProcessText();

	// Hide the mousey
	root.ShowCursor(False);

	bTickEnabled = True;
}

// ----------------------------------------------------------------------
// DestroyWindow()
// ----------------------------------------------------------------------

event DestroyWindow()
{
	StopMusic();

	// Re-enable rendering
	if (bRenderingEnabled)
		root.EnableRendering(True);

	// Show the mousey
	root.ShowCursor(True);

	Super.DestroyWindow();
}

// ----------------------------------------------------------------------
// StopRendering()
// ----------------------------------------------------------------------

function StopRendering()
{
	// Stop the renderer to speed things up
	bRenderingEnabled = root.IsRenderingEnabled();

	if (bRenderingEnabled)
		root.EnableRendering(False);
}

// ----------------------------------------------------------------------
// CreateControls()
// ----------------------------------------------------------------------

function CreateControls()
{
	winScroll = TileWindow(NewChild(Class'TileWindow'));

	winScroll.SetWidth(maxTileWidth);
	winScroll.SetOrder(ORDER_Down);
	winScroll.SetChildAlignments(HALIGN_Center, VALIGN_Top);
	winScroll.SetMargins(0, 0);
	winScroll.SetMinorSpacing(0);
	winScroll.SetMajorSpacing(0);
	winScroll.MakeWidthsEqual(False);
	winScroll.MakeHeightsEqual(False);
	winScroll.SetPos(0, root.Height);
	winScroll.FillParent(False);

	// Create the two fading windows (top and bottom)

	winFadeTop = NewChild(Class'Window');
	winFadeTop.SetBackground(Texture'FadeTop');
	winFadeTop.SetBackgroundStyle(DSTY_Modulated);

	winFadeBottom = NewChild(Class'Window');
	winFadeBottom.SetBackground(Texture'FadeBottom');
	winFadeBottom.SetBackgroundStyle(DSTY_Modulated);
}

// ----------------------------------------------------------------------
// StartMusic()
// ----------------------------------------------------------------------

function StartMusic()
{
	local Music CreditsMusic;

	if (ScrollMusicString != "")
	{
		CreditsMusic = Music(DynamicLoadObject(ScrollMusicString, class'Music'));

		if (CreditsMusic != None)
		{
			savedSongSection = player.SongSection;
			player.ClientSetMusic(CreditsMusic, 0, 255, MTRAN_FastFade);
		}
	}
}

// ----------------------------------------------------------------------
// StopMusic()
// ----------------------------------------------------------------------

function StopMusic()
{
	// Shut down the music
	player.ClientSetMusic(player.Level.Song, savedSongSection, 255, MTRAN_FastFade);
}

// ----------------------------------------------------------------------
// SetLoadIntro()
// ----------------------------------------------------------------------

function SetLoadIntro(bool bNewLoadIntro)
{
	bLoadIntro = bNewLoadIntro;
}

// ----------------------------------------------------------------------
// Tick()
// ----------------------------------------------------------------------

function Tick(float deltaTime)
{
	local int diff;

	if (bScrolling)
	{
		scrollSpeed -= deltaTime;

		diff = 0;
		while (scrollSpeed < 0.0)
		{
			scrollSpeed += currentScrollSpeed;
			diff++;
		}

		if (diff > 0)
		{
			winScroll.SetPos(winScroll.x, winScroll.y - diff);

			// Check to see if we've finished scrolling
			if ((winScroll.y + winScroll.height) < 0)
			{
				bScrolling = False;
				FinishedScrolling();
			}
		}
	}
}

// ----------------------------------------------------------------------
// FinishedScrolling()
// ----------------------------------------------------------------------

function FinishedScrolling()
{
	root.PopWindow();
}

// ----------------------------------------------------------------------
// PrintHeader()
// ----------------------------------------------------------------------

function PrintHeader(String headerText)
{
	local TextWindow winText;

	winText = TextWindow(winScroll.NewChild(Class'TextWindow'));
	winText.SetWidth(maxTextWidth);
	winText.SetText(headerText);
	winText.SetTextColor(colHeader);
	winText.SetFont(fontHeader);
	winText.SetTextMargins(0, 0);
	winText.SetTextAlignments(HALIGN_Center, VALIGN_Top);
}

// ----------------------------------------------------------------------
// PrintText()
// ----------------------------------------------------------------------

function PrintText(String itemText, optional bool bLeftJustify)
{
	local TextWindow winText;

	winText = TextWindow(winScroll.NewChild(Class'TextWindow'));
	winText.SetWidth(maxTextWidth);
	winText.SetText(itemText);
	winText.SetTextColor(colText);
	winText.SetFont(fontText);
	winText.SetTextMargins(0, 0);

	if (bLeftJustify)
		winText.SetTextAlignments(HALIGN_Left, VALIGN_Top);
	else
		winText.SetTextAlignments(HALIGN_Center, VALIGN_Top);
}

// ----------------------------------------------------------------------
// PrintAlignText()
// ----------------------------------------------------------------------

function PrintAlignText(String itemLabel, String itemText)
{
	local AlignWindow winAlign;
	local TextWindow  winText;

	winAlign = AlignWindow(winScroll.NewChild(Class'AlignWindow'));
	winAlign.SetChildVAlignment(VALIGN_Top);
	winAlign.SetChildSpacing(5);
	winAlign.SetWidth(maxTextWidth);

	winText = TextWindow(winAlign.NewChild(Class'TextWindow'));
	winText.SetFont(fontText);
	winText.SetTextColor(colText);
	winText.SetTextAlignments(HALIGN_Left, VALIGN_Top);
	winText.SetTextMargins(0, 0);
	winText.SetText(itemLabel);

	winText = TextWindow(winAlign.NewChild(Class'TextWindow'));
	winText.SetTextAlignments(HALIGN_Left, VALIGN_Top);
	winText.SetFont(fontText);
	winText.SetTextColor(colText);
	winText.SetTextMargins(0, 0);
	winText.SetWordWrap(True);
	winText.SetText(itemText);
}

// ----------------------------------------------------------------------
// PrintLn()
// ----------------------------------------------------------------------

function PrintLn()
{
	local Window winLine;

	winLine = winScroll.NewChild(Class'Window');
	winLine.SetSize(4, blankLineHeight);
}

// ----------------------------------------------------------------------
// PrintGraphic()
// ----------------------------------------------------------------------

function PrintGraphic(Texture graphic, int sizeX, int sizeY)
{
	local Window winGraphic;

	winGraphic = winScroll.NewChild(Class'Window');
	winGraphic.SetSize(sizeX, sizeY);
	winGraphic.SetBackground(graphic);
}

// ----------------------------------------------------------------------
// PrintPicture()
// ----------------------------------------------------------------------

function PrintPicture(
	Texture pictureTextures[6], 
	int textureCols,
	int textureRows,
	int imageX, 
	int imageY)
{
	local PictureWindow winPicture;

	winPicture = PictureWindow(winScroll.NewChild(Class'PictureWindow'));
	winPicture.SetTextures(pictureTextures, textureCols, textureRows);
	winPicture.SetSize(imageX, imageY);
}

// ----------------------------------------------------------------------
// MouseButtonReleased()
//
// Exit the window if the mouse button is presse
// ----------------------------------------------------------------------

event bool MouseButtonReleased(float pointX, float pointY, EInputKey button,
                               int numClicks)
{
	FinishedScrolling();
	return True;
}

// ----------------------------------------------------------------------
// VirtualKeyPressed()
//
// Called when a key is pressed; provides a virtual key value
// ----------------------------------------------------------------------

event bool VirtualKeyPressed(EInputKey key, bool bRepeat)
{
	local bool bKeyHandled;
	bKeyHandled = Super.VirtualKeyPressed(key, bRepeat);

	if ( IsKeyDown( IK_Alt ) || IsKeyDown( IK_Shift ) )
		return False;

	switch( key ) 
	{	
		// Decrease print rate
		case IK_Down:
		case IK_Minus:
			if (currentScrollSpeed < minScrollSpeed)
				currentScrollSpeed += speedAdjustment;
			break;

		// Increase print rate
		case IK_Equals:
		case IK_Up:
			if (currentScrollSpeed > maxScrollSpeed)
				currentScrollSpeed -= speedAdjustment;
 			break;

		// Pause
		case IK_S:
			if (IsKeyDown(IK_Ctrl))
				bTickEnabled = False;
			break;

		case IK_Q:
			if (IsKeyDown(IK_Ctrl))
				bTickEnabled = True;
			break;

		case IK_Space:
			if (bTickEnabled)
				bTickEnabled = False;
			else
				bTickEnabled = True;
			break;
	}

	return bKeyHandled;
}

// ----------------------------------------------------------------------
// ConfigurationChanged()
// ----------------------------------------------------------------------

function ConfigurationChanged()
{
	local float qWidth, qHeight;

	if (winFadeTop != None)
	{
		winFadeTop.QueryPreferredSize(qWidth, qHeight);
		winFadeTop.ConfigureChild(0, 0, width, qHeight);
	}

	if (winFadeBottom != None)
	{
		winFadeBottom.QueryPreferredSize(qWidth, qHeight);
		winFadeBottom.ConfigureChild(0, height - qHeight, width, qHeight);
	}

	if (winScroll != None)
	{
		winScroll.QueryPreferredSize(qWidth, qHeight);
		winScroll.ConfigureChild((width / 2) - (qwidth / 2), winScroll.vMargin0, qWidth, qHeight);
	}
}

// ----------------------------------------------------------------------
// ProcessText()
// ----------------------------------------------------------------------

function ProcessText()
{
	local DeusExTextParser parser;

	// First check to see if we have a name
	if (textName != '')
	{
		// Create the text parser
		parser = new(None) Class'DeusExTextParser';

		// Attempt to find the text object
		if (parser.OpenText(textName))
		{
			while(parser.ProcessText())
				ProcessTextTag(parser);

			parser.CloseText();
		}

		CriticalDelete(parser);
	}

	ProcessFinished();
}

// ----------------------------------------------------------------------
// ProcessFinished()
// ----------------------------------------------------------------------

function ProcessFinished()
{
}

// ----------------------------------------------------------------------
// ProcessTextTag()
// ----------------------------------------------------------------------

function ProcessTextTag(DeusExTextParser parser)
{
	local String text;
	local byte tag;
	local Name fontName;
	local String textPart;
	local String fileStringName;
	local String fileStringDesc;

	tag  = parser.GetTag();

	switch(tag)
	{
		case 0:				// TT_Text:
			text = parser.GetText();

			if (text == "")
			{
				PrintLn();
			}
			else
			{
				if (bBold)
				{
					bBold = False;
					PrintHeader(parser.GetText());
				}
				else
				{
					PrintText(parser.GetText());
				}
			}
			break;

		case 1:				// TT_File (graphic, baby!)
			parser.GetFileInfo(fileStringName, fileStringDesc);
//			PrintGraphic(Texture(DynamicLoadObject(fileStringName, Class'Texture')));
			break;

		// Bold
		case 19:	// header
			bBold = True;
			break;

		case 13:				// TT_LeftJustify:
			break;

		case 12:				// TT_CenterText:
			break;
	}
}

// Transcended - Janky but fine for 2 minutes of work
function TransVMDCredits()
{
	PrintHeader("Vanilla? Madder.");
	PrintText("");
	PrintText("");
	PrintHeader("Some Assets Created By:");
	PrintText("My Dude, Bogie");
	PrintText("");
	PrintText("");
	PrintHeader("Native Code Babysitting By:");
	PrintText("The Great Witch, Aizome8086");
	PrintText("");
	PrintText("");
	PrintHeader("Some Native Code Lent By:");
	PrintText("Kentie, Open Source Via Kentie.net");
	PrintText("");
	PrintText("");
	PrintHeader("Many Sounds Made By:");
	PrintText("HugeLogan, the GOAT");
	PrintText("");
	PrintText("");
	PrintHeader("Infamy Mercenaries:");
	PrintText("NSF Hunter A");
	PrintText("Deep Lax - Eleven Labs");
	PrintText("");
	PrintText("NSF Hunter B");
	PrintText("J Tyson - Eleven Labs");
	//PrintText("");
	//PrintText("NSF Hunter C");
	//PrintText("ZeroPresence");
	PrintText("");
	PrintText("Retributor A");
	PrintText("Some other guy");
	//PrintText("");
	//PrintText("Retributor B");
	//PrintText("Tobin - Storyteller - ElevenLabs");
	PrintText("");
	PrintText("Retributor C");
	PrintText("Kojak Spitflo");
	PrintText("Probably my favorite voice of the batch");
	PrintText("");
	PrintText("Revenant A");
	PrintText("Fred - Energetic, Optimistic, and Engaging - Eleven Labs");
	PrintText("");
	PrintText("Revenant B");
	PrintText("The Epic Brandon - Eleven Labs");
	PrintText("Don't use this one, he requires oceans of editing.");
	PrintText("");
	PrintText("Revenant C");
	PrintText("P1SM");
	PrintText("");
	PrintText("");
	PrintText("Hate that eleven labs was used for roles?");
	PrintText("We'd be happy to have you audition for the next release!");
	PrintText("");
	PrintText("");
	PrintHeader("Primary Testing By:");
	PrintText("Edgiator");
	PrintText("Hawk Accipiter");
	PrintText("Wolf Guy AKA Wofl Guy");
	PrintText("The Intergalactic Superpope");
	PrintText("WelshGamer_99");
	PrintText("SolidDew");
	PrintText("Jehuty, #1 VMD Tester");
        PrintText("NeoBoyNextDoor");
        PrintText("JC Denton");
        PrintText("SireTeddyroco");
	PrintText("");
	PrintText("");
	PrintHeader("Major Inspiration From:");
	PrintText("Smoke39, the OG god of R&D, and Cheek-Clapper in Chief.");
	PrintText("");
	PrintText("");
	PrintHeader("Supplemental Documentation:");
	PrintText("Artifechs & DXGalaxy.org");
	PrintText("");
	PrintText("");
	PrintHeader("Vanilla Matter");
	PrintText("Name on loan from The Markie...");
	PrintText("");
	PrintText("He invented immersive sim in 2004, ya' know.");
	PrintText("");
	PrintText("");
	PrintHeader("Deus Ex: Transcended");
	PrintText("Assets loaned to VMD by Hawk Accipiter");
	PrintText("");
	PrintText("I'm Hawk and I approve this message.");
	PrintText("");
	PrintHeader("DXT Created By:");
	PrintText("");
	PrintText("Hawk Accipiter");
	PrintText("VMD is my favourite mod on the citadel.");
	PrintText("");
	PrintText("");
	PrintText("DX Rando Crew:");
	PrintText("Die4Ever");
	PrintText("TheAstropath");
	PrintText("MQDuck");
	PrintText("");
	PrintText("");
	PrintText("Sarge945");
	PrintText("Collaboration with tracker music fix, additional kick in the ass to consider alarm stasis.");
	PrintText("Moreover, the best GMDX dev.");
	PrintText("");
	PrintText("");
	PrintText("DeusNSF");
	PrintText("Updated D3D10 settings, for a better user experience");
	PrintText("");
	PrintText("");
	PrintText("Some microscopic code from Biomod:");
	PrintText("Clorf");
	PrintText("");
	PrintText("");
	PrintHeader("DXT Special Thanks:");
	PrintText("Bjorn Ehrby");
	PrintText("");
	PrintText("");
	PrintText("Hanfling");
	PrintText("");
	PrintText("");
	PrintText("The_Markie");
	PrintText("");
	PrintText("");
	PrintText("G-Flex");
	PrintText("");
	PrintText("");
	PrintText("Y|yukichigai");
	PrintText("");
	PrintText("");
	PrintText("Lork");
	PrintText("");
	PrintText("");
	PrintText("Smoke39");
	PrintText("");
	PrintText("");
	PrintText("");
	PrintText("");
	PrintText("");
	PrintText("");
	PrintText("");
	PrintText("");
	PrintText("");
	PrintText("");
	PrintText("Oh, and some other jackass did some things for VMD, I guess. Not too important.");
	PrintText("");
	PrintText("");
}

function RevisionCredits()
{
	PrintHeader("Revision by Caustic Creative");
	PrintText("");
	PrintText("");
	PrintText("Project Lead & Environment Designer");
	PrintText("Haris Buzis");
	PrintText("");
	PrintText("");
	PrintText("Production Manager & Lead Quality Assurance");
	PrintText("Bjoern Ehrby");
	PrintText("");
	PrintText("");
	PrintText("Creative Director");
	PrintText("John French");
	PrintText("");
	PrintText("");
	PrintText("Graphics Editor");
	PrintText("Cecilia Raffaeli");
	PrintText("");
	PrintText("");
	PrintText("3D Artist");
	PrintText("Jason Wanat");
	PrintText("");
	PrintText("");
	PrintText("Additional Programming");
	PrintText("Sebastian Kaufel");
	PrintText("");
	PrintText("");
	PrintText("Quality Assurance & Patcher");
	PrintText("Hawk Accipiter");
	PrintText("");
	PrintText("");
	PrintText("Music by John French and Logan Felber");
	PrintText("");
	PrintText("");
	PrintText("Contributing Level Designers");
	PrintText("Christian Swanky Ahlborn");
	PrintText("{zXc}Henry");
	PrintText("");
	PrintText("");
	PrintText("Supplementary Writer");
	PrintText("Lucy Barrett");
	PrintText("");
	PrintText("");
	PrintText("Precipitation Feature Support");
	PrintText("Kevin Kockler");
	PrintText("");
	PrintText("");
	PrintHeader("New Vision Project");
	PrintText("David Watts");
	PrintText("David Guttridge");
	PrintText("Thijs Hagens");
	PrintText("Helder Pinto");
	PrintText("");
	PrintText("");
	PrintHeader("Project HDTP");
	PrintText("Lofaesofa, Jason Cooke, Laputan Machine");
	PrintText("SnipaMasta, Fred, JayJay, Beejamin");
	PrintText("Smooth, Mr_Cyberpunk, ThalesA7X");
	PrintText("JC12, Darkshade, Master_Kale, DDL");
	PrintText("Lawrence Laxdal, Metche_steele, Ajare, EL");
	PrintText("Tek, Pedro, JF, Vodunloas, Pointman");
	PrintText("GIMG, Craig Yates");
	PrintText("");
	PrintText("");
	PrintHeader("The Nameless Mod - 3D Artists");
	PrintText("Jason Cooke");
	PrintText("Lawrence Laxdal");
	PrintText("");
	PrintText("");
	PrintHeader("Unified Deus Ex");
	PrintText("Kocmo");
	PrintText("The9thHeretic");
	PrintText("Mirrorman95");
	PrintText("");
	PrintText("");
	PrintHeader("Direct3D 9 & Modern OpenGL Renderers");
	PrintText("Chris Dohnal");
	PrintText("");
	PrintText("");
	PrintHeader("Human Renovation Gameplay Modification");
	PrintText("G-Flex");
	PrintText("");
	PrintText("");
	PrintHeader("BioMod Gameplay Modification");
	PrintText("Clorf");
	PrintText("");
	PrintText("");
	PrintHeader("Shifter Gameplay Modification");
	PrintText("Yukichigai");
	PrintText("");
	PrintText("");
	PrintHeader("MoreTriggers");
	PrintText("DDL");
	PrintText("Sheep");
	PrintText("Steve Tack");
	PrintText("");
	PrintText("");
	PrintHeader("Inventory Item Swapping");
	PrintText("The_Markie");
	PrintText("");
	PrintText("");
	PrintHeader("Cultural Translations Consultants (French)");
	PrintText("Rachele DoodlingRaka Ippoliti");
	PrintText("");
	PrintText("");
	PrintHeader("Cultural Translations Consultants (Chinese)");
	PrintText("Sinan Liu");
	PrintText("Yunjun Ma");
	PrintText("");
	PrintText("");
	PrintHeader("Playtesters (Early Development)");
	PrintText("Ageless, ChinkashH, Dark Reality");
	PrintText("Felix, Laro24, Nerdenstein");
	PrintText("Tom Goldberg, SimonDenton, Skoolboy17");
	PrintText("");
	PrintText("");
	PrintHeader("Playtesters (Late Development)");
	PrintText("Aljaz MeskY Mesner, Andrew Drewie Aquilina, Alex Teodorescu-Badia,");
	PrintText("Alf Bruce, Ben Mirrorman95 Giglione, Chris Shirley,");
	PrintText("FastGamerr, Haios Alumiren, Hawk Accipiter, Jason Phillips");
	PrintText("Jeffrey Thomas Piercy, John Flotilla K, Mark PhDeus Schrader,");
	PrintText("NikitOS, Olof envelope91 Johansson, Phillip Collins,");
	PrintText("Robert TriPax Piskorz, Ruairi McNeany, Sam Echelon Lewis,");
	PrintText("Samuel Oliver, Taquito, Thomas Haas,");
	PrintText("Tommi Joentakanen, Veronika, David Hobbes2424 Merrill");
	PrintText("");
	PrintText("");
	PrintHeader("Special Thanks");
	PrintText("Valerie Bourdeau");
	PrintText("Charlotte Osborne");
	PrintText("The OTP Forum Community,");
	PrintText("Andrew Drewie Aquilina");
	PrintText("Jonas Waever");
	PrintText("NikitOS");
	PrintText("Babeuf");
	PrintText("Kocmo");
	PrintText("Christoph Waigie Weygand");
	PrintText("Jochen Smirftsch Goernitz");
	PrintText("David Hobbes2424 Merrill");
	PrintText("");
	PrintText("");
	PrintText("Thank you to all of the following people at Square Enix Europe, Eidos Montreal, Square Enix America and Valve Corporation for all of your support, help, and patience in helping us get this project out to the world.");
	PrintText("");
	PrintText("");
	PrintHeader("Square Enix Europe");
	PrintText("");
	PrintText("");
	PrintText("CEO");
	PrintText("Phil Rogers");
	PrintText("");
	PrintText("");
	PrintText("Head of Community");
	PrintText("Phil Elliot");
	PrintText("");
	PrintText("");
	PrintText("Digital Producer");
	PrintText("Toby Coleman");
	PrintText("");
	PrintText("");
	PrintText("Mastering Manager & Licensing Coordinator");
	PrintText("Jason Walker");
	PrintText("");
	PrintText("");
	PrintHeader("Eidos Montreal");
	PrintText("");
	PrintText("");
	PrintText("Community Manager");
	PrintText("Sacha Ramtohul");
	PrintText("");
	PrintText("");
	PrintText("Web Content Manager");
	PrintText("John Tsoupanarias");
	PrintText("");
	PrintText("");
	PrintText("Executive Brand Director, Deus Ex Universe");
	PrintText("Andree Vu");
	PrintText("");
	PrintText("");
	PrintText("Square Enix America");
	PrintText("");
	PrintText("");
	PrintText("Senior Counsel");
	PrintText("Brian Finkelstein");
	PrintText("");
	PrintText("");
	PrintHeader("Valve Corporation");
	PrintText("");
	PrintText("");
	PrintText("Business Development");
	PrintText("Ricky Uy");
}

// ----------------------------------------------------------------------
// ----------------------------------------------------------------------

defaultproperties
{
     currentScrollSpeed=0.040000
     bScrolling=True
     scrollSpeed=0.040000
     minScrollSpeed=0.200000
     maxScrollSpeed=0.010000
     speedAdjustment=0.010000
     blankLineHeight=15
     maxTileWidth=600
     maxTextWidth=550
     fontHeader=Font'DXRFontConversationLargeBold'
     fontText=Font'DXRFontConversationLarge'
     colHeader=(R=255,G=255,B=255)
     colText=(R=200,G=200,B=200)
     ScreenType=ST_Credits
}
