//=============================================================================
// VMDLadderPointAdderM03.
//=============================================================================
class VMDLadderPointAdderM03 extends VMDLadderPointAdder;

function AddLadderPoints()
{
	Super.AddLadderPoints();
	
	switch(MN)
	{
		case "03_NYC_AIRFIELDHELIBASE":
			//#1: Ladder up from glass roof to sniper catwalk.
			TSpacing = Vect(0,0,0);
			AddLadderGroup(Vect(-1, 0, 0), Vect(-1380,1223,418)+TSpacing, Vect(-1380,1223,822)+TSpacing, Vect(-1394,1141,808),, 4+8);
			
			//#2: Ladder from sewer grate up to the previously very cursed catwalk.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(-1344,-463,48)+TSpacing, Vect(-1344,-463,216)+TSpacing, Vect(-1344,-363,200),, 4+8);
			
			//#3: Ladder from the cursed area up to the glass skylight area.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(-1344,-27,213)+TSpacing, Vect(-1344,-27,456)+TSpacing, Vect(-1344,72,418),, 4+8);
			
			//#4: Ladder from skylight area up to the previously unused catwalk. Cool.
			TSpacing = Vect(0,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(1380,1224,419)+TSpacing, Vect(1380,1224,810)+TSpacing, Vect(1381,1146,808),, 4+8);
			
			//#5: From turret exit up to mirrored cursed catwalk.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(1346,-380,48)+TSpacing, Vect(1346,-380,216)+TSpacing, Vect(1346,-280,200),, 4+8);
			
			//#6: From mirrored cursed catwalk up to mirrored skylight.
			TSpacing = Vect(0,-8,0);
			AddLadderGroup(Vect(0, 1, 0), Vect(1346,-27,213)+TSpacing, Vect(1346,-27,456)+TSpacing, Vect(1346,72,418),, 4+8);
			
			if (!bRevisionMapSet)
			{
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'Terrorist', 37));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
			}
			else
			{
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'Terrorist', 36));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
				
				//PATHING INFUSION! Catwalk that was oddly pruned of pathing.
				Spawn(class'PathNodeMobile',,, Vect(-1378,-111,170));
				Spawn(class'PathNodeMobile',,, Vect(-1358,-363,167));
				
				//PATHING INFUSION! Upper catwalk, mirroring sniper catwalk.
				Spawn(class'PathNodeMobile',,, Vect(1346,537,777));
				Spawn(class'PathNodeMobile',,, Vect(1370,1123,775));
				Spawn(class'PathNodeMobile',,, Vect(1344,-125,775));
				Spawn(class'PathNodeMobile',,, Vect(1352,-819,775));
				Spawn(class'PathNodeMobile',,, Vect(1352,-1189,775));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
			}
		break;
		case "03_NYC_AIRFIELD":
			//#1: First isolated crate, closer to water, from ground to mid.
			TSpacing = Vect(0,8,0);
			AddLadderGroup(Vect(0, -1, 0), Vect(-792,-293,51)+TSpacing, Vect(-792,-293,217)+TSpacing, Vect(-792,-403,209),, 4+8);
			
			//#2: First isolated crate, from mid to high.
			TSpacing = Vect(8,0,0);
			AddLadderGroup(Vect(-1, 0, 0), Vect(-847,-560,212)+TSpacing, Vect(-847,-560,377)+TSpacing, Vect(-936,-560,369),, 4+8);
			
			//#3: Second isolated crate, further from water, from ground to mid.
			TSpacing = Vect(-8,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(-475,-144,51)+TSpacing, Vect(-475,-144,217)+TSpacing, Vect(-371,-144,209),, 4+8);
			
			//#4: Second isolated crate, from mid to high.
			TSpacing = Vect(-8,0,0);
			AddLadderGroup(Vect(1, 0, 0), Vect(-314,-304,212)+TSpacing, Vect(-314,-304,377)+TSpacing, Vect(-236,-304,369),, 4+8);
			
			//#5: The most interesting double ladder crate, this one goes somewhere. Low to mid.
			TSpacing = Vect(0,8,0);
			AddLadderGroup(Vect(0, -1, 0), Vect(-720,3387,51)+TSpacing, Vect(-720,3387,216)+TSpacing, Vect(-720,3279,208),, 4+8);
			
			//#6: Same double crate, mid to high.
			TSpacing = Vect(0,8,0);
			AddLadderGroup(Vect(0, -1, 0), Vect(-945,3227,211)+TSpacing, Vect(-945,3227,376)+TSpacing, Vect(-945,3129,368),, 4+8);
			
			if (bRevisionMapSet)
			{
				//PATHING INFUSION! Two crates on the way to the boat house.
				Spawn(class'PathNodeMobile',,, Vect(-369,-150,176));
				Spawn(class'PathNodeMobile',,, Vect(-389,-309,176));
				Spawn(class'PathNodeMobile',,, Vect(-247,-305,336));
				Spawn(class'PathNodeMobile',,, Vect(-45,-121,336));
				Spawn(class'PathNodeMobile',,, Vect(-220,-132,336));
				Spawn(class'PathNodeMobile',,, Vect(-15,-286,336));
				Spawn(class'PathNodeMobile',,, Vect(-788,-390,176));
				Spawn(class'PathNodeMobile',,, Vect(-786,-564,176));
				Spawn(class'PathNodeMobile',,, Vect(-943,-565,336));
				Spawn(class'PathNodeMobile',,, Vect(-935,-384,336));
				
				//PATHING INFUSION! Crate stack with parkour bonus.
				Spawn(class'PathNodeMobile',,, Vect(-754,3278,175));
				Spawn(class'PathNodeMobile',,, Vect(-908,3278,175));
				Spawn(class'PathNodeMobile',,, Vect(-929,3120,335));
				Spawn(class'PathNodeMobile',,, Vect(-751,3122,335));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
			}
		break;
		case "03_NYC_MOLEPEOPLE":
			if (bRevisionMapSet)
			{
				//PATHING INFUSION! Upper balcony, similar to starting one, needs ramp pathing.
				Spawn(class'PathNodeMobile',,, Vect(3752,-1068,83));
				Spawn(class'PathNodeMobile',,, Vect(3854,-983,79));
				Spawn(class'PathNodeMobile',,, Vect(3738,-1074,81));
				
				//Rebuild paths in closing.
				bRebuildRequired = true;
				
				//R#1: Northern facing sniper catwalk.
				//UPDATE: Placement on this sucks. Geometry is blocking a good placement. Dislodging it makes ascent get blocked. I hate it.
				//TSpacing = Vect(-8,0,0);
				//AddLadderGroup(Vect(1, 0, 0), Vect(2803,-431,112)+TSpacing, Vect(2803,-431,298)+TSpacing, Vect(2803,-490,288),, 4+8);
				
				//R#2: Eastern facing sniper catwalk.
				TSpacing = Vect(0,-8,0);
				AddLadderGroup(Vect(0, 1, 0), Vect(3864,-958,112)+TSpacing, Vect(3864,-958,298)+TSpacing, Vect(3784,-958,288),, 4+8);
				
				//Keep sniper guy up here, thanks.
				VMBP = VMDBufferPawn(FindActorBySeed(class'Terrorist', 1));
				if (VMBP != None)
				{
					VMBP.bCanClimbLadders = false;
				}
			}
		break;
		case "03_NYC_UNATCOHQ":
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
