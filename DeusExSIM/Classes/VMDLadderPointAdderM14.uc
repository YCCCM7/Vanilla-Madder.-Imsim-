//=============================================================================
// VMDLadderPointAdderM14.
//=============================================================================
class VMDLadderPointAdderM14 extends VMDLadderPointAdder;

function AddLadderPoints()
{
	local Vector RevisionMod;
	
	Super.AddLadderPoints();
	
	switch(MN)
	{
		case "14_VANDENBERG_SUB":
			//#1: From water to module near elevator to subs. Recovery zone.
			TSpacing = Vect(8,0,0);
			AddLadderGroup(Vect(-1, 0, 0), Vect(1448,204,-664)+TSpacing, Vect(1448,204,-456)+TSpacing, Vect(1380,204,-464),, 4+8+64);
			
			//#2: Ladder from module near elevator to the weird bridge piece.
			TSpacing = Vect(0,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(2124,1509,-309)+TSpacing, Vect(2124,1509,-40)+TSpacing, Vect(2119,1608,-48),, 4);
			
			//#3: Ladder from bridge thing to F1 of labs.
			TSpacing = Vect(0,-4,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(2052,3028,-45)+TSpacing, Vect(2052,3028,404)+TSpacing, Vect(2052,2981,396),, 4+8+512+1024);
			
			//#4: Ladder from F1 of labs to F2 of labs.
			TSpacing = Vect(0,-4,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(2052,2981,396), Vect(2052,3028,404)+TSpacing, Vect(2052,3028,586)+TSpacing, Vect(2052,2976,577), 4+8+512+1024);
			
			//#5: Ladder from F2 labs to roof.
			TSpacing = Vect(8,0,0);
			AddLadderGroup(Vect(-1, 0, 0), Vect(1735,2829,580)+TSpacing, Vect(1735,2829,784)+TSpacing, Vect(1818,2834,776),, 4+8,,,, DeusExMover(FindActorBySeed(class'DeusExMover', 9)));
			
			if (bRevisionMapSet)
			{
				//PATHING INFUSION! 3 point ladder towards the water pool area.
				Spawn(class'PathNodeMobile',,, Vect(2045,2957,356));
				Spawn(class'PathNodeMobile',,, Vect(2204,2970,359));
				Spawn(class'PathNodeMobile',,, Vect(2048,2968,544));
				Spawn(class'PathNodeMobile',,, Vect(1844,2961,544));
				
				//PATHING INFUSION! Roof near helicopter.
				Spawn(class'PathNodeMobile',,, Vect(1734,2949,743));
				Spawn(class'PathNodeMobile',,, Vect(1880,2947,743));
				Spawn(class'PathNodeMobile',,, Vect(1862,2840,743));
				Spawn(class'PathNodeMobile',,, Vect(2084,2870,743));
				Spawn(class'PathNodeMobile',,, Vect(2241,2747,743));
				Spawn(class'PathNodeMobile',,, Vect(2552,2749,743));
				Spawn(class'PathNodeMobile',,, Vect(2914,2793,743));
				Spawn(class'PathNodeMobile',,, Vect(2891,3113,743));
				Spawn(class'PathNodeMobile',,, Vect(2475,3137,743));
				Spawn(class'PathNodeMobile',,, Vect(2222,3143,743));
				Spawn(class'PathNodeMobile',,, Vect(1839,3319,743));
				Spawn(class'PathNodeMobile',,, Vect(2202,3562,743));
				Spawn(class'PathNodeMobile',,, Vect(2435,3577,743));
				Spawn(class'PathNodeMobile',,, Vect(2809,3464,743));
				Spawn(class'PathNodeMobile',,, Vect(2419,3873,743));
				Spawn(class'PathNodeMobile',,, Vect(2229,3962,743));
				Spawn(class'PathNodeMobile',,, Vect(1776,3952,743));
				
				//PATHING INFUSION! Top of maintenance shack.
				Spawn(class'PathNodeMobile',,, Vect(7642,-359,-221));
				Spawn(class'PathNodeMobile',,, Vect(7473,-376,-221));
				Spawn(class'PathNodeMobile',,, Vect(7255,-478,-221));
				Spawn(class'PathNodeMobile',,, Vect(7164,-385,-221));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
				
				//R#1: Ladder at rear of extra little maintenance room.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(7740,-356,-353)+TSpacing, Vect(7740,-356,-176)+TSpacing, Vect(7687,-356,-184),, 4+8);
			}
		break;
		case "14_OCEANLAB_LAB":
			//#1: From water region up to labs with greasels. Recovery area.
			TSpacing = Vect(-4,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(3026,56,-1781)+TSpacing, Vect(3026,56,-1488)+TSpacing, Vect(2947,56,-1496),, 4+8+64);
			
			if (!bRevisionMapSet)
			{
			}
		break;
		case "14_OCEANLAB_SILO":
			//#1: From ground level to watch tower.
			TSpacing = Vect(-8,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(-1389,-3401,1471)+TSpacing, Vect(-1389,-3400,2008)+TSpacing, Vect(-1389,-3331,2000),, 4+8);
			
			//#2: From repair bot room to upper walkway.
			TSpacing = Vect(-4,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(667,-4240,1477)+TSpacing, Vect(667,-4240,1667)+TSpacing, Vect(605,-4240,1660),, 4+8);
			
			//#3: From silo up to chopper area.
			TSpacing = Vect(8,0,0);
			AddLadderGroup(Vect(-1, 0, 0), Vect(-375,-6806,776), Vect(-459,-6806,825)+TSpacing, Vect(-459,-6806,1468)+TSpacing, Vect(-548,-6806,1482), 1+2+4+8,,,, DeusExMover(FindActorBySeed(class'DeusExMover', 12)));
			
			if (!bRevisionMapSet)
			{
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 0));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
			}
			else
			{
				//PATHING INFUSION! Inside of repair bot shack.
				Spawn(class'PathNodeMobile',,, Vect(625,-4343,1441));
				Spawn(class'PathNodeMobile',,, Vect(640,-4131,1441));
				Spawn(class'PathNodeMobile',,, Vect(317,-4122,1441));
				Spawn(class'PathNodeMobile',,, Vect(398,-4287,1441));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
				
				//R#1: From ground level to secondary watch tower.
				RevisionMod = Vect(2644, -1356, 0);
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(-1389,-3401,1471)+RevisionMod+TSpacing, Vect(-1389,-3400,2008)+RevisionMod+TSpacing, Vect(-1389,-3331,2000)+RevisionMod,, 4+8);
				
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 9));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
				
				//Keep secondary sniper guy up here, too.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 5));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
			}
		break;
	}
}

defaultproperties
{
}
