//=============================================================================
// VMDConsoleCommandTrigger.
//=============================================================================
class VMDConsoleCommandTrigger extends Trigger;

var() string StoredCommand, StoredParameter;

singular function Trigger(Actor Other, Pawn Instigator)
{
	if (DeusExPlayer(Instigator) != None)
	{
		ExecuteCommand(DeusExPlayer(Instigator));
		
		if (bTriggerOnceOnly)
		{
			Destroy();
		}
	}
}

singular function Touch(Actor Other)
{
	if (IsRelevant(Other))
	{
		ExecuteCommand(DeusExPlayer(Other));
		
		if (bTriggerOnceOnly)
		{
			Destroy();
		}
	}
}

function ExecuteCommand(DeusExPlayer DXP)
{
	if (DXP == None) return;
	
	if (StoredParameter != "")
	{
		DXP.ConsoleCommand(StoredCommand@StoredParameter);
	}
	else
	{
		DXP.ConsoleCommand(StoredCommand);
	}
}

defaultproperties
{
     DrawScale=0.500000
     bCollideActors=False
     bTriggerOnceOnly=False
     CollisionRadius=11.500000
     CollisionHeight=9.500000
     Texture=Texture'VMDConsoleCommandTrigger'
}
