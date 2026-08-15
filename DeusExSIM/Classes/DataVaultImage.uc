//=============================================================================
// DataVaultImage
//=============================================================================
class DataVaultImage extends Inventory
	abstract;

var Texture         imageTextures[4];
var Int				sizeX;
var Int				sizeY;
var localized String			imageDescription;
var localized String			floorDescription;
var Int				sortKey;

var travel DataVaultImageNote	firstNote;
var travel DataVaultImage		prevImage;
var travel DataVaultImage		nextImage;
var travel Bool					bPlayerViewedImage;

var Color			colNoteTextNormal;
var Color			colNoteTextFocus;
var Color			colNoteBackground;

//MADDERS, 11/14/25: Revision alternate image identities
var Texture RevisionImageTextures[4];
var string RelatedMapURL, RevisionImageTextureLoadIDs[4];

// ----------------------------------------------------------------------
// UnloadTextures()
//
// Unload texture memory used by the image
// ----------------------------------------------------------------------

function UnloadTextures(DeusExPlayer player)
{
	local int texIndex;

	for(texIndex=0; texIndex<arrayCount(imageTextures); texIndex++)
		player.UnloadTexture(imageTextures[texIndex]);
}

// ----------------------------------------------------------------------
// SpawnCopy()
// ----------------------------------------------------------------------

function inventory SpawnCopy( Pawn Other )
{
	local Inventory Copy;

	Copy = Super.SpawnCopy(Other);

	return Copy;
}

// ----------------------------------------------------------------------
// AddNote()
//
// Adds a note to the list of notes
// ----------------------------------------------------------------------

function AddNote(DataVaultImageNote newNote)
{
	// Insert this note at the beginning

	newNote.nextNote = firstNote;
	firstNote        = newNote;
}

// ----------------------------------------------------------------------
// DeleteNote()
//
// Deletes the note passed in and removes it from the chain
// ----------------------------------------------------------------------

function DeleteNote(DataVaultImageNote deleteNote)
{
	local DataVaultImageNote note;
	local DataVaultImageNote prevNote;

	note = firstNote;

	while( note != None )
	{
		if ( note == deleteNote )
		{
			// Update the links and then delete the offending note
			if (firstNote == deleteNote)
				firstNote = deleteNote.nextNote;

			if ( prevNote != None )
				prevNote.nextNote = note.nextNote;

			CriticalDelete(deleteNote);
			deleteNote = None;
			break;
		}
		prevNote = note;
		note = note.nextNote;
	}
}

// ----------------------------------------------------------------------
// Frob()
// ----------------------------------------------------------------------

auto state Pickup
{
	function Frob(Actor Other, Inventory frobWith)
	{
		local bool bValid;
		
		if ( DeusExPlayer(Other) != None )
		{
			bHidden = True;
			bValid = DeusExPlayer(Other).AddImage(Self);
		}
		
		//MADDERS, 4/25/25: So uh... What if we didn't add these to the inventory chain?
		//Does it matter? It doesn't seem to, unlike its impact on the inventory limit.
		//if (bValid)
		//	Super.Frob(Other, frobWith);
	}

}

// ----------------------------------------------------------------------
// ----------------------------------------------------------------------

function PostBeginPlay()
{
	Super.PostBeginPlay();
	
	LoadRevisionImageData();
}

function TravelPostAccept()
{
	Super.TravelPostAccept();
	
	LoadRevisionImageData();
}

function LoadRevisionImageData()
{
	local int i;
	local Texture TTex;
	
	//MADDERS, 6/10/26: Stop us from wiping otherwise good image data for custom images.
	if (!VMDIsName("DeusEx."))
	{
		for(i=0; i<ArrayCount(RevisionImageTextureLoadIDs); i++)
		{
			RevisionImageTextures[i] = ImageTextures[i];
		}
		return;
	}
	
	//Leave these null if this isn't our map style, or we're non-Revisionable.
	if (RelatedMapURL == "" || class'VMDStaticFunctions'.Static.GetIntendedMapStyleFromName(Self, RelatedMapURL) != 1)
	{
		return;
	}
	
	for(i=0; i<ArrayCount(RevisionImageTextureLoadIDs); i++)
	{
		TTex = Texture(DynamicLoadObject(RevisionImageTextureLoadIDs[i], class'Texture', False));
		RevisionImageTextures[i] = TTex;
	}
}

function bool VMDIsName(string S)
{
 	if (InStr(CAPS(String(Class)), CAPS(S)) > -1) return true;
 	return false;
}

defaultproperties
{
     SizeX=400
     SizeY=400
     colNoteTextNormal=(R=200,G=200)
     colNoteTextFocus=(R=255,G=255)
     bDisplayableInv=False
     bRotatingPickup=False
     PickupMessage="Image added to DataVault"
     PlayerViewMesh=LodMesh'DeusExItems.TestBox'
     PickupViewMesh=LodMesh'DeusExItems.TestBox'
     ThirdPersonMesh=LodMesh'DeusExItems.TestBox'
     Icon=Texture'DeusExUI.Icons.BeltIconDataImage'
     beltDescription="IMAGE"
     Mesh=LodMesh'DeusExItems.TestBox'
     CollisionRadius=15.000000
     CollisionHeight=1.420000
     bCollideActors=False
     Mass=10.000000
     Buoyancy=11.000000
}
