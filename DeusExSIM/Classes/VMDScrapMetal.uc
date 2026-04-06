//=============================================================================
// ScrapMetal.
//=============================================================================
class VMDScrapMetal extends DeusExPickup;

var int ScrapThresholds[3], PartIndices[4];

//MADDERS: Do this nonsense for dropping swapped ammos.
function VMDAttemptCrateSwap(int Seed)
{
 	Super.VMDAttemptCrateSwap(Seed);
 	
	Seed = (Seed%4)+1;
	NumCopies = Seed*15;
	UpdateModel();
}

function PostBeginPlay()
{
	Super.PostBeginPlay();
	
	RandomizeModelIndices();
}

function PostPostBeginPlay()
{
	Super.PostPostBeginPlay();
	
	UpdateModel();
}

function RandomizeModelIndices()
{
	local int i, TPart, PartAssigned[4], NumPartsAssigned;
	
	//MADDERS, 3/30/26: Kinda hacky, but I don't trust while loops worth a damn.
	//Run this a reasonable number of times instead.
	for(i=0; i<100; i++)
	{
		TPart = Rand(4);
		if (PartAssigned[TPart] == 0)
		{
			PartAssigned[TPart] = 1;
			PartIndices[NumPartsAssigned] = TPart;
			NumPartsAssigned += 1;
		}
		
		if (NumPartsAssigned >= 4) break;
		else if (i > 98)
		{
			PartIndices[0] = 0;
			PartIndices[1] = 1;
			PartIndices[2] = 2;
			PartIndices[3] = 3;
			break;
		}
	}
}

function UpdateModel()
{
	ShowPart(0, True);
	ShowPart(1, True);
	ShowPart(2, True);
	ShowPart(3, True);
	if (NumCopies <= ScrapThresholds[0])
	{
		ShowPart(1, False);
	}
	if (NumCopies <= ScrapThresholds[1])
	{
		ShowPart(2, False);
	}
	if (NumCopies <= ScrapThresholds[2])
	{
		ShowPart(3, False);
	}
}

function ShowPart(int PartIndex, bool bShow)
{
	local int TPart;
	
	TPart = PartIndices[PartIndex];
	if (bShow)
	{
		Multiskins[TPart] = None;
		if (TPart == 3)
		{
			Multiskins[4] = None;
			Texture = Texture'VMDScrapMetal2SiliconWaferRainbow';
		}
	}
	else
	{
		Multiskins[TPart] = Texture'PinkMaskTex';
		if (TPart == 3)
		{
			Multiskins[4] = Texture'PinkMaskTex';
			Texture = Texture'PinkMaskTex';
		}
	}
}

// ----------------------------------------------------------------------
// Frob()
//
// Add these credits to the player's credits count
// ----------------------------------------------------------------------
auto state Pickup
{
	function Frob(Actor Frobber, Inventory frobWith)
	{
		local VMDBufferPlayer VMP;
		local int AddAmount;
		
		//Super.Frob(Frobber, frobWith);
		
		VMP = VMDBufferPlayer(Frobber);
		if (VMP != None)
		{
			AddAmount = Min(NumCopies, VMP.MaxScrap-VMP.CurScrap);
			if (AddAmount > 0)
			{
				NumCopies -= AddAmount;
				VMP.AddScrap(AddAmount);
				class'VMDStaticFunctions'.Static.AddReceivedItem(VMP, Self, AddAmount, true);
				
				if (NumCopies <= 0)
				{
					VMP.FrobTarget = None;
					Destroy();
				}
				else
				{
					UpdateModel();
				}
			}
			else
			{
				VMP.ClientMessage(VMP.MsgScrapFull);
			}
		}
	}
}

defaultproperties
{
     ScrapThresholds(0)=50
     ScrapThresholds(1)=100
     ScrapThresholds(2)=150
     maxCopies=1500
     bCanHaveMultipleCopies=True
     ItemName="Scrap Metal"
     PlayerViewOffset=(X=30.000000,Z=-12.000000)
     PlayerViewMesh=LodMesh'VMDScrapMetal'
     PickupViewMesh=LodMesh'VMDScrapMetal2'
     ThirdPersonMesh=LodMesh'VMDScrapMetal2'
     LandSound=Sound'DeusExSounds.Generic.MetalHit1'
     Icon=Texture'BeltIconVMDScrapMetal2'
     LargeIconWidth=51
     LargeIconHeight=51
     LargeIcon=Texture'LargeIconVMDScrapMetal2'
     beltDescription="SCRAP"
     Mesh=LodMesh'VMDScrapMetal2'
     CollisionRadius=5.000000
     CollisionHeight=2.500000
     Mass=2.000000
     Buoyancy=1.000000
     Texture=Texture'VMDScrapMetal2SiliconWaferRainbow'
}
