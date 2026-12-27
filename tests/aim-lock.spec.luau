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
local MainEvent
local CFrame = {new=function(position) return {mockType="CFrame",Position=position} end}
local function typeof(value)
    if getmetatable(value)==vectorMT then return "Vector3" end
    if type(value)=="table" and value.mockType then return value.mockType end
    return type(value)
end
local directHook, directForwarded
local function hookfunction(_,callback)
    directHook=callback
    return function(self,...)
        directForwarded=table.pack(self,...)
        return "direct-forwarded"
    end
end
local Instance={new=function()
    return {FireServer=function() end,Destroy=function() end}
end}
StaticRuntime.wrap=function(callback) return callback end
-- INSERT_NAMECALL
assert(StaticRuntime.installNamecall())
local remote={}
MainEvent=remote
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
test("anti aim viewer cannot disable redirection",function()
    Static.Tech.AntiAimViewer=true
    hooked(remote,"UpdateMousePos",Vector3.zero)
    near(forwarded[3].X,101)
    Static.Tech.AntiAimViewer=false
end)
test("missing target never replaces remote position with nil",function()
    TargetPlr=nil;hooked(remote,"UpdateMousePos",42);assert(forwarded[3]==42)
end)
test("Auto mode redirects mouse data",function()
    Static.Tech.LockType="Auto";TargetPlr=makeTarget(100,10,0);advance(0.01)
    hooked(remote,"UpdateMousePos",Vector3.zero);near(forwarded[3].X,101)
end)
test("CFrame payload remains a CFrame",function()
    hooked(remote,"UpdateMousePos",CFrame.new(Vector3.zero));assert(typeof(forwarded[3])=="CFrame");near(forwarded[3].Position.X,101)
end)
test("named packet fields change without mutating origin or source",function()
    local origin=Vector3.new(9,8,7)
    local payload={HitPosition=Vector3.zero,Origin=origin,Extra=123}
    hooked(remote,"UpdateMousePos",payload)
    assert(forwarded[3]~=payload and payload.HitPosition==Vector3.zero)
    near(forwarded[3].HitPosition.X,101);assert(forwarded[3].Origin==origin and forwarded[3].Extra==123)
end)
test("shot routing is scoped to the weapon remote",function()
    MainEvent=remote
    hooked(remote,"Shoot",Vector3.zero);near(forwarded[3].X,101)
    local unrelated={};hooked(unrelated,"Shoot",Vector3.zero);assert(forwarded[3]==Vector3.zero)
end)
test("ShootGun updates hit point and part while preserving muzzle origin",function()
    MainEvent=remote
    local handle={mockType="Instance",IsA=function(_,kind) return kind=="BasePart" end}
    local origin=Vector3.new(2,3,4)
    local oldHit={}
    local normal=Vector3.new(0,1,0)
    hooked(remote,"ShootGun",handle,origin,Vector3.zero,oldHit,normal,"extra")
    assert(forwarded[3]==handle and forwarded[4]==origin)
    near(forwarded[5].X,101)
    assert(forwarded[6]==TargetPlr.Character.HumanoidRootPart and forwarded[7]==normal and forwarded[8]=="extra")
end)
test("malformed ShootGun preserves all arguments",function()
    MainEvent=remote
    local handle={mockType="Instance",IsA=function() return true end}
    hooked(remote,"ShootGun",handle,42,Vector3.zero)
    assert(forwarded[3]==handle and forwarded[4]==42 and forwarded[5]==Vector3.zero)
end)
test("direct FireServer backend redirects cached calls",function()
    assert(StaticRuntime.installDirectFire())
    assert(directHook(remote,"UpdateMousePos",Vector3.zero,"extra",nil,7)=="direct-forwarded")
    near(directForwarded[3].X,101);assert(directForwarded.n==6 and directForwarded[6]==7)
end)
test("unsupported packets are preserved and reported",function()
    hooked(remote,"UpdateMousePos",42)
    assert(forwarded[3]==42 and StaticRuntime.aimStatus=="Unsupported aim payload: UpdateMousePos")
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
    if key == "magnitude" or key == "Magnitude" then return math.sqrt(v.X*v.X+v.Y*v.Y+v.Z*v.Z) end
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
local TargetAimbot = {CSync={Enabled=false}}
local movementCharacter
local LocalPlayer = {Character=nil}
-- INSERT_MOVEMENT
local function setupMovement()
    local humanoid={Health=100,MoveDirection=Vector3.new(1,0,0),WalkSpeed=18,Parent=true}
    local root={CFrame=Vector3.zero,Anchored=false}
    local character={Humanoid=humanoid,HumanoidRootPart=root}
    function character:FindFirstChild(name) return self[name] end
    function character:FindFirstChildOfClass(name) return self[name] end
    LocalPlayer.Character=character
    Static.Tech.cframespeedtoggle=true;Static.Tech.speedvalue=1
    StaticRuntime.flyEnabled=false;TargetAimbot.CSync.Enabled=false
    return root,humanoid
end
test("Speed travels the same distance at 30 and 120 FPS",function()
    local slow=setupMovement();for _=1,30 do StaticRuntime.speedStep(1/30) end
    local fast=setupMovement();for _=1,120 do StaticRuntime.speedStep(1/120) end
    near(slow.CFrame.X,fast.CFrame.X);near(fast.CFrame.X,30)
end)
test("Speed clamps a stalled frame",function()
    local root=setupMovement();StaticRuntime.speedStep(2);near(root.CFrame.X,1.5)
end)
test("Speed does not fight Fly or CSync",function()
    local root=setupMovement();StaticRuntime.flyEnabled=true;StaticRuntime.speedStep(0.02);near(root.CFrame.X,0)
    StaticRuntime.flyEnabled=false;TargetAimbot.CSync.Enabled=true;StaticRuntime.speedStep(0.02);near(root.CFrame.X,0)
    TargetAimbot.CSync.Enabled=false
end)
test("Speed tolerates respawn",function()
    LocalPlayer.Character=nil;StaticRuntime.speedStep(0.02)
end)
test("WalkSpeed restores original value when disabled",function()
    local _,humanoid=setupMovement();Static.Tech.WalkSpeed=32
    StaticRuntime.setWalkSpeed(true);near(humanoid.WalkSpeed,32)
    StaticRuntime.setWalkSpeed(false);near(humanoid.WalkSpeed,18)
end)
test("WalkSpeed does not multiply macro speed",function()
    local _,humanoid=setupMovement();Static.Tech.MacroSpeed=999;Static.Tech.WalkSpeed=36
    StaticRuntime.setWalkSpeed(true);near(humanoid.WalkSpeed,36);StaticRuntime.setWalkSpeed(false)
end)
local requests = 0
local cachedFiles = {}
local game = {HttpGet=function(_,url)
    requests += 1
    assert(url=="https://test.invalid/dependency")
    return "return 123"
end}
local task = {spawn=function(callback) callback() end,wait=function() error("unexpected wait") end}
local function isfile(path) return cachedFiles[path]~=nil end
local function readfile(path) return cachedFiles[path] end
local function writefile(path,source) cachedFiles[path]=source end
local function isfolder() return true end
local function makefolder() end
-- INSERT_BOOT_CACHE
test("cold dependency loads once and writes cache",function()
    assert(StaticBoot.load("https://test.invalid/dependency","test")==123)
    assert(requests==1 and cachedFiles["Static/Cache/test-v2.lua"]=="return 123")
end)
test("warm dependency uses cache without another request",function()
    assert(StaticBoot.load("https://test.invalid/dependency","test")==123 and requests==1)
end)
test("invalid cached source falls back to downloaded source",function()
    cachedFiles["Static/Cache/test-v2.lua"]="invalid lua ???"
    assert(StaticBoot.load("https://test.invalid/dependency","test")==123)
end)
local Enum={HumanoidStateType={GettingUp="GettingUp"}}
-- INSERT_FLY_CLEANUP
test("Fly cleanup releases every resource and restores humanoid state",function()
    local disconnected=0
    StaticRuntime.flyStep={Disconnect=function() disconnected+=1 end}
    local destroyed=0
    for _,key in ipairs({"flyVelocity","flyOrientation","flyAttachment"}) do
        StaticRuntime[key]={Destroy=function() destroyed+=1 end}
    end
    local humanoid={Parent=true,ChangeState=function(self,state) self.lastState=state end}
    StaticRuntime.flyHumanoid=humanoid
    StaticRuntime.flyPlatformStand=false;StaticRuntime.flyAutoRotate=true
    StaticRuntime.stopFly()
    assert(disconnected==1 and destroyed==3 and StaticRuntime.flyStep==nil)
    assert(humanoid.PlatformStand==false and humanoid.AutoRotate==true and humanoid.lastState=="GettingUp")
end)
test("Fly cleanup is safe when called twice",function() StaticRuntime.stopFly() end)
Enum.UserInputType={Touch="Touch",MouseButton1="MouseButton1",MouseMovement="MouseMovement"}
local UDim2={new=function(xs,xo,ys,yo) return {X={Scale=xs,Offset=xo},Y={Scale=ys,Offset=yo}} end}
local function signal()
    local callbacks={}
    return {Connect=function(_,callback) table.insert(callbacks,callback) end,
        Fire=function(_,...) for _,callback in ipairs(callbacks) do callback(...) end end}
end
-- INSERT_MENU_BUTTON
local function setupMenu()
    local root={Enabled=false}
    local holder={Visible=false,FindFirstAncestorOfClass=function() return root end}
    local library={Open=true,SetOpen=function(self,value) self.Open=value;holder.Visible=value end}
    local button={InputBegan=signal(),MouseButton1Click=signal(),Position=UDim2.new(1,-95,0,5)}
    local service={InputChanged=signal(),InputEnded=signal()}
    StaticBoot.bindMenuButton(button,service,library,{Elements={Base=holder}})
    return button,service,holder,library,root
end
test("menu touch opens the actual hidden window despite stale Open state",function()
    local button,service,holder,library,root=setupMenu()
    local input={UserInputType="Touch",Position=Vector3.zero}
    button.InputBegan:Fire(input);service.InputEnded:Fire(input)
    assert(holder.Visible and library.Open and root.Enabled)
end)
test("touch and compatibility click toggle only once",function()
    local button,service,holder=setupMenu()
    local input={UserInputType="Touch",Position=Vector3.zero}
    button.InputBegan:Fire(input);service.InputEnded:Fire(input);button.MouseButton1Click:Fire()
    assert(holder.Visible)
end)
test("menu mouse click opens and closes",function()
    local button,_,holder=setupMenu()
    button.MouseButton1Click:Fire();assert(holder.Visible)
    advance(0.3);button.MouseButton1Click:Fire();assert(not holder.Visible)
end)
test("drag moves the button without opening GUI",function()
    local button,service,holder=setupMenu()
    local input={UserInputType="Touch",Position=Vector3.zero}
    button.InputBegan:Fire(input);input.Position=Vector3.new(20,10,0)
    service.InputChanged:Fire(input);service.InputEnded:Fire(input);button.MouseButton1Click:Fire()
    assert(not holder.Visible and button.Position.X.Offset==-75 and button.Position.Y.Offset==15)
end)
test("drag release without InputChanged does not open GUI",function()
    local button,service,holder=setupMenu()
    local input={UserInputType="Touch",Position=Vector3.zero}
    button.InputBegan:Fire(input);input.Position=Vector3.new(20,0,0)
    service.InputEnded:Fire(input);button.MouseButton1Click:Fire();assert(not holder.Visible)
end)
test("second touch closes the window",function()
    local button,service,holder=setupMenu()
    local input={UserInputType="Touch",Position=Vector3.zero}
    button.InputBegan:Fire(input);service.InputEnded:Fire(input);assert(holder.Visible)
    advance(0.3);button.InputBegan:Fire(input);service.InputEnded:Fire(input);assert(not holder.Visible)
end)
-- INSERT_MOUSE_SCOPE
local function setupWeaponCaller()
    local tool={FindFirstChild=function(_,name) if name=="Handle" then return {} end end}
    LocalPlayer.Character={FindFirstChildOfClass=function(_,class) if class=="Tool" then return tool end end}
    return {IsDescendantOf=function() return true end},{IsDescendantOf=function() return false end}
end
test("Auto leaves global mouse coordinates untouched",function()
    local weapon=setupWeaponCaller();Static.Tech.Enabled=true;Static.Tech.LockType="Auto"
    assert(not StaticRuntime.canRedirectMouse(weapon))
end)
test("Index cannot redirect shop or GUI scripts",function()
    local _,shop=setupWeaponCaller();Static.Tech.LockType="Index"
    assert(not StaticRuntime.canRedirectMouse(shop) and not StaticRuntime.canRedirectMouse(nil))
end)
test("Index is restricted to the equipped weapon script",function()
    local weapon=setupWeaponCaller();Static.Tech.LockType="Index"
    assert(StaticRuntime.canRedirectMouse(weapon))
end)
test("mouse-update command on unrelated remote remains unchanged",function()
    Static.Tech.LockType="Auto";TargetPlr=makeTarget(100,10,0);advance(0.01)
    hooked({},"UpdateMousePos",Vector3.zero);assert(forwarded[3]==Vector3.zero)
end)
test("unknown weapon packet is reported without modifying it",function()
    MainEvent=remote;hooked(remote,"UnknownShot",123)
    assert(forwarded[2]=="UnknownShot" and forwarded[3]==123)
    assert(StaticRuntime.lastPacket=="UnknownShot / number")
end)
test("WalkSpeed reapplies after a local property reset",function()
    local _,humanoid=setupMovement();Static.Tech.WalkSpeed=32
    StaticRuntime.setWalkSpeed(true);humanoid.WalkSpeed=18
    StaticRuntime.updateWalkSpeed(0.1);near(humanoid.WalkSpeed,32)
    StaticRuntime.setWalkSpeed(false)
end)
test("disabled WalkSpeed does not fight other speed updates",function()
    local _,humanoid=setupMovement();StaticRuntime.setWalkSpeed(false);humanoid.WalkSpeed=20
    StaticRuntime.updateWalkSpeed(0.2);near(humanoid.WalkSpeed,20)
end)
test("hidden menu disables the entire UI root",function()
    local button,_,holder,_,root=setupMenu()
    assert(not holder.Visible and not root.Enabled)
    button.MouseButton1Click:Fire();assert(root.Enabled)
    advance(0.3);button.MouseButton1Click:Fire();assert(not root.Enabled)
end)
print(tostring(count).." regression checks passed")
