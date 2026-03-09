//=============================================================================
// VMDTutorialOrb
//=============================================================================
class VMDTutorialOrb extends VMDSurrealDeco;

var float SpinRate;

function PostBeginPlay()
{
	LastRenderTime = Level.TimeSeconds;
}

function Tick(float DT)
{
	local Rotator R;
	
	LastRenderTime = Level.TimeSeconds;
	
	R.Yaw = SpinRate*DT;
	SetRotation(Rotation + R);
	
	Super.Tick(DT);
}

defaultproperties
{
     SpinRate=24576
     Physics=PHYS_None
     bInvincible=True
     bCanBeBase=False
     bPushable=False
     ItemName="Hallucination[?]"
     bHighlight=False
     Mesh=LodMesh'FloatingSkillIcon'
     CollisionRadius=10.000000
     CollisionHeight=10.000000
     Mass=2.000000
     Buoyancy=3.000000
     ScaleGlow=1.500000
     DrawScale=2.000000
}
