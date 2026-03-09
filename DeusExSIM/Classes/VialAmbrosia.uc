//=============================================================================
// VialAmbrosia.
//=============================================================================
class VialAmbrosia extends DeusExPickup;

var localized String MsgNoEffect, MsgActualEffect;

state Activated
{
	function Activate()
	{
		// can't turn it off
	}

	function BeginState()
	{
		local float GSpeed;
		local DeusExPlayer player;
		local VMDBufferPlayer VMP;
		
		Super.BeginState();
		
		player = DeusExPlayer(Owner);
		VMP = VMDBufferPlayer(Player);
		if (player != None)
		{
			if (VMP == None || !VMP.bKillswitchEngaged)
			{
				Player.ClientMessage(MsgNoEffect);
			}
			else
			{
				if ((Level != None) && (Level.Game != None))
				{
					GSpeed = Level.Game.GameSpeed;
				}
				
				if (VMP.HeadRegion.Zone.bWaterZone)
				{
					VMP.PlaySound(sound'CloakUp', SLOT_None,,, 256, GSpeed);
				}
				else
				{
					VMP.PlaySound(sound'CloakUp', SLOT_None,,, 256, 1.3 * GSpeed);
				}
				Player.ClientMessage(MsgActualEffect);
				
				VMP.VMDGiveBuffType(class'AmbrosiaBuffAura', class'AmbrosiaBuffAura'.Default.Charge);
			}
		}
		UseOnce();
	}
Begin:
}

defaultproperties
{
     M_Activated="You drink the %s..."
     MsgCopiesAdded="You found %d %ss"
     
     MsgNoEffect="Strange... nothing happens..."
     MsgActualEffect="...What? You feel your augs come back to life..."
     maxCopies=10
     bCanHaveMultipleCopies=True
     bActivatable=True
     ItemName="Ambrosia Vial"
     ItemArticle="an"
     PlayerViewOffset=(X=30.000000,Z=-12.000000)
     PlayerViewMesh=LodMesh'DeusExItems.VialAmbrosia'
     PickupViewMesh=LodMesh'DeusExItems.VialAmbrosia'
     ThirdPersonMesh=LodMesh'DeusExItems.VialAmbrosia'
     LandSound=Sound'DeusExSounds.Generic.GlassHit1'
     Icon=Texture'DeusExUI.Icons.BeltIconVialAmbrosia'
     largeIcon=Texture'DeusExUI.Icons.LargeIconVialAmbrosia'
     largeIconWidth=18
     largeIconHeight=44
     Description="The only known vaccine against the 'Gray Death.' Unfortunately, it is quickly metabolized by the body making its effects temporary at best."
     beltDescription="AMBROSIA"
     Mesh=LodMesh'DeusExItems.VialAmbrosia'
     CollisionRadius=2.200000
     CollisionHeight=4.890000
     Mass=2.000000
     Buoyancy=3.000000
}
