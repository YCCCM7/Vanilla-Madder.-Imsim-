//=============================================================================
// VMDLadderPointAdderM10.
//=============================================================================
class VMDLadderPointAdderM10 extends VMDLadderPointAdder;

function AddLadderPoints()
{
	Super.AddLadderPoints();
	
	switch(MN)
	{
		case "10_PARIS_CATACOMBS":
			if (!bRevisionMapSet)
			{
				//#1: Ladder from greasel area to the street. First is most likely to be relevant.
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(0,-63,-445)+TSpacing, Vect(0,-63,-216)+TSpacing, Vect(-22,32,-224),, 4+8,,,, DeusExMover(FindActorBySeed(class'DeusExMover', 3)));
				
				//#2: Ladder from greasel room up to repair bot and radiation.
				TSpacing = Vect(0,-8,0);
				AddLadderGroup(Vect(0, 1, 0), Vect(-33,3895,-461)+TSpacing, Vect(-33,3895,-8)+TSpacing, Vect(-113,3870,-16),, 4+8);
			}
		break;
		case "10_PARIS_CATACOMBS_TUNNELS":
			A = FindActorBySeed(class'BlockMonsters', 0);
			if (A != None)
			{
				A.SetCollision(False, False, False);
			}
			
			//#1: Ladder to electricity and repair bot.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(-1201,-856,-381)+TSpacing, Vect(-1201,-856,124)+TSpacing, Vect(-1121,-856,112),, 4+8);
			
			if (!bRevisionMapSet)
			{
				//#2: Ladder from Hela's area to upper section. Misc.
				TSpacing = Vect(-8,0,0);
				AddLadderGroup(Vect(1, 0, 0), Vect(829,-2495,-285)+TSpacing, Vect(829,-2495,-24)+TSpacing, Vect(893,-2495,-32),, 4+8);
			}
			else
			{
				//R#1: Ladder from Hela's area to upper section. Misc.
				TSpacing = Vect(8,0,0);
				AddLadderGroup(Vect(-1, 0, 0), Vect(-194,-3296,-280)+TSpacing, Vect(-194,-3296,-20)+TSpacing, Vect(-258,-3296,-28),, 4+8);
				
				//R#2: Ladder from water pit to Hela's area
				TSpacing = Vect(0,8,0);
				AddLadderGroup(Vect(0, -1, 0), Vect(-70,-3746,-546)+TSpacing, Vect(-70,-3746,-276)+TSpacing, Vect(-70,-3819,-284),, 4+8);
				
				//R#3: Ladder from water of water pit to ladder region. Recovery zone.
				TSpacing = Vect(0,8,0);
				AddLadderGroup(Vect(0, -1, 0), Vect(-78,-3682,-624)+TSpacing, Vect(-78,-3682,-534)+TSpacing, Vect(-78,-3745,-542),, 1+2+64);
			}
		break;
	}
}

defaultproperties
{
}
