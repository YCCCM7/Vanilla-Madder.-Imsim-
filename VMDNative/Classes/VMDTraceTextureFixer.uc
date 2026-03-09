class VMDTraceTextureFixer extends Actor native;

native final iterator function VMDFixedTraceTexture(class<actor> BaseClass, out actor Actor, out name texName, out name texGroup, out int flags, out vector HitLoc, out vector HitNorm, vector End, optional vector Start, optional vector Extent);
native final static function AssertTraceTextureHook();
