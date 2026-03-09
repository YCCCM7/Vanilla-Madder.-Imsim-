//=============================================================================
// VMDLadderPointAdderM06.
//=============================================================================
class VMDLadderPointAdderM06 extends VMDLadderPointAdder;

function AddLadderPoints()
{
	Super.AddLadderPoints();
	
	switch(MN)
	{
		case "06_HONGKONG_HELIBASE":
			//#1: Ladder from ground to roof.
			TSpacing = Vect(-8,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(590,-832,440)+TSpacing, Vect(590,-832,840)+TSpacing, Vect(676,-832,816),, 4+8);
			
			if (bRevisionMapSet)
			{
				//PATHING INFUSION! Top of roof near helibay doors.
				Spawn(class'PathNodeMobile',,, Vect(845,-535,783));
				Spawn(class'PathNodeMobile',,, Vect(810,292,783));
				Spawn(class'PathNodeMobile',,, Vect(1109,518,783));
				Spawn(class'PathNodeMobile',,, Vect(993,-789,783));
				Spawn(class'PathNodeMobile',,, Vect(1542,-776,783));
				Spawn(class'PathNodeMobile',,, Vect(1993,-779,783));
				Spawn(class'PathNodeMobile',,, Vect(2172,-533,783));
				Spawn(class'PathNodeMobile',,, Vect(2188,-15,783));
				Spawn(class'PathNodeMobile',,, Vect(2084,475,783));
				Spawn(class'PathNodeMobile',,, Vect(1799,524,783));
				Spawn(class'PathNodeMobile',,, Vect(1661,446,783));
				Spawn(class'PathNodeMobile',,, Vect(1375,493,783));
				Spawn(class'PathNodeMobile',,, Vect(451,-488,783));
				Spawn(class'PathNodeMobile',,, Vect(407,263,783));
				Spawn(class'PathNodeMobile',,, Vect(233,500,783));
				Spawn(class'PathNodeMobile',,, Vect(-512,521,783));
				Spawn(class'PathNodeMobile',,, Vect(-1016,501,783));
				Spawn(class'PathNodeMobile',,, Vect(-745,492,783));
				Spawn(class'PathNodeMobile',,, Vect(-766,8,783));
				Spawn(class'PathNodeMobile',,, Vect(-1049,36,783));
				Spawn(class'PathNodeMobile',,, Vect(-1024,-274,783));
				Spawn(class'PathNodeMobile',,, Vect(-776,-252,783));
				Spawn(class'PathNodeMobile',,, Vect(-903,-693,783));
				Spawn(class'PathNodeMobile',,, Vect(-598,-800,783));
				Spawn(class'PathNodeMobile',,, Vect(-111,-771,783));
				Spawn(class'PathNodeMobile',,, Vect(201,-795,783));
				Spawn(class'PathNodeMobile',,, Vect(233,-567,783));
				Spawn(class'PathNodeMobile',,, Vect(383,-819,783));
				Spawn(class'PathNodeMobile',,, Vect(451,-488,783));
				Spawn(class'PathNodeMobile',,, Vect(585,-215,783));
				Spawn(class'PathNodeMobile',,, Vect(459,-783,783));
				Spawn(class'PathNodeMobile',,, Vect(383,-819,783));
				Spawn(class'PathNodeMobile',,, Vect(604,-550,783));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
			}
		break;
		case "06_HONGKONG_WANCHAI_MARKET":
			//#1: Ladder up/down from police watch area
			TSpacing = Vect(8,0,0);
			AddLadderGroup(Vect(-1, 0, 0), Vect(-721,-624,48)+TSpacing, Vect(-721,-624,183)+TSpacing, Vect(-721,-684,176),, 4+8);
			
			//#2: Ladder up/down from police armory
			TSpacing = Vect(-8,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(-200,-719,-109)+TSpacing, Vect(-200,-719,56)+TSpacing, Vect(-207,-640,48),, 4+8,,,, DeusExMover(FindActorBySeed(class'DeusExMover', 8)));
			
			if (bRevisionMapSet)
			{
				//PATHING INFUSION! Top of police station, down to street.
				Spawn(class'PathNodeMobile',,, Vect(-719,-692,15));
				Spawn(class'PathNodeMobile',,, Vect(-719,-692,143));
				
				//PATHING INFUSION! Underbelly of police station.
				Spawn(class'PathNodeMobile',,, Vect(-260,-720,-145));
				Spawn(class'PathNodeMobile',,, Vect(-392,-804,-145));
				Spawn(class'PathNodeMobile',,, Vect(-88,-826,-145));
				Spawn(class'PathNodeMobile',,, Vect(-120,-489,-145));
				Spawn(class'PathNodeMobile',,, Vect(-387,-501,-145));
				Spawn(class'PathNodeMobile',,, Vect(-251,448,-145));
				Spawn(class'PathNodeMobile',,, Vect(-258,-167,-145));
				Spawn(class'PathNodeMobile',,, Vect(117,-152,-145));
				Spawn(class'PathNodeMobile',,, Vect(-23,-149,-145));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
			}
		break;
		case "06_HONGKONG_WANCHAI_CANAL":
			//#1: Water to china hand freezer, recovery area.
			AddLadderGroup(Vect(0, 0, 0), Vect(-703,1705,-528), Vect(-703,1803,-432),,, 1+2+4+8+64,, 1.5);
			
			//#2: Water to china hand side door, recovery area.
			AddLadderGroup(Vect(0, 0, 0), Vect(-2212,2672,-531), Vect(-2149,2673,-432),,, 1+2+4+8+64,, 2.0);
			
			//#3: Water to path near boat guy, but no to him. Recovery area.
			AddLadderGroup(Vect(0, 0, 0), Vect(-1939,1184,-532), Vect(-1867,1186,-409),,, 1+2+4+8+64,, 1.5);
			
			//#4: Water to stairway near dead worker location. Recovery area.
			AddLadderGroup(Vect(0, 0, 0), Vect(-2126,-618,-537), Vect(-2197,-618,-464),,, 1+2+4+8+64,, 1.5);
			
			//#5: Water to last area nearest boat guy's place. Recovery area.
			AddLadderGroup(Vect(0, 0, 0), Vect(445,1264,-530), Vect(445,1194,-448),,, 1+2+4+8+64,, 1.75);
			
			//#6: Water to boat guy's place, finally. Recovery area.
			AddLadderGroup(Vect(0, 0, 0), Vect(1633,1299,-533), Vect(1633,1369,-448),,, 1+2+4+8+64,, 1.75);
			
			//#7: Water to giant ship area. Recovery area.
			AddLadderGroup(Vect(0, 0, 0), Vect(2655,1749,-526), Vect(2655,1827,-448),,, 1+2+4+8+64,, 2.0);
			
			//#8: Ladder from lower area without door to main walk area.
			TSpacing = Vect(0,8,0);
			AddLadderGroup(Vect(0, -1, 0), Vect(-224,904,-333)+TSpacing, Vect(-224,904,52)+TSpacing, Vect(-299,913,48),, 4+8);
			
			if (bRevisionMapSet)
			{
				//PATHING INFUSION! Outside of Old China Hand.
				Spawn(class'PathNodeMobile',,, Vect(-2114,2700,-465));
				
				//PATHING INFUSION! Small house with a recovery zone.
				Spawn(class'PathNodeMobile',,, Vect(409,1190,-481));
				Spawn(class'PathNodeMobile',,, Vect(271,1186,-416));
				Spawn(class'PathNodeMobile',,, Vect(166,1177,-369));
				Spawn(class'PathNodeMobile',,, Vect(203,1191,-368));
				Spawn(class'PathNodeMobile',,, Vect(47,1185,-369));
				Spawn(class'PathNodeMobile',,, Vect(-93,1184,-369));
				Spawn(class'PathNodeMobile',,, Vect(-99,1102,-369));
				Spawn(class'PathNodeMobile',,, Vect(-224,1098,-369));
				Spawn(class'PathNodeMobile',,, Vect(-225,910,-369));
				Spawn(class'PathNodeMobile',,, Vect(-94,950,-369));
				Spawn(class'PathNodeMobile',,, Vect(25,937,-369));
				Spawn(class'PathNodeMobile',,, Vect(124,945,-368));
				Spawn(class'PathNodeMobile',,, Vect(118,805,-368));
				Spawn(class'PathNodeMobile',,, Vect(347,965,-368));
				Spawn(class'PathNodeMobile',,, Vect(355,830,-368));
				Spawn(class'PathNodeMobile',,, Vect(158,761,-368));
				Spawn(class'PathNodeMobile',,, Vect(147,597,-368));
				Spawn(class'PathNodeMobile',,, Vect(235,597,-368));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
			}
		break;
	}
}

defaultproperties
{
}
