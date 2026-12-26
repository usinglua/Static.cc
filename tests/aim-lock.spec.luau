local clock = 0
local os = {clock = function() return clock end}
local Vector3 = {}
local vectorMT = {}
function Vector3.new(x, y, z) return setmetatable({X=x,Y=y,Z=z}, vectorMT) end
vectorMT.__add = function(a,b) return Vector3.new(a.X+b.X,a.Y+b.Y,a.Z+b.Z) end
vectorMT.__sub = function(a,b) return Vector3.new(a.X-b.X,a.Y-b.Y,a.Z-b.Z) end
vectorMT.__mul = function(a,b) return Vector3.new(a.X*b,a.Y*b,a.Z*b) end
vectorMT.__div = function(a,b) return Vector3.new(a.X/b,a.Y/b,a.Z/b) end
Vector3.zero = Vector3.new(0,0,0)
local LPH_NO_VIRTUALIZE = function(callback) return callback end
local Static = {Tech={SelectedPart="Head",RealPart="HumanoidRootPart",HorizontalPrediction=0.1,VerticalPrediction=0.1,jumpoffset=0}}
local StaticRuntime = {frame=0,predictedFrame=-1,resolverTime=0,resolverVelocity=Vector3.zero}
local TargetPlr
local count = 0
local function test(name, callback)
    callback()
    count += 1
    print("PASS " .. name)
end
local function near(a,b) assert(math.abs(a-b)<0.00001, tostring(a).." != "..tostring(b)) end
local function makeTarget(x, vx, vy)
    local part = {Position=Vector3.new(x,10,20),AssemblyLinearVelocity=Vector3.new(vx,vy,0),CFrame={LookVector=Vector3.new(1,0,0)}}
    function part:IsA(kind) return kind == "BasePart" end
    local humanoid = {Health=100,MoveDirection=Vector3.new(1,0,0),WalkSpeed=16}
    local character = {Humanoid=humanoid,HumanoidRootPart=part}
    function character:FindFirstChild(name) return self[name] end
    function character:FindFirstChildOfClass(name) return self[name] end
    return {Character=character}, part, humanoid
end
local function advance(dt) clock += dt; StaticRuntime.frame += 1 end
-- INSERT_TARGET_POSITION
test("no target",function() assert(TargetFuturePosition()==nil) end)
local first, part, humanoid = makeTarget(100,10,5)
TargetPlr=first
advance(0.01)
test("missing selected part falls back to root",function() near(TargetFuturePosition().X,101) end)
test("per-frame reuse",function() local a=TargetFuturePosition(); part.Position=Vector3.new(200,10,20); assert(TargetFuturePosition()==a) end)
advance(0.01)
test("new frame refreshes position",function() near(TargetFuturePosition().X,201) end)
Static.Tech.ResolverEnabled=true; Static.Tech.RESOLVER="MoveDirection"
advance(0.01)
test("movement resolver keeps vertical velocity",function() local pos=TargetFuturePosition(); near(pos.X,201.6); near(pos.Y,10.5) end)
Static.Tech.UseVertical=true; Static.Tech.HorizontalPrediction=0; Static.Tech.VerticalPrediction=0
advance(0.01)
test("zero divisor remains finite",function() near(TargetFuturePosition().X,200);near(TargetFuturePosition().Y,10) end)
Static.Tech.UseVertical=false; Static.Tech.HorizontalPrediction=0.1;Static.Tech.VerticalPrediction=0.1;Static.Tech.RESOLVER="Recalculate"
TargetPlr,part,humanoid=makeTarget(1000,10,0)
advance(0.01)
test("target change resets resolver",function() near(TargetFuturePosition().X,1001) end)
part.Position=Vector3.new(1001,10,20); advance(0.1)
test("recalculate uses Vector3 difference",function() near(TargetFuturePosition().X,1002) end)
part.Position=Vector3.new(1001.01,10,20);advance(0.001);TargetFuturePosition()
part.Position=Vector3.new(1001.02,10,20);advance(0.001);TargetFuturePosition()
part.Position=Vector3.new(1001.05,10,20);advance(0.003)
test("high FPS accumulates resolver interval",function() near(TargetFuturePosition().X,1002.05) end)
humanoid.Health=0;advance(0.01)
test("dead target is ignored",function() assert(TargetFuturePosition()==nil) end)
TargetPlr={};advance(0.01)
test("respawn without character is ignored",function() assert(TargetFuturePosition()==nil) end)

local hooked, forwarded
local method="FireServer"
local function getnamecallmethod() return method end
local function hookmetamethod(_,_,callback)
    hooked=callback
    return function(self,...)
        forwarded=table.pack(self,...)
        return "forwarded"
    end
end
local game={}
StaticRuntime.wrap=function(callback) return callback end
-- INSERT_NAMECALL
assert(StaticRuntime.installNamecall())
local remote={}
Static.Tech.Enabled=true;Static.Tech.LockType="Namecall";Static.Tech.ResolverEnabled=false
TargetPlr=makeTarget(100,10,0);advance(0.01)
test("matching remote command is redirected and extra arguments survive",function()
    assert(hooked(remote,"UpdateMousePos",Vector3.zero,"extra",nil,7)=="forwarded")
    assert(forwarded[1]==remote and forwarded[2]=="UpdateMousePos")
    near(forwarded[3].X,101)
    assert(forwarded[4]=="extra" and forwarded[5]==nil and forwarded[6]==7 and forwarded.n==6)
end)
test("unrelated command passes unchanged",function()
    hooked(remote,"Other",42,nil);assert(forwarded[3]==42 and forwarded.n==4)
end)
test("non-FireServer call passes unchanged",function()
    method="InvokeServer";hooked(remote,"UpdateMousePos",42);assert(forwarded[3]==42);method="FireServer"
end)
test("disabled aim passes unchanged",function()
    Static.Tech.Enabled=false;hooked(remote,"UpdateMousePos",42);assert(forwarded[3]==42);Static.Tech.Enabled=true
end)
test("anti aim viewer passes original call",function()
    Static.Tech.AntiAimViewer=true;hooked(remote,"UpdateMousePos",42);assert(forwarded[3]==42);Static.Tech.AntiAimViewer=false
end)
test("missing target never replaces remote position with nil",function()
    TargetPlr=nil;hooked(remote,"UpdateMousePos",42);assert(forwarded[3]==42)
end)
test("other lock mode passes unchanged",function()
    Static.Tech.LockType="Index";hooked(remote,"UpdateMousePos",42);assert(forwarded[3]==42)
end)
-- ESP regression cases use the actual Check method from DaHood.lua.
local player = {}
local esp = {CharacterOffset = {}}
local environment = {esp = {TargetOnly = false}}
local function getgenv() return environment end
local Camera
local Workspace = {CurrentCamera = {CFrame = {p = Vector3.zero}}}
local visible = true
local function cframe_to_viewport() return Vector3.zero, visible end
vectorMT.__index = function(v,key)
    if key == "magnitude" then return math.sqrt(v.X*v.X+v.Y*v.Y+v.Z*v.Z) end
end
-- INSERT_ESP_CHECK
local function makeESP(rig)
    local frame = setmetatable({p=Vector3.new(10,0,0)}, {__mul=function(a) return a end})
    local part = {CFrame=frame,IsA=function(_,kind) return kind == "BasePart" end}
    local character = {HumanoidRootPart=part,Humanoid={Health=100,MaxHealth=100}}
    character[rig or "UpperTorso"] = part
    function character:FindFirstChild(name) return self[name] end
    function character:FindFirstChildOfClass(name) return self[name] end
    return setmetatable({instance={Character=character}}, {__index=player}), character
end
test("ESP accepts complete R15",function()
    local object=makeESP();local ok,data=object:Check();assert(ok and data.healthfactor==1 and data.distance==10)
end)
test("ESP supports R6 torso",function() local object=makeESP("Torso");assert(object:Check()) end)
test("ESP skips partially loaded torso",function()
    local object,char=makeESP();char.UpperTorso=nil;assert(object:Check()==false)
end)
test("ESP skips missing root",function()
    local object,char=makeESP();char.HumanoidRootPart=nil;assert(object:Check()==false)
end)
test("ESP skips respawning character",function()
    local object=makeESP();object.instance.Character=nil;assert(object:Check()==false)
end)
test("ESP skips missing humanoid",function()
    local object,char=makeESP();char.Humanoid=nil;assert(object:Check()==false)
end)
test("ESP avoids zero max health",function()
    local object,char=makeESP();char.Humanoid.MaxHealth=0;assert(object:Check()==false)
end)
test("ESP skips missing camera",function()
    local object=makeESP();local camera=Workspace.CurrentCamera;Workspace.CurrentCamera=nil
    assert(object:Check()==false);Workspace.CurrentCamera=camera
end)
test("ESP hides off-screen character",function()
    local object=makeESP();visible=false;assert(object:Check()==false);visible=true
end)
print(tostring(count).." regression checks passed")
