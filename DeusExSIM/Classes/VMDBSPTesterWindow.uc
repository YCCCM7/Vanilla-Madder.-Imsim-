//=============================================================================
// VMDBSPTesterWindow
//=============================================================================
class VMDBSPTesterWindow extends ToolWindow;

// Windows 
var ToolListWindow	lstZones;
var ToolButtonWindow	btnLoad;     

var VMDBSPTester BSPTester;

// ----------------------------------------------------------------------
// InitWindow()
//
// Initialize the Window
// ----------------------------------------------------------------------

event InitWindow()
{
	Super.InitWindow();
	
	// Center this window	
	SetSize(370, 430);
	SetTitle("Test BSP Zone");
	
	// Create the controls
	CreateControls();
}

// ----------------------------------------------------------------------
// CreateControls()
// ----------------------------------------------------------------------

function CreateControls()
{
	// Flags list box
	CreateZoneList();
	
	// Buttons
	btnLoad = CreateToolButton(280, 362, "|&Load Zone");
}

// ----------------------------------------------------------------------
// CreateZoneList()
// ----------------------------------------------------------------------

function CreateZoneList()
{
	// Now create the List Window
	lstZones = CreateToolList(15, 38, 255, 372);
	lstZones.EnableMultiSelect(False);
	lstZones.EnableAutoExpandColumns(True);
}

// ----------------------------------------------------------------------
// InitializeList()
// ----------------------------------------------------------------------

function InitializeList()
{
	local int ZoneIndex;
	local String TName;
	
	if (BSPTester != None)
	{
		lstZones.DeleteAllRows();
		
		for( ZoneIndex = 0; ZoneIndex<BSPTester.NumRegions; ZoneIndex += 6)
		{
			TName = BSPTester.RegionNames[ZoneIndex];
			lstZones.AddRow( TName );
		}
	}
}

// ----------------------------------------------------------------------
// ButtonActivated()
// ----------------------------------------------------------------------

function bool ButtonActivated( Window buttonPressed )
{
	local bool bHandled;

	bHandled = True;

	switch( buttonPressed )
	{
		case btnLoad:
			LoadSelectedZone();
		break;
		default:
			bHandled = False;
		break;
	}
	
	if ( !bHandled )
	{
		bHandled = Super.ButtonActivated( buttonPressed );
	}
	
	return bHandled;
}

// ----------------------------------------------------------------------
// ListSelectionChanged() 
//
// When the user clicks on an item in the list, update the buttons
// appropriately
// ----------------------------------------------------------------------

event bool ListSelectionChanged(window list, int numSelections, int focusRowId)
{
	return true;
}

function LoadSelectedZone()
{
	local int TIndex;
	local string ZoneName;
	
	TIndex = lstZones.GetSelectedRow();
	ZoneName = lstZones.GetField(TIndex, 0);
	
	BSPTester.LoadTestZone(ZoneName);
	Root.PopWindow();
}

// ----------------------------------------------------------------------
// ListRowActivated()
// ----------------------------------------------------------------------

event bool ListRowActivated(window list, int rowId)
{
	LoadSelectedZone();

	return true;
}

// ----------------------------------------------------------------------
// ----------------------------------------------------------------------

defaultproperties
{
}
