//=============================================================================
// VMDHealPlayerTrigger.
//=============================================================================
class VMDHealPlayerTrigger extends Trigger;

var() int HealAmount;

singular function Trigger(Actor Other, Pawn Instigator)
{
	local Actor A;
	
	HealPlayer(HealAmount);
	
	if (bTriggerOnceOnly)
	{
		Destroy();
	}
}

singular function Touch(Actor Other)
{
	local Actor A;
	
	if (IsRelevant(Other))
	{
		HealPlayer(HealAmount);
		
		if (bTriggerOnceOnly)
		{
			Destroy();
		}
	}
}

function HealPlayer(int HealValue)
{
	local DeusExPlayer DXP;
	
	DXP = DeusExPlayer(GetPlayerPawn());
	if (DXP != None)
	{
		DXP.HealPlayer(HealValue, False);
	}
}

defaultproperties
{
     DrawScale=0.750000
     bCollideActors=False
     bTriggerOnceOnly=False
     CollisionRadius=11.500000
     CollisionHeight=9.500000
     Texture=Texture'VMDHealPlayerTrigger'
}
