//=============================================================================
// SpyDroneCooldownAura.
//=============================================================================
class SpyDroneCooldownAura extends VMDFakeBuffAura;

function ChargedPickupBegin(DeusExPlayer DXP)
{
	Super.ChargedPickupBegin(DXP);
}

simulated function Float GetCurrentCharge()
{
	return (float(Charge) / (class'AugDrone'.Default.ReconstructTime * 40.0)) * 100.0;
}

defaultproperties
{
     Charge=1200
     PickupMessage=""
     ExpireMessage=""
     
     //MADDERS, 5/31/22: No sound.
     LoopSound=None
     ChargedIcon=Texture'ChargedIconSpyDroneCooldown'
}
