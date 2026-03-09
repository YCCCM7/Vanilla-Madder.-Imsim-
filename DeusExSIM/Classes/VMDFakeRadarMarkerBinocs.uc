//=============================================================================
// VMDFakeRadarMarkerBinocs.
//=============================================================================
class VMDFakeRadarMarkerBinocs extends VMDFakeRadarMarker;

var float OwedTime;

function Tick(float DT)
{
	local Vector TAngle, TLoc;
	
	Super.Tick(DT);
	
	if (bDeleteMe) return;
	
	ScaleGlow = TimeLeft / (OwedTime * 0.5);
	if (TimeLeft < 0)
	{
		ScaleGlow = 0.0;
		Destroy();
	}
}

defaultproperties
{
     TimeLeft=60.000000
     Lifespan=60.500000
}
