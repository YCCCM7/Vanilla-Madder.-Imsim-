//=============================================================================
// VMDTutorialWarp
//=============================================================================
class VMDTutorialWarp extends VMDSurrealDeco;

var() bool bCanTakeOne;
var() string SetProps[8], SetValues[8];
var() class<Inventory> SpawnClass;

var string CurItemName;

function PostBeginPlay()
{
	if (SpawnClass != None)
	{
		SetCollisionSize(SpawnClass.Default.CollisionRadius, SpawnClass.Default.CollisionHeight);
		CurItemName = SpawnClass.Default.ItemName;
	}
}

function Frob(Actor Frobber, Inventory FrobWith)
{
	local int i;
	local Inventory TInv;
	local VMDBufferPlayer VMP;
	
	VMP = VMDBufferPlayer(Frobber);
	
	if (VMP != None)
	{
		if ((SpawnClass != None) && (bCanTakeOne))
		{
			TInv = Spawn(SpawnClass,,, Location, Rotation);
			if (TInv != None)
			{
				//MADDERS, 2/17/26: Always pick us up to reduce item refusal confusion.
				TInv.SetPropertyText("bItemRefusalOverride", "True");
				for(i=0; i<ArrayCount(SetProps); i++)
				{
					if (SetProps[i] != "")
					{
						TInv.SetPropertyText(SetProps[i], SetValues[i]);
					}
				}
				
				TInv.Multiskins[0] = Multiskins[0];
				
				VMP.FrobTarget = TInv;
				VMP.ParseRightClick();
				
				if (TInv.Owner == None)
				{
					TInv.Destroy();
				}
			}
		}
	}
}

function string VMDGetItemName()
{
	if (SpawnClass == None || CurItemName == "")
	{
		return ItemName;
	}
	else
	{
		return CurItemName;
	}
}

defaultproperties
{
     bDirectional=True
     bCanTakeOne=True
     
     bBlockPlayers=False
     DrawScale=1.000000
     Physics=PHYS_None
     bInvincible=True
     bCanBeBase=False
     bPushable=False
     bHighlight=True
     ItemName="???"
     Mesh=LodMesh'FoodWarpCan'
     CollisionRadius=5.000000
     CollisionHeight=5.000000
     Mass=2.000000
     Buoyancy=3.000000
}
