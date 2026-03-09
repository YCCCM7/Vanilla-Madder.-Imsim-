//=============================================================================
// VMDLadderPointAdderM04.
//=============================================================================
class VMDLadderPointAdderM04 extends VMDLadderPointAdder;

function AddLadderPoints()
{
	local Vector HackVect;
	
	Super.AddLadderPoints();
	
	switch(MN)
	{
		case "04_NYC_UNDERGROUND":
			if (!bRevisionMapSet)
			{
				//#1: Ladder up to main room from the laser area.
				TSpacing = Vect(0,8,0);
				AddLadderGroup(Vect(0, -1, 0), Vect(627,-342,-557)+TSpacing, Vect(627,-342,-328)+TSpacing, Vect(627,-204,-336),, 4+8);
				
				//#2: ONE WAY ladder from water up to the side with lasers.
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(550,19,-1296)+TSpacing, Vect(550,19,-328)+TSpacing, Vect(642,19,-336),, 4+8+64);
				
				//#3: ONE WAY ladder from water up to the side with schick.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(-678,-261,-1296)+TSpacing, Vect(-678,-261,-777)+TSpacing, Vect(-668,-190,-784),, 4+8+64);
				
				//#4: Ladder up to top from schick area.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(-668,-190,-784)+TSpacing, Vect(-678,-261,-777)+TSpacing, Vect(-678,-261,-328),Vect(-749,-260,-336), 1+2+4+8);
			}
		break;
		case "04_NYC_NSFHQ":
			if (bRevisionMapSet)
			{
				//MADDERS, 11/21/25: Weirdass block monsters in the void, stopping us from using ladders.
				A = FindActorBySeed(class'BlockMonsters', 59);
				A.SetCollision(False, False, False);
				
				//PATHING INFUSION! Upper balcony that leads to roof with short ladder. Outside room with diagonal windows.
				Spawn(class'PathNodeMobile',,, Vect(474,-2193,287));
				Spawn(class'PathNodeMobile',,, Vect(477,-2273,287));
				
				//PATHING INFUSION! Room with diagonal glass.
				Spawn(class'PathNodeMobile',,, Vect(559,-2284,287));
				Spawn(class'PathNodeMobile',,, Vect(682,-2285,287));
				Spawn(class'PathNodeMobile',,, Vect(859,-2269,287));
				Spawn(class'PathNodeMobile',,, Vect(695,-2429,287));
				
				//PATHING INFUSION! Base of ladder to room with diagonal glass.
				Spawn(class'PathNodeMobile',,, Vect(925,-2272,31));
				Spawn(class'PathNodeMobile',,, Vect(888,-2196,31));
				
				HackVect = Vect(0, 0, 16);
				//PATHING INFUSION! Ledge with mini ladder into bonus warehouse.
				Spawn(class'PathNodeMobile',,, Vect(-2785,-1983,15)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-2905,-1976,95)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-2919,-1921,95)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-2907,-1680,95)+HackVect);
				
				//PATHING INFUSION! Interior of bonus warehouse.
				Spawn(class'PathNodeMobile',,, Vect(-3044,-1908,95)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-3035,-1661,95)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-3139,-1581,95)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-3354,-1575,95)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-3438,-1794,95)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-3413,-1999,95)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-3120,-2030,95)+HackVect);
				Spawn(class'PathNodeMobile',,, Vect(-3185,-2128,95)+HackVect);
				
				//PATHING INFUSION! Top of satcom roof.
				Spawn(class'PathNodeMobile',,, Vect(-44,426,1183));
				Spawn(class'PathNodeMobile',,, Vect(253,425,1183));
				Spawn(class'PathNodeMobile',,, Vect(226,284,1183));
				Spawn(class'PathNodeMobile',,, Vect(-33,311,1183));
				Spawn(class'PathNodeMobile',,, Vect(116,221,1183));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
				
				//R#1: Ladder on street into obscure warehouse area.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(-2838,-1980,48)+TSpacing, Vect(-2838,-1980,136)+TSpacing, Vect(-2889,-1980,136),, 4+8);
				
				//R#2: Ladder in intermediate warehouse up to little chill area.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(937,-2272,66)+TSpacing, Vect(937,-2272,332)+TSpacing, Vect(870,-2272,324),, 4+8,,,, DeusExMover(FindActorBySeed(class'DeusExMover', 53)));
				
				//R#3: Ladder from chill area up to short roof.
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(479,-2186,320)+TSpacing, Vect(479,-2186,492)+TSpacing, Vect(549,-2186,484),, 4+8);
				
				//R#4: Ladder from sat dish room up to very top of warehouse.
				TSpacing = Vect(0,-4,0);
				AddLadderGroup(Vect(0, 1, 0), Vect(-37,529,1026)+TSpacing, Vect(-37,529,1228)+TSpacing, Vect(-116,529,1220),, 4+8,,,, DeusExMover(FindActorBySeed(class'DeusExMover', 42)));
			}
		break;
		case "04_NYC_UNATCOHQ":
			if (bRevisionMapSet)
			{
				//R#01: Ladder in closet thing. Very weird addition. Seems unused because AI can reach player by other means.
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(-439,-33,281)+TSpacing, Vect(-439,-33,476)+TSpacing, Vect(-386,-33,468),, 4+8);			
			}
		break;
	}
}

defaultproperties
{
}
