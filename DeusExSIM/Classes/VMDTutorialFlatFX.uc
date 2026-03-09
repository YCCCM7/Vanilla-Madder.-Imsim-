//=============================================================================
// VMDTutorialFlatFX
//=============================================================================
class VMDTutorialFlatFX extends VMDSurrealDeco;

var() bool bPlaying, bLoop;
var() float FrameTime;
var() int NumFrames;
var() Texture AnimFrames[80];

var int CurFrame;
var float FrameTimer;

function PostBeginPlay()
{
	LastRenderTime = Level.TimeSeconds;
}

function Trigger(Actor Other, Pawn EventInstigator)
{
	bPlaying = True;
}

function Untrigger(Actor Other, Pawn EventInstigator)
{
	bPlaying = False;
}

function Tick(float DT)
{
	LastRenderTime = Level.TimeSeconds;
	
	if (bPlaying)
	{
		FrameTimer += DT;
		if (FrameTimer >= FrameTime)
		{
			FrameTimer = 0.0;
			CurFrame = (CurFrame + 1) % NumFrames;
	                Multiskins[0] = AnimFrames[CurFrame];
			
			if ((!bLoop) && (CurFrame == NumFrames-1))
			{
				bPlaying = False;
			}
		}
	}
	
	Super.Tick(DT);
}

defaultproperties
{
     FrameTime=0.021500
     Multiskins(0)=Texture'VMDSkillNotifierOverlayFrame00'
     AnimFrames(0)=Texture'VMDSkillNotifierOverlayFrame00'
     AnimFrames(1)=Texture'VMDSkillNotifierOverlayFrame01'
     AnimFrames(2)=Texture'VMDSkillNotifierOverlayFrame02'
     AnimFrames(3)=Texture'VMDSkillNotifierOverlayFrame03'
     AnimFrames(4)=Texture'VMDSkillNotifierOverlayFrame04'
     AnimFrames(5)=Texture'VMDSkillNotifierOverlayFrame05'
     AnimFrames(6)=Texture'VMDSkillNotifierOverlayFrame06'
     AnimFrames(7)=Texture'VMDSkillNotifierOverlayFrame07'
     AnimFrames(8)=Texture'VMDSkillNotifierOverlayFrame08'
     AnimFrames(9)=Texture'VMDSkillNotifierOverlayFrame09'
     AnimFrames(10)=Texture'VMDSkillNotifierOverlayFrame10'
     AnimFrames(11)=Texture'VMDSkillNotifierOverlayFrame11'
     AnimFrames(12)=Texture'VMDSkillNotifierOverlayFrame12'
     AnimFrames(13)=Texture'VMDSkillNotifierOverlayFrame13'
     AnimFrames(14)=Texture'VMDSkillNotifierOverlayFrame14'
     AnimFrames(15)=Texture'VMDSkillNotifierOverlayFrame15'
     AnimFrames(16)=Texture'VMDSkillNotifierOverlayFrame16'
     AnimFrames(17)=Texture'VMDSkillNotifierOverlayFrame17'
     AnimFrames(18)=Texture'VMDSkillNotifierOverlayFrame18'
     AnimFrames(19)=Texture'VMDSkillNotifierOverlayFrame19'
     AnimFrames(20)=Texture'VMDSkillNotifierOverlayFrame20'
     AnimFrames(21)=Texture'VMDSkillNotifierOverlayFrame21'
     AnimFrames(22)=Texture'VMDSkillNotifierOverlayFrame22'
     NumFrames=23
     bPlaying=True
     bLoop=True
     
     bCollideActors=False
     bCollideWorld=False
     bBlockPlayers=False
     bBlockActors=False
     Physics=PHYS_None
     bInvincible=True
     bCanBeBase=False
     bPushable=False
     ItemName="Hallucination[?]"
     bHighlight=False
     Mesh=LodMesh'FlatFX'
     CollisionRadius=10.000000
     CollisionHeight=10.000000
     Mass=2.000000
     Buoyancy=3.000000
     ScaleGlow=50.000000
     bSpecialLit=True
}
