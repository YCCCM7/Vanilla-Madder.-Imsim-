//=============================================================================
// VMDLadderPointAdderM05.
//=============================================================================
class VMDLadderPointAdderM05 extends VMDLadderPointAdder;

function AddLadderPoints()
{
	Super.AddLadderPoints();
	
	switch(MN)
	{
		case "05_NYC_UNATCOHQ":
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
