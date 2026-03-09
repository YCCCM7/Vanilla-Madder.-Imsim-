//=============================================================================
// VMDSetStaticTrigger.
//=============================================================================
class VMDSetStaticTrigger extends Trigger;

var() bool NewbStatic;

singular function Trigger(Actor Other, Pawn Instigator)
{
	local Actor A;
	
	if (Event != '')
	{
		forEach AllActors(class'Actor', A, Event)
		{
			SetProperty(A);
		}
		
		if (bTriggerOnceOnly)
		{
			Destroy();
		}
	}
}

singular function Touch(Actor Other)
{
	local Actor A;
	
	if (IsRelevant(Other))
	{
		if (Event != '')
		{
			forEach AllActors(class'Actor', A, Event)
			{
				SetProperty(A);
			}
			
			if (bTriggerOnceOnly)
			{
				Destroy();
			}
		}
	}
}

function SetProperty(Actor NewTarget)
{
	if (NewTarget == None) return;
	
	class'VMDNative.VMDGenericNativeFunctions'.Static.SetStatic(Self, NewbStatic);
}

defaultproperties
{
     NewbStatic=False
     
     DrawScale=0.500000
     bCollideActors=False
     bTriggerOnceOnly=False
     CollisionRadius=11.500000
     CollisionHeight=9.500000
     Texture=Texture'VMDSetPropertyTextTrigger'
}
