//=============================================================================
// VMDSpawnActorTrigger.
//=============================================================================
class VMDSpawnActorTrigger extends Trigger;

var() name SpawnTag;
var() class<Actor> SpawnClass;

singular function Trigger(Actor Other, Pawn Instigator)
{
	local Actor A;
	
	if (SpawnClass != None)
	{
		SpawnActor();
		
		if (bTriggerOnceOnly)
		{
			Destroy();
		}
	}
}

singular function Touch(Actor Other)
{
	local Actor A;
	
	if ((IsRelevant(Other)) && (SpawnClass != None))
	{
		SpawnActor();
		
		if (bTriggerOnceOnly)
		{
			Destroy();
		}
	}
}

function SpawnActor()
{
	if (SpawnClass == None) return;
	
	if (SpawnTag != '')
	{
		Spawn(SpawnClass,, SpawnTag, Location, Rotation);
	}
	else
	{
		Spawn(SpawnClass,,, Location, Rotation);
	}
}

defaultproperties
{
     bDirectional=True
     DrawScale=0.500000
     bCollideActors=False
     bTriggerOnceOnly=False
     CollisionRadius=11.500000
     CollisionHeight=9.500000
     Texture=Texture'VMDSpawnActorTrigger'
}
