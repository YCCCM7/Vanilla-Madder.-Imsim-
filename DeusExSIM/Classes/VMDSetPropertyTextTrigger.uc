//=============================================================================
// VMDSetPropertyTextTrigger.
//=============================================================================
class VMDSetPropertyTextTrigger extends Trigger;

var() byte bArrayProperty[8];
var() int TargetIndices[8];
var() string TargetProperties[8], TargetValues[8];
var() class<Actor> TargetClass;

singular function Trigger(Actor Other, Pawn Instigator)
{
	local Actor A;
	
	if (TargetClass != None)
	{
		forEach AllActors(TargetClass, A)
		{
			SetProperty(A);
		}
	}
	else if (Event != '')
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
		if (TargetClass != None)
		{
			forEach AllActors(TargetClass, A)
			{
				SetProperty(A);
			}
		}
		else if (Event != '')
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
	local int i;
	
	if (NewTarget == None) return;
	
	for(i=0; i<ArrayCount(TargetProperties); i++)
	{
		if (bArrayProperty[i] > 0)
		{
			class'VMDGenericNativeFunctions'.Static.SetArrayPropertyText(NewTarget, TargetProperties[i], TargetIndices[i], TargetValues[i]);
		}
		else
		{
			NewTarget.SetPropertyText(TargetProperties[i], TargetValues[i]);
		}
	}
}

defaultproperties
{
     DrawScale=0.500000
     bCollideActors=False
     bTriggerOnceOnly=False
     CollisionRadius=11.500000
     CollisionHeight=9.500000
     Texture=Texture'VMDSetPropertyTextTrigger'
}
