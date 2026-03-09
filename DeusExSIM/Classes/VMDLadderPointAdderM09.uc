//=============================================================================
// VMDLadderPointAdderM09.
//=============================================================================
class VMDLadderPointAdderM09 extends VMDLadderPointAdder;

function AddLadderPoints()
{
	Super.AddLadderPoints();
	
	switch(MN)
	{
		case "09_NYC_DOCKYARD":
			//#1: Ladder to LAW area near robot cages.
			TSpacing = Vect(0,8,0);
			AddLadderGroup(Vect(0, -1, 0), Vect(3898,3190,96)+TSpacing, Vect(3898,3190,336)+TSpacing, Vect(3964,3191,296),, 4+8);
			
			if (bRevisionMapSet)
			{
				//PATHING INFUSION! Top of ladder with LAW.
				Spawn(class'PathNodeMobile',,, Vect(4002,3222,263));
				Spawn(class'PathNodeMobile',,, Vect(4108,3411,263));
				Spawn(class'PathNodeMobile',,, Vect(3930,3413,263));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
			}
		break;
		case "09_NYC_SHIP":
			//#1: Rightmost ladder from water back up to docks. Recovery area.
			TSpacing = Vect(0,8,0);
			AddLadderGroup(Vect(0, -1, 0), Vect(3565,-909,-709)+TSpacing, Vect(3565,-953,-653)+TSpacing, Vect(3565,-953,-424), Vect(3565,-1039,-444), 4+8+64);
			
			//#2: Middle ladder from water back up to docks. Recovery area.
			TSpacing = Vect(0,8,0);
			AddLadderGroup(Vect(0, -1, 0), Vect(2686,-909,-709)+TSpacing, Vect(2686,-953,-653)+TSpacing, Vect(2686,-953,-424), Vect(2686,-1039,-444), 4+8+64);
			
			//#3: Leftmost ladder from water back up to docks. Recovery area.
			TSpacing = Vect(0,8,0);
			AddLadderGroup(Vect(0, -1, 0), Vect(-874,-909,-709)+TSpacing, Vect(-874,-953,-653)+TSpacing, Vect(-874,-953,-424), Vect(-874,-1039,-444), 4+8+64);
			
			if (bRevisionMapSet)
			{
				//R#1: Ladder up to ship from what was previously just water, but now is a piece of the docks.
				TSpacing = Vect(0,12,0);
				AddLadderGroup(Vect(0, -1, 0), Vect(-2111,1151,-624)+TSpacing, Vect(-2111,1098,-601)+TSpacing, Vect(-2111,1098,332)+TSpacing, Vect(-2111,1041,324), 1+2+4+8);
			}
		break;
		case "09_NYC_SHIPBELOW":
			//#1: Ladder towards the security room, requiring catwalk.
			TSpacing = Vect(8,0,0);
			AddLadderGroup(Vect(-1, 0, 0), Vect(-233,301,-333)+TSpacing, Vect(-233,301,-181)+TSpacing, Vect(-308,301,-185),, 4+8);
			
			//#2: Ladder up to the security room at last.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(-491,-604,-181)+TSpacing, Vect(-491,-604,0)+TSpacing, Vect(-491,-537,-16),, 4+8);
			
			//#3: Ladder up to the shocky cat walky thing.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(-3034,1213,-432)+TSpacing, Vect(-2961,1241,-397)+TSpacing, Vect(-2961,1241,-200), Vect(-2961,1312,-209), 1+2+4+8);
			
			if (!bRevisionMapSet)
			{
				//#4: Ladder up to control room near copter.
				TSpacing = Vect(0,8,0);
				AddLadderGroup(Vect(0, -1, 0), Vect(-5088,1502,-464)+TSpacing, Vect(-5088,1502,-208)+TSpacing, Vect(-5088,1422,-208),, 4+8,,,, DeusExMover(FindActorBySeed(class'DeusExMover', 38)));
			}
			else
			{
				//MADDERS, 12/18/25: New tech, new uses. Clean up these 2 path nodes so we stop running into electricity.
				A = FindActorBySeed(class'PathNode', 346);
				if (A != None)
				{
					class'VMDNative.VMDGenericNativeFunctions'.Static.SetStatic(A, false);
					A.Destroy();
				}
				A = FindActorBySeed(class'PathNode', 347);
				if (A != None)
				{
					class'VMDNative.VMDGenericNativeFunctions'.Static.SetStatic(A, false);
					A.Destroy();
				}
				
				//PATHING INFUSION! Pathing to use ladder up to extendable catwalk.
				Spawn(class'PathNodeMobile',,, Vect(-38,309,-369));
				Spawn(class'PathNodeMobile',,, Vect(-213,299,-369));
				Spawn(class'PathNodeMobile',,, Vect(-299,326,-218));
				Spawn(class'PathNodeMobile',,, Vect(-455,323,-218));
				Spawn(class'PathNodeMobile',,, Vect(-368,304,-218));
				
				//PATHING INFUSION! Ladder to watch tower full of sailors.
				Spawn(class'PathNodeMobile',,, Vect(-378,-316,-217));
				Spawn(class'PathNodeMobile',,, Vect(-385,-416,-217));
				Spawn(class'PathNodeMobile',,, Vect(-411,-532,-217));
				Spawn(class'PathNodeMobile',,, Vect(-405,-641,-217));
				Spawn(class'PathNodeMobile',,, Vect(-504,-636,-217));
				Spawn(class'PathNodeMobile',,, Vect(-286,-382,-217));
				Spawn(class'PathNodeMobile',,, Vect(-185,-389,-217));
				Spawn(class'PathNodeMobile',,, Vect(-174,-691,-217));
				Spawn(class'PathNodeMobile',,, Vect(-258,-581,-217));
				Spawn(class'PathNodeMobile',,, Vect(-410,-435,-217));
				
				//PATHING INFUSION! Ladder near electricity.
				Spawn(class'PathNodeMobile',,, Vect(-3042,1222,-465));
				Spawn(class'PathNodeMobile',,, Vect(-2958,1224,-433));
				Spawn(class'PathNodeMobile',,, Vect(-2964,1326,-243));
				Spawn(class'PathNodeMobile',,, Vect(-2987,1476,-243));
				Spawn(class'PathNodeMobile',,, Vect(-2868,1453,-241));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
			}
		break;
		case "09_NYC_GRAVEYARD":
			if (!bRevisionMapSet)
			{
				//#1: Ladder to/from dowd's below tunnel.
				TSpacing = Vect(0,-8,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(-124,-415,-173)+TSpacing, Vect(-111,-412,-61)+TSpacing, Vect(-57,-415,54)+TSpacing, Vect(-54,-499,48),, 4+8);
			}
			else
			{
				//PATHING INFUSION! Route to the grave with double ladder.
				Spawn(class'PathNodeMobile',,, Vect(-1514,-1040,-209));
				Spawn(class'PathNodeMobile',,, Vect(-1299,-1040,-209));
				Spawn(class'PathNodeMobile',,, Vect(-1030,-1040,-209));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
				
				//R#1: Ladder to/from dowd's below tunnel.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(-1590,-1040,-176)+TSpacing, Vect(-1603,-1040,-27)+TSpacing, Vect(-1654,-1040,64)+TSpacing, Vect(-1654,-968,52),, 4+8);
			}
		break;
	}
}

defaultproperties
{
}
