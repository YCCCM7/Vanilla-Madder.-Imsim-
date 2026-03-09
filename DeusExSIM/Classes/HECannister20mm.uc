//=============================================================================
// HECannister20mm.
//=============================================================================
class HECannister20mm extends DeusExProjectile;

var ParticleGenerator smokeGen;

function PostBeginPlay()
{
	Super.PostBeginPlay();
	
   	if (Level.NetMode == NM_DedicatedServer)
      		return;
   	
   	SpawnSmokeEffects();
	
	if ((VMDBufferPlayer(Instigator) != None) && (VMDBufferPlayer(Instigator).HasSkillAugment('RifleAltAmmos')))
	{
		BlastRadius = 512.000000;
	}
}

simulated function PostNetBeginPlay()
{
   	Super.PostNetBeginPlay();
   	
   	if (Role != ROLE_Authority)
      		SpawnSmokeEffects();
}

simulated function SpawnSmokeEffects()
{
	smokeGen = Spawn(class'ParticleGenerator', Self);
	if (smokeGen != None)
	{
		smokeGen.particleTexture = Texture'Effects.Smoke.SmokePuff1';
		smokeGen.particleDrawScale = 0.3;
		smokeGen.checkTime = 0.02;
		smokeGen.riseRate = 8.0;
		smokeGen.ejectSpeed = 0.0;
		smokeGen.particleLifeSpan = 2.0;
		smokeGen.bRandomEject = True;
		smokeGen.SetBase(Self);
		smokeGen.RemoteRole = ROLE_None;
	}
}

simulated function Destroyed()
{
	if (smokeGen != None)
		smokeGen.DelayedDestroy();

	Super.Destroyed();
}

//MADDERS, 2/2/26: Grenades fly out like shit. Thanks, I hate it.
function VMDProjectileRotationHook()
{
	SetRotation(Rotation + Rot(-16384, 0, 0));
}

defaultproperties
{
     bExplodes=True
     bBlood=True
     bDebris=True
     blastRadius=256.000000 //Used to be 512.
     DamageType=exploded
     AccurateRange=400
     maxRange=800
     ItemName="HE 20mm Shell"
     ItemArticle="a"
     speed=1000.000000
     MaxSpeed=1000.000000
     Damage=150.000000
     MomentumTransfer=40000
     SpawnSound=Sound'DeusExSounds.Weapons.GEPGunFire'
     ImpactSound=Sound'DeusExSounds.Generic.MediumExplosion2'
     ExplosionDecal=Class'DeusEx.ScorchMark'
     Mesh=LodMesh'DeusExItems.HECannister20mm'
}
