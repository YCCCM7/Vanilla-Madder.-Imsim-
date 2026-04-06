//=============================================================================
// VMDBSPTesterM09
//=============================================================================
class VMDBSPTesterM09 extends VMDBSPTester;

function SetupBSPRegions()
{
	local string MN;
	
	MN = VMDGetMapName();
	switch(MN)
	{
		case "09_NYC_SHIP":
			//Start room with divider wall and guard booth nearby.
			AddComplexRegion("Start", Vect(2125, -2131, -205), Vect(2483, -1837, -76));
			
			//Guard booth itself
			AddComplexRegion("Guard Booth", Vect(2088,-1892,-205), Vect(1885,-1677,-75));
			
			//Hallway outside guard booth, and stairwell towards cafeteria.
			AddComplexRegion("Hallway 1", Vect(2132,-1803,-205), Vect(2227,-1621,-75));
			AddComplexRegion("Hallway 2", Vect(2226,-1591,-252), Vect(2082,-1303,-123));
			AddComplexRegion("Hallway 3", Vect(2047,-1312,-253), Vect(1676,-1464,-124));
			AddComplexRegion("Hallway 4", Vect(1840,-1500,-253), Vect(1677,-2100,-124));
			AddComplexRegion("Hallway 5", Vect(1811,-1358,-134), Vect(1843,-2091,-477));
			AddComplexRegion("Hallway 6", Vect(1843,-2091,-477), Vect(1472,-1968,-347));
			AddComplexRegion("Hallway 7", Vect(1469,-2081,-477), Vect(1635,-1310,-347));
			
			//Locker room
			AddComplexRegion("Locker 1", Vect(2548,-1417,-253), Vect(2264,-1679,-123));
			AddComplexRegion("Locker 2", Vect(2827,-1341,-253), Vect(2597,-1567,-123));
			AddComplexRegion("Locker 3", Vect(2597,-1897,-253), Vect(2827,-1609,-123));
			
			//Cafeteria
			AddComplexRegion("Cafeteria", Vect(1435,-1629,-477), Vect(832,-2238,-315));
			
			//Outside docks
			AddComplexRegion("Docks 1", Vect(4005,-1004,-477), Vect(-3341,-1284,-346));
			AddComplexRegion("Docks 2", Vect(-3379,-994,-477), Vect(-3683,-1102,-29));
			AddComplexRegion("Docks 3", Vect(-1002,-1304,-465), Vect(-725,-1924,-181));
			
			//Sewers
			AddComplexRegion("Sewers", Vect(-932,-1309,-665), Vect(-774,-2035,-597));
			
			//Crane Control upper and lower
			AddComplexRegion("Crane Control 1", Vect(2982,-1322,-465), Vect(3099,-1451,-335));
			AddComplexRegion("Crane Control 2", Vect(2926,-1427,1167), Vect(3402,-1325,1265));

			//Upper vents towards fan
			AddComplexRegion("Fan Vent 1", Vect(3127,-1328,-465), Vect(3179,-1398,753));
			AddComplexRegion("Fan Vent 2", Vect(3246,-1523,623), Vect(3132,-1429,753));
			AddComplexRegion("Fan Vent 3", Vect(3073,-1311,623), Vect(2796,-2081,785));
			
			//Top surface of ship
			AddComplexRegion("Ship Top 1", Vect(-2162,-691,239), Vect(-1916,884,848));
			AddComplexRegion("Ship Top 2", Vect(-1873,913,239), Vect(-1598,620,846));
			AddComplexRegion("Ship Top 3", Vect(-1615,-620,852), Vect(-1894,-688,239));
			AddComplexRegion("Ship Top 4", Vect(-1489,-676,239), Vect(-1573,589,851));
			AddComplexRegion("Ship Top 5", Vect(-99,-563,239), Vect(20,591,858));
			AddComplexRegion("Ship Top 6", Vect(43,903,239), Vect(331,620,850));
			AddComplexRegion("Ship Top 7", Vect(48,-526,239), Vect(651,-364,676));
			AddComplexRegion("Ship Top 8", Vect(697,228,848), Vect(807,-590,239));
			AddComplexRegion("Ship Top 9", Vect(844,-115,239), Vect(916,519,857));
			AddComplexRegion("Ship Top 10", Vect(844,-115,239), Vect(1234,52,690));
			AddComplexRegion("Ship Top 11", Vect(1229,-478,239), Vect(1164,-148,1012));
			AddComplexRegion("Ship Top 12", Vect(845,707,239), Vect(1235,556,849));
			AddComplexRegion("Ship Top 13", Vect(1233,913,239), Vect(1559,636,855));
			AddComplexRegion("Ship Top 14", Vect(1651,610,239), Vect(-1580,-485,1015));
			AddComplexRegion("Ship Top 15", Vect(1682,-822,287), Vect(3022,-540,654));
			AddComplexRegion("Ship Top 16", Vect(1701,1039,287), Vect(3026,764,657));
			AddComplexRegion("Ship Top 17", Vect(3339,955,287), Vect(3076,636,656));
			AddComplexRegion("Ship Top 18", Vect(3475,642,287), Vect(3375,220,734));
			AddComplexRegion("Ship Top 19", Vect(3341,-227,287), Vect(3052,452,640));
			AddComplexRegion("Ship Top 20", Vect(3450,-662,287), Vect(3670,-124,893));
			AddComplexRegion("Ship Top 21", Vect(3328,-743,287), Vect(3062,-412,651));
			AddComplexRegion("Ship Top 22", Vect(3851,-64,287), Vect(3660,639,735));
			
			//Ship bottom
			AddComplexRegion("Ship Bottom 1", Vect(-922,181,-1489), Vect(-1951,1057,-1489));
			AddComplexRegion("Ship Bottom 2", Vect(107,181,-1489), Vect(-922,1057,-1489));
			AddComplexRegion("Ship Bottom 3", Vect(1136,181,-1489), Vect(107,1057,-1489));
			AddComplexRegion("Ship Bottom 4", Vect(2165,181,-1489), Vect(1136,1057,-1489));
			AddComplexRegion("Ship Bottom 5", Vect(3194,181,-1489), Vect(2165,1057,-1489));
			//Side 2
			AddComplexRegion("Ship Bottom 6", Vect(-922,-696,-1489), Vect(-1951,181,-1489));
			AddComplexRegion("Ship Bottom 7", Vect(107,-696,-1489), Vect(-922,181,-1489));
			AddComplexRegion("Ship Bottom 8", Vect(1136,-696,-1489), Vect(107,181,-1489));
			AddComplexRegion("Ship Bottom 9", Vect(2165,-696,-1489), Vect(1136,181,-1489));
			AddComplexRegion("Ship Bottom 10", Vect(3194,-696,-1489), Vect(2165,181,-1489));
			
			//Ship Floor 1
			AddComplexRegion("Floor 1 A", Vect(2588,-43,479), Vect(2966,-451,641));
			AddComplexRegion("Floor 1 B", Vect(2568,284,479), Vect(2973,690,641));
			AddComplexRegion("Floor 1 C", Vect(2285,396,479), Vect(1836,684,641));
			AddComplexRegion("Floor 1 D", Vect(1826,229,479), Vect(2047,9,641));
			AddComplexRegion("Floor 1 E", Vect(1824,-164,479), Vect(2236,-439,641));
			AddComplexRegion("Floor 1 F", Vect(2514,-486,479), Vect(2349,715,641));
			AddComplexRegion("Floor 1 G", Vect(2537,194,479), Vect(2992,28,641));
			AddComplexRegion("Floor 1 H", Vect(2316,-97,479), Vect(2145,318,641));
			
			//Ship Floor 2
			AddComplexRegion("Floor 2 A", Vect(2141,328,687), Vect(2297,-61,849));
			AddComplexRegion("Floor 2 B", Vect(1942,495,687), Vect(2644,377,848));
			AddComplexRegion("Floor 2 C", Vect(1942,495,687), Vect(2082,-275,849));
			AddComplexRegion("Floor 2 D", Vect(1935,-267,687), Vect(2640,-143,849));
			AddComplexRegion("Floor 2 E", Vect(2643,-339,687), Vect(2542,580,849));
			AddComplexRegion("Floor 2 F", Vect(1800,553,687), Vect(2301,996,848));
			AddComplexRegion("Floor 2 G", Vect(1802,-735,687), Vect(2290,-328,849));
			AddComplexRegion("Floor 2 H", Vect(2685,350,687), Vect(2975,644,848));
			AddComplexRegion("Floor 2 I", Vect(2686,14,687), Vect(2935,300,821));
			AddComplexRegion("Floor 2 J", Vect(3183,451,687), Vect(3020,-215,866));
			AddComplexRegion("Floor 2 K", Vect(2979,-32,687), Vect(2721,-196,884));
			
			//Ship Floor 3
			AddComplexRegion("Floor 3 A", Vect(2574,94,895), Vect(2125,-196,1056));
			AddComplexRegion("Floor 3 B", Vect(2628,47,895), Vect(2906,308,1056));
			AddComplexRegion("Floor 3 C", Vect(2551,149,895), Vect(214,594,1056));
			AddComplexRegion("Floor 3 D", Vect(2078,512,895), Vect(1869,380,1056));
			AddComplexRegion("Floor 3 E", Vect(1789,339,895), Vect(2016,-80,1057));
			AddComplexRegion("Floor 3 F", Vect(1791,-157,895), Vect(1952,-377,1057));
			
			//Below Decks
			AddComplexRegion("Below Decks 1", Vect(2560,30,271), Vect(2973,243,433));
			AddComplexRegion("Below Decks 2", Vect(2520,134,271), Vect(2429,546,433));
			
			//
			//AddComplexRegion("", Vect(,,), Vect(,,));
		break;
	}
}

defaultproperties
{
}
