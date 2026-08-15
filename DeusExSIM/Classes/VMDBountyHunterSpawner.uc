//=============================================================================
// VMDBountyHunterSpawner.
//=============================================================================
class VMDBountyHunterSpawner extends VMDFillerActors transient;

var bool bRanTweaks, bRevisionMapSet;
var int RandIndex, RandBarf[100];
var float TweakTimer;

var VMDBufferPlayer VMP;

function VMDUpdateRevisionMapStatus()
{
	switch(class'VMDStaticFunctions'.static.GetIntendedMapStyle(Self))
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

function Tick(float DT)
{
 	Super.Tick(DT);
 	
	if (!bRanTweaks)
	{
 		if (TweakTimer < 0.8)
		{
			TweakTimer += DT;
		} 
		else if (TweakTimer > -10)
 		{
 	 		TweakTimer = -30;
			
			VMDUpdateRevisionMapStatus();
			//MADDERS, 2/25/25: If we failed to spawn any hunters due to excluding factors, just mark this map to not spawn any going forward.
			//The reason we do this is so that loading your game won't invoke more spawns.
			if (!SpawnHunters())
			{
				Spawn(class'VMDBountyHunterDeathFlag',,, Location);
			}
	 	}
	}
}

function InitRandData(VMDBufferPlayer VMP)
{
	local int i, CurRip, MySeed, MyAltSeed;
	local float TMission;
	local class<VMDStaticFunctions> SF;
	
	SF = class'VMDStaticFunctions';
	TMission = VMDGetMissionNumber();
	
	MySeed = SF.Static.DeriveStableMayhemSeed(Self, 32, true);
	for(i=0; i<ArrayCount(RandBarf); i++)
	{
		CurRip = SF.Static.RipLongSeedChunk(MySeed, i);
		RandBarf[i] = CurRip;
	}
}

function float FakeFRand()
{
	local float Ret;
	
	Ret = float(RandBarf[RandIndex]) / 100.0;
	RandIndex = (RandIndex+1)%ArrayCount(RandBarf);
	
	return Ret;
}

function float FakeRand(int Ceil)
{
	local int Ret;
	
	Ret = RandBarf[RandIndex] % Ceil;
	RandIndex = (RandIndex+1)%ArrayCount(RandBarf);
	
	return Ret;
}

function bool SpawnHunters()
{
	local bool bDebug;
	local int TMission, SpawnStrength, HideListSize, TIndex, SpawnAttempts, StartingID, i, j, SpawnedHunters;
	local float TOdds;
	local string TMap;
	local Vector BaseLoc, TLoc;
	local Rotator TRot;
	local Actor THide, HideList[32];
	local Pawn TPawn;
	local VMDBountyHunter THunters[10];
	local VMDBufferPawn VMBP;
	local class<VMDBountyHunter> HunterClass;
	
	bRanTweaks = true;
	
	VMP = VMDBufferPlayer(Owner);
	if (VMP == None)
	{
		VMP = VMDBufferPlayer(GetPlayerPawn());
	}
	
	bDebug = false;
	if (!bDebug)
	{
		if (VMP == None || !VMP.bMayhemSystemEnabled) return false;
		if (VMP.MayhemFactor < VMP.SavedHunterThreshold || !VMP.bBountyHuntersEnabled) return false;
	}
	
	if (class'VMDStaticFunctions'.Static.VMDIsWeaponSensitiveMap(Self, true))
	{
		if (bDebug) BroadcastMessage("SENSITIVE MAP! NO COVERAGE!");
		return false;
	}
	else if (class'VMDStaticFunctions'.Static.VMDIsBountyHunterExceptionMap(Self, true))
	{
		return false;
	}
	
	InitRandData(VMP);
	TMap = VMDGetMapName();
	PopulateMissingHidePoints(TMap);
	
	TMission = VMDGetMissionNumber();
	HunterClass = class'NSFMechBountyHunter';
	if (TMission > 15)
	{
		switch(FakeRand(3))
		{
			case 0:
				HunterClass = class'NSFMechBountyHunter';
			break;
			case 1:
				HunterClass = class'MJ12NanoAugBountyHunter';
			break;
			case 2:
				HunterClass = class'MJ12CyborgBountyHunter';
			break;
		}
	}
	else if (TMission >= 11)
	{
		HunterClass = class'MJ12NanoAugBountyHunter';
	}
	else if (TMission >= 5)
	{
		HunterClass = class'MJ12CyborgBountyHunter';
	}
	
	//If other bounty hunters exist, don't do this.
	for (TPawn = Level.PawnList; TPawn != None; TPawn = TPawn.NextPawn)
	{
		VMBP = VMDBufferPawn(TPawn);
		if ((!TPawn.bDeleteMe) && (VMBP != None) && (VMBP.bInWorld))
		{
			//Condition 1 for bad map: We have hunters.
			if ((VMDBountyHunter(VMBP) != None) && (VMDBountyHunter(VMBP).bEmplacedAmbush))
			{
				return true;
			}
			
			//Condition 2 for bad map: We have an alliance who doesn't like us hanging out.
			switch(VMBP.Alliance)
			{
				case 'Player': //Player alliance, save for MEGH and SIDD, indicates pacifist map.
					if ((VMDMEGH(VMBP) == None) && (VMDSIDD(VMBP) == None))
					{
						if (bDebug) BroadcastMessage("PLAYER DUDES COCKBLOCKING US");
						
						return false;
					}
				break;
				case 'UNATCO': //UNATCO before Denton's fully gone rogue doesn't want us poking around.
					if (TMission < 6)
					{
						if (bDebug) BroadcastMessage("UNATCO DUDES COCKBLOCKING US");
						
						return false;
					}
				break;
				case 'NSF': //NSF after Denton's gone rogue are gonna make dropping in a pickle.
					if (TMission > 4)
					{
						if (bDebug) BroadcastMessage("NSF DUDES COCKBLOCKING US");
						
						return false;
					}
				break;
			}
		}
	}
	
	TOdds = 0.4 + (VMP.AllureFactor * 0.15);
	
	if (TOdds > 1.45)
	{
		SpawnStrength = 2;
	}
	else if (TOdds > 1.0)
	{
		SpawnStrength = 1;
	}
	
	if (FakeFRand() < TOdds)
	{
		SpawnStrength += 1;
	}
	
	if (bDebug)
	{
		SpawnStrength = 10;
	}
	
	SpawnStrength = Min(VMP.SavedHunterQuantity, SpawnStrength);
	
	if (SpawnStrength > 0)
	{
		ForEach AllActors(class'Actor', THide)
		{
			if (HidePointMobile(THide) != None)
			{
				if ((VSize(THide.Location - VMP.Location) > 800) && (!FastTrace(VMP.Location, THide.Location)))
				{
					HideList[HideListSize] = THide;
					HideListSize++;
					if (HideListSize >= ArrayCount(HideList))
					{
						break;
						}
				}
			}
			else if (HidePoint(THide) != None)
			{
				if ((VSize(THide.Location - VMP.Location) > 800) && (!FastTrace(VMP.Location, THide.Location)))
				{
					if (IsValidHidePoint(HidePoint(THide), TMap))
					{
						HideList[HideListSize] = THide;
						HideListSize++;
						if (HideListSize >= ArrayCount(HideList))
						{
							break;
						}
					}
					else
					{
						if (bDebug) BroadcastMessage("INVALID HIDE POINT!"@THide);
					}
				}
			}
		}
		
		if (HideListSize <= 0)
		{
			if (bDebug) BroadcastMessage("HIDE LIST SIZE?"@HideListSize);
		}
		else
		{
			StartingID = Rand(3);
			TIndex = Rand(HideListSize);
			THide = HideList[TIndex];
			BaseLoc = THide.Location;
			for(i=0; i<SpawnStrength; i++)
			{
				if (i == 0)
				{
					TRot = THide.Rotation;
					TLoc = BaseLoc;
				}
				else
				{
					TRot.Yaw = Rand(65536);
					TLoc = BaseLoc + Vector(TRot) * 128;
				}
				
				if (FastTrace(BaseLoc, TLoc))
				{
					THunters[i] = Spawn(HunterClass,,, TLoc, THide.Rotation);
					if (THunters[i] != None)
					{
						SpawnedHunters += 1;
						THunters[i].bEmplacedAmbush = True;
						THunters[i].AssignedID = (StartingID + i) % 3;
						THunters[i].InitializeBountyHunter(i, VMP, TMission);
					}
				}
				
				if ((i == 0) && (THunters[i] == None))
				{
					if (bDebug) BroadcastMessage("FAILED BASE HUNTER SPAWN AT"@THide);
					return false;
				}
				else if ((i > 0) && (THunters[i] == None))
				{
					SpawnAttempts = 20;
					for (j=0; j<SpawnAttempts; j++)
					{
						TRot.Yaw = Rand(65536);
						TLoc = BaseLoc + Vector(TRot) * 128;
						TRot.Yaw = Rand(65536); //Use for spawn rotation
						if (FastTrace(BaseLoc, TLoc))
						{
							THunters[i] = Spawn(HunterClass,,, TLoc, TRot);
						}
						
						if (THunters[i] != None)
						{
							SpawnedHunters += 1;
							THunters[i].AssignedID = (StartingID + i) % 3;
							THunters[i].InitializeBountyHunter(i, VMP, TMission);
							break;
						}
						else if (j == (SpawnAttempts-1))
						{
							if (bDebug) BroadcastMessage("FAILED SECONDARY HUNTER SPAWN AT"@THide@"HIS NUMBER WAS"@(i+1));
							return true;
						}
					}
				}
				
				if (bDebug)
				{
					BroadcastMessage("SPAWNED"@SpawnedHunters@"HUNTERS!");
				}
			}
		}
	}
	
	if (SpawnedHunters <= 0)
	{
		return false;
	}
}

function PopulateMissingHidePoints(string MapName)
{
	if (bRevisionMapSet)
	{
		switch(MapName)
		{
			case "03_NYC_BrooklynBridgeStation":
				Spawn(class'HidePointMobile',,, Vect(973,-3254,79), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(-469,-1106,79), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(-855,960,79), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(1193,-201,79), Rot(0, 0, 0));
			break;
			case "06_HongKong_WanChai_Canal":
				Spawn(class'HidePointMobile',,, Vect(-1024, 2685, -433), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(-1521, 3278, -433), Rot(0, 0, 0));
			break;
			case "06_HongKong_WanChai_Garage":
				Spawn(class'HidePointMobile',,, Vect(-32,-160,-193), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(758,421,-209), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(2717,-719,-209), Rot(0, 0, 0));
			break;
			case "08_NYC_Street":
				Spawn(class'HidePointMobile',,, Vect(-2444,2441,-497), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(948,386,-481), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(953,129,-481), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(3057,-1678,-377), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(4283,739,-497), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(1860,-2104,-625), Rot(0, 16384, 0));
				Spawn(class'HidePointMobile',,, Vect(3257,-1749,-625), Rot(0, 16384, 0));
			break;
			case "12_Vandenberg_Gas":
				Spawn(class'HidePointMobile',,, Vect(1432,-4683,-1049), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(-1180,-4148,-1045), Rot(0, 0, 0));
			break;
			case "15_Area51_Bunker":
				Spawn(class'HidePointMobile',,, Vect(1079,3165,-313), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(-16,-1419,-505), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(-30,-2494,-505), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(590,-1837,-513), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(1432,-2573,-321), Rot(0, 0, 0));
			break;
			case "15_Area51_Final":
				Spawn(class'HidePointMobile',,, Vect(-5532,-4136,-1354), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(-4432,-2824,-1742), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(-4807,-1300,-876), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(-5408,-1307,-1964), Rot(0, 0, 0));
				Spawn(class'HidePointMobile',,, Vect(-5165,-1049,-1996), Rot(0, 0, 0));
			break;
		}
	}
}

function bool IsValidHidePoint(HidePoint TPoint, string MapName)
{
	local int TSeed;
	
	if (TPoint == None) return false;
	
	//if (HidePointMobile(TPoint) != None) return true;
	
	TSeed = class'VMDStaticFunctions'.Static.StripBaseActorSeed(TPoint);
	switch(MapName)
	{
		case "02_NYC_Warehouse":
			if (bRevisionMapSet)
			{
				if (TSeed == 10 || TSeed == 9)
				{
					return false;
				}
			}
			else
			{
				if (TSeed == 10 || TSeed == 9)
				{
					return false;
				}
			}
		break;
		case "03_NYC_BrooklynBridgeStation":
			if (bRevisionMapSet)
			{
				if (TSeed == 1 || TSeed == 0)
				{
					return false;
				}
			}
			else
			{
				if (TSeed == 1 || TSeed == 0)
				{
					return false;
				}
			}
		break;
		case "06_HongKong_Storage":
			return false;
		break;
		case "06_HongKong_WanChai_Canal":
			if (TSeed == 2)
			{
				return false;
			}
		break;
		case "09_NYC_ShipBelow":
			if (bRevisionMapSet)
			{
				if (TSeed == 1 || TSeed == 0)
				{
					return false;
				}
			}
			else
			{
				if (TSeed == 1 || TSeed == 0)
				{
					return false;
				}
			}
		break;
		case "10_Paris_Catacombs_Tunnels":
			if (bRevisionMapSet)
			{
				if (TSeed == 1)
				{
					return false;
				}
			}
		break;
		case "10_Paris_Metro":
			if (bRevisionMapSet)
			{
				if (TSeed == 13)
				{
					return false;
				}
			}
			else
			{
				if (TSeed == 8 || TSeed == 9 || TSeed == 13) //O and Renault's apt is super shitty. Stop it.
				{
					return false;
				}
				else if (TSeed == 10 || TSeed == 33) //Inside of hotel is too overt as well.
				{
					return false;
				}
			}
		break;
		case "14_Vandenberg_Sub":
			if (TSeed == 0)
			{
				return false;
			}
		break;
	}
	
	return true;
}

function bool IsClearOfPlayer(Actor A, optional int TDist)
{
	local DeusExPlayer DXP;
	local ScriptedPawn SP;
	
	if (A == None) return False;
	
	if (TDist == 0) TDist = 512;
	
	forEach RadiusActors(class'ScriptedPawn', SP, TDist / 2, A.Location)
	{
		if ((SP != None) && (!SP.IsInState('Dying')))
		{
			return False;
		}
	}
	
	return True;
}

function string VMDGetMapName()
{
 	return class'VMDStaticFunctions'.Static.VMDGetMapName(Self);
}

function int VMDGetMissionNumber()
{
	local DeusExLevelInfo DXLI;
	
 	forEach AllActors(Class'DeusExLevelInfo', DXLI) break;
	
	if (DXLI != None)
	{
		return DXLI.MissionNumber;
	}
	return 1;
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
