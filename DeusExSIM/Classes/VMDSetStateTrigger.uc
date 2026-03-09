//=============================================================================
// VMDSetStateTrigger.
//=============================================================================
class VMDSetStateTrigger extends Trigger;

var() name TargetState, TargetLabel;

singular function Trigger(Actor Other, Pawn Instigator)
{
	local Actor A;
	
	if ((TargetState != '') && (Event != ''))
	{
		forEach AllActors(class'Actor', A, Event)
		{
			TweakActor(A);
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
	
	if ((IsRelevant(Other)) && (TargetState != '') && (Event != ''))
	{
		forEach AllActors(class'Actor', A, Event)
		{
			TweakActor(A);
		}
		
		if (bTriggerOnceOnly)
		{
			Destroy();
		}
	}
}

function TweakActor(Actor NewTarget)
{
	if (NewTarget == None) return;
	
	if (TargetLabel != '')
	{
		NewTarget.GoToState(TargetState, TargetLabel);
	}
	else
	{
		NewTarget.GoToState(TargetState);
	}
}

defaultproperties
{
     DrawScale=0.500000
     bCollideActors=False
     bTriggerOnceOnly=False
     CollisionRadius=11.500000
     CollisionHeight=9.500000
     Texture=Texture'VMDSetStateTrigger'
}
