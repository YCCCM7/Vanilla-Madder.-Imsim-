//=============================================================================
// VMDOGGManagerStub. To be extending, to limit our hard dependency on DXOGG.
//=============================================================================
class VMDOGGManagerStub extends VMDFillerActors;

function SpawnDXOGG();

function VMDSetDXOGG(string NewMusic);

function RebootRetroOGGMusic(Actor TempTether);

function VMDPauseOGG();

function VMDUnpauseOGG();

function string GetMusicMode();

defaultproperties
{
     bHidden=True
}
