//=============================================================================
// VMDDamageTestDummy.
//=============================================================================
class VMDDamageTestDummy extends Containers;

var() bool bHasHelmet, bHasHeadArmor, bHasBodyArmor;
var() int HelmetDamageThreshold, ArmorDamageThreshold;
var() float ArmorStrength;
var() vector AssignedPrePivot;

var bool bLastArmorHit, bClosedSystemHit;
var float LastWeaponDamageSkillMult, LastFDamage, FloatDamageValues[6], LastHitSeconds;

var localized string MsgDamageTaken, MsgDamageTakenArmored, RegionNames[12];

enum EHitLocation  {
	HITLOC_None,
	HITLOC_HeadFront,
	HITLOC_HeadBack,
	HITLOC_TorsoFront,
	HITLOC_TorsoBack,
	HITLOC_LeftLegFront,
	HITLOC_LeftLegBack,
	HITLOC_RightLegFront,
	HITLOC_RightLegBack,
	HITLOC_LeftArmFront,
	HITLOC_LeftArmBack,
	HITLOC_RightArmFront,
	HITLOC_RightArmBack
};

function BeginPlay()
{
	Super.BeginPlay();
	
	PrePivot = AssignedPrePivot;
}

auto state Active
{
	function TakeDamage(int Damage, Pawn EventInstigator, vector HitLocation, vector Momentum, name DamageType)
	{
		HandleDamage(Damage, HitLocation, (hitLocation - Location) << Rotation, DamageType);
	}
}

function EHitLocation HandleDamage(int actualDamage, Vector hitLocation, Vector offset, name damageType)
{
	local bool bHitHelmet, bHitArmor;
	local int TPos;
	local float headOffsetZ, headOffsetY, armOffset, HelmetFront, HelmetBack, HelmetX, FDamage;
	local EHitLocation hitPos;
	local VMDBufferPlayer VMP;
	
	// calculate our hit extents
	headOffsetZ = CollisionHeight * 0.7;
	headOffsetY = CollisionRadius * 0.3;
	armOffset = CollisionRadius * 0.35;
	
	HelmetFront = CollisionHeight * 0.95;
	HelmetBack = CollisionHeight * 0.8625;
	HelmetX = CollisionRadius * 0.2;
	
	hitPos = HITLOC_None;
	
	//Offset.Z += PrePivot.Z;
	
	FDamage = float(ActualDamage);

	if (LastWeaponDamageSkillMult >= 0)
	{
		FDamage *= LastWeaponDamageSkillMult;
		LastWeaponDamageSkillMult = -1.0;
	}
	
	VMP = GetLastVMP();
	
	bLastArmorHit = false;
	
	if (actualDamage > 0)
	{
		if (offset.z > headOffsetZ) // head
		{
			TPos = 0;
			if (bHasHelmet)
			{
				if (Offset.X > HelmetX)
				{
						if (Offset.Z > HelmetFront) bHitHelmet = True;
				}
				else
				{
					if (Offset.Z > HelmetBack) bHitHelmet = True;
			  	}
			}
			if (bHasHeadArmor)
			{
				bHitHelmet = true;
			}
			
			if ((bHasHelmet || bHasHeadArmor) && (bHitHelmet) && (!class'VMDBufferPawn'.Static.BypassesHelmet(damageType)) && (ActualDamage < HelmetDamageThreshold))
			{
				bLastArmorHit = true;
			 	FDamage = FDamage * ArmorStrength;
			}
			
			if (damageType == 'Stunned')
			{
				FDamage *= 2;
			}
			else if ((damageType == 'KnockedOut') && (VMP == None || !VMP.HasSkillAugment('MeleeBatonHeadshots')))
			{
				FDamage *= 2;
			}
			else
			{
				FDamage *= 8;
			}
			
			if (offset.x < 0.0)
			{
				hitPos = HITLOC_HeadBack;
			}
			else
			{
				hitPos = HITLOC_HeadFront;
			}
		}
		else if (offset.z < 0.0) // legs
		{
			if (offset.y > 0.0)
			{
				TPos = 5;
				FDamage *= 2;
				if (offset.x < 0.0)
					hitPos = HITLOC_RightLegBack;
				else
					hitPos = HITLOC_RightLegFront;
			}
			else
			{
				TPos = 4;
				FDamage *= 2;
				if (offset.x < 0.0)
					hitPos = HITLOC_LeftLegBack;
				else
					hitPos = HITLOC_LeftLegFront;
			}
		}
		else // arms and torso
		{
			if (offset.y > armOffset)
			{
				TPos = 3;
				FDamage *= 2;
				if (offset.x < 0.0)
				{
					hitPos = HITLOC_RightArmBack;
				}
				else
				{
					hitPos = HITLOC_RightArmFront;
				}
			}
			else if (offset.y < -armOffset)
			{
				TPos = 2;
				FDamage *= 2;
				if (offset.x < 0.0)
					hitPos = HITLOC_LeftArmBack;
				else
					hitPos = HITLOC_LeftArmFront;
			}
			else
			{
				TPos = 1;
				bHitArmor = true;
				
			 	//MADDERS: Rear armor reduces armor by 2/3.
			 	if ((bHasBodyArmor) && (bHitArmor) && (!class'VMDBufferPawn'.Static.BypassesHelmet(damageType)) && (ActualDamage < ArmorDamageThreshold))
			 	{
					bLastArmorHit = true;
					FDamage = FDamage * ArmorStrength;
			 	}
				
				FDamage *= 2;
				if (offset.x < 0.0)
					hitPos = HITLOC_TorsoBack;
				else
					hitPos = HITLOC_TorsoFront;
			}
		}
	}
	
	if (!class'VMDStaticFunctions'.Static.DamageTypeIsLethal(DamageType, false))
	{
		TPos = -1;
	}
	else if (TPos > -1)
	{
		if ((TPos == 0) && (bClosedSystemHit) && (VMP != None) && (VMP.HasSkillAugment('TagTeamClosedHeadshot')))
		{
			FDamage *= 1.25;
		}
		
		FDamage += FloatDamageValues[TPos];
		
		bClosedSystemHit = false;
	}
	
	if ((class'VMDStaticFunctions'.Static.DamageTypeIsLethal(DamageType, false)) && (TPos > -1))
	{
		FloatDamageValues[TPos] = (FloatDamageValues[TPos] + FDamage) % 1.0;
	}
	
	//MADDERS: Play headshot confirmation sounds!
	if ((DamageType != 'Autoshot') && (DamageType != 'PoisonEffect'))
	{
	 	if (HitPos == HITLOC_HeadFront || HitPos == HITLOC_HeadBack)
	 	{
	  		PlayPlayerHeadshotSound(VMP);
	 	}
		else if (bLastArmorHit)
		{
			TransferArmorHit(VMP);
		}
	}
	
	if (HitPos == HITLOC_None)
	{
	}
	else if (bLastArmorHit)
	{
		BroadcastMessage(SprintF(MsgDamageTakenArmored, RegionNames[HitPos-1], int(FDamage)));
	}
	else
	{
		BroadcastMessage(SprintF(MsgDamageTaken, RegionNames[HitPos-1], int(FDamage)));
	}
}

function TransferArmorHit(DeusExPlayer P)
{
 	local DeusExRootWindow DXRW;
 	
 	if (VMDBufferPlayer(P) == None) return;
 	if (Abs(LastHitSeconds - Level.TimeSeconds) < 0.1) return;
 	
 	DXRW = DeusExRootWindow(P.RootWindow);
 	if ((DXRW != None) && (AIGetLightLevel(Location) > 0.005))
 	{
  		DXRW.Hud.HitInd.SetIndicator(True, False, bLastArmorHit);
 	}
 	
	LastHitSeconds = Level.TimeSeconds;
}

//MADDERS FUNCTIONS!
function PlayPlayerHeadshotSound(DeusExPlayer P)
{
 	local DeusExRootWindow DXRW;
 	
 	if (VMDBufferPlayer(P) == None) return;
 	if (Abs(LastHitSeconds - Level.TimeSeconds) < 0.05) return;
 	
 	DXRW = DeusExRootWindow(P.RootWindow);
 	if ((DXRW != None) && (AIGetLightLevel(Location) > 0.005))
 	{
 		VMDBufferPlayer(P).ProjectHeadshotSound();
  		DXRW.Hud.HitInd.SetIndicator(True, True, bLastArmorHit);
 	}
 	
	LastHitSeconds = Level.TimeSeconds;
}

defaultproperties
{
     Physics=PHYS_None
     bPushable=False
     HelmetDamageThreshold=25
     ArmorDamageThreshold=50
     ArmorStrength=0.650000
     MsgDamageTaken="Hit %s for %d damage!"
     MsgDamageTakenArmored="Hit %s for %d damage... Armor reduced damage!"
     RegionNames(0)="head"
     RegionNames(1)="rear head"
     RegionNames(2)="torso"
     RegionNames(3)="rear torso"
     RegionNames(4)="left leg"
     RegionNames(5)="rear left leg"
     RegionNames(6)="right leg"
     RegionNames(7)="rear right leg"
     RegionNames(8)="left arm"
     RegionNames(9)="rear left arm"
     RegionNames(10)="right arm"
     RegionNames(11)="rear right arm"
     
     HitPoints=65536
     FragType=Class'DeusEx.PaperFragment'
     ItemName="Test Dummy"
     bBlockSight=True
     Texture=Texture'DeusExItems.Skins.PinkMaskTex'
     Mesh=LodMesh'VMDTransGM_Jumpsuit'
     MultiSkins(0)=Texture'DeusExCharacters.Skins.TerroristTex0'
     MultiSkins(1)=Texture'TerroristTex2'
     MultiSkins(2)=Texture'DeusExCharacters.Skins.TerroristTex1'
     MultiSkins(3)=Texture'DeusExCharacters.Skins.TerroristTex0'
     MultiSkins(4)=Texture'DeusExCharacters.Skins.TerroristTex0'
     MultiSkins(5)=Texture'DeusExItems.Skins.GrayMaskTex'
     MultiSkins(6)=Texture'DeusExCharacters.Skins.GogglesTex1'
     MultiSkins(7)=Texture'DeusExItems.Skins.PinkMaskTex'
     CollisionRadius=20.000000
     CollisionHeight=47.500000
     AssignedPrePivot=(X=0,Y=0,Z=11.25)
     Mass=80.000000
     Buoyancy=90.000000
}
