//=============================================================================
// Crosshair.
//=============================================================================
class Crosshair extends Window;

// ----------------------------------------------------------------------
// InitWindow()
// ----------------------------------------------------------------------

event InitWindow()
{
	local Color col;

	Super.InitWindow();

	SetBackgroundStyle(DSTY_Masked);
	SetBackground(Texture'CrossSquare');
	col.R = 255;
	col.G = 255;
	col.B = 255;
	SetCrosshairColor(col);
	
	AddTimer(0.016, true,, 'ShitPantsVisibility');
}

// ----------------------------------------------------------------------
// SetCrosshair()
// ----------------------------------------------------------------------

function SetCrosshair( bool bShow )
{
	Show(bShow);
}

// ----------------------------------------------------------------------
// SetCrosshairColor()
// ----------------------------------------------------------------------

function SetCrosshairColor(color newColor)
{
	SetTileColor(newColor);
}

//MADDERS, 2/28/26: Tick is never enabled, and then it's being shown anyways. No more mister nice guy.
function ShitPantsVisibility()
{
	local VMDBufferPlayer VMP;
	
	VMP = VMDBufferPlayer(GetPlayerPawn());
	if (VMP != None && (!VMP.bCrosshairVisible || !VMP.bHUDVisible))
	{
		Show(False);
	}
}

defaultproperties
{
}
