//=============================================================================
// VMDMapFixerM11.
//=============================================================================
class VMDMapFixerM11 extends VMDMapFixer;

//MADDERS: We got a whole fucking orgy of things to fix. Switch/case to save power like a mother fucker.
function CommitMapFixing(out string MapName, out FlagBase Flags, out VMDBufferPlayer VMP, out class<VMDStaticFunctions> SF)
{
	Super.CommitMapFixing(MapName, Flags, VMP, SF);
	
	switch(MapName)
	{
		//11_PARIS_CATHEDRAL: Gunther isn't friends with a lot of people, and keeps getting froggy. Turn off his hearing.
		case "11_PARIS_CATHEDRAL":
			if (!bRevisionMapSet)
			{
				TCamp = Spawn(class'VMDCabinetCampActor',,, Vect(-6382,291,-542));
				if (TCamp != None)
				{
					TCamp.MinCampLocation = Vect(-6479,257,-607);
					TCamp.MaxCampLocation = Vect(-6289,335,-481);
					TCamp.NumWatchedDoors = 1;
					TCamp.CabinetDoors[0] = DeusExMover(FindActorBySeed(class'BreakableGlass', 8));
					TCamp.CabinetDoorClosedFrames[0] = 0;
					TCamp.bIgnoreLockStatus = true;
					TCamp.bLastOpened = true;
				}
				
				//Plug a hole in a crate we can walk through. Oops.
				PlugVect = Vect(2440, 0, 193);
				for (i=-424; i<-188; i += 8)
				{
					PlugVect.Y = i;
					AddBSPPlug(PlugVect, 8, 16);
				}
				
				TCamp = Spawn(class'VMDCabinetCampActor',,, Vect(3536,-2560,-107));
				if (TCamp != None)
				{
					TCamp.MinCampLocation = Vect(3541,-2587,-104);
					TCamp.MaxCampLocation = Vect(3562,-2532,-56);
					TCamp.NumWatchedDoors = 2;
					TCamp.CabinetDoors[0] = DeusExMover(FindActorBySeed(class'DeusExMover', 0));
					TCamp.CabinetDoorClosedFrames[0] = 0;
					TCamp.CabinetDoors[1] = DeusExMover(FindActorBySeed(class'DeusExMover', 1));
					TCamp.CabinetDoorClosedFrames[1] = 0;
					TCamp.bLastOpened = true;
				}
				
				A = FindActorBySeed(class'Teleporter', 0);
				if (A != None)
				{
					A.SetCollisionSize(A.CollisionRadius, 90);
				}
			}
			
			for(TPawn = Level.PawnList; TPawn != None; TPawn = TPawn.NextPawn)
			{
				SP = ScriptedPawn(TPawn);
				if (GuntherHermann(SP) != None)
				{
					SP.EnemyTimeout = 3600;
					SP.bReactLoudNoise = false;
					GuntherHermann(SP).VMDAddAug(class'AugMechVision');
				}
			}
		break;
		//11_PARIS_EVERETT: Hide the misc, hidden vent, and also the mirror.
		case "11_PARIS_EVERETT":
			if (!bRevisionMapSet)
			{
				forEach AllActors(class'DeusExMover', DXM)
				{
					if ((DXM.Class == Class'DeusExMover') && (!DXM.bMadderPatched))
					{
						switch(SF.Static.StripBaseActorSeed(DXM))
						{
							case 2:
							case 4:
							case 5:
								DXM.bHighlight = false;
							break;
						}
						DXM.bMadderPatched = true;
					}
				}
				
				TCamp = Spawn(class'VMDCabinetCampActor',,, Vect(-252,2553,198));
				if (TCamp != None)
				{
					TCamp.MinCampLocation = Vect(-245,2525,200);
					TCamp.MaxCampLocation = Vect(-224,2581,248);
					TCamp.NumWatchedDoors = 2;
					TCamp.CabinetDoors[0] = DeusExMover(FindActorBySeed(class'DeusExMover', 1));
					TCamp.CabinetDoorClosedFrames[0] = 0;
					TCamp.CabinetDoors[1] = DeusExMover(FindActorBySeed(class'DeusExMover', 0));
					TCamp.CabinetDoorClosedFrames[1] = 0;
					TCamp.bLastOpened = true;
				}
			}
			else
			{
				A = FindActorBySeed(class'Light', 216);
				if (A != None)
				{
					A.LightType = LT_None;
				}
				A = FindActorBySeed(class'Light', 218);
				if (A != None)
				{
					A.LightType = LT_None;
				}
				A = FindActorBySeed(class'Light', 220);
				if (A != None)
				{
					A.LightType = LT_None;
				}
				A = FindActorBySeed(class'Light', 234);
				if (A != None)
				{
					A.LightType = LT_None;
				}
			}
			
			if (Flags.GetBool('VMD_SavedMiguel'))
			{
				HackVect = Vect(-2900,3896,85);
				if (bRevisionMapSet)
				{
					HackVect = Vect(-2231, 3897, 85);
				}
				
				A = Spawn(Class'Datacube',,, HackVect + Vect(0, 0, 16));
				if (A != None)
				{
					Datacube(A).TextPackage = "VMDText";
					Datacube(A).TextTag = '11_MiguelSecondThanks';
					Datacube(A).FemaleTextTag = '11_MiguelSecondThanksFemale';
				}
				
				A = Spawn(class'Medkit',,, HackVect + Vect(0, 0, 0), Rot(0, 0, 0));
				A = Spawn(class'BioelectricCell',,, HackVect + Vect(0, 0, 8), Rot(0, 0, 0));
				A = Spawn(class'AmmoDart',,, HackVect + Vect(0, 20, 1), Rot(0, 0, 0));
				A = Spawn(class'AmmoDart',,, HackVect + Vect(0, 30, 1), Rot(0, 0, 0));
				A = Spawn(class'Ammo20mm',,, HackVect + Vect(24, 0, 3), Rot(0, 0, 0));
				A = Spawn(class'AmmoPlasma',,, HackVect + Vect(0, 44, 7), Rot(0, 0, 0));
			}
		break;
	}
}

defaultproperties
{
}
