//================================================================
// VMDRenderFudger.
// MADDERS, 7/7/24: Okay, so, full notes...
// Method lent by the great witch Aizome8086.
// What we do is change viewport manager in a shitty way.
//================================================================
class VMDViewportFudger extends VMDFudgers config;

var config string ViewportManager;

static final function SetNewViewportManager(string NewManager)
{
	local Package LastOuterObject;
	local Name LastClassName;
	
	LastOuterObject = Default.Class.Outer;
	LastClassName = Default.Class.Name;
	
	Default.Class.Outer = class'Actor'.Outer;
	Default.Class.Name = 'Engine';
	Default.ViewportManager = NewManager;
	
	StaticSaveConfig();
	
	Default.Class.Outer = LastOuterObject;
	Default.Class.Name = LastClassName;
}