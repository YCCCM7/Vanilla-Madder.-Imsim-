#include "VMDNative.h"

IMPLEMENT_CLASS(AVMDTraceTextureFixer);

static bool	TraceTextureHooked = false;

// Find the FBspNode for Point.
static INT VMDFixedFindNode( UModel* Model, INT iPlane, FVector Point)
{
	guard(VMDFixedFindNode);

	INT Index = iPlane;

	while ( Index!=INDEX_NONE )
	{
		FBspNode& Node = Model->Nodes(Index);

		if ( Node.iSurf != INDEX_NONE )
		{
			UBOOL Valid = 1;
			INT   Sign = 0;
			
			// Check for NumVertices == 0
			if (Node.NumVertices )
			{
				for ( INT i = 0; i<Node.NumVertices && Valid; i++)
				{
					// Get Points
					const FVector& A = Model->Points(Model->Verts(Node.iVertPool + i).pVertex);
					const FVector& B = Model->Points(Model->Verts(Node.iVertPool + ((i+1) % Node.NumVertices)).pVertex);

					// Now build a plane.
					const FPlane Plane( A, (B-A)^FVector(Node.Plane.X,Node.Plane.Y,Node.Plane.Z ) );

					// Now check Point against this plane.
					const FLOAT PlaneDot = Plane.PlaneDot ( Point );

					const FLOAT DotDotDot = Sign*PlaneDot;

					//Sign changed, check next FBSPNode.
					if ( DotDotDot<(-SMALL_NUMBER) )
					{
						Valid = 0;
					}
					// Sign stayed the same, everything is fine.
					else if ( DotDotDot>SMALL_NUMBER )
					{
					}
					//Set sign on fist valid PlaneDot.
					else if ( !Sign && Abs<FLOAT>(PlaneDot)>SMALL_NUMBER )
					{
						Sign = PlaneDot>0.0 ? +1 : -1;
					}
					//Small numerically unstable value, consider as inside, but do not update OldPlaneDot.
					else
					{
					}
				}
				if ( Valid && Sign ) // Check for Sign here as otherwise we may? accept hit zero area polygons....
					return Index;
			}
		}
		Index = Node.iPlane;
	}
	return INDEX_NONE;
	unguard;
}

static void VMDFixedFindTexture( UModel* Model, const FCheckResult* Hit, FName& TextureName, FName& TextureGroup, DWORD& SurfaceFlags )
{
	guard(VMDFixedFindTexture);

	// Reset.
	TextureName  = NAME_None;
	TextureGroup = NAME_None;
	SurfaceFlags = 0;
	
	// LevelInfo hit.
	if ( Hit->Actor && Hit->Actor->Level && Hit->Actor->Level == Hit-> Actor )
	{
		INT Item = VMDFixedFindNode( Model, Hit->Item, Hit->Location );
		if (Item!=INDEX_NONE )
		{
			FBspNode& Node = Model->Nodes(Item);

			if ( Node.iSurf!=INDEX_NONE )
			{
				FBspSurf& Surf = Model->Surfs(Node.iSurf);
				if ( Surf.Texture )
				{
					TextureName = Surf.Texture->GetFName();
					if (Surf.Texture->GetOuter() && Surf.Texture->GetOuter()->GetOuter() )
						TextureGroup = Surf.Texture->GetOuter()->GetFName();
				}
				SurfaceFlags = Surf.PolyFlags;
			}
		}
	}
	else if ( Hit->Actor && Hit->Actor->Brush )
	{
		FBspNode& Node = Hit->Actor->Brush->Nodes(Hit->Item);
		FBspSurf& Surf = Hit->Actor->Brush->Surfs(Node.iSurf);
		if ( Surf.Texture )
		{
			TextureName = Surf.Texture->GetFName();
			if ( Surf.Texture->GetOuter() && Surf.Texture->GetOuter()->GetOuter() )
				TextureGroup = Surf.Texture->GetOuter()->GetFName();
		}
		SurfaceFlags = Surf.PolyFlags;
	}
	unguard;
}

// Fixed version by Hanfling
void AVMDTraceTextureFixer::execVMDFixedTraceTexture( FFrame& Stack, RESULT_DECL )
{
	guard(AVMDTraceTextureFix::execVMDFixedTraceTexture);
	P_GET_OBJECT(UClass, BaseClass);
	P_GET_ACTOR_REF(HitActor);
	P_GET_NAME_REF(HitTextureName);
	P_GET_NAME_REF(HitTextureGroup);
	P_GET_INT_REF(HitSurfaceFlags);
	P_GET_VECTOR_REF(HitLocation);
	P_GET_VECTOR_REF(HitNormal);
	P_GET_VECTOR(TraceEnd);
	P_GET_VECTOR_OPTX(TraceStart,Location);
	P_GET_VECTOR_OPTX(Extent,FVector(0.0f,0.0f,0.0f));
	P_FINISH;

	INT HitSurfaceFlagsInt = 0;
	DWORD HitSurfaceFlagsLong = 0;
	BaseClass = BaseClass ? BaseClass : AActor::StaticClass();

	FMemMark Mark(GMem);
	FCheckResult* Hit = GetLevel()->MultiLineCheck( GMem, TraceEnd, TraceStart, Extent, 1, Level, 0 );

	//
	// Init up front with some sensible never hit something values....
	//
#if 0 // Sensible, but breaks LaserEmitter...
	*HitLocation     = FVector(0.0f,0.0f,0.0f);
	*HitNormal       = FVector(0.0f,0.0f,0.0f);
#elif 1 // This appears sensible for code relying on something being hit.....
	*HitLocation     = TraceEnd;
	*HitNormal       = (TraceStart-TraceEnd).SafeNormal();
#endif

	PRE_ITERATOR
	{
		if ( Hit )
		{
			*HitActor    = Hit->Actor;
			*HitLocation = Hit->Location;
			*HitNormal   = Hit->Normal;

			VMDFixedFindTexture( GetLevel()->Model, Hit, *HitTextureName, *HitTextureGroup, HitSurfaceFlagsLong );
			HitSurfaceFlagsInt = (INT)HitSurfaceFlagsLong;
			*HitSurfaceFlags = HitSurfaceFlagsInt;

			Hit = Hit->GetNext();
		}
		else
		{
			*HitActor        = 0;
			*HitTextureName  = NAME_None;
			*HitTextureGroup = NAME_None;
			HitSurfaceFlags = 0;

#if 0 // Sensible, but breaks LaserEmitter...
			*HitLocation     = FVector(0.0f,0.0f,0.0f);
			*HitNormal       = FVector(0.0f,0.0f,0.0f);
#elif 0 // Try something for LaserEmitter... Does appear to have the correct length, but Spark at End missing.
			*HitLocation     = TraceEnd;
			*HitNormal       = (TraceEnd-TraceStart).SafeNormal();
#endif

			Stack.Code = &Stack.Node->Script(wEndOffset+1);
			break;
		}
	}
	POST_ITERATOR

	Mark.Pop();
	unguardexec;
}

void AVMDTraceTextureFixer::execAssertTraceTextureHook( FFrame& Stack, RESULT_DECL )
{
	guard(AVMDGenericNativeFunctions::execAssertTraceTextureHook);
	P_FINISH;
	
	if (TraceTextureHooked)
		return;
	
	TraceTextureHooked=true;
	
	GNatives[1000] = reinterpret_cast<Native>(&AVMDTraceTextureFixer::execVMDFixedTraceTexture);
	
	unguardexec;
}

IMPLEMENT_FUNCTION(AVMDTraceTextureFixer,-1,execAssertTraceTextureHook);
IMPLEMENT_FUNCTION(AVMDTraceTextureFixer,-1,execVMDFixedTraceTexture);
