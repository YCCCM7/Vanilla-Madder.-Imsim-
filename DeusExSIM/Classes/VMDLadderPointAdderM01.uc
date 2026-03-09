//=============================================================================
// VMDLadderPointAdderM01.
//=============================================================================
class VMDLadderPointAdderM01 extends VMDLadderPointAdder;

function AddLadderPoints()
{
	local PatrolPointMobile Pat;
	
	Super.AddLadderPoints();
	
	switch(MN)
	{
		case "01_NYC_UNATCOISLAND":
			//#01: SATCOM Ladder. Beats the player hiding inside indefinitely?
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(-1, -1, 0), Vect(-6384,1469,-240)+TSpacing, Vect(-6384,1469,-80)+TSpacing, Vect(-6280,1469,-92),, 4+8);			
			
			//#02: Rear of statue up to its first ladder point.
			TSpacing = Vect(8,0,0);
			AddLadderGroup(Vect(-1,0,0), Vect(6120, -2504, -61)+TSpacing, Vect(6120,-2504,72)+TSpacing, Vect(6038,-2505,64),, 4+8);
			
			if (!bRevisionMapSet)
			{
			}
		break;
		case "01_NYC_UNATCOHQ":
			if (!bRevisionMapSet)
			{
				Log("REBUILDING UNATCO HQ!");
				Pat = Spawn(class'PatrolPointMobile',,'ChetBathroomRoute01', Vect(253,275,7), Rot(0, 16080, 0));
				Pat.NextPatrol = 'ChetBathroomRoute02';
				Pat = Spawn(class'PatrolPointMobile',,'ChetBathroomRoute02', Vect(212,195,7), Rot(0, -608, 0));
				Pat.NextPatrol = 'ChetBathroomRoute01';
				bRebuildRequired = true;
			}
			else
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
