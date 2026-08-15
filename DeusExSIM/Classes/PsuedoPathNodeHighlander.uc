//=============================================================================
// PsuedoPathNodeHighlander. For M08 script.
// PLOT IMPORTANT INFORMATION: Actual navigation points force pathing to use
// alternate logic, regardless of if they have any data on them. Using REAL
// non-static path nodes will cause navigation to fail for this reason.
//=============================================================================
class PsuedoPathNodeHighlander extends Info;

var bool bTheOne;

function PreBeginPlay()
{
	local PsuedoPathNodeHighlander TNode;
	
	Tag = 'LastHighlander';
	forEach AllActors(class'PsuedoPathNodeHighlander', TNode)
	{
		if (TNode == Self)
		{
			continue;
		}
		
		TNode.bTheOne = False;
		TNode.Tag = 'DEADHIGHLANDER';
	}
}

defaultproperties
{
     bTheOne=True
     bStatic=False
     CollisionRadius=12.000000
     CollisionHeight=15.000000
}
