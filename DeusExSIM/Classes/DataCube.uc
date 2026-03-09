//=============================================================================
// DataCube.
//=============================================================================
class DataCube extends InformationDevices;

function Frob(Actor Frobber, Inventory frobWith)
{
	Super.Frob(Frobber, frobWith);
	
	// MADDERS, 2/15/26: Really late addition, but here we are.
	// However, do a tweak so we only do this on default cubes.
	// -------------------------
	// Turn from blue to gray to signify that it's been read.
	if (Texture == Texture'DataCubeTex2')
	{
		Skin = Texture'DataCubeTex3';
		Multiskins[0] = Texture'DataCubeTex3';
		Multiskins[2] = Texture'DataCubeTex3';
		Texture = Texture'DataCubeTex3';
	}
}

defaultproperties
{
     bEverNotFrobbed=False
     LODBias=2.000000
     
     bFlammable=False
     bAddToVault=True
     bInvincible=True
     bCanBeBase=True
     ItemName="DataCube"
     Texture=Texture'DeusExItems.Skins.DataCubeTex2'
     Mesh=LodMesh'DeusExItems.DataCube'
     CollisionRadius=7.000000
     CollisionHeight=1.270000
     Mass=2.000000
     Buoyancy=3.000000
}
