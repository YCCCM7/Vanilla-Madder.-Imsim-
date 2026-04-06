//=============================================================================
// VMDBSPTesterM12
//=============================================================================
class VMDBSPTesterM12 extends VMDBSPTester;

function SetupBSPRegions()
{
	local int i;
	local Vector TVect[2];
	local string MN;
	
	MN = VMDGetMapName();
	switch(MN)
	{
		case "12_VANDENBERG_GAS":
			//Start valley.
			TVect[0] = Vect(0, -3075, -498);
			TVect[1] = Vect(0, -1113, -498);
			for(i=-3644; i<=3191; i+= 976)
			{
				TVect[0].X = i;
				TVect[1].X = i + 976;
				AddComplexRegion("Start "$(i+1), TVect[0], TVect[1]);
			}
			
			//Top area, just rough hillsides.
			TVect[0].Y = -1113;
			TVect[1].Y = 240;
			for(i=-3644; i<=3191; i+= 976)
			{
				TVect[0].X = i;
				TVect[1].X = i + 976;
				AddComplexRegion("Top A "$(i+1), TVect[0], TVect[1]);
			}
			
			TVect[0].Y = 240;
			TVect[1].Y = 1686;
			for(i=-3644; i<=3191; i+= 976)
			{
				TVect[0].X = i;
				TVect[1].X = i + 976;
				AddComplexRegion("Top B "$(i+1), TVect[0], TVect[1]);
			}
			
			//Exterior fences
			AddComplexRegion("Fence 1", Vect(1867,-786,-985), Vect(1553,-512,-880));
			AddComplexRegion("Fence 2", Vect(-589,-747,-985), Vect(-812,-525,-885));
			
			//Gas station interior
			AddComplexRegion("Gas Station 1", Vect(801,191,-963), Vect(1278,547,-760));
			AddComplexRegion("Gas Station 2", Vect(763,218,-963), Vect(532,546,-832));
			AddComplexRegion("Gas Station 3", Vect(763,581,-963), Vect(613,772,-760));
			AddComplexRegion("Gas Station 4", Vect(797,768,-963), Vect(1412,584,-818));
			AddComplexRegion("Gas Station 5", Vect(1310,555,-963), Vect(1411,516,-818));
			AddComplexRegion("Gas Station 6", Vect(1368,760,-726), Vect(532,257,-652));
			
			//Hostage Room
			AddComplexRegion("Hostage Room", Vect(-460,560,-1009), Vect(232,923,-720));
			//AddComplexRegion("", Vect(,,), Vect(,,));
			
			//Repair Bot Room
			AddComplexRegion("Repair 1", Vect(-2978,693,-978), Vect(-2540,922,-836));
			AddComplexRegion("Repair 2", Vect(-3010,955,-978), Vect(-2540,1163,-831));
			
			//Truck 1
			AddComplexRegion("Truck 1", Vect(-969,-111,-894), Vect(-1124,497,-847));

			//Truck 2
			AddComplexRegion("Truck 2", Vect(-2583,-600,-912), Vect(-2192,-694,-774));
			
			//
			//AddComplexRegion("", Vect(,,), Vect(,,));
		break;
	}
}

defaultproperties
{
}
