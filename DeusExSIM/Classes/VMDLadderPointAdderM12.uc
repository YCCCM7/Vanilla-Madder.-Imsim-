//=============================================================================
// VMDLadderPointAdderM12.
//=============================================================================
class VMDLadderPointAdderM12 extends VMDLadderPointAdder;

function AddLadderPoints()
{
	local Vector RevisionMod, HackVect;
	local class<ScriptedPawn> SpecTroop;
		
	Super.AddLadderPoints();
	
	switch(MN)
	{
		case "12_VANDENBERG_CMD":
			if (bRevisionMapSet)
			{
				RevisionMod = Vect(-1000, 2500, 0);
			}
			
			//#1: Comsat building back room up to its roof. Mercenary related?
			TSpacing = Vect(8,0,0);
			AddLadderGroup(Vect(-1, 0, 0), Vect(-1669,4570,-2112)+RevisionMod+TSpacing, Vect(-1669,4570,-1895)+RevisionMod+TSpacing, Vect(-1745,4570,-1903)+RevisionMod,, 4+8);
			
			//#2: Ladder out of water, near the tower thing with LAWs. Recovery area.
			TSpacing = Vect(-8,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(-2850,2075,-2146)+TSpacing, Vect(-2850,2080,-1986)+TSpacing,Vect(-2797,2080,-2000),, 4+8+64);
			
			//#3: Small ditch ladder player can hide in, near tower.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(-2080,350,-2146)+TSpacing, Vect(-2080,350,-1992)+TSpacing, Vect(-2080,429,-2000),, 4+8);
			
			//#4: Ground level to F2 of water tower.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, -1, 0), Vect(-1159,214,-1997)+TSpacing, Vect(-1159,214,-1798)+TSpacing, Vect(-1159,265,-1806),, 4+8,, 0.5, 0.5);
			
			//#5: F2 to F3 of water tower. We were built this way to work better with pathfinding.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, -1, 0), Vect(-1159,265,-1806), Vect(-1159,214,-1798)+TSpacing, Vect(-1159,214,-1572)+TSpacing, Vect(-1159,266,-1580), 1+2+4+8,, 0.5, 0.5);
				
			//#6: From interior room near vent up to the midsection.
			TSpacing = Vect(0,16,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(-396,1059,-2061)+TSpacing, Vect(-396,1059,-1652)+TSpacing, Vect(-396,1014,-1652),, 4+8+512);
			
			//#7: From midsection in interior room to top.
			TSpacing = Vect(0,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(-61,767,-1656)+TSpacing, Vect(-61,767,-1286)+TSpacing, Vect(-61,825,-1324),, 4+8);
			
			if (!bRevisionMapSet)
			{
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 7));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
			}
			else
			{
				//PATHING INFUSION! Ladder and catwalk network at back of facility.
				Spawn(class'PathNodeMobile',,, Vect(49,1084,-1265));
				Spawn(class'PathNodeMobile',,, Vect(18,931,-1265));
				Spawn(class'PathNodeMobile',,, Vect(46,720,-1265));
				Spawn(class'PathNodeMobile',,, Vect(272,917,-1265));
				Spawn(class'PathNodeMobile',,, Vect(305,1079,-1265));
				Spawn(class'PathNodeMobile',,, Vect(659,1110,-1265));
				Spawn(class'PathNodeMobile',,, Vect(966,1116,-1265));
				Spawn(class'PathNodeMobile',,, Vect(-197,946,-1357));
				Spawn(class'PathNodeMobile',,, Vect(-487,1059,-1357));
				Spawn(class'PathNodeMobile',,, Vect(-486,846,-1357));
				Spawn(class'PathNodeMobile',,, Vect(-174,843,-1357));
				Spawn(class'PathNodeMobile',,, Vect(-57,850,-1357));
				Spawn(class'PathNodeMobile',,, Vect(-94,723,-1691));
				Spawn(class'PathNodeMobile',,, Vect(-82,1050,-1691));
				Spawn(class'PathNodeMobile',,, Vect(-312,1061,-1691));
				Spawn(class'PathNodeMobile',,, Vect(-486,-730,-1691));
				Spawn(class'PathNodeMobile',,, Vect(-483,1050,-1691));
				Spawn(class'PathNodeMobile',,, Vect(-355,792,-2033));
				Spawn(class'PathNodeMobile',,, Vect(-472,790,-2097));
				Spawn(class'PathNodeMobile',,, Vect(-402,1053,-2097));
				
				//PATHING INFUSION! Ditch near keypad out back.
				Spawn(class'PathNodeMobile',,, Vect(-2092,271,-2182));
				Spawn(class'PathNodeMobile',,, Vect(-1791,272,-2182));
				
				//PATHING INFUSION! Giant water tower added by Revision.
				Spawn(class'PathNodeMobile',,, Vect(3348,2276,-1593));
				Spawn(class'PathNodeMobile',,, Vect(3304,2451,-1593));
				Spawn(class'PathNodeMobile',,, Vect(3416,2629,-1593));
				Spawn(class'PathNodeMobile',,, Vect(3597,2627,-1593));
				Spawn(class'PathNodeMobile',,, Vect(3735,2496,-1593));
				Spawn(class'PathNodeMobile',,, Vect(3727,2307,-1593));
				
				//PATHING INFUSION! Ladder out back behind barracks.
				Spawn(class'PathNodeMobile',,, Vect(-2390,5560,-2182));
				Spawn(class'PathNodeMobile',,, Vect(-2247,5556,-2023));
				Spawn(class'PathNodeMobile',,, Vect(-2100,5585,-2023));
				
				//PATHING INFUSION! Mid section of new sniper tower.
				Spawn(class'PathNodeMobile',,, Vect(-519,7562,-1882));
				Spawn(class'PathNodeMobile',,, Vect(-515,7655,-1882));
				Spawn(class'PathNodeMobile',,, Vect(-335,7653,-1882));
				Spawn(class'PathNodeMobile',,, Vect(-323,7493,-1882));
				
				//PATHING INFUSION! Top of sat bunker that's now moved.
				Spawn(class'PathNodeMobile',,, Vect(-2781,7051,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2938,7049,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2926,7262,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2746,7231,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2603,7266,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2592,7561,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2591,7610,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2603,7885,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2934,7905,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2764,7722,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2780,8075,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2953,8252,-1936));
				Spawn(class'PathNodeMobile',,, Vect(-2604,8233,-1936));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
				
				//R#1: Rear barracks[?] ladder.
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(-2354,5554,-2147)+TSpacing, Vect(-2354,5554,-1978)+TSpacing, Vect(-2299,5554,-1986),, 4+8);
				
				//R#2: Water tank ladder.
				TSpacing = Vect(-8,-8,0);
				AddLadderGroup(Vect(1, 1, 0), Vect(3198,2148,-1996)+TSpacing, Vect(3213,2162,-1548)+TSpacing, Vect(3285,2229,-1556),, 4+8);
				
				//R#3: Base of new sniper tower to mid section.
				TSpacing = Vect(0,-8,0);
				AddLadderGroup(Vect(0, 1, 0), Vect(-519,7477,-2126)+TSpacing, Vect(-519,7477,-1837)+TSpacing, Vect(-519,7549,-1845),, 4+8);
				
				//R#4: Mid section of new sniper tower to top.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(-359,7476,-1847)+TSpacing, Vect(-359,7476,-1515)+TSpacing, Vect(-408,7476,-1523),, 4+8);
				
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 7));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
				
				//Keep Revision unique sniper guy up here, too.
				VMBP = VMDBufferPawn(FindActorBySeed(class'MJ12Troop', 10));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
			}
		break;
		case "12_VANDENBERG_GAS":
			if (!bRevisionMapSet)
			{
				//#1: Sewers to enclosed trash area.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(1636,-620,-1336)+TSpacing, Vect(1636,-620,-940)+TSpacing, Vect(1650,-544,-948),, 4+8);
				
				//#2: Rear gas station to roof
				TSpacing = Vect(0,8,0);
				AddLadderGroup(Vect(0, -1, 0), Vect(628,865,-945)+TSpacing, Vect(628,865,-576)+TSpacing, Vect(628,799,-584),, 4+8,,,,DeusExMover(FindActorBySeed(class'DeusExMover', 16)));
			}
			else
			{
				HackVect = Vect(0, 0, 4);
				
				//PATHING INFUSION! 
				Spawn(class'PathNodeMobile',,, Vect(-124,-2698,-977)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-126,-2965,-977)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-117,-3207,-977)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-131,-3519,-1010)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-124,-3852,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-123,-4092,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-126,-4409,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-119,-4658,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-322,-4537,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-145,-4885,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-136,-5110,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-123,-5363,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-124,-5678,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(46,-5869,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-330,-5846,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(3,-5511,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-312,-5549,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-272,-5281,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(18,-5162,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-260,-5012,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(11,-4990,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-308,-4756,-1041)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-532,-4652,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-830,-4520,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-1061,-4297,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-1240,-4574,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-981,-4785,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-586,-4821,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-556,-5651,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-676,-5376,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-912,-5105,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-490,-5085,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-1241,-4982,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(201,-4829,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(222,-4554,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(395,-4677,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(634,-4828,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(609,-4581,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(879,-4668,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1128,-4807,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1191,-4552,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(809,-4294,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(442,-4231,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(665,-3849,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1050,-3810,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1360,-3819,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1661,-3799,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1962,-3819,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(2239,-3827,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(2222,-4071,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(2411,-3983,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(2447,-4283,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(2306,-4425,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(2161,-4568,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1929,-4665,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(2205,-4885,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1842,-5075,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1534,-5098,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1216,-5052,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1297,-4661,-1045)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(758,-5125,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(394,-5072,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(526,-5309,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(956,-5233,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1287,-5238,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1598,-5213,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1312,-5411,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1019,-5364,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(706,-5410,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(823,-5620,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1143,-5624,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(893,-5797,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(534,-5780,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(234,-5725,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1461,-4751,-1049)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(1466,-4623,-1049)+HackVect);
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
				
				//R#1: Rear gas station to roof.
				TSpacing = Vect(16,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(1766,1218,-946)+TSpacing, Vect(1766,1218,-572)+TSpacing, Vect(1697,1218,-580),, 4+8);
				
				//Keep Revision unique sniper guy up here, too.
				SpecTroop = class<ScriptedPawn>(DynamicLoadObject("RevisionPawn.MJ12TroopSpecial", class'Class', false));
				VMBP = VMDBufferPawn(FindActorBySeed(SpecTroop, 1));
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
