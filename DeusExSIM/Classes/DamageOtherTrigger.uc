//=============================================================================
// DamageOtherTrigger.
//=============================================================================
class DamageOtherTrigger extends Trigger;

var() float DamageAmount;
var() name DamageType;

// if we are triggered, turn us on
function Trigger(Actor Other, Pawn Instigator)
{
	local Actor Damagee;
	
	forEach AllActors(class'Actor', Damagee, Event)
	{
		if (Damagee.IsA('BreakableGlass') || Damagee.IsA('BreakableWall'))
		{
			DeusExMover(Damagee).bBreakable = True;
		}
		Damagee.TakeDamage(DamageAmount, Instigator, Damagee.Location, vect(0,0,0), DamageType);
	}
	
	Super.Trigger(Other, Instigator);
}

defaultproperties
{
     DamageAmount=5.000000
     DamageType=Shot
}
