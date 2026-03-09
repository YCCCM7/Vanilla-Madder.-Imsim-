//=============================================================================
// Binoculars.
//=============================================================================
class Binoculars extends DeusExPickup;

var float ZoomedInTime, PulseTime;

// ----------------------------------------------------------------------
// state Activated
// ----------------------------------------------------------------------

state Activated
{
	function Activate()
	{
		local DeusExPlayer player;

		Super.Activate();

		player = DeusExPlayer(Owner);
		if (player != None)
			player.DesiredFOV = player.Default.DesiredFOV;
	}
	
	function BeginState()
	{
		local DeusExPlayer player;
		
		ZoomedInTime = 0.0;
		
		Super.BeginState();

		player = DeusExPlayer(Owner);
		RefreshScopeDisplay(player, False);
	}
Begin:
}

// ----------------------------------------------------------------------
// state DeActivated
// ----------------------------------------------------------------------

state DeActivated
{
	function BeginState()
	{
		local DeusExPlayer player;
		
		Super.BeginState();
		
		ZoomedInTime = 0.0;

		player = DeusExPlayer(Owner);
		if (player != None)
		{
			// Hide the Scope View
			DeusExRootWindow(player.rootWindow).scopeView.DeactivateView();
		}
	}
}

function Tick(float DT)
{
	local DeusExPlayer player;
	local float TFOV;
	
	Super.Tick(DT);
	
	Player = DeusExPlayer(Owner);
	if (IsInState('Activated'))
	{
		if (ZoomedInTime < 2.0)
		{
			ZoomedInTime += DT;
		}
		if (ZoomedInTime > 1.25)
		{
			TFOV = class'VMDStaticFunctions'.Static.AdjustFOV(20, Player);
			if (Player.DesiredFOV != TFOV)
			{
				RefreshScopeDisplay(Player, true);
				//Player.DesiredFOV = 20;
			}
		}
		PulseTime += DT;
		if (PulseTime >= 0.1)
		{
			PulseTime = 0.0;
			GiveReconPulse();
		}
	}
	else
	{
		PulseTime = 0.0;
	}
}

// ----------------------------------------------------------------------
// RefreshScopeDisplay()
// ----------------------------------------------------------------------

function RefreshScopeDisplay(DeusExPlayer player, optional bool bInstant)
{
	if ((bActive) && (player != None))
	{
		// Show the Scope View
		DeusExRootWindow(player.rootWindow).scopeView.ActivateView(20, True, bInstant);
	}
}

// ----------------------------------------------------------------------
// ----------------------------------------------------------------------


function GiveReconPulse()
{
	local int HitFlags, i;
	local float TraceDist, HitDist, SkillTime;
	local Vector TraceEnd, TraceStart, HitNormal, HitLocation;
	local Actor HitActor;
	local ScriptedPawn SP;
	local VMDBufferPlayer RenderPlayer;
	local VMDFakeRadarMarkerBinocs RadarMark, LastMark;
	
	RenderPlayer = VMDBufferPlayer(Owner);
	if (RenderPlayer == None || RenderPlayer.SkillSystem == None) return;
	
	if (!RenderPlayer.HasSkillAugment('LockpickPoisonIdentity'))
	{
		return;
	}
	SkillTime = 15.0 + (RenderPlayer.SkillSystem.GetSkillLevel(class'SkillLockpicking') * 15.0);
	
	TraceDist = FClamp(((ZoomedInTime-0.1) / 1.5) * 8192.0, 0.0, 8192.0);
	TraceStart = RenderPlayer.Location + (Vect(0,0,1) * RenderPlayer.BaseEyeHeight);
	TraceEnd = TraceStart + Vector(RenderPlayer.ViewRotation) * TraceDist;
	
	//Allow for penetration of up to 7 additional objects. Should be plenty.
	for(i=0; i<8; i++)
	{
		HitActor = TraceFirstPawn(RenderPlayer, TraceEnd, TraceStart, HitNormal, HitLocation, HitDist, HitFlags);
		if ((HitActor != Level && Brush(HitActor) == None) || (HitFlags & 33) <= 0) break;
		if (HitDist >= TraceDist) break;
		
		TraceDist -= (HitDist + 16);
		CreateBacktrace(RenderPlayer, TraceEnd, TraceStart, HitNormal, HitLocation, TraceDist);
	}
	
	SP = ScriptedPawn(HitActor);
	if ((SP != None) && (!SP.bDeleteMe) && (!SP.IsInState('Dying')) && (!SP.bCloakOn) && (SP.GetPawnAllianceType(RenderPlayer) == ALLIANCE_Hostile))
	{
		forEach AllActors(class'VMDFakeRadarMarkerBinocs', LastMark)
		{
			if ((LastMark != None) && (LastMark.ReconTarget == SP))
			{
				RadarMark = LastMark;
				break;	
			}
		}
		
		if (RadarMark == None)
		{
			RadarMark = Spawn(class'VMDFakeRadarMarkerBinocs',,, SP.Location);
		}
		
		if (RadarMark != None)
		{
			RadarMark.OwedTime = SkillTime;
			RadarMark.TimeLeft = SkillTime;
			RadarMark.Lifespan = SkillTime += 0.5;
			RadarMark.bPlayerAlly = (SP.GetPawnAllianceType(RenderPlayer) != ALLIANCE_Hostile);
			RadarMark.RenderPlayer = RenderPlayer;
			RadarMark.ReconTarget = SP;
		}
	}
}

function Actor TraceFirstPawn(VMDBufferPlayer RenderPlayer, Vector TraceEnd, Vector TraceStart, out Vector HitNormal, out Vector HitLocation,  out float HitDist, out int HitFlags)
{
	local name TextureName, TextureGroup;
	local Vector FillerHitLocation, FillerHitNormal;
	local Actor HitActor, FillerHitActor;
	
	HitActor = RenderPlayer.Trace(HitLocation, HitNormal, TraceEnd, TraceStart, true);
	HitDist = VSize(HitLocation - TraceStart);
	
	foreach TraceTexture(class'Actor', FillerHitActor, TextureName, TextureGroup, HitFlags, FillerHitLocation, FillerHitNormal, TraceEnd, TraceStart)
	{
		if (FillerHitActor == Level || FillerHitActor.IsA('Mover'))
		{
			break;
		}
	}
	
	return HitActor;
}

function CreateBacktrace(VMDBufferPlayer RenderPlayer, out Vector NewTraceEnd, out Vector NewTraceStart, Vector OldHitNormal, Vector OldHitLocation, float TraceDist)
{
	local float TestPenetration;
	local Vector HitLocation, HitNormal;
	local Actor BackHitActor;
	
	TestPenetration = 24;
	BackHitActor = Trace(HitLocation, HitNormal, OldHitLocation, OldHitLocation + OldHitNormal + TestPenetration * Vector(RenderPlayer.ViewRotation), False);
	if (Mover(BackHitActor) != None || BackHitActor == Level)
	{
		NewTraceStart = HitLocation;
		NewTraceEnd = NewTraceStart + Vector(RenderPlayer.ViewRotation) * TraceDist;
	}
}

defaultproperties
{
     //M_Activated="You raise your %s adjust the zoom on accordingly"
     //M_Deactivated="You lower your %s away from your eyes"
     M_Activated=""
     M_Deactivated=""
     
     bActivatable=True
     ItemName="Binoculars"
     ItemArticle="some"
     PlayerViewOffset=(X=18.000000,Z=-6.000000)
     PlayerViewMesh=LodMesh'DeusExItems.Binoculars'
     PickupViewMesh=LodMesh'DeusExItems.Binoculars'
     ThirdPersonMesh=LodMesh'DeusExItems.Binoculars'
     LandSound=Sound'DeusExSounds.Generic.PaperHit2'
     Icon=Texture'DeusExUI.Icons.BeltIconBinoculars'
     largeIcon=Texture'DeusExUI.Icons.LargeIconBinoculars'
     largeIconWidth=49
     largeIconHeight=34
     Description="A pair of military binoculars."
     beltDescription="BINOCS"
     Mesh=LodMesh'DeusExItems.Binoculars'
     CollisionRadius=7.000000
     CollisionHeight=2.060000
     Mass=2.500000
     Buoyancy=3.000000
}
