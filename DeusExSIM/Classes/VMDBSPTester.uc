//=============================================================================
// VMDBSPTester
//=============================================================================
class VMDBSPTester extends VMDFillerActors;

var bool bRanFixes, bRevisionMapSet;
var int CurRegion, NumRegions, ResetStep;
var float FixTimer;
var string RegionNames[4096];
var Vector StartRegions[4096], EndRegions[4096], RegionNormals[4096];

function VMDUpdateRevisionMapStatus()
{
	switch(class'VMDStaticFunctions'.static.GetIntendedMapStyle(Self, true))
	{
		case 0:
			bRevisionMapSet = false;
		break;
		case 1:
			bRevisionMapSet = true;
		break;
		case 2:
			bRevisionMapSet = false;
		break;
	}
}

function PostBeginPlay()
{
	Super.PostBeginPlay();
	
	VMDUpdateRevisionMapStatus();
	SetupBSPRegions();
	
	if (NumRegions > 0)
	{
		GiveBSPMenu();
	}
}

function AddRegion(string RegionName, Vector StartRegion, Vector EndRegion, Vector DirNormal)
{
	local Vector TVect;
	
	RegionNames[NumRegions] = RegionName;
	
	TVect.X = Min(StartRegion.X, EndRegion.X);
	TVect.Y = Min(StartRegion.Y, EndRegion.Y);
	TVect.Z = Min(StartRegion.Z, EndRegion.Z);
	StartRegions[NumRegions] = TVect;
	
	TVect.X = Max(Max(StartRegion.X, EndRegion.X), StartRegions[NumRegions].X + 1);
	TVect.Y = Max(Max(StartRegion.Y, EndRegion.Y), StartRegions[NumRegions].Y + 1);
	TVect.Z = Max(Max(StartRegion.Z, EndRegion.Z), StartRegions[NumRegions].Z + 1);
	EndRegions[NumRegions] = TVect;
	
	RegionNormals[NumRegions] = DirNormal;
	
	NumRegions += 1;
}

function AddComplexRegion(string RegionName, Vector StartRegion, Vector EndRegion)
{
	local Vector SVect, EVect;
	
	//+X movement = lowest X only, full Y/Z range.
	SVect = StartRegion;
	EVect = EndRegion;
	SVect.X = Min(StartRegion.X, EndRegion.X);
	EVect.X = SVect.X;
	AddRegion(RegionName, SVect, EVect, Vect(1,0,0));
	
	//-X Movement = highest X only, full Y/Z range.
	SVect = StartRegion;
	EVect = EndRegion;
	SVect.X = Max(StartRegion.X, EndRegion.X);
	EVect.X = SVect.X;
	AddRegion(RegionName, SVect, EVect, Vect(-1,0,0));
	
	//+Y movement = lowest Y only, full X/Z range.
	SVect = StartRegion;
	EVect = EndRegion;
	SVect.Y = Min(StartRegion.Y, EndRegion.Y);
	EVect.Y = SVect.Y;
	AddRegion(RegionName, SVect, EVect, Vect(0,1,0));
	
	//-Y Movement = highest Y only, full X/Z range.
	SVect = StartRegion;
	EVect = EndRegion;
	SVect.Y = Max(StartRegion.Y, EndRegion.Y);
	EVect.Y = SVect.Y;
	AddRegion(RegionName, SVect, EVect, Vect(0,-1,0));
	
	//+Z movement = lowest Z only, full X/Y range.
	SVect = StartRegion;
	EVect = EndRegion;
	SVect.Z = Min(StartRegion.Z, EndRegion.Z);
	EVect.Z = SVect.Z;
	AddRegion(RegionName, SVect, EVect, Vect(0,0,1));
	
	//-Z Movement = highest Z only, full X/Y range.
	SVect = StartRegion;
	EVect = EndRegion;
	SVect.Z = Max(StartRegion.Z, EndRegion.Z);
	EVect.Z = SVect.Z;
	AddRegion(RegionName, SVect, EVect, Vect(0,0,-1));
}

function GiveBSPMenu()
{
	local DeusExRootWindow DXRW;
	local VMDBufferPlayer VMP;
	local VMDBSPTesterWindow TWindow;
	
	VMP = VMDBufferPlayer(GetPlayerPawn());
	
	if (VMP != None)
	{
		DXRW = DeusExRootWindow(VMP.RootWindow);
	}
	
	if (DXRW != None)
	{
		TWindow = VMDBSPTesterWindow(DXRW.InvokeUIScreen(Class'VMDBSPTesterWindow', False));
		TWindow.BSPTester = Self;
		TWindow.InitializeList();
	}
}

function LoadTestZone(string TarName)
{
	local int i;	
	
	for(i=0; i<NumRegions; i++)
	{
		if (RegionNames[i] ~= TarName)
		{
			CurRegion = i;
			QueueNextRegionSet();
			break;
		}
	}
}

function QueueNextRegionSet()
{
	if (CurRegion >= NumRegions)
	{
		BroadcastMessage("TESTED ALL "$NumRegions$" REGIONS IN MAP!");
	}
	else
	{
		WipeAllDarts();
		ResetStep = 0;
		SetTimer(0.1, False);
	}
}

function TestNextRegionSet()
{
	if (CurRegion >= NumRegions)
	{
		BroadcastMessage("TESTED ALL "$NumRegions$" REGIONS IN MAP!");
	}
	else
	{
		TestNextRegion(False);
		TestNextRegion(True);
		TestNextRegion(True);
		TestNextRegion(True);
		TestNextRegion(True);
		TestNextRegion(True);
	}
}

function Timer()
{
	if (ResetStep < 1)
	{
		ResetStep += 1;
		SetTimer(0.1, False);
	}
	else
	{
		TestNextRegionSet();
	}
}

function WipeAllDarts()
{
	local BSPTestDart TDart;
	
	forEach AllActors(class'BSPTestDart', TDart)
	{
		TDart.Destroy();
	}
}

function TestNextRegion(optional bool bNoMessage)
{
	local int TX, TY, TZ;
	local Vector TVect;
	local BSPTestDart TDart;
	
	if (!bNoMessage)
	{
		BroadcastMessage("NOW TESTING:"@RegionNames[CurRegion]);
	}
	
	if (CurRegion >= NumRegions)
	{
		BroadcastMessage("TESTED ALL "$NumRegions$" REGIONS IN MAP!");
	}
	else
	{
		for(TX = StartRegions[CurRegion].X; TX<EndRegions[CurRegion].X; TX += 16)
		{
			TVect.X = TX;
			for(TY = StartRegions[CurRegion].Y; TY<EndRegions[CurRegion].Y; TY += 16)
			{
				TVect.Y = TY;
				for(TZ = StartRegions[CurRegion].Z; TZ<EndRegions[CurRegion].Z; TZ += 16)
				{
					TVect.Z = TZ;
					TDart = Spawn(class'BSPTestDart',,, TVect, Rotator(RegionNormals[CurRegion]));
					TDart.Velocity = RegionNormals[CurRegion] * TDart.Speed;
				}
			}
		}
		
		CurRegion += 1;
	}
}

function SetupBSPRegions();

function string VMDGetMapName()
{
 	return class'VMDStaticFunctions'.Static.VMDGetMapName(Self);
}

defaultproperties
{
     Lifespan=0.000000
     Texture=Texture'Engine.S_Pickup'
     bStatic=False
     bHidden=True
     bCollideWhenPlacing=True
     SoundVolume=0
     CollisionRadius=0.000000
     CollisionHeight=0.000000
}
