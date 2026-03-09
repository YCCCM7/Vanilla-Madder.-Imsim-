//=============================================================================
// VMDTutorialFlagTrigger.
//=============================================================================
class VMDTutorialFlagTrigger extends Trigger;

var() string FlagName;

singular function Trigger(Actor Other, Pawn Instigator)
{
	class'VMDStaticFunctions'.Static.SetPhase2Flag(Self, FlagName);
	
	if (bTriggerOnceOnly)
	{
		Destroy();
	}
}

singular function Touch(Actor Other)
{
	if (IsRelevant(Other))
	{
		class'VMDStaticFunctions'.Static.SetPhase2Flag(Self, FlagName);
		
		if (bTriggerOnceOnly)
		{
			Destroy();
		}
	}
}

defaultproperties
{
     DrawScale=0.750000
     bCollideActors=False
     bTriggerOnceOnly=False
     CollisionRadius=11.500000
     CollisionHeight=9.500000
}
