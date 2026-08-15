//=============================================================================
// AmbrosiaBuffAura.
//=============================================================================
class AmbrosiaBuffAura extends VMDFakeBuffAura;

var travel int StartingSteps;
var float EnergySteps[6];

//--------------------
//MADDERS, 1/30/21: We reduce damage as a very hacky "aura" of sorts.
function float VMDConfigurePickupDamageMult(name DT, int HitDamage, Vector HitLocation)
{
	return 1.0;
}

//Latent control over this as well.
function VMDFakeAuraTimerHook(bool bWhole)
{
	local VMDBufferPlayer VMP;
	
	//MADDERS, 12/14/25: Over the course of two thirds a second, restore all our energy.
	VMP = VMDBufferPlayer(Owner);
	if (VMP != None)
	{
		if (StartingSteps < ArrayCount(EnergySteps))
		{
			VMP.Energy += EnergySteps[StartingSteps];
			StartingSteps += 1;
		}
	}
}

function UsedUp()
{
	local float GSpeed;
	local VMDBufferPlayer VMP;
	
	VMP = VMDBufferPlayer(Owner);
	if (VMP != None)
	{
		if ((Level != None) && (Level.Game != None))
		{
			GSpeed = Level.Game.GameSpeed;
		}
		
		if (VMP.HeadRegion.Zone.bWaterZone)
		{
			VMP.PlaySound(sound'CloakDown', SLOT_None,,, 256, GSpeed);
		}
		else
		{
			VMP.PlaySound(sound'CloakDown', SLOT_None,,, 256, 1.3 * GSpeed);
		}
	}
	Super.UsedUp();
}

defaultproperties
{
     EnergySteps(0)=25.000000
     EnergySteps(1)=20.000000
     EnergySteps(2)=16.666666
     EnergySteps(3)=14.280000
     EnergySteps(4)=12.500000
     EnergySteps(5)=11.111111
     
     Charge=4800
     PickupMessage=""
     ExpireMessage=""
     
     //MADDERS, 12/14/25: No sound, stylistic choice.
     LoopSound=None
     ChargedIcon=Texture'ChargedIconVialAmbrosia'
}
