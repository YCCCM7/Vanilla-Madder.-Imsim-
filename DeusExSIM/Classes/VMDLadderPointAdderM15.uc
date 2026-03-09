//=============================================================================
// VMDLadderPointAdderM15.
//=============================================================================
class VMDLadderPointAdderM15 extends VMDLadderPointAdder;

function AddLadderPoints()
{
	local Vector RevisionMod;
	local LaserTrigger LT;
	local class<ScriptedPawn> SpecTroop;
	
	Super.AddLadderPoints();
	
	switch(MN)
	{
		case "15_AREA51_BUNKER":
			if (bRevisionMapSet)
			{
				RevisionMod = Vect(-3648, 2072, 8);
			}
			
			//#1: Ladder from bottom of tower up to ground level.
			TSpacing = Vect(8,0,0);
			AddLadderGroup(Vect(-1, 0, 0), Vect(-1232,29,-452)+RevisionMod+TSpacing, Vect(-1232,29,-168)+RevisionMod+TSpacing, Vect(-1232,125,-176)+RevisionMod,, 4+8);
			
			//#2: Ladder from ground level of tower up to F2.
			TSpacing = Vect(-8,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(-1380,29,-168)+RevisionMod+TSpacing, Vect(-1380,29,111)+RevisionMod+TSpacing, Vect(-1391,111,103)+RevisionMod,, 4+8);
			
			//#3: Ladder from F2 of tower to F3.
			TSpacing = Vect(8,0,0);
			AddLadderGroup(Vect(-1, 0, 0), Vect(-1232,29,106)+RevisionMod+TSpacing, Vect(-1232,29,390)+RevisionMod+TSpacing, Vect(-1308,30,425)+RevisionMod,, 4+8);
			
			if (bRevisionMapSet)
			{
				RevisionMod = Vect(240,-424,200);
			}
			
			//#4: Barracks ground level to roof.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(978,2885,-461)+RevisionMod+TSpacing, Vect(978,2885,-229)+RevisionMod+TSpacing, Vect(935,2879,-237)+RevisionMod,, 4+8);
			
			//#5: Barracks to basement.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(982,2824,-744)+RevisionMod+TSpacing, Vect(982,2824,-456)+RevisionMod+TSpacing, Vect(1048,2791,-461)+RevisionMod,, 4+8,,,, DeusExMover(FindActorBySeed(class'DeusExMover', 26)));
				
			if (!bRevisionMapSet)
			{
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 0));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}

				//#6: Not truly a ladder, but these stair things that are collapsed that the player can climb. Sure.
				TSpacing = Vect(0,8,0);
				AddLadderGroup(Vect(0, -1, 0), Vect(1311,-1654,-472)+TSpacing, Vect(1313,-1729,-288)+TSpacing, Vect(1313,-1798,-288),, 4+8);
				
				//#7: Ladder #1 on elevator power area going to the top with spiderbots.
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(2881,3632,-909)+TSpacing, Vect(2881,3632,-728)+TSpacing, Vect(2881,3577,-736),, 4+8+256+512);
				
				//#8: Ladder #2 on elevator power area going to the top with spiderbots.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(4542,3616,-909)+TSpacing, Vect(4542,3616,-728)+TSpacing, Vect(4542,3561,-736),, 4+8+256+512);
			}
			else
			{
				//PATHING INFUSION! Top of sniper tower near start.
				Spawn(class'PathNodeMobile',,, Vect(-5045,2117,400));
				Spawn(class'PathNodeMobile',,, Vect(-4961,2103,400));
				
				//PATHING INFUSION! Middle of sniper tower near start.
				Spawn(class'PathNodeMobile',,, Vect(-5038,2176,78));
				Spawn(class'PathNodeMobile',,, Vect(-5029,2286,78));
				Spawn(class'PathNodeMobile',,, Vect(-4867,2289,78));
				Spawn(class'PathNodeMobile',,, Vect(-4837,2108,78));
				
				//PATHING INFUSION! Base of sniper tower near start.
				Spawn(class'PathNodeMobile',,, Vect(-5044,2223,-201));
				Spawn(class'PathNodeMobile',,, Vect(-4831,2235,-201));
				
				//PATHING INFUSION! Basement of sniper tower near start.
				Spawn(class'PathNodeMobile',,, Vect(-4852,2103,-460));
				Spawn(class'PathNodeMobile',,, Vect(-4876,2281,-469));
				Spawn(class'PathNodeMobile',,, Vect(-4961,2281,-469));
				
				//PATHING INFUSION! Door outside command tower.
				Spawn(class'PathNodeMobile',,, Vect(-1520,2030,-225));
				
				//PATHING INFUSION! Base of command tower.
				Spawn(class'PathNodeMobile',,, Vect(-1220,1891,-225));
				Spawn(class'PathNodeMobile',,, Vect(-1379,2022,-225));
				Spawn(class'PathNodeMobile',,, Vect(-1111,1919,-225));
				Spawn(class'PathNodeMobile',,, Vect(-1078,2028,-225));
				
				//PATHING INFUSION! Middle of command tower. 
				Spawn(class'PathNodeMobile',,, Vect(-1207,2032,17));
				Spawn(class'PathNodeMobile',,, Vect(-1214,1927,17));
				Spawn(class'PathNodeMobile',,, Vect(-1211,2166,17));
				Spawn(class'PathNodeMobile',,, Vect(-1361,1945,17));
				Spawn(class'PathNodeMobile',,, Vect(-1342,2129,17));
				Spawn(class'PathNodeMobile',,, Vect(-1375,2042,17));
				
				//PATHING INFUSION! Top of shack with aug upgrade in its basement.
				Spawn(class'PathNodeMobile',,, Vect(1221,2577,-63));
				Spawn(class'PathNodeMobile',,, Vect(1401,2581,-63));
				Spawn(class'PathNodeMobile',,, Vect(1378,2389,-63));
				Spawn(class'PathNodeMobile',,, Vect(1705,2389,-63));
				Spawn(class'PathNodeMobile',,, Vect(1530,2342,-63));
				Spawn(class'PathNodeMobile',,, Vect(1708,2703,-63));
				Spawn(class'PathNodeMobile',,, Vect(1728,2551,-63));
				
				//PATHING INFUSION! Basement with aug upgrade.
				Spawn(class'PathNodeMobile',,, Vect(1226,2355,-577));
				Spawn(class'PathNodeMobile',,, Vect(1314,2257,-577));
				Spawn(class'PathNodeMobile',,, Vect(1201,2214,-577));
				Spawn(class'PathNodeMobile',,, Vect(1199,2061,-577));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
				
				forEach AllActors(class'LaserTrigger', LT)
				{
					LT.TriggerType = TT_PlayerProximity;
				}
				
				//R#1: Ladder from ground of command center up to midpoint.
				TSpacing = Vect(12,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(-1120,2034,-189)+TSpacing, Vect(-1120,2034,52)+TSpacing, Vect(-1200,2034,44),, 4+8);
				
				//R#2: Ladder from center of command center up to very top.
				TSpacing = Vect(-12,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(-1338,2030,42)+TSpacing, Vect(-1338,2030,284)+TSpacing, Vect(-1263,2030,276),, 4+8);
				
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 0));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
				
				//Keep command center guy up there, too. He has a job to do.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 2));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
			}
		break;
		case "15_AREA51_FINAL":
			if (!bRevisionMapSet)
			{
				//#1: Ladder up to catwalk at very start.
				TSpacing = Vect(0,8,0);
				AddLadderGroup(Vect(0, 1, 0), Vect(-5560,-4640,-1389)+TSpacing, Vect(-5560,-4640,-1032)+TSpacing, Vect(-5492,-4640,-1040),, 4+8);
				
				//#2: Ladder to and from sniper's nest.
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(-5044,-2838,-841)+TSpacing, Vect(-5044,-2838,-707)+TSpacing, Vect(-4984,-2838,-715),, 4+8);
				
				//#3: Ladder up to dead maintenance guy on roof.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(-4865,-3659,-712)+TSpacing, Vect(-4865,-3659,-544)+TSpacing, Vect(-4936,-3659,-560),, 4+8);
				
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 8));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
				
				//#4: Ladder from grays up to random PC office area. Weird.
				TSpacing = Vect(0,8,0);
				AddLadderGroup(Vect(0, -1, 0), Vect(-5308,-1740,-1179)+TSpacing, Vect(-5308,-1740,-837)+TSpacing, Vect(-5308,-1646,-875),, 4+8+256+512);
			}
			else
			{
				//PATHING INFUSION! Top of sniper tower/catwalk area at very start.
				Spawn(class'PathNodeMobile',,, Vect(-4987,-3652,-533));
				Spawn(class'PathNodeMobile',,, Vect(-5153,-3687,-533));
				Spawn(class'PathNodeMobile',,, Vect(-5177,-2875,-533));
				Spawn(class'PathNodeMobile',,, Vect(-5089,-3231,-533));
				Spawn(class'PathNodeMobile',,, Vect(-4783,-3199,-533));
				Spawn(class'PathNodeMobile',,, Vect(-4795,-2882,-533));
				Spawn(class'PathNodeMobile',,, Vect(-4599,-2836,-533));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
				
				//R#1: Ladder up to catwalk at very start.
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(-5528,-4619,-1346)+TSpacing, Vect(-5528,-4619,-996)+TSpacing, Vect(-5471,-4619,-1004),, 4+8);
				
				//R#2: Ladder to and from sniper's nest.
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(-5008,-2808,-810)+TSpacing, Vect(-5008,-2808,-671)+TSpacing, Vect(-4946,-2808,-679),, 4+8);
				
				//R#3: Ladder up to dead maintenance guy on roof.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(-4838,-3626,-680)+TSpacing, Vect(-4838,-3626,-516)+TSpacing, Vect(-4903,-3626,-524),, 4+8);
				
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 8));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
				
				//Keep 2nd sniper up here, too.
				SpecTroop = class<ScriptedPawn>(DynamicLoadObject("RevisionPawn.MJ12TroopSpecial", class'Class', false));
				VMBP = VMDBufferPawn(FindActorBySeed(SpecTroop, 5));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
				
				//R#4: Ladder from grays up to random PC office area. Weird.
				TSpacing = Vect(0,8,0);
				AddLadderGroup(Vect(0, -1, 0), Vect(-5276,-1698,-1147)+TSpacing, Vect(-5276,-1698,-826)+TSpacing, Vect(-5276,-1651,-834),, 4+8+256+512);
			}
		break;
		case "15_AREA51_PAGE":
			if (!bRevisionMapSet)
			{
				//#1: Ladder at start of tong section up to catwalk.
				TSpacing = Vect(0,-12,0);
				AddLadderGroup(Vect(0, 1, 0), Vect(7318,-8764,-5968)+TSpacing, Vect(7318,-8764,-5662)+TSpacing, Vect(7318,-8703,-5670),, 4+8);
				
				//#2: Ladder towards back of tong section up to hallway towards catwalk.
				TSpacing = Vect(0,-8,0);
				AddLadderGroup(Vect(0, 1, 0), Vect(7806,-9950,-6160)+TSpacing, Vect(7806,-9950,-5642)+TSpacing, Vect(7891,-9949,-5650),, 4+8);
			}
			else
			{
				//R#1: Ladder at start of tong section up to catwalk.
				TSpacing = Vect(0,-12,0);
				AddLadderGroup(Vect(0, 1, 0), Vect(1152,850,-594)+TSpacing, Vect(1152,850,-286)+TSpacing, Vect(1152,907,-294),, 4+8);
				
				//MADDERS, 11/25/25: Pathing for this is broken. I know better than to wrestle with Revision pathing.
				//R#2: Ladder towards back of tong section up to hallway towards catwalk.
				//TSpacing = Vect(0,-8,0);
				//AddLadderGroup(Vect(0, 1, 0), Vect(1634,-334,-784)+TSpacing, Vect(1634,-334,-266)+TSpacing, Vect(1704,-334,-274),, 4+8);
			}
		break;
	}
}

defaultproperties
{
}
