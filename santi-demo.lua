--[[
	SantiUI v0.2.0 · dev · 72a806f · 2026-12-01
	https://github.com/MaGiXxScripter0/santihub-ui — исходники в santi/, лицензия MIT
]]
type Getter__DARKLUA_TYPE_a=(token:string)->Color3

type Binding__DARKLUA_TYPE_b=string|((Getter__DARKLUA_TYPE_a)->any)

type Props__DARKLUA_TYPE_c={[string]:any}

type RowOptions__DARKLUA_TYPE_d={
Stacked:boolean?,
Icon:any?,
Interactive:boolean?,
}

type Item__DARKLUA_TYPE_e={Title:string,Desc:string?,Icon:any?,Locked:boolean?}

type MenuOptions__DARKLUA_TYPE_f={
Items:{Item__DARKLUA_TYPE_e},
Multi:boolean?,
Selected:{[string]:boolean},
Search:boolean?,
Width:number?,
OnPick:(title:string)->(),
OnClear:(()->())?,
OnClose:(()->())?,
}

type ButtonConfig__DARKLUA_TYPE_g={
Title:string,
Variant:string?,
Icon:any?,
Callback:(()->())?,
Height:number?,
TextSize:number?,
}

type Options__DARKLUA_TYPE_h={
Title:string,
Color:Color3,
Transparency:number?,
OnApply:(Color3,number?)->(),
}local a={cache={}::any}do do local function __modImpl()









local b={}

local c={}
c.__index=c
c.ClassName="Object"

function c.init(d,...)end

function c.IsA(d,e:string):boolean
local f=getmetatable(d)
while f do
if f.ClassName==e then
return true
end
f=f.super
end
return false
end

function c.new(...)
local d=setmetatable({},c)
d:init(...)
return d
end

b.Object=c


function b.extend(d:any?,e:string):any
local f=d or c
local g={}
g.__index=g
g.ClassName=e
g.super=f
setmetatable(g,{__index=f})

function g.new(...)
local h=setmetatable({},g)
h:init(...)
return h
end

return g
end

return b end function a.a():typeof(__modImpl())local b=a.cache.a if not b then b={c=__modImpl()}a.cache.a=b end return b.c end end do local function __modImpl()



local b=a.a()

local c=b.extend(nil,"Connection")

function c.init(d,e,f)
d._signal=e
d._handler=f
d.Connected=true
end

function c.Disconnect(d)
if not d.Connected then
return
end
d.Connected=false
local e=d._signal._handlers
local f=table.find(e,d)
if f then
table.remove(e,f)
end
end

c.Destroy=c.Disconnect

local d=b.extend(nil,"Signal")

function d.init(e)
e._handlers={}
end

function d.Connect(e,f:(...any)->())
local g=c.new(e,f)
table.insert(e._handlers,g)
return g
end

function d.Once(e,f:(...any)->())
local g
g=e:Connect(function(...)
g:Disconnect()
f(...)
end)
return g
end

function d.Fire(e,...)
for f,g in table.clone(e._handlers)do
if g.Connected then
task.spawn(g._handler,...)
end
end
end

function d.Wait(e)
local f=coroutine.running()
e:Once(function(...)
task.spawn(f,...)
end)
return coroutine.yield()
end

function d.DisconnectAll(e)
for f,g in table.clone(e._handlers)do
g:Disconnect()
end
end

d.Destroy=d.DisconnectAll

return d end function a.b():typeof(__modImpl())local b=a.cache.b if not b then b={c=__modImpl()}a.cache.b=b end return b.c end end do local function __modImpl()


local b={}

b.FontFamily="rbxasset://fonts/families/BuilderSans.json"

function b.Font(c:Enum.FontWeight?):Font
return Font.new(b.FontFamily,c or Enum.FontWeight.Regular)
end

b.Weight={
Regular=Enum.FontWeight.Regular,
Medium=Enum.FontWeight.Medium,
SemiBold=Enum.FontWeight.SemiBold,
Bold=Enum.FontWeight.Bold,
}


b.Text={
Caption=11,
Small=12,
Body=13,
Large=14,
Card=15,
Brand=16,
Dialog=17,
Heading=20,
Page=24,
}


b.Radius={
Small=5,
Key=7,
Field=8,
Option=8,
Row=10,
Toast=13,
Card=16,
Dialog=18,
Window=20,
KeyWindow=22,
Pill=999,
}


b.Alpha={
Outline=0.91,
CardOutline=0.93,
Divider=0.94,
Field=0.97,
Hover=0.96,
Selected=0.94,
Track=0.9,
TrackOff=0.88,
Glow=0.8,
Shine=0.95,
Overlay=0.38,
Scrollbar=0.85,
}


b.Size={
Row=40,
RowPad=9,
Field=32,
Control=28,
Button=34,
IconButton=32,
Tab=30,
Toggle=Vector2.new(34,20),
Knob=16,
Checkbox=18,
Thumb=14,
Track=4,
Progress=6,
Icon=15,
Header=52,
StatusBar=40,
SidebarWidth=212,
CardPadding=14,
Gap=12,
ResizeEdge=12,
ResizeCorner=18,
}


b.Motion={
Hover=TweenInfo.new(0.12,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),
Switch=TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
Open=TweenInfo.new(0.35,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
Theme=TweenInfo.new(0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),

WindowIn=TweenInfo.new(0.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out,0,false,0),
WindowFade=TweenInfo.new(0.24,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),
WindowOut=TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.In),
Maximize=TweenInfo.new(0.38,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),

Slide=TweenInfo.new(0.32,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),

Collapse=TweenInfo.new(0.26,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),

Press=TweenInfo.new(0.08,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),
Release=TweenInfo.new(0.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out),

Pop=TweenInfo.new(0.22,Enum.EasingStyle.Back,Enum.EasingDirection.Out),
}


b.ShadowImage="rbxassetid://8992230677"
b.ShadowSlice=Rect.new(99,99,99,99)

return b end function a.c():typeof(__modImpl())local b=a.cache.c if not b then b={c=__modImpl()}a.cache.c=b end return b.c end end do local function __modImpl()



return{
Name="Santi",


Window=Color3.fromHex"#0f1012",
Sidebar=Color3.fromHex"#0c0c0e",
SidebarDeep=Color3.fromHex"#09090b",
Card=Color3.fromHex"#111113",
Surface=Color3.fromHex"#18181c",
SurfaceHigh=Color3.fromHex"#26272c",
Field=Color3.fromHex"#ffffff",
Outline=Color3.fromHex"#ffffff",
Overlay=Color3.fromHex"#000000",
Shadow=Color3.fromHex"#000000",


Text=Color3.fromHex"#f5f6f7",
TextSoft=Color3.fromHex"#c9ccd2",
TextMuted=Color3.fromHex"#8b8f97",
TextDisabled=Color3.fromHex"#5f636b",
Icon=Color3.fromHex"#a3a7ae",


Accent=Color3.fromHex"#3360ff",
AccentText=Color3.fromHex"#8fa8ff",
Accent2=Color3.fromHex"#5ec8ff",
Success=Color3.fromHex"#3fd49a",
Warning=Color3.fromHex"#f2b84b",
Danger=Color3.fromHex"#ff7a7a",
DangerText=Color3.fromHex"#1a0b0b",


TabActive=Color3.fromHex"#ededef",
TabActiveText=Color3.fromHex"#0b0c0e",
NavActive=Color3.fromHex"#18181c",
Primary=Color3.fromHex"#ffffff",
PrimaryEnd=Color3.fromHex"#e4e4e7",
PrimaryText=Color3.fromHex"#0a0a0b",
Knob=Color3.fromHex"#ffffff",
}end function a.d():typeof(__modImpl())local b=a.cache.d if not b then b={c=__modImpl()}a.cache.d=b end return b.c end end do local function __modImpl()



local b=a.b()
local c=a.c()
local d=a.d()

local e=game:GetService"TweenService"




local f={}

f.Themes={Santi=d}::{[string]:{[string]:any}}
f.Current=d
f.Changed=b.new()


local g:{[Instance]:{[string]:Binding__DARKLUA_TYPE_b}}=setmetatable({},{__mode="k"})::any


function f.Color(h:string):Color3
local i=f.Current[h]
if i==nil then
i=d[h]
end
if typeof(i)=="Color3"then
return i
end
return Color3.fromRGB(255,0,255)
end

local function resolve(h:Binding__DARKLUA_TYPE_b):any
if typeof(h)=="function"then
return h(f.Color)
end
return f.Color(h::string)
end


function f.Bind(h:Instance,i:{[string]:Binding__DARKLUA_TYPE_b})
local j=g[h]
if not j then
j={}
g[h]=j
end
for k,l in i do
j[k]=l
;(h::any)[k]=resolve(l)
end
end


function f.Rebind(h:Instance,i:string,j:Binding__DARKLUA_TYPE_b,k:TweenInfo?)
local l=g[h]
if not l then
l={}
g[h]=l
end
l[i]=j
local m=resolve(j)
if k and typeof(m)=="Color3"then
e:Create(h,k,{[i]=m}):Play()
else
(h::any)[i]=m
end
end

function f.Unbind(h:Instance,i:string?)
if i then
local j=g[h]
if j then
j[i]=nil
end
else
g[h]=nil
end
end


function f.Add(h:{[string]:any})
assert(typeof(h.Name)=="string","Theme.Add: у темы должно быть поле Name")
f.Themes[h.Name]=h
return h
end

function f.Set(h:string):boolean
local i=f.Themes[h]
if not i then
warn("[SantiUI] нет темы",h)
return false
end
f.Current=i
for j,k in g do
if j.Parent==nil then
continue
end
local l={}
for m,n in k do
local o=resolve(n)
if typeof(o)=="Color3"then
l[m]=o
else
(j::any)[m]=o
end
end
if next(l)then
e:Create(j,c.Motion.Theme,l):Play()
end
end
f.Changed:Fire(h)
return true
end

function f.Get():string
return f.Current.Name
end

function f.List():{string}
local h={}
for i in f.Themes do
table.insert(h,i)
end
table.sort(h)
return h
end

return f end function a.e():typeof(__modImpl())local b=a.cache.e if not b then b={c=__modImpl()}a.cache.e=b end return b.c end end do local function __modImpl()


local b=(cloneref or clonereference or function(b)
return b
end)::(Instance)->Instance

local c={}

local function service(d:string):any
return b(game:GetService(d))
end

c.Players=service"Players"
c.UserInputService=service"UserInputService"
c.TweenService=service"TweenService"
c.RunService=service"RunService"
c.TextService=service"TextService"
c.GuiService=service"GuiService"
c.CoreGui=service"CoreGui"


function c.GuiParent():Instance
local d,e=pcall(function()
return(gethui::any)()
end)
if d and typeof(e)=="Instance"then
return e
end
local f=pcall(function()
return c.CoreGui:GetChildren()
end)
if f then
return c.CoreGui
end
local g=c.Players.LocalPlayer
return g:WaitForChild"PlayerGui"
end


function c.ExecutorName():string?
local d,e=pcall(function()
return(identifyexecutor::any)()
end)
if d and typeof(e)=="string"then
return e
end
return nil
end

function c.IsTouch():boolean
local d=c.UserInputService
return d.TouchEnabled and not d.KeyboardEnabled
end

return c end function a.f():typeof(__modImpl())local b=a.cache.f if not b then b={c=__modImpl()}a.cache.f=b end return b.c end end do local function __modImpl()







local b=a.e()
local c=a.c()
local d=a.f()

local e={}



function e.New(f:string,g:Props__DARKLUA_TYPE_c?,h:{Instance}?):any
local i=Instance.new(f)
local j
if g then
for k,l in g do
if k=="Theme"then
continue
elseif k=="Parent"then
j=l
else
(i::any)[k]=l
end
end
if g.Theme then
b.Bind(i,g.Theme)
end
end
if h then
for k,l in h do
l.Parent=i
end
end
if j then
i.Parent=j
end
return i
end


function e.Frame(f:Props__DARKLUA_TYPE_c?,g:{Instance}?):Frame
local h:Props__DARKLUA_TYPE_c={BackgroundTransparency=1,BorderSizePixel=0}
for i,j in f or{}do
h[i]=j
end
return e.New("Frame",h,g)
end


function e.Text(f:Props__DARKLUA_TYPE_c?,g:{Instance}?):TextLabel
local h:Props__DARKLUA_TYPE_c={
BackgroundTransparency=1,
BorderSizePixel=0,
FontFace=c.Font(),
TextSize=c.Text.Body,
TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Center,
TextTruncate=Enum.TextTruncate.None,
AutoLocalize=false,
Theme={TextColor3="Text"},
}
for i,j in f or{}do
h[i]=j
end
return e.New("TextLabel",h,g)
end


function e.Hitbox(f:Props__DARKLUA_TYPE_c?):TextButton
local g:Props__DARKLUA_TYPE_c={
BackgroundTransparency=1,
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
Size=UDim2.fromScale(1,1),
ZIndex=5,
}
for h,i in f or{}do
g[h]=i
end
return e.New("TextButton",g)
end

function e.Corner(f:number):UICorner
return e.New("UICorner",{CornerRadius=UDim.new(0,f)})
end

function e.Stroke(f:string?,g:number?,h:number?):UIStroke
return e.New("UIStroke",{
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
Thickness=h or 1,
Transparency=g or c.Alpha.Outline,
Theme={Color=f or"Outline"},
})
end

function e.Padding(f:number,g:number?,h:number?,i:number?):UIPadding
local j=g or f
return e.New("UIPadding",{
PaddingTop=UDim.new(0,f),
PaddingRight=UDim.new(0,j),
PaddingBottom=UDim.new(0,h or f),
PaddingLeft=UDim.new(0,i or j),
})
end

function e.List(f:Enum.FillDirection?,g:number?,h:Props__DARKLUA_TYPE_c?):UIListLayout
local i:Props__DARKLUA_TYPE_c={
FillDirection=f or Enum.FillDirection.Vertical,
Padding=UDim.new(0,g or 0),
SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Top,
}
for j,k in h or{}do
i[j]=k
end
return e.New("UIListLayout",i)
end


function e.Gradient(f:Props__DARKLUA_TYPE_c?):UIGradient
return e.New("UIGradient",f)
end


function e.Shadow(f:number,g:number?,h:number?):ImageLabel
return e.New("ImageLabel",{
Name="Shadow",
BackgroundTransparency=1,
Image=c.ShadowImage,
ScaleType=Enum.ScaleType.Slice,
SliceCenter=c.ShadowSlice,
ImageTransparency=g or 0.55,
Size=UDim2.new(1,f*2,1,f*2),
Position=UDim2.fromOffset(-f,-f),
ZIndex=h or 0,
Theme={ImageColor3="Shadow"},
})
end



function e.Glow(f:Props__DARKLUA_TYPE_c?):ImageLabel
local g:Props__DARKLUA_TYPE_c={
Name="Glow",
BackgroundTransparency=1,
Image=c.ShadowImage,
ScaleType=Enum.ScaleType.Slice,
SliceCenter=c.ShadowSlice,
ImageTransparency=c.Alpha.Glow,
ZIndex=0,
Theme={ImageColor3="Accent"},
}
for h,i in f or{}do
g[h]=i
end
return e.New("ImageLabel",g)
end

function e.Tween(f:Instance,g:Props__DARKLUA_TYPE_c,h:TweenInfo?):Tween
local i=d.TweenService:Create(f,h or c.Motion.Switch,g)
i:Play()
return i
end



function e.Press(f:GuiButton,g:number?,h:GuiObject?):UIScale
local i=h or f
local j=i:FindFirstChild"PressScale"::UIScale?
if not j then
j=e.New("UIScale",{Name="PressScale",Parent=i})
end
local k=1-(g or 0.05)
local function up()
e.Tween(j::UIScale,{Scale=1},c.Motion.Release)
end
f.MouseButton1Down:Connect(function()
e.Tween(j::UIScale,{Scale=k},c.Motion.Press)
end)
f.MouseButton1Up:Connect(up)
f.MouseLeave:Connect(up)
return j::UIScale
end



function e.GradientGlow(f:Props__DARKLUA_TYPE_c,g:number,h:boolean?):Frame
local i:Props__DARKLUA_TYPE_c={
Name="Glow",
BorderSizePixel=0,
BackgroundTransparency=0,
ZIndex=0,
Theme={BackgroundColor3="Accent"},
}
for j,k in f do
i[j]=k
end
local j=e.New("Frame",i)

local k={
NumberSequenceKeypoint.new(0,g),
NumberSequenceKeypoint.new(0.35,g+(1-g)*0.55),
NumberSequenceKeypoint.new(0.7,g+(1-g)*0.9),
NumberSequenceKeypoint.new(1,1),
}
e.New("UIGradient",{
Rotation=if h then 270 else 90,
Transparency=NumberSequence.new(k),
Parent=j,
})
return j
end


function e.TextWidth(f:string,g:number,h:Enum.FontWeight?):number
local i=Instance.new"GetTextBoundsParams"
i.Text=f
i.Size=g
i.Font=c.Font(h)
i.Width=math.huge
local j,k=pcall(function()
return d.TextService:GetTextBoundsAsync(i)
end)
if j then
return math.ceil(k.X)
end
return#f*g*0.55
end

return e end function a.g():typeof(__modImpl())local b=a.cache.g if not b then b={c=__modImpl()}a.cache.g=b end return b.c end end do local function __modImpl()



return{
["a-arrow-down"]="rbxassetid://92867583610071",
["a-arrow-up"]="rbxassetid://132318504999733",
["a-large-small"]="rbxassetid://111491496660216",accessibility=
"rbxassetid://114029945302017",activity=
"rbxassetid://94212016861936",
["air-vent"]="rbxassetid://81517226012329",airplay=
"rbxassetid://115020759309179",
["alarm-clock-check"]="rbxassetid://76437352099157",
["alarm-clock-minus"]="rbxassetid://77364179863205",
["alarm-clock-off"]="rbxassetid://97904885874823",
["alarm-clock-plus"]="rbxassetid://80468822979214",
["alarm-clock"]="rbxassetid://126259032907535",
["alarm-smoke"]="rbxassetid://96965448419685",album=
"rbxassetid://127358331163602",
["align-center-horizontal"]="rbxassetid://81570549209434",
["align-center-vertical"]="rbxassetid://118470463752466",
["align-end-horizontal"]="rbxassetid://139502909745427",
["align-end-vertical"]="rbxassetid://96528869059554",
["align-horizontal-distribute-center"]="rbxassetid://97220086126656",
["align-horizontal-distribute-end"]="rbxassetid://106128590702022",
["align-horizontal-distribute-start"]="rbxassetid://76074660002997",
["align-horizontal-justify-center"]="rbxassetid://75732302772427",
["align-horizontal-justify-end"]="rbxassetid://129167626402283",
["align-horizontal-justify-start"]="rbxassetid://130161830325281",
["align-horizontal-space-around"]="rbxassetid://91646106782950",
["align-horizontal-space-between"]="rbxassetid://103886093046990",
["align-start-horizontal"]="rbxassetid://125674804697729",
["align-start-vertical"]="rbxassetid://105020230154823",
["align-vertical-distribute-center"]="rbxassetid://93791183635525",
["align-vertical-distribute-end"]="rbxassetid://139354223511433",
["align-vertical-distribute-start"]="rbxassetid://74961997822126",
["align-vertical-justify-center"]="rbxassetid://134754696166569",
["align-vertical-justify-end"]="rbxassetid://92569381441969",
["align-vertical-justify-start"]="rbxassetid://99692844572718",
["align-vertical-space-around"]="rbxassetid://96206012459190",
["align-vertical-space-between"]="rbxassetid://124998077349706",ambulance=
"rbxassetid://78599995190651",ampersand=
"rbxassetid://75272915739209",ampersands=
"rbxassetid://126947193455996",amphora=
"rbxassetid://137370389604364",anchor=
"rbxassetid://92181172123618",angry=
"rbxassetid://74237056000103",annoyed=
"rbxassetid://80064369052011",antenna=
"rbxassetid://99628923540956",anvil=
"rbxassetid://100203029845919",aperture=
"rbxassetid://83396154449972",
["app-window-mac"]="rbxassetid://79587216113811",
["app-window"]="rbxassetid://93142176757189",apple=
"rbxassetid://104349242902442",
["archive-restore"]="rbxassetid://78956681942188",
["archive-x"]="rbxassetid://75830115088395",archive=
"rbxassetid://122180020814574",armchair=
"rbxassetid://105384358373973",
["arrow-big-down-dash"]="rbxassetid://137987229582002",
["arrow-big-down"]="rbxassetid://81081164158885",
["arrow-big-left-dash"]="rbxassetid://97827621354677",
["arrow-big-left"]="rbxassetid://85973092492641",
["arrow-big-right-dash"]="rbxassetid://117825834972403",
["arrow-big-right"]="rbxassetid://82960676755590",
["arrow-big-up-dash"]="rbxassetid://99260194327483",
["arrow-big-up"]="rbxassetid://93136954756149",
["arrow-down-0-1"]="rbxassetid://120961896217875",
["arrow-down-1-0"]="rbxassetid://93474255891850",
["arrow-down-a-z"]="rbxassetid://99554596207900",
["arrow-down-from-line"]="rbxassetid://132045845807798",
["arrow-down-left"]="rbxassetid://102899325237364",
["arrow-down-narrow-wide"]="rbxassetid://129105261655061",
["arrow-down-right"]="rbxassetid://123109928624974",
["arrow-down-to-dot"]="rbxassetid://101675355931221",
["arrow-down-to-line"]="rbxassetid://87050478931254",
["arrow-down-up"]="rbxassetid://85780258549577",
["arrow-down-wide-narrow"]="rbxassetid://88461733425991",
["arrow-down-z-a"]="rbxassetid://76115279362232",
["arrow-down"]="rbxassetid://98764963621439",
["arrow-left-from-line"]="rbxassetid://87857914437603",
["arrow-left-right"]="rbxassetid://131324733048447",
["arrow-left-to-line"]="rbxassetid://118645136026970",
["arrow-left"]="rbxassetid://102531941843733",
["arrow-right-from-line"]="rbxassetid://74073639809355",
["arrow-right-left"]="rbxassetid://77015754304300",
["arrow-right-to-line"]="rbxassetid://78632510329852",
["arrow-right"]="rbxassetid://113692007244654",
["arrow-up-0-1"]="rbxassetid://105257823943016",
["arrow-up-1-0"]="rbxassetid://134175521693798",
["arrow-up-a-z"]="rbxassetid://77763416595160",
["arrow-up-down"]="rbxassetid://81019887641527",
["arrow-up-from-dot"]="rbxassetid://124408496673275",
["arrow-up-from-line"]="rbxassetid://95777664626453",
["arrow-up-left"]="rbxassetid://123490598231261",
["arrow-up-narrow-wide"]="rbxassetid://73006024672636",
["arrow-up-right"]="rbxassetid://129280608535523",
["arrow-up-to-line"]="rbxassetid://108818207813537",
["arrow-up-wide-narrow"]="rbxassetid://87437426951568",
["arrow-up-z-a"]="rbxassetid://107546173611884",
["arrow-up"]="rbxassetid://89282378235317",
["arrows-up-from-line"]="rbxassetid://133710016938621",asterisk=
"rbxassetid://88552752106723",
["at-sign"]="rbxassetid://79059152889146",atom=
"rbxassetid://73167696981648",
["audio-lines"]="rbxassetid://70930641819242",
["audio-waveform"]="rbxassetid://86462036665209",award=
"rbxassetid://132740088158419",axe=
"rbxassetid://132405197863294",
["axis-3d"]="rbxassetid://122438676546804",baby=
"rbxassetid://93472926933440",backpack=
"rbxassetid://140420225386018",
["badge-alert"]="rbxassetid://101829200081951",
["badge-cent"]="rbxassetid://133345018873154",
["badge-check"]="rbxassetid://76078495178149",
["badge-dollar-sign"]="rbxassetid://127139803581141",
["badge-euro"]="rbxassetid://120016477674659",
["badge-indian-rupee"]="rbxassetid://75659682309981",
["badge-info"]="rbxassetid://131995373201472",
["badge-japanese-yen"]="rbxassetid://99081574588615",
["badge-minus"]="rbxassetid://140321561183881",
["badge-percent"]="rbxassetid://121359224294885",
["badge-plus"]="rbxassetid://100325578561866",
["badge-pound-sterling"]="rbxassetid://119688217279444",
["badge-question-mark"]="rbxassetid://121464963737502",
["badge-russian-ruble"]="rbxassetid://108839463659864",
["badge-swiss-franc"]="rbxassetid://91447608372740",
["badge-turkish-lira"]="rbxassetid://137839965873529",
["badge-x"]="rbxassetid://122931434733842",badge=
"rbxassetid://116620312917084",
["baggage-claim"]="rbxassetid://86922213051957",ban=
"rbxassetid://90767043015246",banana=
"rbxassetid://140713420056179",bandage=
"rbxassetid://129660129590770",
["banknote-arrow-down"]="rbxassetid://139366449345199",
["banknote-arrow-up"]="rbxassetid://133758343082529",
["banknote-x"]="rbxassetid://95348701438065",banknote=
"rbxassetid://104840231536668",barcode=
"rbxassetid://118473018143689",barrel=
"rbxassetid://130647115622774",baseline=
"rbxassetid://124677132511270",bath=
"rbxassetid://76031400297942",
["battery-charging"]="rbxassetid://80139357470047",
["battery-full"]="rbxassetid://70906718268972",
["battery-low"]="rbxassetid://139659256984314",
["battery-medium"]="rbxassetid://105934079398915",
["battery-plus"]="rbxassetid://91931341486966",
["battery-warning"]="rbxassetid://115230083817257",battery=
"rbxassetid://70765800346189",beaker=
"rbxassetid://80902539995520",
["bean-off"]="rbxassetid://98164436608714",bean=
"rbxassetid://89491967076869",
["bed-double"]="rbxassetid://73820193212911",
["bed-single"]="rbxassetid://113423940880634",bed=
"rbxassetid://97726529032925",beef=
"rbxassetid://105850162318915",
["beer-off"]="rbxassetid://120333134736361",beer=
"rbxassetid://116404978807744",
["bell-dot"]="rbxassetid://93161277118810",
["bell-electric"]="rbxassetid://100277767266983",
["bell-minus"]="rbxassetid://126334890449727",
["bell-off"]="rbxassetid://78560046118930",
["bell-plus"]="rbxassetid://77014333795836",
["bell-ring"]="rbxassetid://94612128913941",bell=
"rbxassetid://97392696311902",
["between-horizontal-end"]="rbxassetid://81602774794322",
["between-horizontal-start"]="rbxassetid://76112384929846",
["between-vertical-end"]="rbxassetid://72817612571631",
["between-vertical-start"]="rbxassetid://85278312190301",
["biceps-flexed"]="rbxassetid://82004462003936",bike=
"rbxassetid://102930322246035",binary=
"rbxassetid://91751953950088",binoculars=
"rbxassetid://101460003267896",biohazard=
"rbxassetid://95956532900432",bird=
"rbxassetid://132284145117371",birdhouse=
"rbxassetid://83999157401433",bitcoin=
"rbxassetid://95459240442938",blend=
"rbxassetid://111679612185257",blinds=
"rbxassetid://71164165283925",blocks=
"rbxassetid://72212693357737",
["bluetooth-connected"]="rbxassetid://96315134002985",
["bluetooth-off"]="rbxassetid://80600044218117",
["bluetooth-searching"]="rbxassetid://100673019606426",bluetooth=
"rbxassetid://90506573139443",bold=
"rbxassetid://116141470019166",bolt=
"rbxassetid://102881251417484",bomb=
"rbxassetid://139223800924636",bone=
"rbxassetid://111242153474115",
["book-a"]="rbxassetid://104067275658465",
["book-alert"]="rbxassetid://124159928044853",
["book-audio"]="rbxassetid://109208148317037",
["book-check"]="rbxassetid://115999656081696",
["book-copy"]="rbxassetid://108543407492005",
["book-dashed"]="rbxassetid://127430784795958",
["book-down"]="rbxassetid://101011730128222",
["book-headphones"]="rbxassetid://108670200799574",
["book-heart"]="rbxassetid://112788845135284",
["book-image"]="rbxassetid://80808285757226",
["book-key"]="rbxassetid://116024426170705",
["book-lock"]="rbxassetid://118765061220571",
["book-marked"]="rbxassetid://73211024251780",
["book-minus"]="rbxassetid://112724962046282",
["book-open-check"]="rbxassetid://130848362492667",
["book-open-text"]="rbxassetid://100629528672195",
["book-open"]="rbxassetid://129845326810392",
["book-plus"]="rbxassetid://140267785051233",
["book-text"]="rbxassetid://94011772484232",
["book-type"]="rbxassetid://97817304725443",
["book-up-2"]="rbxassetid://130161620853665",
["book-up"]="rbxassetid://98640174079190",
["book-user"]="rbxassetid://128489189240523",
["book-x"]="rbxassetid://118754548186537",book=
"rbxassetid://125383279695672",
["bookmark-check"]="rbxassetid://93940443347986",
["bookmark-minus"]="rbxassetid://96807096039910",
["bookmark-plus"]="rbxassetid://121469724491615",
["bookmark-x"]="rbxassetid://112272342584706",bookmark=
"rbxassetid://121093149326239",
["boom-box"]="rbxassetid://99901322535868",
["bot-message-square"]="rbxassetid://96145330292478",
["bot-off"]="rbxassetid://140417690560013",bot=
"rbxassetid://80451686744860",
["bottle-wine"]="rbxassetid://131675403196921",
["bow-arrow"]="rbxassetid://124089655150375",box=
"rbxassetid://101768155599700",boxes=
"rbxassetid://136372617578355",braces=
"rbxassetid://117761094704041",brackets=
"rbxassetid://74368995728099",
["brain-circuit"]="rbxassetid://70547962410202",
["brain-cog"]="rbxassetid://132039205501538",brain=
"rbxassetid://92424107303177",
["brick-wall-fire"]="rbxassetid://92980588705520",
["brick-wall-shield"]="rbxassetid://75954432775071",
["brick-wall"]="rbxassetid://112878522258821",
["briefcase-business"]="rbxassetid://129135125207283",
["briefcase-conveyor-belt"]="rbxassetid://108665725653714",
["briefcase-medical"]="rbxassetid://119917756334087",briefcase=
"rbxassetid://96754188164225",
["bring-to-front"]="rbxassetid://132975903553748",
["brush-cleaning"]="rbxassetid://71728977448805",brush=
"rbxassetid://127035535799640",bubbles=
"rbxassetid://106183424168227",
["bug-off"]="rbxassetid://88020025049245",
["bug-play"]="rbxassetid://80107955888092",bug=
"rbxassetid://83626408925438",
["building-2"]="rbxassetid://77873775611951",building=
"rbxassetid://110616258983082",
["bus-front"]="rbxassetid://89863432456045",bus=
"rbxassetid://133798469717463",
["cable-car"]="rbxassetid://128643682205596",cable=
"rbxassetid://128449944504901",
["cake-slice"]="rbxassetid://136769828413242",cake=
"rbxassetid://103131590503275",calculator=
"rbxassetid://74915716529646",
["calendar-1"]="rbxassetid://98458364171044",
["calendar-arrow-down"]="rbxassetid://108415736543437",
["calendar-arrow-up"]="rbxassetid://70574654109118",
["calendar-check-2"]="rbxassetid://120231170248276",
["calendar-check"]="rbxassetid://71551019465748",
["calendar-clock"]="rbxassetid://119132152594595",
["calendar-cog"]="rbxassetid://122402172360287",
["calendar-days"]="rbxassetid://99072017568595",
["calendar-fold"]="rbxassetid://117368871270394",
["calendar-heart"]="rbxassetid://88839008103676",
["calendar-minus-2"]="rbxassetid://98846170279891",
["calendar-minus"]="rbxassetid://137354318924383",
["calendar-off"]="rbxassetid://109726151749217",
["calendar-plus-2"]="rbxassetid://112264562093883",
["calendar-plus"]="rbxassetid://125266115249843",
["calendar-range"]="rbxassetid://103641849247576",
["calendar-search"]="rbxassetid://92010083223634",
["calendar-sync"]="rbxassetid://78082218499697",
["calendar-x-2"]="rbxassetid://107518051061147",
["calendar-x"]="rbxassetid://106703374806500",calendar=
"rbxassetid://114792700814035",
["camera-off"]="rbxassetid://81057636835256",camera=
"rbxassetid://79950339943067",
["candy-cane"]="rbxassetid://71689468772492",
["candy-off"]="rbxassetid://110232752314832",candy=
"rbxassetid://107812129154678",cannabis=
"rbxassetid://98792006538601",
["captions-off"]="rbxassetid://105223545364193",captions=
"rbxassetid://104960225031445",
["car-front"]="rbxassetid://87380942739063",
["car-taxi-front"]="rbxassetid://122455403384057",car=
"rbxassetid://121065933462582",caravan=
"rbxassetid://120070979471783",
["card-sim"]="rbxassetid://134490550095771",carrot=
"rbxassetid://119118221444304",
["case-lower"]="rbxassetid://129303130603241",
["case-sensitive"]="rbxassetid://125410273293056",
["case-upper"]="rbxassetid://111633433531325",
["cassette-tape"]="rbxassetid://137065788934157",cast=
"rbxassetid://98202245922071",castle=
"rbxassetid://119275077187784",cat=
"rbxassetid://124252153404931",cctv=
"rbxassetid://99979894766624",
["chart-area"]="rbxassetid://123446436762366",
["chart-bar-big"]="rbxassetid://72336824986044",
["chart-bar-decreasing"]="rbxassetid://107217459044963",
["chart-bar-increasing"]="rbxassetid://88268905998571",
["chart-bar-stacked"]="rbxassetid://98478751113024",
["chart-bar"]="rbxassetid://105389816384108",
["chart-candlestick"]="rbxassetid://125676898615697",
["chart-column-big"]="rbxassetid://98598733210787",
["chart-column-decreasing"]="rbxassetid://73586137373563",
["chart-column-increasing"]="rbxassetid://120421615068601",
["chart-column-stacked"]="rbxassetid://86031449675105",
["chart-column"]="rbxassetid://97915995538580",
["chart-gantt"]="rbxassetid://88811660555940",
["chart-line"]="rbxassetid://101833156055618",
["chart-network"]="rbxassetid://104027882693561",
["chart-no-axes-column-decreasing"]="rbxassetid://123371717192542",
["chart-no-axes-column-increasing"]="rbxassetid://140383830943049",
["chart-no-axes-column"]="rbxassetid://94078751170351",
["chart-no-axes-combined"]="rbxassetid://121424233161912",
["chart-no-axes-gantt"]="rbxassetid://131936541106368",
["chart-pie"]="rbxassetid://113412261630136",
["chart-scatter"]="rbxassetid://108217585014571",
["chart-spline"]="rbxassetid://90307460742494",
["check-check"]="rbxassetid://95183312173858",
["check-line"]="rbxassetid://115122343485290",check=
"rbxassetid://93898873302694",
["chef-hat"]="rbxassetid://121744015002573",cherry=
"rbxassetid://139519182403183",
["chess-bishop"]="rbxassetid://121701705580238",
["chess-king"]="rbxassetid://90885687223462",
["chess-knight"]="rbxassetid://96467707042169",
["chess-pawn"]="rbxassetid://111318574652751",
["chess-queen"]="rbxassetid://98304702099749",
["chess-rook"]="rbxassetid://76223925830262",
["chevron-down"]="rbxassetid://134243273101015",
["chevron-first"]="rbxassetid://105243363790238",
["chevron-last"]="rbxassetid://89268452603731",
["chevron-left"]="rbxassetid://73780377692148",
["chevron-right"]="rbxassetid://92473583511724",
["chevron-up"]="rbxassetid://122444883127455",
["chevrons-down-up"]="rbxassetid://139404716013205",
["chevrons-down"]="rbxassetid://100524612205956",
["chevrons-left-right-ellipsis"]="rbxassetid://125035817741526",
["chevrons-left-right"]="rbxassetid://87910685945204",
["chevrons-left"]="rbxassetid://82617201744347",
["chevrons-right-left"]="rbxassetid://87149546686569",
["chevrons-right"]="rbxassetid://139121276490483",
["chevrons-up-down"]="rbxassetid://131833120209646",
["chevrons-up"]="rbxassetid://100467452364672",chromium=
"rbxassetid://128165143739006",church=
"rbxassetid://113714744350666",
["cigarette-off"]="rbxassetid://77797883078452",
["circle-alert"]="rbxassetid://83898160590116",
["circle-arrow-down"]="rbxassetid://95901860261344",
["circle-arrow-left"]="rbxassetid://102148876968988",
["circle-arrow-out-down-left"]="rbxassetid://140598097856694",
["circle-arrow-out-down-right"]="rbxassetid://119952801379305",
["circle-arrow-out-up-left"]="rbxassetid://132858212688303",
["circle-arrow-out-up-right"]="rbxassetid://81783743753173",
["circle-arrow-right"]="rbxassetid://70786767999559",
["circle-arrow-up"]="rbxassetid://84395128546494",
["circle-check-big"]="rbxassetid://93202927221730",
["circle-check"]="rbxassetid://85262178816537",
["circle-chevron-down"]="rbxassetid://137069490345718",
["circle-chevron-left"]="rbxassetid://130250009740827",
["circle-chevron-right"]="rbxassetid://125943696958495",
["circle-chevron-up"]="rbxassetid://111223574026321",
["circle-dashed"]="rbxassetid://126799443883746",
["circle-divide"]="rbxassetid://106398997754208",
["circle-dollar-sign"]="rbxassetid://91106238890387",
["circle-dot-dashed"]="rbxassetid://111451232827180",
["circle-dot"]="rbxassetid://82947033619201",
["circle-ellipsis"]="rbxassetid://91687150884779",
["circle-equal"]="rbxassetid://95133963751438",
["circle-fading-arrow-up"]="rbxassetid://104648212910336",
["circle-fading-plus"]="rbxassetid://91847890443490",
["circle-gauge"]="rbxassetid://108157549473765",
["circle-minus"]="rbxassetid://133556159576809",
["circle-off"]="rbxassetid://97923456918886",
["circle-parking-off"]="rbxassetid://128369410981252",
["circle-parking"]="rbxassetid://124034962915196",
["circle-pause"]="rbxassetid://139337739700879",
["circle-percent"]="rbxassetid://133311912860256",
["circle-play"]="rbxassetid://120408917249739",
["circle-plus"]="rbxassetid://113157136350384",
["circle-pound-sterling"]="rbxassetid://105476153083828",
["circle-power"]="rbxassetid://140676030155098",
["circle-question-mark"]="rbxassetid://97516698664325",
["circle-slash-2"]="rbxassetid://136766902186549",
["circle-slash"]="rbxassetid://125206439913049",
["circle-small"]="rbxassetid://73685402843600",
["circle-star"]="rbxassetid://120318414957104",
["circle-stop"]="rbxassetid://87400503942659",
["circle-user-round"]="rbxassetid://95489465399880",
["circle-user"]="rbxassetid://136220511671311",
["circle-x"]="rbxassetid://76821953846248",circle=
"rbxassetid://130359823580534",
["circuit-board"]="rbxassetid://107695264369312",citrus=
"rbxassetid://139018222976433",clapperboard=
"rbxassetid://132660667070200",
["clipboard-check"]="rbxassetid://92649798577170",
["clipboard-clock"]="rbxassetid://123957515687745",
["clipboard-copy"]="rbxassetid://125851897718493",
["clipboard-list"]="rbxassetid://96460215958908",
["clipboard-minus"]="rbxassetid://107968008485671",
["clipboard-paste"]="rbxassetid://74382068849983",
["clipboard-pen-line"]="rbxassetid://77711589791615",
["clipboard-pen"]="rbxassetid://75290966822953",
["clipboard-plus"]="rbxassetid://134285318675662",
["clipboard-type"]="rbxassetid://89949374318028",
["clipboard-x"]="rbxassetid://102222456890103",clipboard=
"rbxassetid://89601995828423",
["clock-1"]="rbxassetid://129363225422045",
["clock-10"]="rbxassetid://104332695855541",
["clock-11"]="rbxassetid://119023205186105",
["clock-12"]="rbxassetid://117789618723068",
["clock-2"]="rbxassetid://134710777209413",
["clock-3"]="rbxassetid://136385631189327",
["clock-4"]="rbxassetid://121808839832144",
["clock-5"]="rbxassetid://85082019959457",
["clock-6"]="rbxassetid://71009733505593",
["clock-7"]="rbxassetid://103111188546225",
["clock-8"]="rbxassetid://110059272125337",
["clock-9"]="rbxassetid://77610027126437",
["clock-alert"]="rbxassetid://97157344465162",
["clock-arrow-down"]="rbxassetid://92349314416042",
["clock-arrow-up"]="rbxassetid://111484286332629",
["clock-check"]="rbxassetid://85231630218857",
["clock-fading"]="rbxassetid://93205297285245",
["clock-plus"]="rbxassetid://93367709263150",clock=
"rbxassetid://121808839832144",
["closed-caption"]="rbxassetid://99832644030788",
["cloud-alert"]="rbxassetid://91967273658626",
["cloud-check"]="rbxassetid://97318598202432",
["cloud-cog"]="rbxassetid://96497764065749",
["cloud-download"]="rbxassetid://121435581993566",
["cloud-drizzle"]="rbxassetid://139525315752605",
["cloud-fog"]="rbxassetid://76650233148776",
["cloud-hail"]="rbxassetid://72320462748242",
["cloud-lightning"]="rbxassetid://133517088924849",
["cloud-moon-rain"]="rbxassetid://127667837827018",
["cloud-moon"]="rbxassetid://71938114737914",
["cloud-off"]="rbxassetid://131907154501444",
["cloud-rain-wind"]="rbxassetid://107414583736721",
["cloud-rain"]="rbxassetid://105547081967408",
["cloud-snow"]="rbxassetid://72307126270226",
["cloud-sun-rain"]="rbxassetid://99041604425705",
["cloud-sun"]="rbxassetid://86114208148727",
["cloud-upload"]="rbxassetid://93307473217005",cloud=
"rbxassetid://121226497050352",cloudy=
"rbxassetid://105360479023346",clover=
"rbxassetid://74925550436750",club=
"rbxassetid://108490365816628",
["code-xml"]="rbxassetid://130150477351734",code=
"rbxassetid://107380207681249",codepen=
"rbxassetid://135643965971885",codesandbox=
"rbxassetid://106911852964823",coffee=
"rbxassetid://106864403231093",cog=
"rbxassetid://116544501716299",coins=
"rbxassetid://116510979641930",
["columns-2"]="rbxassetid://113004100221850",
["columns-3-cog"]="rbxassetid://121589691981064",
["columns-3"]="rbxassetid://115223357399375",
["columns-4"]="rbxassetid://130807991968419",combine=
"rbxassetid://79908476334048",command=
"rbxassetid://93648221906330",compass=
"rbxassetid://115123411028382",component=
"rbxassetid://110027788875080",computer=
"rbxassetid://77480056459407",
["concierge-bell"]="rbxassetid://140384259310436",cone=
"rbxassetid://97759550688437",construction=
"rbxassetid://106539489968173",
["contact-round"]="rbxassetid://71907624112229",contact=
"rbxassetid://75868297719012",container=
"rbxassetid://91507237573499",contrast=
"rbxassetid://112796643981497",cookie=
"rbxassetid://73159504540002",
["cooking-pot"]="rbxassetid://94959783129799",
["copy-check"]="rbxassetid://91177247988892",
["copy-minus"]="rbxassetid://109524509933035",
["copy-plus"]="rbxassetid://113618379616952",
["copy-slash"]="rbxassetid://93805787810390",
["copy-x"]="rbxassetid://106557557978061",copy=
"rbxassetid://78979572434545",copyleft=
"rbxassetid://78559055698593",copyright=
"rbxassetid://129433635747111",
["corner-down-left"]="rbxassetid://90473561177832",
["corner-down-right"]="rbxassetid://86512767702085",
["corner-left-down"]="rbxassetid://139876989150630",
["corner-left-up"]="rbxassetid://126228268096099",
["corner-right-down"]="rbxassetid://89237035551302",
["corner-right-up"]="rbxassetid://112851237026705",
["corner-up-left"]="rbxassetid://84669279763024",
["corner-up-right"]="rbxassetid://115099889693145",cpu=
"rbxassetid://77549309870247",
["creative-commons"]="rbxassetid://90408210735312",
["credit-card"]="rbxassetid://99163352872346",croissant=
"rbxassetid://130710485559420",crop=
"rbxassetid://116344601101413",cross=
"rbxassetid://101833377863588",crosshair=
"rbxassetid://134242818164054",crown=
"rbxassetid://127843403295538",cuboid=
"rbxassetid://75618807946111",
["cup-soda"]="rbxassetid://121098640829562",currency=
"rbxassetid://90551250119972",cylinder=
"rbxassetid://90569677179169",dam=
"rbxassetid://76874486231393",
["database-backup"]="rbxassetid://103403210984699",
["database-zap"]="rbxassetid://131199921258418",database=
"rbxassetid://126791525623846",
["decimals-arrow-left"]="rbxassetid://120198500638749",
["decimals-arrow-right"]="rbxassetid://118263047146797",delete=
"rbxassetid://126279426372342",dessert=
"rbxassetid://71508133278830",diameter=
"rbxassetid://97429051503783",
["diamond-minus"]="rbxassetid://128989071438290",
["diamond-percent"]="rbxassetid://107717860105959",
["diamond-plus"]="rbxassetid://134701163723675",diamond=
"rbxassetid://105846996304890",
["dice-1"]="rbxassetid://112650149591038",
["dice-2"]="rbxassetid://112278274566793",
["dice-3"]="rbxassetid://118526270626312",
["dice-4"]="rbxassetid://113365650364004",
["dice-5"]="rbxassetid://72768312430593",
["dice-6"]="rbxassetid://85376239182543",dices=
"rbxassetid://81268120302865",diff=
"rbxassetid://135052708609715",
["disc-2"]="rbxassetid://91419420404185",
["disc-3"]="rbxassetid://135470554736048",
["disc-album"]="rbxassetid://74693460404344",disc=
"rbxassetid://101908120120777",divide=
"rbxassetid://136678191878278",
["dna-off"]="rbxassetid://89612426361540",dna=
"rbxassetid://74007982981741",dock=
"rbxassetid://121997427160252",dog=
"rbxassetid://71920105558570",
["dollar-sign"]="rbxassetid://127320961224019",donut=
"rbxassetid://72204922742657",
["door-closed-locked"]="rbxassetid://74027613267551",
["door-closed"]="rbxassetid://136249099949073",
["door-open"]="rbxassetid://91306356501736",dot=
"rbxassetid://137321056643916",download=
"rbxassetid://134814648082393",
["drafting-compass"]="rbxassetid://99701976182841",drama=
"rbxassetid://110297795801577",dribbble=
"rbxassetid://80231809663849",drill=
"rbxassetid://108644821412796",drone=
"rbxassetid://117299095794783",
["droplet-off"]="rbxassetid://119365002225172",droplet=
"rbxassetid://100597455015098",droplets=
"rbxassetid://140111846025180",drum=
"rbxassetid://136979060344890",drumstick=
"rbxassetid://104662462521709",dumbbell=
"rbxassetid://80277236776212",
["ear-off"]="rbxassetid://87421916192807",ear=
"rbxassetid://121894949934209",
["earth-lock"]="rbxassetid://88814147073745",earth=
"rbxassetid://76231597751076",eclipse=
"rbxassetid://114829622118222",
["egg-fried"]="rbxassetid://90622538210545",
["egg-off"]="rbxassetid://92288321309285",egg=
"rbxassetid://117851493400222",
["ellipsis-vertical"]="rbxassetid://117978708573781",ellipsis=
"rbxassetid://140019550645825",
["equal-approximately"]="rbxassetid://105382689698323",
["equal-not"]="rbxassetid://76864449458032",equal=
"rbxassetid://123467780715624",eraser=
"rbxassetid://133957773112410",
["ethernet-port"]="rbxassetid://75391715149314",euro=
"rbxassetid://72229646524456",
["ev-charger"]="rbxassetid://97906158859623",expand=
"rbxassetid://137492887754537",
["external-link"]="rbxassetid://129331830773832",
["eye-closed"]="rbxassetid://111063268625789",
["eye-off"]="rbxassetid://135928786788378",eye=
"rbxassetid://100033680381365",facebook=
"rbxassetid://72098528632192",factory=
"rbxassetid://102170024318039",fan=
"rbxassetid://78391400440696",
["fast-forward"]="rbxassetid://121615540167909",feather=
"rbxassetid://91872927606406",fence=
"rbxassetid://123451565578029",
["ferris-wheel"]="rbxassetid://79729205796176",figma=
"rbxassetid://134182122852301",
["file-archive"]="rbxassetid://77018106869967",
["file-axis-3d"]="rbxassetid://133912328009885",
["file-badge"]="rbxassetid://74564895394477",
["file-box"]="rbxassetid://119264004071690",
["file-braces-corner"]="rbxassetid://77253337986109",
["file-braces"]="rbxassetid://95314128621234",
["file-chart-column-increasing"]="rbxassetid://134449481172067",
["file-chart-column"]="rbxassetid://82048481252560",
["file-chart-line"]="rbxassetid://71954360551345",
["file-chart-pie"]="rbxassetid://81072193564497",
["file-check-corner"]="rbxassetid://76295552859171",
["file-check"]="rbxassetid://82604001452455",
["file-clock"]="rbxassetid://102325208830990",
["file-code-corner"]="rbxassetid://78293841184371",
["file-code"]="rbxassetid://130978036895504",
["file-cog"]="rbxassetid://101385347151368",
["file-diff"]="rbxassetid://96147216772241",
["file-digit"]="rbxassetid://89220220354580",
["file-down"]="rbxassetid://120650154178290",
["file-exclamation-point"]="rbxassetid://102821865889635",
["file-headphone"]="rbxassetid://100533735901986",
["file-heart"]="rbxassetid://132214916401696",
["file-image"]="rbxassetid://123334057511782",
["file-input"]="rbxassetid://124728604166044",
["file-key"]="rbxassetid://118790255921100",
["file-lock"]="rbxassetid://72170228691242",
["file-minus-corner"]="rbxassetid://119263271735124",
["file-minus"]="rbxassetid://111014798459222",
["file-music"]="rbxassetid://134948051536671",
["file-output"]="rbxassetid://92146832572911",
["file-pen-line"]="rbxassetid://104622936345006",
["file-pen"]="rbxassetid://79556179730240",
["file-play"]="rbxassetid://89006821567838",
["file-plus-corner"]="rbxassetid://76544604043974",
["file-plus"]="rbxassetid://78881710800060",
["file-question-mark"]="rbxassetid://127617422859576",
["file-scan"]="rbxassetid://129480105228213",
["file-search-corner"]="rbxassetid://90974165234008",
["file-search"]="rbxassetid://97780235974933",
["file-signal"]="rbxassetid://122070252538165",
["file-sliders"]="rbxassetid://85787771732439",
["file-spreadsheet"]="rbxassetid://134501869359270",
["file-stack"]="rbxassetid://138929929862605",
["file-symlink"]="rbxassetid://91865722036510",
["file-terminal"]="rbxassetid://116757454755476",
["file-text"]="rbxassetid://90496405707281",
["file-type-corner"]="rbxassetid://124902230275209",
["file-type"]="rbxassetid://115272552799361",
["file-up"]="rbxassetid://131173039312748",
["file-user"]="rbxassetid://99552018455009",
["file-video-camera"]="rbxassetid://81719056173960",
["file-volume"]="rbxassetid://111264764438958",
["file-x-corner"]="rbxassetid://87554136773609",
["file-x"]="rbxassetid://107333775515154",file=
"rbxassetid://74748492079329",files=
"rbxassetid://102806336233202",film=
"rbxassetid://120978945609706",fingerprint=
"rbxassetid://112173305232811",
["fire-extinguisher"]="rbxassetid://111643493006960",
["fish-off"]="rbxassetid://89756724887508",
["fish-symbol"]="rbxassetid://118475177681618",fish=
"rbxassetid://124360663785796",
["flag-off"]="rbxassetid://112944528856799",
["flag-triangle-left"]="rbxassetid://88045221285272",
["flag-triangle-right"]="rbxassetid://108292480304566",flag=
"rbxassetid://78183383236196",
["flame-kindling"]="rbxassetid://139728976917928",flame=
"rbxassetid://98218034436456",
["flashlight-off"]="rbxassetid://79780362871740",flashlight=
"rbxassetid://100286985600444",
["flask-conical-off"]="rbxassetid://112597970025298",
["flask-conical"]="rbxassetid://128406680901165",
["flask-round"]="rbxassetid://127508287324940",
["flip-horizontal-2"]="rbxassetid://103726993598186",
["flip-horizontal"]="rbxassetid://122937530107837",
["flip-vertical-2"]="rbxassetid://103836358956328",
["flip-vertical"]="rbxassetid://108003917346888",
["flower-2"]="rbxassetid://72934574245145",flower=
"rbxassetid://86129438272762",focus=
"rbxassetid://87493973153317",
["fold-horizontal"]="rbxassetid://92835712442240",
["fold-vertical"]="rbxassetid://108873727253656",
["folder-archive"]="rbxassetid://97312009460206",
["folder-check"]="rbxassetid://128492920904557",
["folder-clock"]="rbxassetid://111964836738545",
["folder-closed"]="rbxassetid://118286209350843",
["folder-code"]="rbxassetid://70624096349370",
["folder-cog"]="rbxassetid://85299519462846",
["folder-dot"]="rbxassetid://138687772725278",
["folder-down"]="rbxassetid://118044108459225",
["folder-git-2"]="rbxassetid://101394054141166",
["folder-git"]="rbxassetid://121885778095158",
["folder-heart"]="rbxassetid://79104747211105",
["folder-input"]="rbxassetid://90699920697871",
["folder-kanban"]="rbxassetid://78313285104072",
["folder-key"]="rbxassetid://85270407596791",
["folder-lock"]="rbxassetid://119201572260567",
["folder-minus"]="rbxassetid://85648718999010",
["folder-open-dot"]="rbxassetid://74741494767354",
["folder-open"]="rbxassetid://76018996254888",
["folder-output"]="rbxassetid://101532447937612",
["folder-pen"]="rbxassetid://112770491173911",
["folder-plus"]="rbxassetid://91865663406119",
["folder-root"]="rbxassetid://103333751154693",
["folder-search-2"]="rbxassetid://71276453442655",
["folder-search"]="rbxassetid://110568075123861",
["folder-symlink"]="rbxassetid://127485747227189",
["folder-sync"]="rbxassetid://91544602659796",
["folder-tree"]="rbxassetid://85577554337861",
["folder-up"]="rbxassetid://72008269765857",
["folder-x"]="rbxassetid://91699618247635",folder=
"rbxassetid://80846616596607",folders=
"rbxassetid://110351216219061",footprints=
"rbxassetid://139192589041315",forklift=
"rbxassetid://72030930983101",forward=
"rbxassetid://97545944739523",frame=
"rbxassetid://109080612832751",framer=
"rbxassetid://108384807262391",frown=
"rbxassetid://124407301067982",fuel=
"rbxassetid://106447647274511",fullscreen=
"rbxassetid://77793665526178",
["funnel-plus"]="rbxassetid://100780233821928",
["funnel-x"]="rbxassetid://70984385812555",funnel=
"rbxassetid://108829540827529",
["gallery-horizontal-end"]="rbxassetid://74672430161161",
["gallery-horizontal"]="rbxassetid://80004001442122",
["gallery-thumbnails"]="rbxassetid://136219289862706",
["gallery-vertical-end"]="rbxassetid://106461402088317",
["gallery-vertical"]="rbxassetid://119299431466725",
["gamepad-2"]="rbxassetid://92483947987410",
["gamepad-directional"]="rbxassetid://84342305212226",gamepad=
"rbxassetid://121607283959010",gauge=
"rbxassetid://110273524101447",gavel=
"rbxassetid://78952298198456",gem=
"rbxassetid://112904952151156",
["georgian-lari"]="rbxassetid://98084432591687",ghost=
"rbxassetid://113822048130017",gift=
"rbxassetid://109855212076373",
["git-branch-minus"]="rbxassetid://97385010649411",
["git-branch-plus"]="rbxassetid://125944221134316",
["git-branch"]="rbxassetid://90490195516649",
["git-commit-horizontal"]="rbxassetid://133646041800147",
["git-commit-vertical"]="rbxassetid://122098032990350",
["git-compare-arrows"]="rbxassetid://84874426520216",
["git-compare"]="rbxassetid://91945124438792",
["git-fork"]="rbxassetid://89954992404765",
["git-graph"]="rbxassetid://86166832019304",
["git-merge"]="rbxassetid://131833355158059",
["git-pull-request-arrow"]="rbxassetid://94507974577439",
["git-pull-request-closed"]="rbxassetid://78070600389091",
["git-pull-request-create-arrow"]="rbxassetid://127422677061091",
["git-pull-request-create"]="rbxassetid://105929577383926",
["git-pull-request-draft"]="rbxassetid://76173459869943",
["git-pull-request"]="rbxassetid://138463010991471",github=
"rbxassetid://120349554354380",gitlab=
"rbxassetid://114054627192933",
["glass-water"]="rbxassetid://115526102400988",glasses=
"rbxassetid://87936407455373",
["globe-lock"]="rbxassetid://134065526704402",globe=
"rbxassetid://114238209622913",goal=
"rbxassetid://120517954878160",gpu=
"rbxassetid://95577823614219",
["graduation-cap"]="rbxassetid://93771896340220",grape=
"rbxassetid://134760640415561",
["grid-2x2-check"]="rbxassetid://138468840220821",
["grid-2x2-plus"]="rbxassetid://91811610580247",
["grid-2x2-x"]="rbxassetid://72407303981388",
["grid-2x2"]="rbxassetid://99050491897640",
["grid-3x2"]="rbxassetid://95528684210010",
["grid-3x3"]="rbxassetid://70419024781206",
["grip-horizontal"]="rbxassetid://136255899715930",
["grip-vertical"]="rbxassetid://137183678565296",grip=
"rbxassetid://109058783556768",group=
"rbxassetid://107643418926671",guitar=
"rbxassetid://75915531867926",ham=
"rbxassetid://74465607934635",hamburger=
"rbxassetid://93086916815495",hammer=
"rbxassetid://83545120140895",
["hand-coins"]="rbxassetid://126990543175462",
["hand-fist"]="rbxassetid://83341608917591",
["hand-grab"]="rbxassetid://88867162163985",
["hand-heart"]="rbxassetid://117507367668412",
["hand-helping"]="rbxassetid://89897738419446",
["hand-metal"]="rbxassetid://113619498548713",
["hand-platter"]="rbxassetid://88594727743168",hand=
"rbxassetid://130703864968637",handbag=
"rbxassetid://135675846264061",handshake=
"rbxassetid://78442115255814",
["hard-drive-download"]="rbxassetid://73913801230614",
["hard-drive-upload"]="rbxassetid://85762133615118",
["hard-drive"]="rbxassetid://88183305858463",
["hard-hat"]="rbxassetid://128050846767382",hash=
"rbxassetid://82890331678520",
["hat-glasses"]="rbxassetid://101165538224815",haze=
"rbxassetid://108857561768901",
["hdmi-port"]="rbxassetid://103693661037020",
["heading-1"]="rbxassetid://118129315662110",
["heading-2"]="rbxassetid://110209069670094",
["heading-3"]="rbxassetid://90267885237062",
["heading-4"]="rbxassetid://129625620307602",
["heading-5"]="rbxassetid://120386663181267",
["heading-6"]="rbxassetid://90959079775093",heading=
"rbxassetid://129254312067735",
["headphone-off"]="rbxassetid://85038251615641",headphones=
"rbxassetid://118833729589183",headset=
"rbxassetid://129269236787694",
["heart-crack"]="rbxassetid://110987638564119",
["heart-handshake"]="rbxassetid://111483078692002",
["heart-minus"]="rbxassetid://96827380163326",
["heart-off"]="rbxassetid://89748414415617",
["heart-plus"]="rbxassetid://94877796283249",
["heart-pulse"]="rbxassetid://129352925579546",heart=
"rbxassetid://116559368303288",heater=
"rbxassetid://140478466880916",helicopter=
"rbxassetid://111557171735930",hexagon=
"rbxassetid://127592089339199",highlighter=
"rbxassetid://77411555641113",history=
"rbxassetid://123980022019922",
["hop-off"]="rbxassetid://103386036934034",hop=
"rbxassetid://82778923997672",hospital=
"rbxassetid://105868763850707",hotel=
"rbxassetid://132283390859718",hourglass=
"rbxassetid://86160434939203",
["house-heart"]="rbxassetid://136054771868597",
["house-plug"]="rbxassetid://71438263712075",
["house-plus"]="rbxassetid://118495165208309",
["house-wifi"]="rbxassetid://126495519725698",house=
"rbxassetid://98755624629571",
["ice-cream-bowl"]="rbxassetid://124867218454386",
["ice-cream-cone"]="rbxassetid://90751397288639",
["id-card-lanyard"]="rbxassetid://90761480469224",
["id-card"]="rbxassetid://75354294622640",
["image-down"]="rbxassetid://78972295741235",
["image-minus"]="rbxassetid://101066016918565",
["image-off"]="rbxassetid://81934811700938",
["image-play"]="rbxassetid://129501806784210",
["image-plus"]="rbxassetid://70391970623917",
["image-up"]="rbxassetid://126610009605241",
["image-upscale"]="rbxassetid://106963545024679",images=
"rbxassetid://79350649395557",import=
"rbxassetid://116545008906029",inbox=
"rbxassetid://112591360302868",
["indian-rupee"]="rbxassetid://113038778381805",infinity=
"rbxassetid://98083086936965",info=
"rbxassetid://124560466474914",
["inspection-panel"]="rbxassetid://70905313146088",instagram=
"rbxassetid://119864798614855",italic=
"rbxassetid://96220378864282",
["iteration-ccw"]="rbxassetid://140221832794083",
["iteration-cw"]="rbxassetid://95534489554662",
["japanese-yen"]="rbxassetid://106362863465813",joystick=
"rbxassetid://99416790224739",kanban=
"rbxassetid://125934100055431",kayak=
"rbxassetid://136107544609389",
["key-round"]="rbxassetid://83619031955390",
["key-square"]="rbxassetid://94621420033649",key=
"rbxassetid://96510194465420",
["keyboard-music"]="rbxassetid://121058541758636",
["keyboard-off"]="rbxassetid://92466375369772",keyboard=
"rbxassetid://121474456068237",
["lamp-ceiling"]="rbxassetid://80032758469141",
["lamp-desk"]="rbxassetid://85290686983238",
["lamp-floor"]="rbxassetid://104585881375892",
["lamp-wall-down"]="rbxassetid://91271394132073",
["lamp-wall-up"]="rbxassetid://132141464337445",lamp=
"rbxassetid://110730830653382",
["land-plot"]="rbxassetid://96449039620294",landmark=
"rbxassetid://76885079756393",languages=
"rbxassetid://90816903776498",
["laptop-minimal-check"]="rbxassetid://114352019833865",
["laptop-minimal"]="rbxassetid://136705765566068",laptop=
"rbxassetid://111387063244975",
["lasso-select"]="rbxassetid://105609719912753",lasso=
"rbxassetid://121072936884007",laugh=
"rbxassetid://104491311361166",
["layers-2"]="rbxassetid://70536710516357",layers=
"rbxassetid://81973586053257",
["layout-dashboard"]="rbxassetid://139929981863901",
["layout-grid"]="rbxassetid://81344910161871",
["layout-list"]="rbxassetid://87462136296578",
["layout-panel-left"]="rbxassetid://125092469751491",
["layout-panel-top"]="rbxassetid://91943941515944",
["layout-template"]="rbxassetid://115564446417985",leaf=
"rbxassetid://119951075637174",
["leafy-green"]="rbxassetid://105146290493154",lectern=
"rbxassetid://106166425183862",
["library-big"]="rbxassetid://106794530191412",library=
"rbxassetid://114334671982047",
["life-buoy"]="rbxassetid://81168450671956",ligature=
"rbxassetid://111397873269411",
["lightbulb-off"]="rbxassetid://83795722296178",lightbulb=
"rbxassetid://103871245626488",
["line-squiggle"]="rbxassetid://109555164424447",
["link-2-off"]="rbxassetid://76885956296867",
["link-2"]="rbxassetid://86072351557466",link=
"rbxassetid://131607023382430",linkedin=
"rbxassetid://132842789255788",
["list-check"]="rbxassetid://72374358471156",
["list-checks"]="rbxassetid://99809353635593",
["list-chevrons-down-up"]="rbxassetid://137409641500711",
["list-chevrons-up-down"]="rbxassetid://81825351389084",
["list-collapse"]="rbxassetid://124505247702401",
["list-end"]="rbxassetid://77650610048119",
["list-filter-plus"]="rbxassetid://96385120752336",
["list-filter"]="rbxassetid://103321376129527",
["list-indent-decrease"]="rbxassetid://137879979228193",
["list-indent-increase"]="rbxassetid://79051053161201",
["list-minus"]="rbxassetid://138507965142671",
["list-music"]="rbxassetid://126380635781840",
["list-ordered"]="rbxassetid://83212528113913",
["list-plus"]="rbxassetid://112384738137814",
["list-restart"]="rbxassetid://91703153577421",
["list-start"]="rbxassetid://84828348299727",
["list-todo"]="rbxassetid://132980603752108",
["list-tree"]="rbxassetid://97685396239010",
["list-video"]="rbxassetid://93648525452489",
["list-x"]="rbxassetid://113025303988861",list=
"rbxassetid://113179976918783",
["loader-circle"]="rbxassetid://116535712789945",
["loader-pinwheel"]="rbxassetid://108513357940900",loader=
"rbxassetid://78408734580845",
["locate-fixed"]="rbxassetid://137367361548433",
["locate-off"]="rbxassetid://73729216338137",locate=
"rbxassetid://84467676590391",
["lock-keyhole-open"]="rbxassetid://110863509313073",
["lock-keyhole"]="rbxassetid://78672912777756",
["lock-open"]="rbxassetid://93597915325122",lock=
"rbxassetid://134724289526879",
["log-in"]="rbxassetid://103768533135201",
["log-out"]="rbxassetid://84895399304975",logs=
"rbxassetid://89772091251787",lollipop=
"rbxassetid://84681611583044",luggage=
"rbxassetid://76619236486400",magnet=
"rbxassetid://135162361226972",
["mail-check"]="rbxassetid://86921536259917",
["mail-minus"]="rbxassetid://81989813236553",
["mail-open"]="rbxassetid://122785416858638",
["mail-plus"]="rbxassetid://104886401588341",
["mail-question-mark"]="rbxassetid://126540170949819",
["mail-search"]="rbxassetid://135616173775287",
["mail-warning"]="rbxassetid://81495303676089",
["mail-x"]="rbxassetid://74607841705644",mail=
"rbxassetid://103945161245599",mailbox=
"rbxassetid://82765503320335",mails=
"rbxassetid://90673453450080",
["map-minus"]="rbxassetid://129525760577747",
["map-pin-check-inside"]="rbxassetid://107130529843809",
["map-pin-check"]="rbxassetid://118110914690154",
["map-pin-house"]="rbxassetid://80546885029816",
["map-pin-minus-inside"]="rbxassetid://79005529692964",
["map-pin-minus"]="rbxassetid://74518762643623",
["map-pin-off"]="rbxassetid://82474689391020",
["map-pin-pen"]="rbxassetid://113515395277504",
["map-pin-plus-inside"]="rbxassetid://134639656514430",
["map-pin-plus"]="rbxassetid://91875228967029",
["map-pin-x-inside"]="rbxassetid://126235934252379",
["map-pin-x"]="rbxassetid://101085273547316",
["map-pin"]="rbxassetid://84279202219901",
["map-pinned"]="rbxassetid://103963788475034",
["map-plus"]="rbxassetid://129388826743495",map=
"rbxassetid://95107167260947",
["mars-stroke"]="rbxassetid://131973193186828",mars=
"rbxassetid://111287112372511",martini=
"rbxassetid://82977695401058",
["maximize-2"]="rbxassetid://73085922906397",maximize=
"rbxassetid://76045941763188",medal=
"rbxassetid://79016002264450",
["megaphone-off"]="rbxassetid://124280774193935",megaphone=
"rbxassetid://118759541854879",meh=
"rbxassetid://132197867028557",
["memory-stick"]="rbxassetid://93212591343119",menu=
"rbxassetid://77021539815611",merge=
"rbxassetid://126201866476775",
["message-circle-code"]="rbxassetid://112865244991651",
["message-circle-dashed"]="rbxassetid://81525157881897",
["message-circle-heart"]="rbxassetid://101990756073677",
["message-circle-more"]="rbxassetid://92856823884663",
["message-circle-off"]="rbxassetid://134955643890328",
["message-circle-plus"]="rbxassetid://106562979649273",
["message-circle-question-mark"]="rbxassetid://107700302759934",
["message-circle-reply"]="rbxassetid://137071749508334",
["message-circle-warning"]="rbxassetid://119020096067894",
["message-circle-x"]="rbxassetid://126843387725536",
["message-circle"]="rbxassetid://127255077587058",
["message-square-code"]="rbxassetid://110968863152123",
["message-square-dashed"]="rbxassetid://107653455516238",
["message-square-diff"]="rbxassetid://75472190472625",
["message-square-dot"]="rbxassetid://127806382463916",
["message-square-heart"]="rbxassetid://75612811742074",
["message-square-lock"]="rbxassetid://81268215619563",
["message-square-more"]="rbxassetid://120139782405970",
["message-square-off"]="rbxassetid://99961019005789",
["message-square-plus"]="rbxassetid://76934450256199",
["message-square-quote"]="rbxassetid://116670768629340",
["message-square-reply"]="rbxassetid://130985622754637",
["message-square-share"]="rbxassetid://131017005324026",
["message-square-text"]="rbxassetid://94899503194205",
["message-square-warning"]="rbxassetid://138432903962261",
["message-square-x"]="rbxassetid://137285463279462",
["message-square"]="rbxassetid://83881670383280",
["messages-square"]="rbxassetid://97532166733358",
["mic-off"]="rbxassetid://82123034444822",
["mic-vocal"]="rbxassetid://99082286164362",mic=
"rbxassetid://89640799126523",microchip=
"rbxassetid://73937907669903",microscope=
"rbxassetid://116875530102782",microwave=
"rbxassetid://108411735353008",milestone=
"rbxassetid://101618292325920",
["milk-off"]="rbxassetid://72388480962742",milk=
"rbxassetid://96221903896918",
["minimize-2"]="rbxassetid://116269596042539",minimize=
"rbxassetid://121304296213645",minus=
"rbxassetid://118026365011536",
["monitor-check"]="rbxassetid://86651948439229",
["monitor-cloud"]="rbxassetid://85931096038318",
["monitor-cog"]="rbxassetid://94345128715799",
["monitor-dot"]="rbxassetid://130394010063680",
["monitor-down"]="rbxassetid://97466933743423",
["monitor-off"]="rbxassetid://74395526657953",
["monitor-pause"]="rbxassetid://76002184067562",
["monitor-play"]="rbxassetid://133018824306217",
["monitor-smartphone"]="rbxassetid://84335680433378",
["monitor-speaker"]="rbxassetid://81744810060380",
["monitor-stop"]="rbxassetid://98708958984757",
["monitor-up"]="rbxassetid://96035360858377",
["monitor-x"]="rbxassetid://126265210441423",monitor=
"rbxassetid://72664649203050",
["moon-star"]="rbxassetid://82782200506348",moon=
"rbxassetid://83380517901735",motorbike=
"rbxassetid://94580787368233",
["mountain-snow"]="rbxassetid://105315495740588",mountain=
"rbxassetid://73269957566415",
["mouse-off"]="rbxassetid://75267871697595",
["mouse-pointer-2-off"]="rbxassetid://104701076865632",
["mouse-pointer-2"]="rbxassetid://117093892862228",
["mouse-pointer-ban"]="rbxassetid://106849413057133",
["mouse-pointer-click"]="rbxassetid://107150227368485",
["mouse-pointer"]="rbxassetid://72322454962935",mouse=
"rbxassetid://73096068864710",
["move-3d"]="rbxassetid://103365982054003",
["move-diagonal-2"]="rbxassetid://117298577948096",
["move-diagonal"]="rbxassetid://101433481954184",
["move-down-left"]="rbxassetid://102819433534567",
["move-down-right"]="rbxassetid://101479760041877",
["move-down"]="rbxassetid://70510115135583",
["move-horizontal"]="rbxassetid://88513523439149",
["move-left"]="rbxassetid://137614740247980",
["move-right"]="rbxassetid://132455779472989",
["move-up-left"]="rbxassetid://139079815540148",
["move-up-right"]="rbxassetid://105885140592646",
["move-up"]="rbxassetid://84505444262658",
["move-vertical"]="rbxassetid://86234730730899",move=
"rbxassetid://116138709011735",
["music-2"]="rbxassetid://134397426600888",
["music-3"]="rbxassetid://94466120066498",
["music-4"]="rbxassetid://132459323665838",music=
"rbxassetid://113343203848535",
["navigation-2-off"]="rbxassetid://116569611780763",
["navigation-2"]="rbxassetid://81889066747907",
["navigation-off"]="rbxassetid://87003270290777",navigation=
"rbxassetid://79308213542922",network=
"rbxassetid://127410729922644",newspaper=
"rbxassetid://123479530460544",nfc=
"rbxassetid://76822396542242",
["non-binary"]="rbxassetid://78442360386235",
["notebook-pen"]="rbxassetid://140380614761023",
["notebook-tabs"]="rbxassetid://127371085570083",
["notebook-text"]="rbxassetid://93061585217270",notebook=
"rbxassetid://136132108664987",
["notepad-text-dashed"]="rbxassetid://135793446376219",
["notepad-text"]="rbxassetid://93404682958966",
["nut-off"]="rbxassetid://78795397311573",nut=
"rbxassetid://127146410705656",
["octagon-alert"]="rbxassetid://140438367956051",
["octagon-minus"]="rbxassetid://74720436795421",
["octagon-pause"]="rbxassetid://103161463909039",
["octagon-x"]="rbxassetid://90498161006311",octagon=
"rbxassetid://120803515514852",omega=
"rbxassetid://70414080018786",option=
"rbxassetid://100776883894054",orbit=
"rbxassetid://108926136860562",origami=
"rbxassetid://136020626667101",
["package-2"]="rbxassetid://70394974762575",
["package-check"]="rbxassetid://102374216055130",
["package-minus"]="rbxassetid://114492858789692",
["package-open"]="rbxassetid://132890233237818",
["package-plus"]="rbxassetid://129261988138366",
["package-search"]="rbxassetid://95465120894145",
["package-x"]="rbxassetid://70818501607442",package=
"rbxassetid://97261141732706",
["paint-bucket"]="rbxassetid://124275586663284",
["paint-roller"]="rbxassetid://115248074358348",
["paintbrush-vertical"]="rbxassetid://105151296591292",paintbrush=
"rbxassetid://125572663700289",palette=
"rbxassetid://86350350950064",panda=
"rbxassetid://132509022802512",
["panel-bottom-close"]="rbxassetid://74287004071159",
["panel-bottom-dashed"]="rbxassetid://131084651621603",
["panel-bottom-open"]="rbxassetid://107768659586540",
["panel-bottom"]="rbxassetid://132127145048511",
["panel-left-close"]="rbxassetid://126579818823552",
["panel-left-dashed"]="rbxassetid://75536606374585",
["panel-left-open"]="rbxassetid://111075816195767",
["panel-left-right-dashed"]="rbxassetid://110100707973959",
["panel-left"]="rbxassetid://97419752870313",
["panel-right-close"]="rbxassetid://139528655524132",
["panel-right-dashed"]="rbxassetid://94959793877311",
["panel-right-open"]="rbxassetid://118114419142794",
["panel-right"]="rbxassetid://116365035443156",
["panel-top-bottom-dashed"]="rbxassetid://134737235653344",
["panel-top-close"]="rbxassetid://83578325777808",
["panel-top-dashed"]="rbxassetid://70522913169237",
["panel-top-open"]="rbxassetid://137959875507454",
["panel-top"]="rbxassetid://75838479462875",
["panels-left-bottom"]="rbxassetid://72996856149149",
["panels-right-bottom"]="rbxassetid://90659068960726",
["panels-top-left"]="rbxassetid://79858853850600",paperclip=
"rbxassetid://92088291163453",parentheses=
"rbxassetid://78950955173096",
["parking-meter"]="rbxassetid://84652733960568",
["party-popper"]="rbxassetid://111626795712193",pause=
"rbxassetid://74873705394436",
["paw-print"]="rbxassetid://112218825427601",
["pc-case"]="rbxassetid://122978648019101",
["pen-line"]="rbxassetid://109108135755303",
["pen-off"]="rbxassetid://84807123119438",
["pen-tool"]="rbxassetid://106145404953445",pen=
"rbxassetid://72037878096321",
["pencil-line"]="rbxassetid://88392917053533",
["pencil-off"]="rbxassetid://103330927652832",
["pencil-ruler"]="rbxassetid://110120288284597",pencil=
"rbxassetid://137986121120732",pentagon=
"rbxassetid://79184802179890",percent=
"rbxassetid://130155041032013",
["person-standing"]="rbxassetid://125020872044147",
["philippine-peso"]="rbxassetid://91173798254675",
["phone-call"]="rbxassetid://70555587592860",
["phone-forwarded"]="rbxassetid://113269614319737",
["phone-incoming"]="rbxassetid://82863576359288",
["phone-missed"]="rbxassetid://130156165198376",
["phone-off"]="rbxassetid://133318623553383",
["phone-outgoing"]="rbxassetid://104576478735825",phone=
"rbxassetid://128804946640049",pi=
"rbxassetid://74936036243146",piano=
"rbxassetid://85008880789520",pickaxe=
"rbxassetid://105888023317688",
["picture-in-picture-2"]="rbxassetid://112803319544468",
["picture-in-picture"]="rbxassetid://80579597835123",
["piggy-bank"]="rbxassetid://79498575790721",
["pilcrow-left"]="rbxassetid://103803000849583",
["pilcrow-right"]="rbxassetid://104881733911870",pilcrow=
"rbxassetid://139512780392871",
["pill-bottle"]="rbxassetid://118394692404597",pill=
"rbxassetid://73280534813448",
["pin-off"]="rbxassetid://127696372451750",pin=
"rbxassetid://120978111007514",pipette=
"rbxassetid://133167932934404",pizza=
"rbxassetid://126964453193501",
["plane-landing"]="rbxassetid://122555692211889",
["plane-takeoff"]="rbxassetid://117179478829575",plane=
"rbxassetid://126985561580989",play=
"rbxassetid://135609604299893",
["plug-2"]="rbxassetid://97912386476366",
["plug-zap"]="rbxassetid://74506269884055",plug=
"rbxassetid://99782373064495",plus=
"rbxassetid://111774323017047",
["pocket-knife"]="rbxassetid://134075428063965",pocket=
"rbxassetid://136686762542964",podcast=
"rbxassetid://109577075549215",
["pointer-off"]="rbxassetid://95488389312794",pointer=
"rbxassetid://92615117311099",popcorn=
"rbxassetid://139446511232750",popsicle=
"rbxassetid://112696318077073",
["pound-sterling"]="rbxassetid://127482649469130",
["power-off"]="rbxassetid://118768311012214",power=
"rbxassetid://96479131758775",presentation=
"rbxassetid://106134583757890",
["printer-check"]="rbxassetid://130273549443689",printer=
"rbxassetid://76080649734247",projector=
"rbxassetid://103281856385283",proportions=
"rbxassetid://130046855997237",puzzle=
"rbxassetid://136837798892463",pyramid=
"rbxassetid://107811442374127",
["qr-code"]="rbxassetid://105329945723350",quote=
"rbxassetid://103271711590001",rabbit=
"rbxassetid://98580518804206",radar=
"rbxassetid://138528222906635",radiation=
"rbxassetid://104499586848433",radical=
"rbxassetid://132758286926047",
["radio-receiver"]="rbxassetid://129598303378835",
["radio-tower"]="rbxassetid://93958663130054",radio=
"rbxassetid://85611589536956",radius=
"rbxassetid://89814505307129",
["rail-symbol"]="rbxassetid://134295386306962",rainbow=
"rbxassetid://132488862841895",rat=
"rbxassetid://127400975953159",ratio=
"rbxassetid://126369423897295",
["receipt-cent"]="rbxassetid://91557573925201",
["receipt-euro"]="rbxassetid://94015722210295",
["receipt-indian-rupee"]="rbxassetid://89718170439990",
["receipt-japanese-yen"]="rbxassetid://132472560758851",
["receipt-pound-sterling"]="rbxassetid://73934967569625",
["receipt-russian-ruble"]="rbxassetid://105164576936853",
["receipt-swiss-franc"]="rbxassetid://72503668620116",
["receipt-text"]="rbxassetid://138483536013737",
["receipt-turkish-lira"]="rbxassetid://91950765836342",receipt=
"rbxassetid://77877895901792",
["rectangle-circle"]="rbxassetid://100642423153903",
["rectangle-ellipsis"]="rbxassetid://112919953980965",
["rectangle-goggles"]="rbxassetid://98605436666727",
["rectangle-horizontal"]="rbxassetid://90224199814966",
["rectangle-vertical"]="rbxassetid://117277050590967",recycle=
"rbxassetid://140417023381961",
["redo-2"]="rbxassetid://70451039017914",
["redo-dot"]="rbxassetid://94252981719732",redo=
"rbxassetid://116150342119054",
["refresh-ccw-dot"]="rbxassetid://106702246753270",
["refresh-ccw"]="rbxassetid://117913330389477",
["refresh-cw-off"]="rbxassetid://140179498843054",
["refresh-cw"]="rbxassetid://138133190015277",refrigerator=
"rbxassetid://102614042652753",regex=
"rbxassetid://100727200791841",
["remove-formatting"]="rbxassetid://112833162022628",
["repeat-1"]="rbxassetid://130144534857095",
["repeat-2"]="rbxassetid://85927537182704",
["repeat"]="rbxassetid://121886242955173",
["replace-all"]="rbxassetid://127862728198635",replace=
"rbxassetid://128404082279430",
["reply-all"]="rbxassetid://71723137343562",reply=
"rbxassetid://109788633497028",rewind=
"rbxassetid://95205297521988",ribbon=
"rbxassetid://94265331526851",rocket=
"rbxassetid://87412317685854",
["rocking-chair"]="rbxassetid://110420269495360",
["roller-coaster"]="rbxassetid://112426178972099",rose=
"rbxassetid://126336840238769",
["rotate-3d"]="rbxassetid://76300551576392",
["rotate-ccw-key"]="rbxassetid://74976035240976",
["rotate-ccw-square"]="rbxassetid://90515853170424",
["rotate-ccw"]="rbxassetid://110116685948665",
["rotate-cw-square"]="rbxassetid://77095448159303",
["rotate-cw"]="rbxassetid://84183336178654",
["route-off"]="rbxassetid://106350402024079",route=
"rbxassetid://89968303228953",router=
"rbxassetid://102130331994471",
["rows-2"]="rbxassetid://112556185960101",
["rows-3"]="rbxassetid://117215586961375",
["rows-4"]="rbxassetid://125646021959055",rss=
"rbxassetid://131789058984793",
["ruler-dimension-line"]="rbxassetid://70673861371412",ruler=
"rbxassetid://81432445547423",
["russian-ruble"]="rbxassetid://126357936542156",sailboat=
"rbxassetid://87110567187540",salad=
"rbxassetid://128864507821603",sandwich=
"rbxassetid://104573187458917",
["satellite-dish"]="rbxassetid://136742443888305",satellite=
"rbxassetid://134967053164645",
["saudi-riyal"]="rbxassetid://102282769104635",
["save-all"]="rbxassetid://116946975799440",
["save-off"]="rbxassetid://87085435778560",save=
"rbxassetid://126116963775616",
["scale-3d"]="rbxassetid://72414199620352",scale=
"rbxassetid://108203682317477",scaling=
"rbxassetid://122360365318466",
["scan-barcode"]="rbxassetid://96889457154761",
["scan-eye"]="rbxassetid://99244790601968",
["scan-face"]="rbxassetid://109959345069668",
["scan-heart"]="rbxassetid://106280819776142",
["scan-line"]="rbxassetid://126544908146540",
["scan-qr-code"]="rbxassetid://105409149549927",
["scan-search"]="rbxassetid://80009010551347",
["scan-text"]="rbxassetid://73702396787766",scan=
"rbxassetid://123104789658180",school=
"rbxassetid://76351530290068",
["scissors-line-dashed"]="rbxassetid://122237447974173",scissors=
"rbxassetid://118665510911274",
["screen-share-off"]="rbxassetid://107677572669805",
["screen-share"]="rbxassetid://85137895705653",
["scroll-text"]="rbxassetid://97321022666868",scroll=
"rbxassetid://74072101474951",
["search-check"]="rbxassetid://75442076191356",
["search-code"]="rbxassetid://117114794592802",
["search-slash"]="rbxassetid://96483932261041",
["search-x"]="rbxassetid://137319957522951",search=
"rbxassetid://121018724060431",section=
"rbxassetid://91732188298948",
["send-horizontal"]="rbxassetid://111734392411664",
["send-to-back"]="rbxassetid://75340312862253",send=
"rbxassetid://127751956873796",
["separator-horizontal"]="rbxassetid://84864453699927",
["separator-vertical"]="rbxassetid://84031801478581",
["server-cog"]="rbxassetid://138470287250966",
["server-crash"]="rbxassetid://132810618000212",
["server-off"]="rbxassetid://114048751507723",server=
"rbxassetid://92188766517878",
["settings-2"]="rbxassetid://135684703553372",settings=
"rbxassetid://80758916183665",shapes=
"rbxassetid://129989433311409",
["share-2"]="rbxassetid://71210767962065",share=
"rbxassetid://87340985053299",sheet=
"rbxassetid://134902122480171",shell=
"rbxassetid://140212943563599",
["shield-alert"]="rbxassetid://114995877719925",
["shield-ban"]="rbxassetid://108765041044649",
["shield-check"]="rbxassetid://87354736164608",
["shield-ellipsis"]="rbxassetid://114794739892123",
["shield-half"]="rbxassetid://117842634172647",
["shield-minus"]="rbxassetid://89965059528921",
["shield-off"]="rbxassetid://133426959132690",
["shield-plus"]="rbxassetid://100664857995498",
["shield-question-mark"]="rbxassetid://135722075265150",
["shield-user"]="rbxassetid://124832775645347",
["shield-x"]="rbxassetid://73370117343811",shield=
"rbxassetid://110987169760162",
["ship-wheel"]="rbxassetid://130797795829448",ship=
"rbxassetid://83995100553930",shirt=
"rbxassetid://106579555405966",
["shopping-bag"]="rbxassetid://71885477293226",
["shopping-basket"]="rbxassetid://138646411956433",
["shopping-cart"]="rbxassetid://128420521375441",shovel=
"rbxassetid://102465000512056",
["shower-head"]="rbxassetid://75884944024117",shredder=
"rbxassetid://122125164414463",shrimp=
"rbxassetid://102625900815307",shrink=
"rbxassetid://90953687918880",shrub=
"rbxassetid://127326280714343",shuffle=
"rbxassetid://132382786975101",sigma=
"rbxassetid://126884244870899",
["signal-high"]="rbxassetid://130436670012270",
["signal-low"]="rbxassetid://73674683500458",
["signal-medium"]="rbxassetid://125003021367019",
["signal-zero"]="rbxassetid://130045332414754",signal=
"rbxassetid://78424889355261",signature=
"rbxassetid://114402748013000",
["signpost-big"]="rbxassetid://115780185675001",signpost=
"rbxassetid://106584743791433",siren=
"rbxassetid://134210267818039",
["skip-back"]="rbxassetid://70466132711334",
["skip-forward"]="rbxassetid://124844823753990",skull=
"rbxassetid://137726256442333",slack=
"rbxassetid://96089719516736",slash=
"rbxassetid://117792185664263",slice=
"rbxassetid://95810504278179",
["sliders-horizontal"]="rbxassetid://85538382643347",
["sliders-vertical"]="rbxassetid://101190569086853",
["smartphone-charging"]="rbxassetid://102837532613995",
["smartphone-nfc"]="rbxassetid://82326425754446",smartphone=
"rbxassetid://96623008834511",
["smile-plus"]="rbxassetid://131981881472144",smile=
"rbxassetid://105880397565283",snail=
"rbxassetid://70904536548363",snowflake=
"rbxassetid://101235206534566",
["soap-dispenser-droplet"]="rbxassetid://77258480479465",sofa=
"rbxassetid://114427687218324",
["solar-panel"]="rbxassetid://132448188047921",soup=
"rbxassetid://115092551871618",space=
"rbxassetid://87072088914178",spade=
"rbxassetid://131444449466462",sparkle=
"rbxassetid://111044800239623",sparkles=
"rbxassetid://138635884129147",speaker=
"rbxassetid://96227183003618",speech=
"rbxassetid://87013139446349",
["spell-check-2"]="rbxassetid://81556731785534",
["spell-check"]="rbxassetid://91913483031334",
["spline-pointer"]="rbxassetid://84842840956804",spline=
"rbxassetid://129406685807412",split=
"rbxassetid://105112438805988",spool=
"rbxassetid://124541981347743",spotlight=
"rbxassetid://77571742539344",
["spray-can"]="rbxassetid://128372039366326",sprout=
"rbxassetid://100091687832508",
["square-activity"]="rbxassetid://89496630185293",
["square-arrow-down-left"]="rbxassetid://108194680296901",
["square-arrow-down-right"]="rbxassetid://99403846801050",
["square-arrow-down"]="rbxassetid://135962519626588",
["square-arrow-left"]="rbxassetid://111671474549238",
["square-arrow-out-down-left"]="rbxassetid://125714881756353",
["square-arrow-out-down-right"]="rbxassetid://89971003001390",
["square-arrow-out-up-left"]="rbxassetid://103759986579087",
["square-arrow-out-up-right"]="rbxassetid://91221896066807",
["square-arrow-right"]="rbxassetid://113920471701361",
["square-arrow-up-left"]="rbxassetid://112424670290693",
["square-arrow-up-right"]="rbxassetid://76602291406940",
["square-arrow-up"]="rbxassetid://106998604646718",
["square-asterisk"]="rbxassetid://89186832353625",
["square-bottom-dashed-scissors"]="rbxassetid://79076980104803",
["square-chart-gantt"]="rbxassetid://104034017316411",
["square-check-big"]="rbxassetid://115320390907184",
["square-check"]="rbxassetid://134682053539509",
["square-chevron-down"]="rbxassetid://91032307924592",
["square-chevron-left"]="rbxassetid://73143404829510",
["square-chevron-right"]="rbxassetid://90612077729930",
["square-chevron-up"]="rbxassetid://85565910197337",
["square-code"]="rbxassetid://81604576616881",
["square-dashed-bottom-code"]="rbxassetid://100354801563230",
["square-dashed-bottom"]="rbxassetid://101102319625624",
["square-dashed-kanban"]="rbxassetid://90388067649847",
["square-dashed-mouse-pointer"]="rbxassetid://121016142178467",
["square-dashed-top-solid"]="rbxassetid://117157577548540",
["square-dashed"]="rbxassetid://136905537847606",
["square-divide"]="rbxassetid://99894657101970",
["square-dot"]="rbxassetid://116613421354866",
["square-equal"]="rbxassetid://110283363706707",
["square-function"]="rbxassetid://86075219551088",
["square-kanban"]="rbxassetid://114537101260131",
["square-library"]="rbxassetid://73810931222081",
["square-m"]="rbxassetid://117662700410577",
["square-menu"]="rbxassetid://104067089444415",
["square-minus"]="rbxassetid://116764432015770",
["square-mouse-pointer"]="rbxassetid://76141850603920",
["square-parking-off"]="rbxassetid://100857293535141",
["square-parking"]="rbxassetid://133116656122387",
["square-pause"]="rbxassetid://86608552787615",
["square-pen"]="rbxassetid://120239476110475",
["square-percent"]="rbxassetid://87111930314567",
["square-pi"]="rbxassetid://75383328781618",
["square-pilcrow"]="rbxassetid://131854284699367",
["square-play"]="rbxassetid://108186325238481",
["square-plus"]="rbxassetid://114713264461873",
["square-power"]="rbxassetid://129240437805187",
["square-radical"]="rbxassetid://132645931868292",
["square-round-corner"]="rbxassetid://104592745113567",
["square-scissors"]="rbxassetid://110601255612411",
["square-sigma"]="rbxassetid://113231244246816",
["square-slash"]="rbxassetid://105477013908757",
["square-split-horizontal"]="rbxassetid://76095370148660",
["square-split-vertical"]="rbxassetid://88589192032058",
["square-square"]="rbxassetid://136555087357875",
["square-stack"]="rbxassetid://100463396619394",
["square-star"]="rbxassetid://94506958703720",
["square-stop"]="rbxassetid://80018708472943",
["square-terminal"]="rbxassetid://83969264476798",
["square-user-round"]="rbxassetid://86484997229302",
["square-user"]="rbxassetid://70771214183445",
["square-x"]="rbxassetid://125136183850190",square=
"rbxassetid://86304921356806",
["squares-exclude"]="rbxassetid://102345385822324",
["squares-intersect"]="rbxassetid://120869602570119",
["squares-subtract"]="rbxassetid://131484650948795",
["squares-unite"]="rbxassetid://96673080107843",
["squircle-dashed"]="rbxassetid://129936702532522",squircle=
"rbxassetid://82426632573807",squirrel=
"rbxassetid://112864252085343",stamp=
"rbxassetid://92370779813368",
["star-half"]="rbxassetid://117449275562979",
["star-off"]="rbxassetid://75742832732503",star=
"rbxassetid://136141469398409",
["step-back"]="rbxassetid://108672750005121",
["step-forward"]="rbxassetid://126131872136145",stethoscope=
"rbxassetid://122331031702148",sticker=
"rbxassetid://79938203791608",
["sticky-note"]="rbxassetid://111894074643919",store=
"rbxassetid://90338129673705",
["stretch-horizontal"]="rbxassetid://87665042192343",
["stretch-vertical"]="rbxassetid://95265463417122",strikethrough=
"rbxassetid://103417324549613",subscript=
"rbxassetid://74553514785183",
["sun-dim"]="rbxassetid://129141645592715",
["sun-medium"]="rbxassetid://130278807964710",
["sun-moon"]="rbxassetid://75752898854559",
["sun-snow"]="rbxassetid://112791898014579",sun=
"rbxassetid://110150589884127",sunrise=
"rbxassetid://134705665494098",sunset=
"rbxassetid://75904872203588",superscript=
"rbxassetid://96887696590118",
["swatch-book"]="rbxassetid://126786244872453",
["swiss-franc"]="rbxassetid://113497920041625",
["switch-camera"]="rbxassetid://76841154349737",sword=
"rbxassetid://124448418211665",swords=
"rbxassetid://81872698913435",syringe=
"rbxassetid://123891270479254",
["table-2"]="rbxassetid://95751552281545",
["table-cells-merge"]="rbxassetid://95363715175258",
["table-cells-split"]="rbxassetid://114799086088649",
["table-columns-split"]="rbxassetid://111011625447949",
["table-of-contents"]="rbxassetid://135044763275414",
["table-properties"]="rbxassetid://125062886015372",
["table-rows-split"]="rbxassetid://96443733673997",table=
"rbxassetid://109109148250737",
["tablet-smartphone"]="rbxassetid://133680859813404",tablet=
"rbxassetid://128403991264386",tablets=
"rbxassetid://80835787970735",tag=
"rbxassetid://129104970103940",tags=
"rbxassetid://107179263080798",
["tally-1"]="rbxassetid://115301298241643",
["tally-2"]="rbxassetid://110363186864027",
["tally-3"]="rbxassetid://97655344572540",
["tally-4"]="rbxassetid://102633494371890",
["tally-5"]="rbxassetid://88031817475886",tangent=
"rbxassetid://123263132981724",target=
"rbxassetid://87563802520297",telescope=
"rbxassetid://91755049143647",
["tent-tree"]="rbxassetid://76698322463977",tent=
"rbxassetid://109779587826330",terminal=
"rbxassetid://106783148545356",
["test-tube-diagonal"]="rbxassetid://75662704378840",
["test-tube"]="rbxassetid://98801015650164",
["test-tubes"]="rbxassetid://92555361447433",
["text-align-center"]="rbxassetid://84051028246390",
["text-align-end"]="rbxassetid://130041738343555",
["text-align-justify"]="rbxassetid://80279880143030",
["text-align-start"]="rbxassetid://134489585487649",
["text-cursor-input"]="rbxassetid://107551944047171",
["text-cursor"]="rbxassetid://115984654447300",
["text-initial"]="rbxassetid://129458097472087",
["text-quote"]="rbxassetid://139278366448736",
["text-search"]="rbxassetid://92345384671606",
["text-select"]="rbxassetid://117087320884956",
["text-wrap"]="rbxassetid://114804318314018",theater=
"rbxassetid://108558145549163",
["thermometer-snowflake"]="rbxassetid://121876188028425",
["thermometer-sun"]="rbxassetid://106693240074310",thermometer=
"rbxassetid://106546011492311",
["thumbs-down"]="rbxassetid://87794009914015",
["thumbs-up"]="rbxassetid://111137070767020",
["ticket-check"]="rbxassetid://105428777212507",
["ticket-minus"]="rbxassetid://78966299769328",
["ticket-percent"]="rbxassetid://80834774406405",
["ticket-plus"]="rbxassetid://110086734392189",
["ticket-slash"]="rbxassetid://89045681172265",
["ticket-x"]="rbxassetid://88674114109926",ticket=
"rbxassetid://126527071492145",
["tickets-plane"]="rbxassetid://100367018248695",tickets=
"rbxassetid://135268612687833",
["timer-off"]="rbxassetid://110916370767271",
["timer-reset"]="rbxassetid://110052125369932",timer=
"rbxassetid://85473888890506",
["toggle-left"]="rbxassetid://85887872573050",
["toggle-right"]="rbxassetid://90411952142550",toilet=
"rbxassetid://80930782432931",
["tool-case"]="rbxassetid://87533537832522",tornado=
"rbxassetid://88358291515768",torus=
"rbxassetid://70855707283051",
["touchpad-off"]="rbxassetid://78784008075456",touchpad=
"rbxassetid://74882354908014",
["tower-control"]="rbxassetid://95937619060532",
["toy-brick"]="rbxassetid://86293483924633",tractor=
"rbxassetid://103376704722051",
["traffic-cone"]="rbxassetid://74110220470369",
["train-front-tunnel"]="rbxassetid://105194827005114",
["train-front"]="rbxassetid://125237934215370",
["train-track"]="rbxassetid://77451032453723",
["tram-front"]="rbxassetid://93315182364998",transgender=
"rbxassetid://135530817673639",
["trash-2"]="rbxassetid://109843431391323",trash=
"rbxassetid://106723740584310",
["tree-deciduous"]="rbxassetid://123124389219004",
["tree-palm"]="rbxassetid://103846705893963",
["tree-pine"]="rbxassetid://124662547202594",trees=
"rbxassetid://121203841375919",trello=
"rbxassetid://130987241149527",
["trending-down"]="rbxassetid://139309232226438",
["trending-up-down"]="rbxassetid://85083293981691",
["trending-up"]="rbxassetid://81819858538839",
["triangle-alert"]="rbxassetid://125920361880643",
["triangle-dashed"]="rbxassetid://124324079103935",
["triangle-right"]="rbxassetid://116930791412791",triangle=
"rbxassetid://126330486745540",trophy=
"rbxassetid://131545003268773",
["truck-electric"]="rbxassetid://111873446387359",truck=
"rbxassetid://86662707764771",
["turkish-lira"]="rbxassetid://114589876174070",turntable=
"rbxassetid://129870346487856",turtle=
"rbxassetid://118295081560334",
["tv-minimal-play"]="rbxassetid://99201833426972",
["tv-minimal"]="rbxassetid://100382201729427",tv=
"rbxassetid://135687724791776",twitch=
"rbxassetid://71383308134888",twitter=
"rbxassetid://88791703276842",
["type-outline"]="rbxassetid://80108627791690",type=
"rbxassetid://133543553793564",
["umbrella-off"]="rbxassetid://72395143739955",umbrella=
"rbxassetid://127502210274589",underline=
"rbxassetid://123709229216544",
["undo-2"]="rbxassetid://113885292059932",
["undo-dot"]="rbxassetid://132055277744844",undo=
"rbxassetid://111258459077271",
["unfold-horizontal"]="rbxassetid://117128358526398",
["unfold-vertical"]="rbxassetid://116593025265499",ungroup=
"rbxassetid://106674800451003",university=
"rbxassetid://84652528263642",
["unlink-2"]="rbxassetid://128131898892572",unlink=
"rbxassetid://139835795227752",unplug=
"rbxassetid://90171381619874",upload=
"rbxassetid://138212042425501",usb=
"rbxassetid://117230058949613",
["user-check"]="rbxassetid://81775205032725",
["user-cog"]="rbxassetid://92795491530865",
["user-lock"]="rbxassetid://78892639693821",
["user-minus"]="rbxassetid://126976941957511",
["user-pen"]="rbxassetid://87445472574836",
["user-plus"]="rbxassetid://118514469915884",
["user-round-check"]="rbxassetid://118794737621941",
["user-round-cog"]="rbxassetid://78239503290053",
["user-round-minus"]="rbxassetid://98944176636447",
["user-round-pen"]="rbxassetid://108155244324878",
["user-round-plus"]="rbxassetid://113301899567470",
["user-round-search"]="rbxassetid://71565774381870",
["user-round-x"]="rbxassetid://122367980560930",
["user-round"]="rbxassetid://136485052187963",
["user-search"]="rbxassetid://101335649828115",
["user-star"]="rbxassetid://98777846316000",
["user-x"]="rbxassetid://139748155894754",user=
"rbxassetid://81589895647169",
["users-round"]="rbxassetid://103005444008339",users=
"rbxassetid://115398113982385",
["utensils-crossed"]="rbxassetid://109520762270383",utensils=
"rbxassetid://139952569804235",
["utility-pole"]="rbxassetid://101965541238242",variable=
"rbxassetid://104743088438151",vault=
"rbxassetid://108049164599845",
["vector-square"]="rbxassetid://86713728565344",vegan=
"rbxassetid://119489190688082",
["venetian-mask"]="rbxassetid://102636443033920",
["venus-and-mars"]="rbxassetid://120227752103771",venus=
"rbxassetid://82891342220859",
["vibrate-off"]="rbxassetid://113446447326246",vibrate=
"rbxassetid://108330910738733",
["video-off"]="rbxassetid://132239189859305",video=
"rbxassetid://107587444636945",videotape=
"rbxassetid://114816894323398",view=
"rbxassetid://118717253976805",voicemail=
"rbxassetid://134313454010227",volleyball=
"rbxassetid://83889351124153",
["volume-1"]="rbxassetid://98514588731639",
["volume-2"]="rbxassetid://89344380902620",
["volume-off"]="rbxassetid://103047478058767",
["volume-x"]="rbxassetid://139252359189540",volume=
"rbxassetid://103236289817396",vote=
"rbxassetid://89409762851246",
["wallet-cards"]="rbxassetid://129728715308337",
["wallet-minimal"]="rbxassetid://137800448816116",wallet=
"rbxassetid://132331555762628",wallpaper=
"rbxassetid://74682121235494",
["wand-sparkles"]="rbxassetid://82546429942392",wand=
"rbxassetid://114580617777835",warehouse=
"rbxassetid://78388887451080",
["washing-machine"]="rbxassetid://104194127573858",watch=
"rbxassetid://130544621618405",
["waves-ladder"]="rbxassetid://101808619355514",waves=
"rbxassetid://96340135183647",waypoints=
"rbxassetid://102450133666017",webcam=
"rbxassetid://104148487911129",
["webhook-off"]="rbxassetid://96370548093471",webhook=
"rbxassetid://112812457747322",weight=
"rbxassetid://103860559844854",
["wheat-off"]="rbxassetid://133294844612307",wheat=
"rbxassetid://85261952080359",
["whole-word"]="rbxassetid://90111083954485",
["wifi-cog"]="rbxassetid://110500263326209",
["wifi-high"]="rbxassetid://81954601342139",
["wifi-low"]="rbxassetid://138217335635913",
["wifi-off"]="rbxassetid://74113634330106",
["wifi-pen"]="rbxassetid://91290205064712",
["wifi-sync"]="rbxassetid://84043971055177",
["wifi-zero"]="rbxassetid://124286465246123",wifi=
"rbxassetid://104669375183960",
["wind-arrow-down"]="rbxassetid://127753987414870",wind=
"rbxassetid://114551690399915",
["wine-off"]="rbxassetid://108294164302317",wine=
"rbxassetid://115743721332829",workflow=
"rbxassetid://99186544029189",worm=
"rbxassetid://115752311548091",wrench=
"rbxassetid://112148279212860",x=
"rbxassetid://110786993356448",youtube=
"rbxassetid://123663668456341",
["zap-off"]="rbxassetid://81385483183652",zap=
"rbxassetid://130551565616516",
["zoom-in"]="rbxassetid://127956924984803",
["zoom-out"]="rbxassetid://108334162607319",balloon=
"rbxassetid://97489111621526",
["beef-off"]="rbxassetid://99869959725200",
["book-search"]="rbxassetid://132585409504950",calendars=
"rbxassetid://130944763042289",
["cannabis-off"]="rbxassetid://101938500363812",
["cctv-off"]="rbxassetid://75925370187295",cigarette=
"rbxassetid://137149549886852",
["circle-pile"]="rbxassetid://116353155251541",
["cloud-backup"]="rbxassetid://111649579696132",
["cloud-sync"]="rbxassetid://79393911188593",
["database-search"]="rbxassetid://92017137080138",ellipse=
"rbxassetid://71559658267482",
["fingerprint-pattern"]="rbxassetid://80934710831288",
["fishing-hook"]="rbxassetid://121038780855899",
["fishing-rod"]="rbxassetid://71754848048049",form=
"rbxassetid://72999643971000",
["git-merge-conflict"]="rbxassetid://85677801675703",
["globe-off"]="rbxassetid://77775243585824",
["globe-x"]="rbxassetid://109268097029296",hd=
"rbxassetid://71682790698278",image=
"rbxassetid://112751259236831",
["layers-plus"]="rbxassetid://77587765623057",
["lens-concave"]="rbxassetid://94819631937027",
["lens-convex"]="rbxassetid://74736504195474",
["line-dot-right-horizontal"]="rbxassetid://104718593155221",
["line-style"]="rbxassetid://90176717785772",
["map-pin-search"]="rbxassetid://89065012915078",
["message-circle-check"]="rbxassetid://132772297689418",
["message-square-check"]="rbxassetid://125789987055668",metronome=
"rbxassetid://101991829345965",
["mirror-rectangular"]="rbxassetid://109046769760336",
["mirror-round"]="rbxassetid://121534049429097",
["mouse-left"]="rbxassetid://99144293708743",
["mouse-right"]="rbxassetid://88331710212594",
["printer-x"]="rbxassetid://103002721801548",
["radio-off"]="rbxassetid://80359258046586",road=
"rbxassetid://120251329173530",scooter=
"rbxassetid://100035452787934",
["search-alert"]="rbxassetid://127597984617505",
["shelving-unit"]="rbxassetid://80116568514793",
["shield-cog-corner"]="rbxassetid://111694066132698",
["shield-cog"]="rbxassetid://129235695057857",
["sport-shoe"]="rbxassetid://120495992692630",
["square-arrow-right-enter"]="rbxassetid://138867831495334",
["square-arrow-right-exit"]="rbxassetid://133688575845430",
["square-centerline-dashed-horizontal"]="rbxassetid://77780104374341",
["square-centerline-dashed-vertical"]="rbxassetid://107878435803525",stone=
"rbxassetid://135161057497830",toolbox=
"rbxassetid://85341033903792",
["towel-rack"]="rbxassetid://125223915620991",
["user-key"]="rbxassetid://105403041782190",
["user-round-key"]="rbxassetid://124547549008939",van=
"rbxassetid://122066377022942",
["waves-arrow-down"]="rbxassetid://129215220911792",
["waves-arrow-up"]="rbxassetid://102314705716217",
["weight-tilde"]="rbxassetid://112081212176951",
["x-line-top"]="rbxassetid://140592656289509",
["zodiac-aquarius"]="rbxassetid://74560047770362",
["zodiac-aries"]="rbxassetid://73255859670234",
["zodiac-cancer"]="rbxassetid://131985162532947",
["zodiac-capricorn"]="rbxassetid://97859568140652",
["zodiac-gemini"]="rbxassetid://80997588122992",
["zodiac-leo"]="rbxassetid://75509406718106",
["zodiac-libra"]="rbxassetid://113222735060218",
["zodiac-ophiuchus"]="rbxassetid://129180108892480",
["zodiac-pisces"]="rbxassetid://95845819440327",
["zodiac-sagittarius"]="rbxassetid://82651026742181",
["zodiac-scorpio"]="rbxassetid://113640924054631",
["zodiac-taurus"]="rbxassetid://123053219704400",
["zodiac-virgo"]="rbxassetid://99462994613661",
}end function a.h():typeof(__modImpl())local b=a.cache.h if not b then b={c=__modImpl()}a.cache.h=b end return b.c end end do local function __modImpl()



local b=a.g()
local c=a.h()

local d={}

local e:{[string]:string}={}

function d.Get(f:any):string?
if f==nil or f==""then
return nil
end
if typeof(f)=="number"then
return"rbxassetid://"..f
end
if typeof(f)~="string"then
return nil
end
if string.find(f,"^rbxasset")or string.find(f,"^http")then
return f
end
local g=string.gsub(f,"^lucide:","")
return e[g]or c[g]
end


function d.Add(f:{[string]:string|number})
for g,h in f do
e[g]=if typeof(h)=="number"then"rbxassetid://"..h else h
end
end


function d.Image(f:any,g:number,h:string?,i:{[string]:any}?):ImageLabel
local j:{[string]:any}={
Name="Icon",
BackgroundTransparency=1,
Image=d.Get(f)or"",
Size=UDim2.fromOffset(g,g),
ScaleType=Enum.ScaleType.Fit,
Theme={ImageColor3=h or"Icon"},
}
for k,l in i or{}do
j[k]=l
end
return b.New("ImageLabel",j)
end

return d end function a.i():typeof(__modImpl())local b=a.cache.i if not b then b={c=__modImpl()}a.cache.i=b end return b.c end end do local function __modImpl()



local b=a.a()

local c=b.extend(nil,"Maid")

function c.init(d)
d._tasks={}
end

function c.Give<T>(d,e:T):T
table.insert(d._tasks,e)
return e
end

local function clean(d:any)
local e=typeof(d)
if e=="function"then
d()
elseif e=="RBXScriptConnection"then
d:Disconnect()
elseif e=="Instance"then
d:Destroy()
elseif e=="thread"then
pcall(task.cancel,d)
elseif e=="table"then
if typeof(d.Destroy)=="function"then
d:Destroy()
elseif typeof(d.Disconnect)=="function"then
d:Disconnect()
end
end
end

function c.Clean(d)
local e=d._tasks
d._tasks={}

for f=#e,1,-1 do
local g,h=pcall(clean,e[f])
if not g then
warn("[SantiUI] Maid:",h)
end
end
end

c.Destroy=c.Clean

return c end function a.j():typeof(__modImpl())local b=a.cache.j if not b then b={c=__modImpl()}a.cache.j=b end return b.c end end do local function __modImpl()


local b=a.a()
local c=a.j()
local d=a.b()

local e=b.extend(nil,"Component")

function e.init(f)
f.Maid=c.new()
f.Destroyed=false
f.Destroying=d.new()
f.Root=nil::GuiObject?
end


function e.Give<T>(f,g:T):T
return f.Maid:Give(g)
end

function e.SetVisible(f,g:boolean)
if f.Root then
f.Root.Visible=g
end
end

function e.Destroy(f)
if f.Destroyed then
return
end
f.Destroyed=true
f.Destroying:Fire()
f.Maid:Clean()
if f.Root then
f.Root:Destroy()
f.Root=nil
end
f.Destroying:DisconnectAll()
end

return e end function a.k():typeof(__modImpl())local b=a.cache.k if not b then b={c=__modImpl()}a.cache.k=b end return b.c end end do local function __modImpl()



local b=a.a()
local c=a.j()
local d=a.b()
local e=a.f()

local f=e.UserInputService

local g=4

local h=b.extend(nil,"Draggable")

function h.init(i,j:GuiObject,k:GuiObject)
i.Handle=j
i.Target=k
i.Enabled=true
i.Moved=false
i.Dragging=false
i.Ended=d.new()
i._maid=c.new()

local l:InputObject?
local m=Vector2.zero
local n=k.Position

i._maid:Give(j.InputBegan:Connect(function(o:InputObject)
if not i.Enabled or l then
return
end
local p=o.UserInputType
if p~=Enum.UserInputType.MouseButton1 and p~=Enum.UserInputType.Touch then
return
end
l=o
i.Dragging=true
i.Moved=false
m=Vector2.new(o.Position.X,o.Position.Y)
n=k.Position
end))

i._maid:Give(f.InputChanged:Connect(function(o:InputObject)
if not l then
return
end
local p=o.UserInputType
local q=(p==Enum.UserInputType.MouseMovement and l.UserInputType==Enum.UserInputType.MouseButton1)
or o==l
if not q then
return
end
local r=Vector2.new(o.Position.X,o.Position.Y)-m
if not i.Moved and r.Magnitude<g then
return
end
i.Moved=true
k.Position=UDim2.new(
n.X.Scale,
n.X.Offset+r.X,
n.Y.Scale,
n.Y.Offset+r.Y
)
end))

i._maid:Give(f.InputEnded:Connect(function(o:InputObject)
if not l then
return
end
if o==l or o.UserInputType==l.UserInputType then
l=nil
i.Dragging=false
i.Ended:Fire(i.Moved)
end
end))
end

function h.Destroy(i)
i._maid:Clean()
i.Ended:DisconnectAll()
end

return h end function a.l():typeof(__modImpl())local b=a.cache.l if not b then b={c=__modImpl()}a.cache.l=b end return b.c end end do local function __modImpl()





local b=a.a()
local c=a.k()
local d=a.g()
local e=a.i()
local f=a.e()
local g=a.c()

local h=b.extend(c,"Element")
h.Kind="Element"







function h.init(i,j:any,k:{[string]:any})
c.init(i)
i.Container=j
i.Window=j.Window
i.Tab=j.Tab
i.Config=k
i.Title=k.Title or""
i.Desc=k.Desc
i.Callback=k.Callback or function(...)end
i.Locked=false
i:Build()
if k.Locked then
i:Lock(if typeof(k.Locked)=="string"then k.Locked else k.LockedTitle)
end
if k.Tooltip and i.Window and i.Window.Tooltip then
i.Window.Tooltip:Attach(i,i.Root,k.Tooltip)
end
end


function h.Build(i)
i:BuildRow{}
end


function h.Fire(i,...)
local j=i.Callback
local k=table.pack(...)
task.spawn(function()
local l,m=pcall(j,table.unpack(k,1,k.n))
if not l then
warn(`[SantiUI] {i.Kind} «{i.Title}»: {m}`)
end
end)
end

function h.BuildRow(i,j:RowOptions__DARKLUA_TYPE_d)
local k=j.Stacked==true

local l=d.Frame{
Name=i.Kind,
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
}
i.Root=l


i.HighlightFrame=d.New("Frame",{
Name="Highlight",
BackgroundTransparency=1,
Position=UDim2.fromOffset(-8,3),
Size=UDim2.new(1,16,1,-6),
ZIndex=0,
Theme={BackgroundColor3="Accent"},
Parent=l,
},{
d.Corner(g.Radius.Row),
d.Stroke("Accent",1),
})




local m=d.Frame({
Name="Content",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
ZIndex=1,
Parent=l,
},{
d.Padding(g.Size.RowPad,0,g.Size.RowPad,0),
})
i.Content=m

local n=d.List(
if k then Enum.FillDirection.Vertical else Enum.FillDirection.Horizontal,
if k then 9 else g.Size.Gap,
{VerticalAlignment=Enum.VerticalAlignment.Center}
)
n.Parent=m


local o=m
if k then
o=d.Frame({
Name="Line",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=1,
Parent=m,
},{
d.List(Enum.FillDirection.Horizontal,g.Size.Gap,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
end

if j.Icon then
local p=d.New("Frame",{
Name="IconBox",
Size=UDim2.fromOffset(30,30),
LayoutOrder=0,
Theme={BackgroundColor3="Surface"},
Parent=o,
},{
d.Corner(9),
d.Stroke("Outline",g.Alpha.CardOutline),
e.Image(j.Icon,g.Size.Icon,"Icon",{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
}),
})
i.IconBox=p
end

local p=d.Frame({
Name="Text",
Size=UDim2.new(0,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=1,
Parent=o,
},{
d.List(Enum.FillDirection.Vertical,2,{VerticalAlignment=Enum.VerticalAlignment.Center}),
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
d.New("UISizeConstraint",{MinSize=Vector2.new(0,g.Size.Row-g.Size.RowPad*2)}),
})
i.TitleLabel=d.Text{
Name="Title",
Text=i.Title,
Visible=i.Title~="",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
FontFace=g.Font(g.Weight.Medium),
LayoutOrder=1,
Parent=p,
}
i.DescLabel=d.Text{
Name="Desc",
Text=i.Desc or"",
Visible=i.Desc~=nil and i.Desc~="",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=g.Text.Small,
LayoutOrder=2,
Theme={TextColor3="TextMuted"},
Parent=p,
}


i.Slot=d.Frame({
Name="Slot",
Size=if k then UDim2.new(1,0,0,0)else UDim2.new(0,0,0,0),
AutomaticSize=if k then Enum.AutomaticSize.Y else Enum.AutomaticSize.XY,
LayoutOrder=if k then 2 else 3,
Parent=if k then m else o,
},{
d.List(Enum.FillDirection.Horizontal,8,{
VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Right,
}),
})


i.Divider=d.New("Frame",{
Name="Divider",
BorderSizePixel=0,
AnchorPoint=Vector2.new(0,1),
Position=UDim2.fromScale(0,1),
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=g.Alpha.Divider,
ZIndex=2,
Theme={BackgroundColor3="Outline"},
Parent=l,
})

if j.Interactive then
local q=d.Hitbox{Name="Hit",ZIndex=4,Parent=l}
i.Hit=q
i:Give(q.MouseEnter:Connect(function()
if not i.Locked then
d.Tween(i.HighlightFrame,{BackgroundTransparency=0.96},g.Motion.Hover)
f.Rebind(i.HighlightFrame,"BackgroundColor3","Outline")
end
end))
i:Give(q.MouseLeave:Connect(function()
d.Tween(i.HighlightFrame,{BackgroundTransparency=1},g.Motion.Hover)
end))

i:Give(q.MouseButton1Down:Connect(function()
if not i.Locked then
f.Rebind(i.HighlightFrame,"BackgroundColor3","Outline")
d.Tween(i.HighlightFrame,{BackgroundTransparency=0.92},g.Motion.Press)
end
end))
i:Give(q.MouseButton1Up:Connect(function()
d.Tween(i.HighlightFrame,{BackgroundTransparency=0.96},g.Motion.Switch)
end))
end

i:_hideHighlightStroke()
return l
end

function h._hideHighlightStroke(i)
local j=i.HighlightFrame and i.HighlightFrame:FindFirstChildOfClass"UIStroke"
if j then
j.Transparency=1
end
end

function h.SetTitle(i,j:string)
i.Title=j
if i.TitleLabel then
i.TitleLabel.Text=j
i.TitleLabel.Visible=j~=""
end
end

function h.SetDesc(i,j:string?)
i.Desc=j
if i.DescLabel then
i.DescLabel.Text=j or""
i.DescLabel.Visible=j~=nil and j~=""
end
end


function h.Lock(i,j:string?)
i.Locked=true
if not i.Root then
return
end
if not i.LockOverlay then
local k=d.New("TextButton",{
Name="Locked",
Text="",
AutoButtonColor=false,
Position=UDim2.fromOffset(-8,3),
Size=UDim2.new(1,16,1,-6),
BackgroundTransparency=0.22,
ZIndex=20,
Theme={BackgroundColor3="Overlay"},
Parent=i.Root,
},{
d.Corner(g.Radius.Row),
d.List(Enum.FillDirection.Horizontal,8,{
HorizontalAlignment=Enum.HorizontalAlignment.Center,
VerticalAlignment=Enum.VerticalAlignment.Center,
}),
e.Image("lock",14,"TextSoft",{ZIndex=21,LayoutOrder=1}),
})
i.LockLabel=d.Text{
Text="",
AutomaticSize=Enum.AutomaticSize.XY,
ZIndex=21,
LayoutOrder=2,
Theme={TextColor3="TextSoft"},
Parent=k,
}
i.LockOverlay=k
end
i.LockLabel.Text=j or"Locked"
i.LockOverlay.Visible=true
end

function h.Unlock(i)
i.Locked=false
if i.LockOverlay then
i.LockOverlay.Visible=false
end
end


function h.Highlight(i)
local j=i.HighlightFrame
if not j then
return
end
local k=j:FindFirstChildOfClass"UIStroke"
f.Rebind(j,"BackgroundColor3","Accent")
j.BackgroundTransparency=0.92
if k then
k.Transparency=0.45
end
task.delay(1.4,function()
if i.Destroyed then
return
end
d.Tween(j,{BackgroundTransparency=1},g.Motion.Open)
if k then
d.Tween(k,{Transparency=1},g.Motion.Open)
end
end)
end

function h.SetVisible(i,j:boolean)
c.SetVisible(i,j)
if i.Container then
i.Container:_refreshDividers()
end
end


function h.SearchText(i):string
return string.lower(i.Title.." "..(i.Desc or""))
end

function h.Destroy(i)
if i.Destroyed then
return
end
if i.Container and i.Container._removeElement then
i.Container:_removeElement(i)
end
c.Destroy(i)
end

return h end function a.m():typeof(__modImpl())local b=a.cache.m if not b then b={c=__modImpl()}a.cache.m=b end return b.c end end do local function __modImpl()



local b=a.a()
local c=a.m()
local d=a.g()
local e=a.i()
local f=a.e()
local g=a.c()

local h=b.extend(c,"Toggle")
h.Kind="Toggle"

function h.init(i,j,k)
i.Value=k.Value==true or k.Default==true
i.Type=k.Type or"Toggle"
c.init(i,j,k)
end

function h.Build(i)
i:BuildRow{Interactive=true,Icon=i.Config.Icon}

if i.Type=="Checkbox"then
local j=g.Size.Checkbox
i.Control=d.New("Frame",{
Name="Checkbox",
Size=UDim2.fromOffset(j,j),
BackgroundTransparency=1,
Theme={BackgroundColor3="Accent"},
Parent=i.Slot,
},{
d.Corner(g.Radius.Small),
})
i.Stroke=d.Stroke("Outline",0.78,1.5)
i.Stroke.Parent=i.Control
i.Check=e.Image("check",12,"Knob",{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
ImageTransparency=1,
Parent=i.Control,
})
else
local j=g.Size.Toggle
i.Control=d.New("Frame",{
Name="Switch",
Size=UDim2.fromOffset(j.X,j.Y),
BackgroundTransparency=g.Alpha.TrackOff,
Theme={BackgroundColor3="Outline"},
Parent=i.Slot,
},{
d.Corner(g.Radius.Pill),
})
i.Knob=d.New("Frame",{
Name="Knob",
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,2,0.5,0),
Size=UDim2.fromOffset(g.Size.Knob,g.Size.Knob),
Theme={BackgroundColor3="Knob"},
Parent=i.Control,
},{
d.Corner(g.Radius.Pill),
})
end

i:Give(i.Hit.Activated:Connect(function()
if not i.Locked then
i:Set(not i.Value)
end
end))

i:_render(false)
end

function h._render(i,j:boolean)
local k=if j then g.Motion.Switch else TweenInfo.new(0)
local l=i.Value
if i.Type=="Checkbox"then
d.Tween(i.Control,{BackgroundTransparency=if l then 0 else 1},k)
d.Tween(i.Stroke,{Transparency=if l then 1 else 0.78},k)
d.Tween(i.Check,{ImageTransparency=if l then 0 else 1},k)

if j and l then
local m=i.Check:FindFirstChild"Pop"or d.New("UIScale",{Name="Pop",Parent=i.Check})
m.Scale=0.5
d.Tween(m,{Scale=1},g.Motion.Release)
end
else
if l then
f.Rebind(i.Control,"BackgroundColor3","Accent",k)
else
f.Rebind(i.Control,"BackgroundColor3","Outline",k)
end
d.Tween(i.Control,{BackgroundTransparency=if l then 0 else g.Alpha.TrackOff},k)
local m=if l then g.Size.Toggle.X-g.Size.Knob-2 else 2
d.Tween(i.Knob,{Position=UDim2.new(0,m,0.5,0)},if j then g.Motion.Slide else k)

if j then
local n=i.Knob:FindFirstChild"Pulse"or d.New("UIScale",{Name="Pulse",Parent=i.Knob})
local o=d.Tween(n,{Scale=1.14},g.Motion.Press)
o.Completed:Once(function()
d.Tween(n,{Scale=1},g.Motion.Release)
end)
end
end
end

function h.Set(i,j:boolean,k:boolean?)
j=j==true
local l=j~=i.Value
i.Value=j
if i.Root then
i:_render(true)
end
if l and k~=false then
i:Fire(j)
end
end

return h end function a.n():typeof(__modImpl())local b=a.cache.n if not b then b={c=__modImpl()}a.cache.n=b end return b.c end end do local function __modImpl()




local b=a.a()
local c=a.m()
local d=a.g()
local e=a.f()
local f=a.c()

local g=e.UserInputService

local h=b.extend(c,"Slider")
h.Kind="Slider"

local function decimals(i:number):number
local j=tostring(i)
local k=string.find(j,"%.")
return if k then#j-k else 0
end

function h.init(i,j,k)
local l=k.Value or{}
i.Min=l.Min or k.Min or 0
i.Max=l.Max or k.Max or 100
i.Step=k.Step or 1
i.Suffix=k.Suffix or""
i.Value=i:_snap(l.Default or k.Default or i.Min)
c.init(i,j,k)
end

function h._snap(i,j:number):number
local k=i.Step
local l=math.floor((j-i.Min)/k+0.5)*k+i.Min
l=math.clamp(l,i.Min,i.Max)
local m=decimals(k)
local n=10^m
return math.floor(l*n+0.5)/n
end

function h._format(i,j:number):string
local k=decimals(i.Step)
local l=if k>0 then string.format(`%.{k}f`,j)else tostring(math.floor(j+0.5))
return l..i.Suffix
end

function h.Build(i)
i:BuildRow{Stacked=true}


local j=d.New("TextBox",{
Name="Value",
BackgroundTransparency=1,
Text=i:_format(i.Value),
ClearTextOnFocus=false,
FontFace=f.Font(),
TextSize=f.Text.Small,
TextXAlignment=Enum.TextXAlignment.Right,
Size=UDim2.fromOffset(60,16),
LayoutOrder=3,
Theme={TextColor3="TextMuted"},
Parent=i.Content:FindFirstChild"Line",
})
i.ValueBox=j

local k=d.New("Frame",{
Name="Track",
Size=UDim2.new(1,0,0,f.Size.Track),
BackgroundTransparency=f.Alpha.Track,
Theme={BackgroundColor3="Outline"},
Parent=i.Slot,
},{
d.Corner(f.Radius.Pill),
})
i.Fill=d.New("Frame",{
Name="Fill",
Size=UDim2.fromScale(0,1),
Theme={BackgroundColor3="Accent2"},
Parent=k,
},{
d.Corner(f.Radius.Pill),
})
local l=d.New("Frame",{
Name="Thumb",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0,0.5),
Size=UDim2.fromOffset(f.Size.Thumb,f.Size.Thumb),
ZIndex=3,
Theme={BackgroundColor3="Knob"},
Parent=k,
},{
d.Corner(f.Radius.Pill),
})

local m=d.Stroke("Accent2",0.75,3)
m.Parent=l
i.Thumb=l
i.Track=k


local n=d.Hitbox{
Name="Hit",
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,-8,0.5,0),
Size=UDim2.new(1,16,0,22),
Parent=k,
}

local o:InputObject?
local function updateFrom(p:number)
local q=math.clamp((p-k.AbsolutePosition.X)/math.max(k.AbsoluteSize.X,1),0,1)
i:Set(i.Min+(i.Max-i.Min)*q)
end

i:Give(n.InputBegan:Connect(function(p:InputObject)
if i.Locked then
return
end
local q=p.UserInputType
if q==Enum.UserInputType.MouseButton1 or q==Enum.UserInputType.Touch then
o=p
updateFrom(p.Position.X)
end
end))
i:Give(g.InputChanged:Connect(function(p:InputObject)
if not o then
return
end
if p.UserInputType==Enum.UserInputType.MouseMovement or p==o then
updateFrom(p.Position.X)
end
end))
i:Give(g.InputEnded:Connect(function(p:InputObject)
if o and(p==o or p.UserInputType==o.UserInputType)then
o=nil
end
end))

i:Give(j.FocusLost:Connect(function()
local p=tonumber((string.gsub(j.Text,"[^%d%.%-]","")))
if p and not i.Locked then
i:Set(p)
end
j.Text=i:_format(i.Value)
end))

i:_render(false)
end

function h._render(i,j:boolean)
local k=if i.Max>i.Min then(i.Value-i.Min)/(i.Max-i.Min)else 0
local l=if j then TweenInfo.new(0.08,Enum.EasingStyle.Quad)else TweenInfo.new(0)
d.Tween(i.Fill,{Size=UDim2.fromScale(k,1)},l)
d.Tween(i.Thumb,{Position=UDim2.fromScale(k,0.5)},l)
if not i.ValueBox:IsFocused()then
i.ValueBox.Text=i:_format(i.Value)
end
end

function h.Set(i,j:number,k:boolean?)
local l=i:_snap(tonumber(j)or i.Min)
local m=l~=i.Value
i.Value=l
if i.Root then
i:_render(true)
end
if m and k~=false then
i:Fire(l)
end
end

function h.SetMin(i,j:number)
i.Min=j
i:Set(i.Value)
end

function h.SetMax(i,j:number)
i.Max=j
i:Set(i.Value)
end

return h end function a.o():typeof(__modImpl())local b=a.cache.o if not b then b={c=__modImpl()}a.cache.o=b end return b.c end end do local function __modImpl()



local b=a.a()
local c=a.k()
local d=a.g()
local e=a.i()
local f=a.e()
local g=a.c()

local h=b.extend(c,"Menu")














local i=32
local j=260

function h.init(k,l:any,m:GuiObject,n:MenuOptions__DARKLUA_TYPE_f)
c.init(k)
k.Window=l
k.Options=n
k.Query=""
k.Rows={}

local o=l.Overlay


local p=d.Hitbox{Name="MenuBackdrop",ZIndex=50,Parent=o}
k:Give(p)
k:Give(p.Activated:Connect(function()
k:Destroy()
end))

local q=n.Width or math.max(m.AbsoluteSize.X/l:GetScale(),200)

local r=d.Frame{
Name="Menu",
Size=UDim2.fromOffset(q,0),
AutomaticSize=Enum.AutomaticSize.Y,
ZIndex=51,
Parent=o,
}
k.Root=r
d.Shadow(24,0.5,50).Parent=r
local s=d.New("Frame",{
Name="Panel",
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
ZIndex=51,
Theme={BackgroundColor3="Surface"},
Parent=r,
},{
d.Corner(12),
d.Stroke("Outline",0.92),
d.Padding(5),
d.List(Enum.FillDirection.Vertical,2),
})
k.Panel=s

if n.Search or#n.Items>7 then
k:_buildSearch(s)
end

local t=d.New("ScrollingFrame",{
Name="Items",
BackgroundTransparency=1,
BorderSizePixel=0,
Size=UDim2.new(1,0,0,0),
CanvasSize=UDim2.new(),
AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollBarThickness=3,
ScrollBarImageTransparency=g.Alpha.Scrollbar,
ScrollingDirection=Enum.ScrollingDirection.Y,
LayoutOrder=2,
ZIndex=52,
Parent=s,
},{
d.List(Enum.FillDirection.Vertical,2),
})
k.List=t

for u,v in n.Items do
k:_buildRow(v,u)
end

if n.Multi then
k:_buildFooter(s)
end

k:_refresh()
k:_position(m)
k:_animateIn()
k:Give(l.Destroying:Connect(function()
k:Destroy()
end))
end

function h._buildSearch(k,l:Frame)
local m=d.New("Frame",{
Name="Search",
Size=UDim2.new(1,0,0,30),
BackgroundTransparency=0.96,
LayoutOrder=1,
ZIndex=52,
Theme={BackgroundColor3="Field"},
Parent=l,
},{
d.Corner(g.Radius.Field),
d.Padding(0,10,0,10),
d.List(Enum.FillDirection.Horizontal,8,{VerticalAlignment=Enum.VerticalAlignment.Center}),
e.Image("search",13,"TextMuted",{ZIndex=53,LayoutOrder=1}),
})
local n=d.New("TextBox",{
BackgroundTransparency=1,
Text="",
PlaceholderText="Search…",
ClearTextOnFocus=false,
FontFace=g.Font(),
TextSize=g.Text.Small,
TextXAlignment=Enum.TextXAlignment.Left,
Size=UDim2.fromScale(0,1),
LayoutOrder=2,
ZIndex=53,
Theme={TextColor3="Text",PlaceholderColor3="TextMuted"},
Parent=m,
},{
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
k:Give(n:GetPropertyChangedSignal"Text":Connect(function()
k.Query=string.lower(n.Text)
k:_filter()
end))
end

function h._buildRow(k,l:Item__DARKLUA_TYPE_e,m:number)
local n=k.Options
local o=d.New("TextButton",{
Name=l.Title,
Text="",
AutoButtonColor=false,
Size=UDim2.new(1,0,0,i),
BackgroundTransparency=1,
LayoutOrder=m,
ZIndex=53,
Theme={BackgroundColor3="Outline"},
Parent=k.List,
},{
d.Corner(g.Radius.Option),
d.Padding(0,9,0,9),
d.List(Enum.FillDirection.Horizontal,9,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})

local p
if n.Multi then
p=d.New("Frame",{
Name="Check",
Size=UDim2.fromOffset(16,16),
LayoutOrder=1,
ZIndex=54,
Theme={BackgroundColor3="Accent"},
Parent=o,
},{
d.Corner(g.Radius.Small),
d.Stroke("Outline",0.75,1.5),
e.Image("check",10,"Knob",{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
ZIndex=55,
}),
})
end
if l.Icon then
e.Image(l.Icon,15,"Icon",{LayoutOrder=2,ZIndex=54,Parent=o})
end
local q=d.Text({
Name="Label",
Text=l.Title,
Size=UDim2.fromScale(0,1),
TextTruncate=Enum.TextTruncate.AtEnd,
LayoutOrder=3,
ZIndex=54,
Theme={TextColor3=if l.Locked then"TextDisabled"else"TextSoft"},
Parent=o,
},{
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
q:SetAttribute("Locked",l.Locked==true)
local r
if l.Locked then
d.Text{
Text="Locked",
AutomaticSize=Enum.AutomaticSize.X,
Size=UDim2.fromScale(0,1),
TextSize=g.Text.Small,
LayoutOrder=4,
ZIndex=54,
Theme={TextColor3="TextDisabled"},
Parent=o,
}
elseif not n.Multi then
r=e.Image("check",14,"Accent",{LayoutOrder=4,ZIndex=54,Parent=o})
end

k:Give(o.MouseEnter:Connect(function()
if not l.Locked then
d.Tween(o,{BackgroundTransparency=g.Alpha.Selected},g.Motion.Hover)
end
end))
k:Give(o.MouseLeave:Connect(function()
k:_paintRow(l.Title,o,q)
end))
k:Give(o.Activated:Connect(function()
if l.Locked then
return
end
n.OnPick(l.Title)
if n.Multi then
k:_refresh()
else
k:Destroy()
end
end))

table.insert(k.Rows,{title=l.Title,row=o,check=p,mark=r,label=q,item=l})
end

function h._paintRow(k,l:string,m:TextButton,n:TextLabel)
local o=k.Options.Selected[l]==true
d.Tween(m,{
BackgroundTransparency=if o and not k.Options.Multi then g.Alpha.Selected else 1,
},g.Motion.Hover)
if not n:GetAttribute"Locked"then
f.Rebind(n,"TextColor3",if o then"Text"else"TextSoft")
end
end

function h._buildFooter(k,l:Frame)
d.New("Frame",{
Name="Line",
BorderSizePixel=0,
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=g.Alpha.Divider,
LayoutOrder=3,
ZIndex=52,
Theme={BackgroundColor3="Outline"},
Parent=l,
})
local m=d.Frame({
Name="Footer",
Size=UDim2.new(1,0,0,i),
LayoutOrder=4,
ZIndex=52,
Parent=l,
},{
d.Padding(0,9,0,9),
})
k.CountLabel=d.Text{
Size=UDim2.fromScale(0.6,1),
TextSize=g.Text.Small,
ZIndex=53,
Theme={TextColor3="TextMuted"},
Parent=m,
}
local n=d.New("TextButton",{
Text="Clear",
AutoButtonColor=false,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(1,0),
Position=UDim2.fromScale(1,0),
Size=UDim2.fromScale(0.4,1),
FontFace=g.Font(),
TextSize=g.Text.Small,
TextXAlignment=Enum.TextXAlignment.Right,
ZIndex=53,
Theme={TextColor3="TextSoft"},
Parent=m,
})
k:Give(n.Activated:Connect(function()
if k.Options.OnClear then
k.Options.OnClear()
end
k:_refresh()
end))
end

function h._refresh(k)
local l=0
for m,n in k.Rows do
local o=k.Options.Selected[n.title]==true
if o then
l+=1
end
if n.check then
n.check.BackgroundTransparency=if o then 0 else 1
local p=n.check:FindFirstChildOfClass"UIStroke"
if p then
p.Transparency=if o then 1 else 0.75
end
local q=n.check:FindFirstChild"Icon"::ImageLabel?
if q then
q.ImageTransparency=if o then 0 else 1
end
end
if n.mark then
n.mark.Visible=o
end
if not n.item.Locked then
k:_paintRow(n.title,n.row,n.label)
end
end
if k.CountLabel then
k.CountLabel.Text=`{l} selected`
end
end

function h._filter(k)
local l=k.Query
for m,n in k.Rows do
n.row.Visible=l==""or string.find(string.lower(n.title),l,1,true)~=nil
end
k:_fitHeight()
end

function h._fitHeight(k)
local l=0
for m,n in k.Rows do
if n.row.Visible then
l+=1
end
end
local m=math.min(l*(i+2),j)
k.List.Size=UDim2.new(1,0,0,math.max(m,i))
end


function h._position(k,l:GuiObject)
k:_fitHeight()
local m=k.Window
local n=m:GetScale()
local o=m.Overlay.AbsolutePosition
local p=m.Overlay.AbsoluteSize/n
local q=(l.AbsolutePosition-o)/n
local r=l.AbsoluteSize/n
local s=k.Root::Frame
local t=k.Panel::Frame
local u=s.Size.X.Offset


local v=k.List.Size.Y.Offset+10
if k.Options.Multi then
v+=i+5
end
if t:FindFirstChild"Search"then
v+=32
end

local w=math.clamp(q.X+r.X-u,8,math.max(p.X-u-8,8))
local x=q.Y+r.Y+6
if x+v>p.Y-8 then
x=math.max(q.Y-v-6,8)
end
s.Position=UDim2.fromOffset(w,x)
k._openedUp=x<q.Y
end


function h._animateIn(k)
local l=k.Root::Frame
local m=l.Position
local n=d.New("UIScale",{Scale=0.94,Parent=l})
l.Position=m+UDim2.fromOffset(0,if k._openedUp then 8 else-8)
d.Tween(n,{Scale=1},g.Motion.Pop)
d.Tween(l,{Position=m},g.Motion.Slide)
end

function h.Destroy(k)
if k.Destroyed then
return
end
local l=k.Options.OnClose
c.Destroy(k)
if l then
l()
end
end

return h end function a.p():typeof(__modImpl())local b=a.cache.p if not b then b={c=__modImpl()}a.cache.p=b end return b.c end end do local function __modImpl()





local b=a.a()
local c=a.m()
local d=a.p()
local e=a.g()
local f=a.i()
local g=a.e()
local h=a.c()

local i=b.extend(c,"Dropdown")
i.Kind="Dropdown"

local function normalize(j:{any}):{any}
local k={}
for l,m in j or{}do
if typeof(m)=="table"then
table.insert(k,{
Title=tostring(m.Title or m.Name or m[1]),
Desc=m.Desc,
Icon=m.Icon,
Locked=m.Locked,
})
else
table.insert(k,{Title=tostring(m)})
end
end
return k
end

function i.init(j,k,l)
j.Multi=l.Multi==true
j.AllowNone=l.AllowNone==true or j.Multi
j.Items=normalize(l.Values)
local m=l.Value or l.Default
if j.Multi then
j.Value=if typeof(m)=="table"then table.clone(m)else(if m~=nil then{m}else{})
else
j.Value=m
if j.Value==nil and not j.AllowNone and j.Items[1]then
j.Value=j.Items[1].Title
end
end
c.init(j,k,l)
if l.FireOnCreate~=false then
j:Fire(j:_callbackValue())
end
end

function i.Build(j)
j:BuildRow{Interactive=true}

local k=e.New("Frame",{
Name="Select",
Size=UDim2.fromOffset(0,h.Size.Control),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=h.Alpha.Field,
Theme={BackgroundColor3="Field"},
Parent=j.Slot,
},{
e.Corner(h.Radius.Field),
e.Padding(0,8,0,10),
e.List(Enum.FillDirection.Horizontal,6,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
j.Stroke=e.Stroke("Outline",h.Alpha.Outline)
j.Stroke.Parent=k
j.ValueLabel=e.Text({
Name="Value",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=h.Text.Small,
TextTruncate=Enum.TextTruncate.AtEnd,
LayoutOrder=1,
Parent=k,
},{
e.New("UISizeConstraint",{MaxSize=Vector2.new(150,math.huge)}),
})

j.MoreTag=e.New("Frame",{
Name="More",
Size=UDim2.fromOffset(0,18),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=0.84,
Visible=false,
LayoutOrder=2,
Theme={BackgroundColor3="Accent"},
Parent=k,
},{
e.Corner(h.Radius.Pill),
e.Padding(0,6,0,6),
})
j.MoreLabel=e.Text{
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=h.Text.Caption,
FontFace=h.Font(h.Weight.Medium),
Theme={TextColor3="AccentText"},
Parent=j.MoreTag,
}
j.Chevron=f.Image("chevron-down",13,"TextMuted",{LayoutOrder=3,Parent=k})
j.Pill=k

j:Give(j.Hit.Activated:Connect(function()
if j.Locked then
return
end
if j.Menu then
j:Close()
else
j:Open()
end
end))

j:_render()
end

function i._selectedSet(j):{[string]:boolean}
local k={}
if j.Multi then
for l,m in j.Value do
k[tostring(m)]=true
end
elseif j.Value~=nil then
k[tostring(j.Value)]=true
end
return k
end

function i._callbackValue(j):any
if j.Multi then
return table.clone(j.Value)
end
return j.Value
end

function i._render(j)
if not j.ValueLabel then
return
end
local k,l="",0
if j.Multi then
local m=#j.Value
if m==0 then
k="None"
else
local n={}
for o=1,math.min(m,2)do
table.insert(n,tostring(j.Value[o]))
end
k=table.concat(n,", ")
l=m-#n
end
else
k=if j.Value~=nil then tostring(j.Value)else"None"
end
j.ValueLabel.Text=k
g.Rebind(j.ValueLabel,"TextColor3",if k=="None"then"TextMuted"else"Text")
j.MoreTag.Visible=l>0
j.MoreLabel.Text=`+{l}`
end

function i._focusStyle(j,k:boolean)
g.Rebind(j.Stroke,"Color",if k then"Accent"else"Outline",h.Motion.Hover)
e.Tween(j.Stroke,{Transparency=if k then 0 else h.Alpha.Outline},h.Motion.Hover)
e.Tween(j.Chevron,{Rotation=if k then 180 else 0},h.Motion.Switch)
end

function i._pick(j,k:string)
if j.Multi then
local l=table.find(j.Value,k)
if l then
table.remove(j.Value,l)
else
table.insert(j.Value,k)
end
else
if j.Value==k and j.AllowNone then
j.Value=nil
else
j.Value=k
end
end
j:_render()
j:Fire(j:_callbackValue())
end

function i.Open(j)
if j.Menu or not j.Window or not j.Window.Overlay then
return
end
j.Menu=d.new(j.Window,j.Pill,{
Items=j.Items,
Multi=j.Multi,
Selected=j:_selectedSet(),
Search=j.Config.Search,
Width=math.max(j.Pill.AbsoluteSize.X/j.Window:GetScale(),if j.Multi then 240 else 200),
OnPick=function(k)
j:_pick(k)
if j.Menu then

local l=j.Menu.Options.Selected
table.clear(l)
for m in j:_selectedSet()do
l[m]=true
end
end
end,
OnClear=function()
if j.Multi then
table.clear(j.Value)
table.clear(j.Menu.Options.Selected)
j:_render()
j:Fire(j:_callbackValue())
end
end,
OnClose=function()
j.Menu=nil
if not j.Destroyed then
j:_focusStyle(false)
end
end,
})
j:_focusStyle(true)
end

function i.Close(j)
if j.Menu then
j.Menu:Destroy()
end
end


function i.Select(j,k:any,l:boolean?)
if j.Multi then
j.Value=if typeof(k)=="table"then table.clone(k)else{k}
else
j.Value=k
end
j:_render()
if l~=false then
j:Fire(j:_callbackValue())
end
end


function i.Refresh(j,k:{any})
j.Items=normalize(k)
local l={}
for m,n in j.Items do
l[n.Title]=true
end
if j.Multi then
local m={}
for n,o in j.Value do
if l[tostring(o)]then
table.insert(m,o)
end
end
j.Value=m
elseif j.Value~=nil and not l[tostring(j.Value)]then
j.Value=if j.AllowNone or not j.Items[1]then nil else j.Items[1].Title
end
j:Close()
j:_render()
end

i.SetValues=i.Refresh

function i.Destroy(j)
j:Close()
c.Destroy(j)
end

return i end function a.q():typeof(__modImpl())local b=a.cache.q if not b then b={c=__modImpl()}a.cache.q=b end return b.c end end do local function __modImpl()





local b=a.a()
local c=a.m()
local d=a.g()
local e=a.i()
local f=a.e()
local g=a.c()

local h=b.extend(c,"Input")
h.Kind="Input"

function h.init(i,j,k)
i.Value=tostring(k.Value or k.Default or"")
i.Multiline=k.Type=="Textarea"
c.init(i,j,k)
end

function h.Build(i)
i:BuildRow{Stacked=true}

local j=d.New("Frame",{
Name="Field",
Size=UDim2.new(1,0,0,if i.Multiline then 64 else g.Size.Field),
BackgroundTransparency=g.Alpha.Field,
Theme={BackgroundColor3="Field"},
Parent=i.Slot,
},{
d.Corner(g.Radius.Field),
d.Padding(if i.Multiline then 8 else 0,10,if i.Multiline then 8 else 0,10),
d.List(Enum.FillDirection.Horizontal,8,{
VerticalAlignment=if i.Multiline then Enum.VerticalAlignment.Top else Enum.VerticalAlignment.Center,
}),
})
i.FieldStroke=d.Stroke("Outline",g.Alpha.Outline)
i.FieldStroke.Parent=j

if i.Config.Icon then
e.Image(i.Config.Icon,14,"TextMuted",{LayoutOrder=1,Parent=j})
end

local k=d.New("TextBox",{
Name="Box",
BackgroundTransparency=1,
Text=i.Value,
PlaceholderText=i.Config.Placeholder or"",
ClearTextOnFocus=i.Config.ClearTextOnFocus==true,
MultiLine=i.Multiline,
TextWrapped=i.Multiline,
FontFace=g.Font(),
TextSize=g.Text.Body,
TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=if i.Multiline then Enum.TextYAlignment.Top else Enum.TextYAlignment.Center,
ClipsDescendants=true,
Size=UDim2.fromScale(0,1),
LayoutOrder=2,
Theme={TextColor3="Text",PlaceholderColor3="TextMuted"},
Parent=j,
},{
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
i.Box=k
i.Field=j

i.ErrorLabel=d.Text{
Name="Error",
Text="",
Visible=false,
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=g.Text.Small,
LayoutOrder=3,
Theme={TextColor3="Danger"},
Parent=i.Content,
}

i:Give(k.Focused:Connect(function()
f.Rebind(i.FieldStroke,"Color","Accent",g.Motion.Hover)
d.Tween(i.FieldStroke,{Transparency=0},g.Motion.Hover)
end))
i:Give(k.FocusLost:Connect(function()
i:_unfocusStyle()
i:_commit(k.Text,true)
end))
if i.Config.Live then
i:Give(k:GetPropertyChangedSignal"Text":Connect(function()
if k:IsFocused()then
i:_commit(k.Text,true)
end
end))
end
end

function h._unfocusStyle(i)
local j=i.ErrorLabel.Visible
f.Rebind(i.FieldStroke,"Color",if j then"Danger"else"Outline",g.Motion.Hover)
d.Tween(i.FieldStroke,{Transparency=if j then 0 else g.Alpha.Outline},g.Motion.Hover)
end

function h._commit(i,j:string,k:boolean)
if i.Locked then
i.Box.Text=i.Value
return
end
if i.Config.Numeric then
local l=tonumber(j)
if l==nil and j~=""then
i.Box.Text=i.Value
return
end
end
local l=i.Config.Validate
if l then
local m,n=l(j)
i:SetError(if m then nil else(n or"Invalid value"))
if not m then
return
end
end
local m=j~=i.Value
i.Value=j
if m and k then
i:Fire(if i.Config.Numeric then tonumber(j)else j)
end
end

function h.Set(i,j:any,k:boolean?)
local l=tostring(j or"")
if i.Box then
i.Box.Text=l
end
i:_commit(l,k~=false)
end

function h.SetPlaceholder(i,j:string)
if i.Box then
i.Box.PlaceholderText=j
end
end

function h.SetError(i,j:string?)
if not i.ErrorLabel then
return
end
i.ErrorLabel.Text=j or""
i.ErrorLabel.Visible=j~=nil
if not i.Box:IsFocused()then
i:_unfocusStyle()
end
end

return h end function a.r():typeof(__modImpl())local b=a.cache.r if not b then b={c=__modImpl()}a.cache.r=b end return b.c end end do local function __modImpl()


local b=a.a()
local c=a.m()
local d=a.i()

local e=b.extend(c,"Button")
e.Kind="Button"

function e.Build(f)
f:BuildRow{Interactive=true,Icon=f.Config.Icon}
d.Image(f.Config.RightIcon or"chevron-right",16,"TextMuted",{Parent=f.Slot})
f:Give(f.Hit.Activated:Connect(function()
if not f.Locked then
f:Fire()
end
end))
end

return e end function a.s():typeof(__modImpl())local b=a.cache.s if not b then b={c=__modImpl()}a.cache.s=b end return b.c end end do local function __modImpl()



local b=a.g()
local c=a.i()
local d=a.e()
local e=a.c()

local f={}










local g={
Primary={bg="Primary",text="PrimaryText",alpha=0,weight=e.Weight.SemiBold,gradient=true},
Secondary={bg="Outline",text="Text",alpha=e.Alpha.Field,weight=e.Weight.Medium,stroke=true},
Accent={bg="Accent",text="Knob",alpha=0,weight=e.Weight.SemiBold},
Danger={bg="Danger",text="DangerText",alpha=0,weight=e.Weight.SemiBold},
DangerSoft={bg="Danger",text="Danger",alpha=0.88,weight=e.Weight.Medium},
}


function f.Pill(h:ButtonConfig__DARKLUA_TYPE_g,i:{[string]:any}?):TextButton
local j=g[h.Variant or"Secondary"]or g.Secondary
local k=h.Height or e.Size.Button

local l:{[string]:any}={
Name=h.Title,
Text="",
AutoButtonColor=false,
Size=UDim2.new(0,0,0,k),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=j.alpha,
Theme={BackgroundColor3=j.bg},
}
for m,n in i or{}do
l[m]=n
end

local m=b.New("TextButton",l,{
b.Corner(e.Radius.Pill),
b.Padding(0,16,0,16),
b.List(Enum.FillDirection.Horizontal,7,{
HorizontalAlignment=Enum.HorizontalAlignment.Center,
VerticalAlignment=Enum.VerticalAlignment.Center,
}),
})

if j.gradient then
b.New("UIGradient",{
Rotation=90,
Theme={
Color=function(n)
return ColorSequence.new(n"Primary",n"PrimaryEnd")
end,
},
Parent=m,
})
end
if j.stroke then
b.Stroke("Outline",e.Alpha.Outline).Parent=m
end
if h.Icon then
c.Image(h.Icon,14,j.text,{LayoutOrder=1,Parent=m})
end
b.Text{
Name="Label",
Text=h.Title,
AutomaticSize=Enum.AutomaticSize.XY,
TextSize=h.TextSize or e.Text.Body,
FontFace=e.Font(j.weight),
LayoutOrder=2,
Theme={TextColor3=j.text},
Parent=m,
}


local n=j.alpha
m.MouseEnter:Connect(function()
b.Tween(m,{BackgroundTransparency=math.min(n+0.08,0.99)},e.Motion.Hover)
end)
m.MouseLeave:Connect(function()
b.Tween(m,{BackgroundTransparency=n},e.Motion.Hover)
end)

m.MouseButton1Down:Connect(function()
b.Tween(m,{BackgroundTransparency=math.min(n+0.2,0.99)},e.Motion.Press)
end)
m.MouseButton1Up:Connect(function()
b.Tween(m,{BackgroundTransparency=math.min(n+0.08,0.99)},e.Motion.Switch)
end)
if h.Callback then
m.Activated:Connect(function()
task.spawn(h.Callback::()->())
end)
end
return m
end


function f.Icon(h:any,i:number?,j:{[string]:any}?):TextButton
local k=i or e.Size.IconButton
local l:{[string]:any}={
Name=tostring(h),
Text="",
AutoButtonColor=false,
Size=UDim2.fromOffset(k,k),
BackgroundTransparency=e.Alpha.Field,
Theme={BackgroundColor3="Outline"},
}
for m,n in j or{}do
l[m]=n
end
local m=b.New("TextButton",l,{
b.Corner(e.Radius.Pill),
b.Stroke("Outline",0.92),
})
local n=c.Image(h,math.floor(k*0.47),"Icon",{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Parent=m,
})
m.MouseEnter:Connect(function()
d.Rebind(n,"ImageColor3","Text",e.Motion.Hover)
b.Tween(m,{BackgroundTransparency=0.93},e.Motion.Hover)
end)
m.MouseLeave:Connect(function()
d.Rebind(n,"ImageColor3","Icon",e.Motion.Hover)
b.Tween(m,{BackgroundTransparency=l.BackgroundTransparency},e.Motion.Hover)
end)

b.Press(m,0.18,n)
return m
end

return f end function a.t():typeof(__modImpl())local b=a.cache.t if not b then b={c=__modImpl()}a.cache.t=b end return b.c end end do local function __modImpl()




local b=a.a()
local c=a.m()
local d=a.t()
local e=a.g()
local f=a.c()

local g=b.extend(c,"Paragraph")
g.Kind="Paragraph"


local h={
Accent={"Accent","AccentText",0.84},
Accent2={"Accent2","Accent2",0.88},
Warning={"Warning","Warning",0.86},
Success={"Success","Success",0.86},
Danger={"Danger","Danger",0.86},
Neutral={"Outline","TextSoft",0.94},
}

local function makeTag(i:any,j:number):Frame
local k=if typeof(i)=="table"then i.Title else tostring(i)
local l=h[if typeof(i)=="table"then i.Color or"Neutral"else"Neutral"]or h.Neutral
return e.New("Frame",{
Name=k,
Size=UDim2.fromOffset(0,20),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=l[3],
LayoutOrder=j,
Theme={BackgroundColor3=l[1]},
},{
e.Corner(f.Radius.Pill),
e.Padding(0,8,0,8),
e.Text{
Text=k,
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=f.Text.Caption,
FontFace=f.Font(f.Weight.Medium),
Theme={TextColor3=l[2]},
},
})
end

function g.Build(i)
i:BuildRow{Stacked=true}
local j=i.Config

if j.Tags and#j.Tags>0 then
local k=e.Frame({
Name="Tags",
Size=UDim2.new(1,0,0,20),
LayoutOrder=0,
Parent=i.Content,
},{
e.List(Enum.FillDirection.Horizontal,6),
})
for l,m in j.Tags do
makeTag(m,l).Parent=k
end
end


i.DescLabel.LineHeight=1.15

if j.Buttons and#j.Buttons>0 then
local k=e.Frame({
Name="Buttons",
Size=UDim2.new(1,0,0,f.Size.Button),
Parent=i.Slot,
},{
e.List(Enum.FillDirection.Horizontal,8),
})
for l,m in j.Buttons do
local n=d.Pill(m,{
AutomaticSize=Enum.AutomaticSize.None,
Size=UDim2.new(0,0,1,0),
LayoutOrder=l,
Parent=k,
})
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill,Parent=n})
end
else
i.Slot.Visible=false
end
end

return g end function a.u():typeof(__modImpl())local b=a.cache.u if not b then b={c=__modImpl()}a.cache.u=b end return b.c end end do local function __modImpl()




local b=a.a()
local c=a.m()
local d=a.g()
local e=a.f()
local f=a.e()
local g=a.c()

local h=e.UserInputService

local i=b.extend(c,"Keybind")
i.Kind="Keybind"

local j={
[Enum.UserInputType.MouseButton1]="MouseButton1",
[Enum.UserInputType.MouseButton2]="MouseButton2",
[Enum.UserInputType.MouseButton3]="MouseButton3",
}

local function keyName(k:any):string
if typeof(k)=="EnumItem"then
return k.Name
end
return tostring(k or"None")
end

function i.init(k,l,m)
k.Value=keyName(m.Value or m.Default or"None")
k.Listening=false
c.init(k,l,m)
end

function i.Build(k)
k:BuildRow{Interactive=true}

local l=d.New("Frame",{
Name="Key",
Size=UDim2.fromOffset(0,26),
AutomaticSize=Enum.AutomaticSize.X,
Theme={BackgroundColor3="Surface"},
Parent=k.Slot,
},{
d.Corner(g.Radius.Key),
d.Padding(0,9,0,9),
})
k.PillStroke=d.Stroke("Outline",0.92)
k.PillStroke.Parent=l
k.KeyLabel=d.Text{
Text=k.Value,
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=g.Text.Small,
Theme={TextColor3="TextSoft"},
Parent=l,
}

k:Give(k.Hit.Activated:Connect(function()
if k.Locked or k.Config.CanChange==false then
return
end
k:_listen(true)
end))

k:Give(h.InputBegan:Connect(function(m:InputObject,n:boolean)
local o=if m.UserInputType==Enum.UserInputType.Keyboard
then m.KeyCode.Name
else j[m.UserInputType]
if not o then
return
end
if k.Listening then

if o=="MouseButton1"and not k._armed then
return
end
k:_listen(false)
if o=="Escape"or o=="Backspace"then
k:Set"None"
else
k:Set(o)
end
return
end
if n or h:GetFocusedTextBox()then
return
end
if o==k.Value and not k.Locked then
k:Fire(o)
end
end))
end

function i._listen(k,l:boolean)
k.Listening=l
k._armed=false
if l then
task.defer(function()
k._armed=true
end)
end
k.KeyLabel.Text=if l then"Press a key…"else k.Value
f.Rebind(k.KeyLabel,"TextColor3",if l then"Accent2"else"TextSoft")
f.Rebind(k.PillStroke,"Color",if l then"Accent2"else"Outline")
k.PillStroke.Transparency=if l then 0.5 else 0.92
end

function i.Set(k,l:any,m:boolean?)
k.Value=keyName(l)
if k.KeyLabel and not k.Listening then
k.KeyLabel.Text=k.Value
end
local n=k.Config.ChangedCallback
if n and m~=false then
task.spawn(n,k.Value)
end
end

return i end function a.v():typeof(__modImpl())local b=a.cache.v if not b then b={c=__modImpl()}a.cache.v=b end return b.c end end do local function __modImpl()



local b=a.a()
local c=a.k()
local d=a.t()
local e=a.g()
local f=a.f()
local g=a.c()

local h=f.UserInputService

local i=b.extend(c,"ColorDialog")








local j=360


local function bindDrag(k:any,l:GuiObject,m:(number,number)->())
local n:InputObject?
local function update(o:Vector3)

local p=f.GuiService:GetGuiInset()
local q=(o.X-l.AbsolutePosition.X)/math.max(l.AbsoluteSize.X,1)
local r=(o.Y+p.Y-l.AbsolutePosition.Y)/math.max(l.AbsoluteSize.Y,1)
m(math.clamp(q,0,1),math.clamp(r,0,1))
end
k:Give(l.InputBegan:Connect(function(o:InputObject)
local p=o.UserInputType
if p==Enum.UserInputType.MouseButton1 or p==Enum.UserInputType.Touch then
n=o
update(o.Position)
end
end))
k:Give(h.InputChanged:Connect(function(o:InputObject)
if n and(o.UserInputType==Enum.UserInputType.MouseMovement or o==n)then
update(o.Position)
end
end))
k:Give(h.InputEnded:Connect(function(o:InputObject)
if n and(o==n or o.UserInputType==n.UserInputType)then
n=nil
end
end))
end

local function field(k:string,l:number,m:Instance):TextBox
local n=e.New("TextBox",{
Text=k,
ClearTextOnFocus=false,
BackgroundTransparency=g.Alpha.Field,
FontFace=g.Font(),
TextSize=g.Text.Small,
Size=UDim2.new(0,0,0,g.Size.Field),
LayoutOrder=l,
ZIndex=62,
Theme={BackgroundColor3="Field",TextColor3="Text"},
Parent=m,
},{
e.Corner(g.Radius.Field),
e.Stroke("Outline",g.Alpha.Outline),
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Grow,GrowRatio=if l==1 then 2 else 1}),
})
return n
end

local function knob(k:number,l:Instance):Frame
return e.New("Frame",{
Name="Knob",
AnchorPoint=Vector2.new(0.5,0.5),
Size=UDim2.fromOffset(k,k),
ZIndex=64,
Parent=l,
},{
e.Corner(g.Radius.Pill),
e.New("UIStroke",{Color=Color3.new(1,1,1),Thickness=2}),
})
end

function i.init(k,l:any,m:Options__DARKLUA_TYPE_h)
c.init(k)
k.Window=l
k.Options=m
local n,o,p=m.Color:ToHSV()
k.H,k.S,k.V=n,o,p
k.Alpha=m.Transparency

local q=l.Overlay
local r=e.New("TextButton",{
Name="ColorDim",
Text="",
AutoButtonColor=false,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0.45,
ZIndex=59,
Theme={BackgroundColor3="Overlay"},
Parent=q,
})
k:Give(r)
k:Give(r.Activated:Connect(function()
k:Destroy()
end))

local s=e.Frame{
Name="ColorDialog",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(j,0),
AutomaticSize=Enum.AutomaticSize.Y,
ZIndex=60,
Parent=q,
}
k.Root=s
e.Shadow(30,0.4,60).Parent=s

local t=e.New("Frame",{
Name="Panel",
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
ZIndex=61,
Theme={BackgroundColor3="Surface"},
Parent=s,
},{
e.Corner(g.Radius.Dialog),
e.Stroke("Outline",0.92),
e.Padding(16),
e.List(Enum.FillDirection.Vertical,14),
})


local u=e.Frame({Size=UDim2.new(1,0,0,24),LayoutOrder=1,ZIndex=61,Parent=t},{
e.List(Enum.FillDirection.Horizontal,10,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
e.Text({
Text=m.Title,
Size=UDim2.fromScale(0,1),
TextSize=g.Text.Brand,
FontFace=g.Font(g.Weight.Bold),
ZIndex=62,
LayoutOrder=1,
Parent=u,
},{
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
k.Swatch=e.New("Frame",{
Size=UDim2.fromOffset(44,24),
LayoutOrder=2,
ZIndex=62,
Parent=u,
},{
e.Corner(g.Radius.Key),
e.Stroke("Outline",0.85),
})


local v=e.New("Frame",{
Name="SV",
Size=UDim2.new(1,0,0,180),
LayoutOrder=2,
ZIndex=62,
Parent=t,
},{
e.Corner(12),
})
e.New("Frame",{
Name="White",
Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.new(1,1,1),
ZIndex=63,
Parent=v,
},{
e.Corner(12),
e.Gradient{Transparency=NumberSequence.new(0,1)},
})
e.New("Frame",{
Name="Black",
Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.new(0,0,0),
ZIndex=63,
Parent=v,
},{
e.Corner(12),
e.Gradient{Rotation=90,Transparency=NumberSequence.new(1,0)},
})
k.SV=v
k.SVKnob=knob(14,v)


local w=e.New("Frame",{
Name="Hue",
Size=UDim2.new(1,0,0,12),
BackgroundColor3=Color3.new(1,1,1),
LayoutOrder=3,
ZIndex=62,
Parent=t,
},{
e.Corner(g.Radius.Pill),
e.Gradient{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.fromHSV(0,1,1)),
ColorSequenceKeypoint.new(0.16666666666666666,Color3.fromHSV(0.16666666666666666,1,1)),
ColorSequenceKeypoint.new(0.3333333333333333,Color3.fromHSV(0.3333333333333333,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.fromHSV(0.5,1,1)),
ColorSequenceKeypoint.new(0.6666666666666666,Color3.fromHSV(0.6666666666666666,1,1)),
ColorSequenceKeypoint.new(0.8333333333333334,Color3.fromHSV(0.8333333333333334,1,1)),
ColorSequenceKeypoint.new(1,Color3.fromHSV(1,1,1)),
},
},
})
k.HueKnob=knob(18,w)
k.HueKnob.Position=UDim2.fromScale(0,0.5)


if k.Alpha~=nil then
local x=e.New("Frame",{
Name="Alpha",
Size=UDim2.new(1,0,0,12),
LayoutOrder=4,
ZIndex=62,
Theme={BackgroundColor3="SurfaceHigh"},
Parent=t,
},{
e.Corner(g.Radius.Pill),
})
k.AlphaFill=e.New("Frame",{
Size=UDim2.fromScale(1,1),
ZIndex=63,
Parent=x,
},{
e.Corner(g.Radius.Pill),
e.Gradient{Transparency=NumberSequence.new(1,0)},
})
k.AlphaKnob=knob(18,x)
bindDrag(k,x,function(y)
k.Alpha=1-y
k:_render(true)
end)
end


local x=e.Frame({Size=UDim2.new(1,0,0,g.Size.Field),LayoutOrder=5,ZIndex=61,Parent=t},{
e.List(Enum.FillDirection.Horizontal,6),
})
k.HexBox=field("",1,x)
k.RBox=field("",2,x)
k.GBox=field("",3,x)
k.BBox=field("",4,x)

k:Give(k.HexBox.FocusLost:Connect(function()
local y,z=pcall(Color3.fromHex,(string.gsub(k.HexBox.Text,"#","")))
if y then
k.H,k.S,k.V=z:ToHSV()
end
k:_render(true)
end))
for y,z in{k.RBox,k.GBox,k.BBox}do
k:Give(z.FocusLost:Connect(function()
local A=math.clamp(tonumber(k.RBox.Text)or 0,0,255)
local B=math.clamp(tonumber(k.GBox.Text)or 0,0,255)
local C=math.clamp(tonumber(k.BBox.Text)or 0,0,255)
k.H,k.S,k.V=Color3.fromRGB(A,B,C):ToHSV()
k:_render(true)
end))
end


local y=e.Frame({Size=UDim2.new(1,0,0,g.Size.Button),LayoutOrder=6,ZIndex=61,Parent=t},{
e.List(Enum.FillDirection.Horizontal,8),
})
for z,A in{{Title="Cancel",Variant="Secondary"},{Title="Apply",Variant="Primary"}}do
local B=d.Pill(A,{
AutomaticSize=Enum.AutomaticSize.None,
Size=UDim2.fromScale(0,1),
LayoutOrder=z,
ZIndex=62,
Parent=y,
})
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill,Parent=B})
k:Give(B.Activated:Connect(function()
if A.Title=="Apply"then
m.OnApply(k:GetColor(),k.Alpha)
end
k:Destroy()
end))
end

for z,A in y:GetDescendants()do
if A:IsA"GuiObject"then
A.ZIndex=62
end
end

bindDrag(k,v,function(z,A)
k.S,k.V=z,1-A
k:_render(true)
end)
bindDrag(k,w,function(z)
k.H=math.min(z,0.999)
k:_render(true)
end)

k:Give(l.Destroying:Connect(function()
k:Destroy()
end))
k:_render(false)
end

function i.GetColor(k):Color3
return Color3.fromHSV(k.H,k.S,k.V)
end

function i._render(k,l:boolean)
local m=k:GetColor()
k.SV.BackgroundColor3=Color3.fromHSV(k.H,1,1)
k.SVKnob.Position=UDim2.fromScale(k.S,1-k.V)
k.SVKnob.BackgroundColor3=m
k.HueKnob.Position=UDim2.fromScale(k.H,0.5)
k.HueKnob.BackgroundColor3=Color3.fromHSV(k.H,1,1)
k.Swatch.BackgroundColor3=m
k.Swatch.BackgroundTransparency=k.Alpha or 0
if k.AlphaFill then
k.AlphaFill.BackgroundColor3=m
k.AlphaKnob.Position=UDim2.fromScale(1-(k.Alpha or 0),0.5)
k.AlphaKnob.BackgroundColor3=m
end
if not k.HexBox:IsFocused()then
k.HexBox.Text="#"..string.upper(m:ToHex())
end
k.RBox.Text=tostring(math.floor(m.R*255+0.5))
k.GBox.Text=tostring(math.floor(m.G*255+0.5))
k.BBox.Text=tostring(math.floor(m.B*255+0.5))
end

return i end function a.w():typeof(__modImpl())local b=a.cache.w if not b then b={c=__modImpl()}a.cache.w=b end return b.c end end do local function __modImpl()




local b=a.a()
local c=a.m()
local d=a.w()
local e=a.g()
local f=a.c()

local g=b.extend(c,"Colorpicker")
g.Kind="Color"

function g.init(h,i,j)
h.Color=j.Default or j.Value or Color3.fromRGB(51,96,255)
h.Transparency=j.Transparency
c.init(h,i,j)
end

function g._describe(h):string
local i="#"..string.upper(h.Color:ToHex())
if h.Transparency~=nil then
i..=` · {math.floor(h.Transparency*100+0.5)}% transparent`
end
return i
end

function g.Build(h)
if h.Desc==nil then
h.Desc=h:_describe()
h._autoDesc=true
end
h:BuildRow{Interactive=true}

h.Swatch=e.New("Frame",{
Name="Swatch",
Size=UDim2.fromOffset(44,26),
Parent=h.Slot,
},{
e.Corner(f.Radius.Key),
e.Stroke("Outline",0.85),
})

h:Give(h.Hit.Activated:Connect(function()
if h.Locked or not h.Window or not h.Window.Overlay then
return
end
d.new(h.Window,{
Title=h.Title,
Color=h.Color,
Transparency=h.Transparency,
OnApply=function(i,j)
h:Update(i,j)
end,
})
end))

h:_render()
end

function g._render(h)
h.Swatch.BackgroundColor3=h.Color
h.Swatch.BackgroundTransparency=h.Transparency or 0
if h._autoDesc then
h:SetDesc(h:_describe())
h._autoDesc=true
end
end

function g.SetDesc(h,i:string?)
h._autoDesc=false
c.SetDesc(h,i)
end

function g.Update(h,i:Color3,j:number?,k:boolean?)
h.Color=i
if j~=nil then
h.Transparency=j
end
if h.Root then
h:_render()
end
if k~=false then
h:Fire(h.Color,h.Transparency)
end
end

return g end function a.x():typeof(__modImpl())local b=a.cache.x if not b then b={c=__modImpl()}a.cache.x=b end return b.c end end do local function __modImpl()



local b=a.a()
local c=a.m()
local d=a.g()
local e=a.f()
local f=a.c()

local g=b.extend(c,"ProgressBar")
g.Kind="Progress"

function g.init(h,i,j)
h.Max=j.Max or 100
h.Value=math.clamp(j.Value or 0,0,h.Max)
h.Indeterminate=j.Indeterminate==true
c.init(h,i,j)
end

function g.Build(h)
h:BuildRow{Stacked=true}

h.ValueLabel=d.Text{
Name="Value",
Size=UDim2.fromOffset(0,16),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=f.Text.Small,
LayoutOrder=3,
Theme={TextColor3="TextMuted"},
Parent=h.Content:FindFirstChild"Line",
}

local i=d.New("Frame",{
Name="Track",
Size=UDim2.new(1,0,0,f.Size.Progress),
BackgroundTransparency=0.92,
ClipsDescendants=true,
Theme={BackgroundColor3="Outline"},
Parent=h.Slot,
},{
d.Corner(f.Radius.Pill),
})
h.Fill=d.New("Frame",{
Name="Fill",
Size=UDim2.fromScale(0,1),
Theme={BackgroundColor3="Accent2"},
Parent=i,
},{
d.Corner(f.Radius.Pill),
})


h:Give(e.RunService.Heartbeat:Connect(function()
if not h.Indeterminate then
return
end
local j=(os.clock()%1.4)/1.4
h.Fill.Size=UDim2.fromScale(0.28,1)
h.Fill.Position=UDim2.fromScale(-0.28+j*1.28,0)
end))

h:_render(false)
end

function g._render(h,i:boolean)
if h.Indeterminate then
h.ValueLabel.Text=h.Config.IndeterminateText or""
return
end
local j=if h.Max>0 then h.Value/h.Max else 0
h.Fill.Position=UDim2.fromScale(0,0)
d.Tween(h.Fill,{Size=UDim2.fromScale(j,1)},if i then f.Motion.Switch else TweenInfo.new(0))
h.ValueLabel.Text=string.format("%d",math.floor(j*100+0.5))..(h.Config.Suffix or"%")
end

function g.Set(h,i:number)
h.Value=math.clamp(tonumber(i)or 0,0,h.Max)
h.Indeterminate=false
if h.Root then
h:_render(true)
end
end

function g.SetIndeterminate(h,i:boolean)
h.Indeterminate=i
if h.Root then
h:_render(false)
end
end

return g end function a.y():typeof(__modImpl())local b=a.cache.y if not b then b={c=__modImpl()}a.cache.y=b end return b.c end end do local function __modImpl()


local b=a.a()
local c=a.m()
local d=a.g()
local e=a.c()

local f=b.extend(c,"Divider")
f.Kind="Divider"

function f.Build(g)
local h=d.Frame{
Name="Divider",
Size=UDim2.new(1,0,0,if g.Title~=""then 30 else 13),
}
g.Root=h
if g.Title~=""then
g.TitleLabel=d.Text{
Text=g.Title,
Size=UDim2.new(1,0,0,16),
Position=UDim2.fromOffset(0,12),
TextSize=e.Text.Caption,
Theme={TextColor3="TextMuted"},
Parent=h,
}
else
d.New("Frame",{
BorderSizePixel=0,
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.fromScale(0,0.5),
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.92,
Theme={BackgroundColor3="Outline"},
Parent=h,
})
end
end


f.NoDivider=true

function f.SearchText(g):string
return""
end

return f end function a.z():typeof(__modImpl())local b=a.cache.z if not b then b={c=__modImpl()}a.cache.z=b end return b.c end end do local function __modImpl()



local b=a.a()
local c=a.m()
local d=a.t()
local e=a.g()
local f=a.c()

local g=b.extend(c,"Code")
g.Kind="Code"
g.NoDivider=true

function g.Build(h)
local i=e.Frame({
Name="Code",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
},{
e.Padding(10,0,10,0),
})
h.Root=i

local j=e.New("Frame",{
Name="Box",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
Theme={BackgroundColor3="Overlay"},
BackgroundTransparency=0.6,
Parent=i,
},{
e.Corner(14),
e.Stroke("Outline",0.92),
e.List(Enum.FillDirection.Vertical,0),
})


local k=e.Frame({
Name="Header",
Size=UDim2.new(1,0,0,36),
LayoutOrder=1,
Parent=j,
},{
e.New("Frame",{
Name="Line",
BorderSizePixel=0,
AnchorPoint=Vector2.new(0,1),
Position=UDim2.fromScale(0,1),
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=f.Alpha.Divider,
Theme={BackgroundColor3="Outline"},
}),
})
local l=e.Frame({
Name="Row",
Size=UDim2.fromScale(1,1),
Parent=k,
},{
e.Padding(0,8,0,14),
e.List(Enum.FillDirection.Horizontal,8,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
h.TitleLabel=e.Text({
Text=h.Title,
Size=UDim2.fromScale(0,1),
TextSize=f.Text.Small,
LayoutOrder=1,
Theme={TextColor3="TextMuted"},
Parent=l,
},{
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
local m=d.Pill({Title="Copy",Height=26,TextSize=f.Text.Small},{
LayoutOrder=2,
Parent=l,
})
m:FindFirstChildOfClass"UIPadding".PaddingLeft=UDim.new(0,10)
m:FindFirstChildOfClass"UIPadding".PaddingRight=UDim.new(0,10)

h.CodeLabel=e.Text({
Name="Source",
Text=h.Config.Code or"",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextYAlignment=Enum.TextYAlignment.Top,
FontFace=Font.fromEnum(Enum.Font.Code),
TextSize=f.Text.Small,
LineHeight=1.25,
LayoutOrder=2,
Theme={TextColor3="TextSoft"},
Parent=j,
},{
e.Padding(12,14,12,14),
})

h:Give(m.Activated:Connect(function()
local n=pcall(function()
(setclipboard::any)(h.CodeLabel.Text)
end)
local o=m:FindFirstChild"Label"::TextLabel?
if o then
o.Text=if n then"Copied"else"No clipboard"
task.delay(1.2,function()
if o.Parent then
o.Text="Copy"
end
end)
end
if h.Config.OnCopy then
task.spawn(h.Config.OnCopy)
end
end))
end

function g.SetCode(h,i:string)
if h.CodeLabel then
h.CodeLabel.Text=i
end
end

function g.SearchText(h):string
return string.lower(h.Title)
end

return g end function a.A():typeof(__modImpl())local b=a.cache.A if not b then b={c=__modImpl()}a.cache.A=b end return b.c end end do local function __modImpl()


return{
Toggle=a.n(),
Slider=a.o(),
Dropdown=a.q(),
Input=a.r(),
Button=a.s(),
Paragraph=a.u(),
Keybind=a.v(),
Colorpicker=a.x(),
ProgressBar=a.y(),
Divider=a.z(),
Code=a.A(),
}end function a.B():typeof(__modImpl())local b=a.cache.B if not b then b={c=__modImpl()}a.cache.B=b end return b.c end end do local function __modImpl()



local b=a.a()
local c=a.k()
local d=a.B()

local e=b.extend(c,"Container")

function e.init(f,g:any,h:any)
c.init(f)
f.Window=g
f.Tab=h
f.Elements={}::{any}
f._order=0
end

function e._body(f):Instance
error(`{f.ClassName}: _body() не определён`)
end


function e._changed(f)end

function e._add(f,g:any,h:{[string]:any}?):any
local i=g.new(f,h or{})
f:_mount(i)
return i
end

function e._mount(f,g:any)
f._order+=1
g.Root.LayoutOrder=f._order
g.Root.Parent=f:_body()
table.insert(f.Elements,g)
f:_refreshDividers()
if f.Window then
f.Window:_indexElement(g)
end
f:_changed()
end

function e._removeElement(f,g:any)
local h=table.find(f.Elements,g)
if h then
table.remove(f.Elements,h)
end
if f.Window then
f.Window:_unindexElement(g)
end
if not f.Destroyed then
f:_refreshDividers()
f:_changed()
end
end


function e._refreshDividers(f)
local g
for h,i in f.Elements do
if i.Divider then
i.Divider.Visible=true
end
if i.Root and i.Root.Visible then
g=i
end
end
if g and g.Divider then
g.Divider.Visible=false
end
end


for f,g in d do
e[f]=function(h,i)
return h:_add(g,i)
end
end

function e.Checkbox(f,g:{[string]:any})
g.Type="Checkbox"
return f:_add(d.Toggle,g)
end

function e.Textarea(f,g:{[string]:any})
g.Type="Textarea"
return f:_add(d.Input,g)
end

function e.Destroy(f)
if f.Destroyed then
return
end
for g,h in table.clone(f.Elements)do
h:Destroy()
end
c.Destroy(f)
end

return e end function a.C():typeof(__modImpl())local b=a.cache.C if not b then b={c=__modImpl()}a.cache.C=b end return b.c end end do local function __modImpl()




local b=a.a()
local c=a.C()
local d=a.g()
local e=a.i()
local f=a.f()
local g=a.c()

local h=b.extend(c,"Section")

function h.init(i,j:any,k:{[string]:any})
c.init(i,j.Window,j)
i.Config=k
i.Title=k.Title or""
i.Box=k.Box~=false
i.Opened=k.Opened~=false
i.Collapsible=i.Box and i.Title~=""and k.Collapsible~=false
i:_build()
end

function h._build(i)
local j=i.Box
local k=d.New("Frame",{
Name=if i.Title~=""then i.Title else"Section",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=if j then 0 else 1,
Theme={BackgroundColor3="Card"},
},{
d.Padding(0,if j then g.Size.CardPadding else 2,if j then 4 else 0,if j then g.Size.CardPadding else 2),
d.List(Enum.FillDirection.Vertical,0),
})
if j then
d.Corner(g.Radius.Card).Parent=k
d.Stroke("Outline",g.Alpha.CardOutline).Parent=k
end
i.Root=k

if i.Title~=""then
i:_buildHeader(k)
end

i.Body=d.Frame({
Name="Body",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=2,
Visible=i.Opened or not i.Collapsible,
Parent=k,
},{
d.List(Enum.FillDirection.Vertical,0),
})
end

function h._buildHeader(i,j:Frame)



local k=d.Frame{
Name="Header",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=1,
Parent=j,
}
local l=d.Frame({
Name="Row",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
Parent=k,
},{
d.Padding(12,0,if i.Box then 8 else 6,0),
d.List(Enum.FillDirection.Horizontal,8,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
local m=d.Frame({
Name="Text",
Size=UDim2.fromScale(0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=1,
Parent=l,
},{
d.List(Enum.FillDirection.Vertical,3),
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
i.TitleLabel=d.Text{
Text=i.Title,
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=g.Text.Card,
FontFace=g.Font(g.Weight.Bold),
LayoutOrder=1,
Parent=m,
}
i.DescLabel=d.Text{
Text=i.Config.Desc or"",
Visible=i.Config.Desc~=nil,
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=g.Text.Small,
LayoutOrder=2,
Theme={TextColor3="TextMuted"},
Parent=m,
}

if i.Collapsible then

i.CountLabel=d.Text{
Size=UDim2.fromOffset(0,16),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=g.Text.Small,
Visible=false,
LayoutOrder=2,
Theme={TextColor3="TextMuted"},
Parent=l,
}
i.Chevron=e.Image("chevron-down",16,"TextMuted",{
LayoutOrder=3,
Rotation=if i.Opened then 180 else 0,
Parent=l,
})
local n=d.Hitbox{Name="Hit",Parent=k}
i:Give(n.Activated:Connect(function()
i:ToggleOpened()
end))
end


i.HeaderLine=d.New("Frame",{
Name="HeaderLine",
BorderSizePixel=0,
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=g.Alpha.Divider,
LayoutOrder=1,
Visible=i.Box and i.Opened,
Theme={BackgroundColor3="Outline"},
Parent=j,
})
k.LayoutOrder=0
end

function h._body(i):Instance
return i.Body
end

function h._changed(i)
if i.CountLabel then
local j=#i.Elements
i.CountLabel.Text=if j==1 then"1 option"else`{j} options`
end
if i.HeaderLine then
i.HeaderLine.Visible=i.Box and i.Body.Visible and#i.Elements>0
end
end

function h.Open(i)
i:_setOpened(true)
end

function h.Close(i)
i:_setOpened(false)
end


function h.ToggleOpened(i)
i:_setOpened(not i.Opened)
end

function h._setOpened(i,j:boolean)
if not i.Collapsible or j==i.Opened then
return
end
i.Opened=j
if i.CountLabel then
i.CountLabel.Visible=not j
end
if i.Chevron then
d.Tween(i.Chevron,{Rotation=if j then 180 else 0},g.Motion.Switch)
end
i:_animateBody(j)
i:_changed()
end



function h._animateBody(i,j:boolean)
local k=i.Body
local l=k:FindFirstChildOfClass"UIListLayout"
i._collapseId=(i._collapseId or 0)+1
local m=i._collapseId

local function finish()
k.ClipsDescendants=false
k.AutomaticSize=Enum.AutomaticSize.Y
k.Size=UDim2.new(1,0,0,0)
k.Visible=j
i:_changed()
end


local n=i.Window and i.Window.Scaler
local o=math.max(if n then n.Scale else 1,0.01)
local function contentHeight():number
return if l then l.AbsoluteContentSize.Y/o else 0
end

if not l or not k:IsDescendantOf(game)then
finish()
return
end
local p=if k.Visible then k.AbsoluteSize.Y/o else 0
k.Visible=true
k.ClipsDescendants=true
k.AutomaticSize=Enum.AutomaticSize.None
k.Size=UDim2.new(1,0,0,p)

task.spawn(function()
local q=if j then contentHeight()else 0
if j and q<=0 then

f.RunService.Heartbeat:Wait()
q=contentHeight()
end
if i._collapseId~=m or i.Destroyed then
return
end
local r=d.Tween(k,{Size=UDim2.new(1,0,0,q)},g.Motion.Collapse)
r.Completed:Once(function()
if i._collapseId==m and not i.Destroyed then
finish()
end
end)
end)
end

function h.SetTitle(i,j:string)
i.Title=j
if i.TitleLabel then
i.TitleLabel.Text=j
end
end

function h.SetDesc(i,j:string?)
if i.DescLabel then
i.DescLabel.Text=j or""
i.DescLabel.Visible=j~=nil and j~=""
end
end

function h.Destroy(i)
if i.Destroyed then
return
end
if i.Tab and i.Tab._removeSection then
i.Tab:_removeSection(i)
end
c.Destroy(i)
end

return h end function a.D():typeof(__modImpl())local b=a.cache.D if not b then b={c=__modImpl()}a.cache.D=b end return b.c end end do local function __modImpl()





local b=a.a()
local c=a.C()
local d=a.D()
local e=a.g()
local f=a.i()
local g=a.c()

local h=b.extend(c,"Tab")

function h.init(i,j:any,k:{[string]:any})
c.init(i,j,nil)
i.Tab=i
i.Config=k
i.Title=k.Title or"Tab"
i.Icon=k.Icon
i.Desc=k.Desc
i.Locked=k.Locked==true
i.Group=k.Group
i.Sections={}::{any}
i.Selected=false
i._blocks=0
i._implicit=nil
i._grid=nil
i._grids={}::{Frame}

i._placed={}::{{root:GuiObject,side:string?}}
i.Columns=j:_columns()

i:_buildPage()
i.NavButton=j.Layout:CreateTabButton(i)
end

function h._buildPage(i)
local j=i.Window.Layout
local k=j.PagePadding
local l=e.New("ScrollingFrame",{
Name=i.Title,
BackgroundTransparency=1,
BorderSizePixel=0,
Size=UDim2.fromScale(1,1),
CanvasSize=UDim2.new(),
AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollingDirection=Enum.ScrollingDirection.Y,
ScrollBarThickness=3,
ScrollBarImageTransparency=g.Alpha.Scrollbar,
VerticalScrollBarInset=Enum.ScrollBarInset.None,
Visible=false,
Parent=j.Pages,
},{
e.Padding(k[1],k[2],k[3],k[4]),
e.List(Enum.FillDirection.Vertical,g.Size.Gap),
})
i.Page=l
i.Root=l

if j.ShowPageHeader then
local m=e.Frame({
Name="PageHeader",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=0,
Parent=l,
},{
e.List(Enum.FillDirection.Vertical,4),
e.Padding(0,0,4,0),
})
i.HeaderTitle=e.Text{
Text=i.Title,
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextSize=g.Text.Page,
FontFace=g.Font(g.Weight.Bold),
LayoutOrder=1,
Parent=m,
}
i.HeaderDesc=e.Text{
Text=i.Desc or"",
Visible=i.Desc~=nil,
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=g.Text.Body,
LayoutOrder=2,
Theme={TextColor3="TextMuted"},
Parent=m,
}
end


i.Empty=e.New("Frame",{
Name="Empty",
Size=UDim2.new(1,0,0,220),
BackgroundTransparency=1,
LayoutOrder=1,
Parent=l,
},{
e.Corner(g.Radius.Card),
e.Stroke("Outline",0.9),
e.List(Enum.FillDirection.Vertical,8,{
HorizontalAlignment=Enum.HorizontalAlignment.Center,
VerticalAlignment=Enum.VerticalAlignment.Center,
}),
f.Image(i.Icon or"layers",28,"TextMuted",{LayoutOrder=1}),
e.Text{
Text=i.Title,
AutomaticSize=Enum.AutomaticSize.XY,
TextSize=g.Text.Brand,
FontFace=g.Font(g.Weight.Bold),
LayoutOrder=2,
},
e.Text{
Text="Nothing here yet.",
AutomaticSize=Enum.AutomaticSize.XY,
LayoutOrder=3,
Theme={TextColor3="TextMuted"},
},
})
end


function h._place(i,j:GuiObject,k:string?)
table.insert(i._placed,{root=j,side=k})
i:_put(j,k)
end


function h._relayout(i,j:number)
if j==i.Columns then
return
end
i.Columns=j
local k=i.Page.CanvasPosition
for l,m in i._placed do
m.root.Parent=nil
end
for l,m in i._grids do
m:Destroy()
end
table.clear(i._grids)
i._grid=nil
i._blocks=0
for l,m in i._placed do
i:_put(m.root,m.side)
end
i.Page.CanvasPosition=k
end

function h._put(i,j:GuiObject,k:string?)
i.Empty.Visible=false
i._blocks+=1
if i.Columns<2 or k=="Wide"then
i._grid=nil
j.LayoutOrder=i._blocks+10
j.Parent=i.Page
return
end
local l=i._grid
if not l then
local m=e.Frame({
Name="Grid",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=i._blocks+10,
Parent=i.Page,
},{
e.List(Enum.FillDirection.Horizontal,g.Size.Gap),
})
local function column(n:number):Frame
return e.Frame({
Name=if n==1 then"Left"else"Right",
Size=UDim2.new(0.5,-g.Size.Gap/2,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=n,
Parent=m,
},{
e.List(Enum.FillDirection.Vertical,g.Size.Gap),
})
end
l={frame=m,left=column(1),right=column(2),counts={0,0}}
i._grid=l
table.insert(i._grids,m)
end
local m=if k=="Right"then true elseif k=="Left"then false else l.counts[2]<l.counts[1]
local n=if m then 2 else 1
l.counts[n]+=1
j.LayoutOrder=i._blocks
j.Parent=if m then l.right else l.left
end

function h.Section(i,j:{[string]:any}?)
local k=j or{}
local l=d.new(i,k)
i:_place(l.Root,k.Side)
table.insert(i.Sections,l)

i._implicit=nil
return l
end


function h._add(i,j:any,k:{[string]:any}?):any
local l=i._implicit
if not l or l.Destroyed then
l=d.new(i,{Implicit=true})
i:_place(l.Root,nil)
table.insert(i.Sections,l)
i._implicit=l
end
return l:_add(j,k)
end

function h._removeSection(i,j:any)
local k=table.find(i.Sections,j)
if k then
table.remove(i.Sections,k)
end
for l,m in i._placed do
if m.root==j.Root then
table.remove(i._placed,l)
break
end
end
if i._implicit==j then
i._implicit=nil
end
if not i.Destroyed then
i.Empty.Visible=#i.Sections==0
end
end

function h.Select(i)
i.Window:SelectTab(i)
end


function h._setSelected(i,j:boolean)
i.Selected=j
i.Page.Visible=j
if i.NavButton then
i.NavButton:SetActive(j)
end
end

function h.SetTitle(i,j:string)
i.Title=j
i.Page.Name=j
if i.NavButton then
i.NavButton:SetTitle(j)
end
if i.HeaderTitle then
i.HeaderTitle.Text=j
end
i.Window:_tabChanged(i)
end

function h.SetDesc(i,j:string?)
i.Desc=j
if i.HeaderDesc then
i.HeaderDesc.Text=j or""
i.HeaderDesc.Visible=j~=nil and j~=""
end
end

function h.SetBadge(i,j:string?)
if i.NavButton and i.NavButton.SetBadge then
i.NavButton:SetBadge(j)
end
end

function h.Lock(i)
i.Locked=true
if i.NavButton then
i.NavButton:SetLocked(true)
end
end

function h.Unlock(i)
i.Locked=false
if i.NavButton then
i.NavButton:SetLocked(false)
end
end


function h.ScrollTo(i,j:any)
local k=j.Root
if not k then
return
end

if j.Container and j.Container.Open then
j.Container:Open()
end
task.defer(function()
local l=i.Page
local m=i.Window:GetScale()
local n=(k.AbsolutePosition.Y-l.AbsolutePosition.Y)/m+l.CanvasPosition.Y
l.CanvasPosition=Vector2.new(0,math.max(n-40,0))
end)
end

function h.Destroy(i)
if i.Destroyed then
return
end
for j,k in table.clone(i.Sections)do
k:Destroy()
end
if i.NavButton then
i.NavButton:Destroy()
end
i.Window:_removeTab(i)
c.Destroy(i)
end

return h end function a.E():typeof(__modImpl())local b=a.cache.E if not b then b={c=__modImpl()}a.cache.E=b end return b.c end end do local function __modImpl()








local b=a.a()
local c=a.k()
local d=a.t()
local e=a.g()
local f=a.i()
local g=a.c()

local h=b.extend(c,"Layout")

h.Name="Base"
h.NavWidth=0
h.PagePadding={16,18,18,18}
h.ShowPageHeader=false
h.Radius=g.Radius.Window
h.DefaultSize=Vector2.new(760,520)

function h.init(i,j:any)
c.init(i)
i.Window=j
i.Groups=0
i.Pages=nil::Frame?
i.DragHandle=nil::GuiObject?
i:Build(j.Root)
end

function h.Build(i,j:Frame)
error(`{i.ClassName}: Build() не определён`)
end

function h.CreateTabButton(i,j:any):any
error(`{i.ClassName}: CreateTabButton() не определён`)
end


function h.AddGroup(i,j:string):{Order:number}
i.Groups+=1
return{Order=i.Groups*1000}
end

function h.SetStatus(i,j:string,k:string?)end
function h.SetUser(i,j:{[string]:any}?)end
function h.SetTitle(i,j:string)end
function h.SetAuthor(i,j:string?)end
function h.OnTabSelected(i,j:any)end



function h.HeaderButton(i,j:string,k:number?,l:{[string]:any}?,m:()->()):TextButton
local n=i.Window
local o=d.Icon(j,k,l)
o.MouseButton1Down:Connect(function()
n:_markButton()
end)
o.Activated:Connect(m)
return o
end


function h.MaximizeButton(i,j:number?,k:{[string]:any}?):TextButton?
local l=i.Window
if l.Config.Maximizable==false then
return nil
end
local m=i:HeaderButton("maximize-2",j,k,function()
l:ToggleMaximize()
end)
i.Maximize=m
return m
end

function h.SetMaximized(i,j:boolean)
local k=i.Maximize and i.Maximize:FindFirstChild"Icon"::ImageLabel?
if k then
k.Image=f.Get(if j then"minimize-2"else"maximize-2")or""

k.Rotation=if j then-90 else 90
e.Tween(k,{Rotation=0},g.Motion.Slide)
end
end


function h.Logo(i,j:number,k:{[string]:any}?):ImageLabel
return f.Image(i.Window.Config.Icon or"shield",j,"Accent",k)
end


function h.KeyHint(i,j:Instance,k:number):Frame
local l=e.Frame({
Name="KeyHint",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
LayoutOrder=k,
Parent=j,
},{
e.List(Enum.FillDirection.Horizontal,6,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
local m=e.New("Frame",{
Name="Key",
Size=UDim2.fromOffset(0,18),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,
LayoutOrder=1,
Parent=l,
},{
e.Corner(5),
e.Stroke("Outline",0.9),
e.Padding(0,6,0,6),
})
i.KeyLabel=e.Text{
Text=i.Window:GetToggleKeyName(),
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=g.Text.Caption,
Theme={TextColor3="TextSoft"},
Parent=m,
}
e.Text{
Text="to hide",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=g.Text.Small,
LayoutOrder=2,
Theme={TextColor3="TextMuted"},
Parent=l,
}
return l
end

function h.SetToggleKeyName(i,j:string)
if i.KeyLabel then
i.KeyLabel.Text=j
end
end


function h.Dot(i,j:number,k:string,l:number,m:Instance):Frame
return e.New("Frame",{
Name="Dot",
Size=UDim2.fromOffset(j,j),
LayoutOrder=l,
Theme={BackgroundColor3=k},
Parent=m,
},{
e.Corner(g.Radius.Pill),
})
end

return h end function a.F():typeof(__modImpl())local b=a.cache.F if not b then b={c=__modImpl()}a.cache.F=b end return b.c end end do local function __modImpl()



local b=a.a()
local c=a.F()
local d=a.g()
local e=a.i()
local f=a.f()
local g=a.e()
local h=a.c()

local i=b.extend(c,"Compact")
i.Name="Compact"
i.Radius=h.Radius.Window
i.DefaultSize=Vector2.new(760,520)
i.MinSize=Vector2.new(480,340)
i.PagePadding={14,18,18,18}

local j=50
local k=44
local l=h.Size.StatusBar



local m=b.extend(nil,"CompactTabButton")

function m.init(n,o:any,p:any)
n.Tab=p
n.Layout=o
local q=if p.Group then p.Group.Order+o:_nextInGroup(p.Group)else o:_nextInGroup(nil)
local r=d.New("TextButton",{
Name=p.Title,
Text="",
AutoButtonColor=false,
Size=UDim2.fromOffset(0,h.Size.Tab),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,
LayoutOrder=q,
Theme={BackgroundColor3="TabActive"},
Parent=o.TabList,
},{
d.Corner(h.Radius.Pill),
d.Padding(0,14,0,if p.Icon then 12 else 14),
d.List(Enum.FillDirection.Horizontal,6,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
if p.Icon then
n.Icon=e.Image(p.Icon,14,"Icon",{LayoutOrder=1,Parent=r})
end
n.Label=d.Text{
Text=p.Title,
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
FontFace=h.Font(h.Weight.Medium),
LayoutOrder=2,
Theme={TextColor3="Icon"},
Parent=r,
}
n.LockIcon=e.Image("lock",12,"TextDisabled",{LayoutOrder=3,Visible=p.Locked,Parent=r})
n.Button=r
n.Connection=r.Activated:Connect(function()
p:Select()
end)
n.HoverIn=r.MouseEnter:Connect(function()
if not p.Selected then
g.Rebind(n.Label,"TextColor3","Text",h.Motion.Hover)
d.Tween(r,{BackgroundTransparency=0.94},h.Motion.Hover)
end
end)
n.HoverOut=r.MouseLeave:Connect(function()
if not p.Selected then
g.Rebind(n.Label,"TextColor3","Icon",h.Motion.Hover)
end
d.Tween(r,{BackgroundTransparency=1},h.Motion.Hover)
end)
end

function m.SetActive(n,o:boolean)
local p=h.Motion.Switch
d.Tween(n.Button,{BackgroundTransparency=1},p)
g.Rebind(n.Label,"TextColor3",if o then"TabActiveText"else"Icon",p)
if n.Icon then
g.Rebind(n.Icon,"ImageColor3",if o then"TabActiveText"else"Icon",p)
end
if o then
n.Layout:_moveIndicator(n.Button,true)
end
end

function m.SetTitle(n,o:string)
n.Label.Text=o
end

function m.SetLocked(n,o:boolean)
n.LockIcon.Visible=o
end

function m.Destroy(n)
n.Connection:Disconnect()
n.HoverIn:Disconnect()
n.HoverOut:Disconnect()
n.Button:Destroy()
end

function i._nextInGroup(n,o:any?):number
n._counters=n._counters or{}
local p=if o then o.Order else 0
n._counters[p]=(n._counters[p]or 0)+1
return n._counters[p]
end

function i.Build(n,o:Frame)
local p=n.Window
local q=p.Config


local r=p.Effects

d.New("Frame",{
Name="Shine",
BorderSizePixel=0,
Size=UDim2.new(1,0,0,180),
Theme={BackgroundColor3="Outline"},
Parent=r,
},{
p:Corner(),
d.Gradient{Rotation=90,Transparency=NumberSequence.new(h.Alpha.Shine,1)},
})

local s=d.GradientGlow({
AnchorPoint=Vector2.new(0,1),
Position=UDim2.fromScale(0,1),
Size=UDim2.new(1,0,0,260),
Parent=r,
},0.8,true)
p:Corner().Parent=s


local t=d.Frame({
Name="Header",
Size=UDim2.new(1,0,0,j),
ZIndex=2,
Parent=o,
},{
d.Padding(14,14,4,18),
d.List(Enum.FillDirection.Horizontal,10,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
n.DragHandle=t
n:Logo(22,{LayoutOrder=1,Parent=t})
n.TitleLabel=d.Text{
Text=q.Title or"SantiHub",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=h.Text.Brand,
FontFace=h.Font(h.Weight.Bold),
LayoutOrder=2,
Parent=t,
}

local u=d.New("Frame",{
Name="Author",
Size=UDim2.fromOffset(0,24),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=h.Alpha.Field,
LayoutOrder=3,
Visible=q.Author~=nil and q.Author~="",
Theme={BackgroundColor3="Outline"},
Parent=t,
},{
d.Corner(h.Radius.Pill),
d.Stroke("Outline",0.92),
d.Padding(0,10,0,10),
d.List(Enum.FillDirection.Horizontal,6,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
n:Dot(6,"Success",1,u)
n.AuthorLabel=d.Text{
Text=q.Author or"",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=h.Text.Small,
LayoutOrder=2,
Theme={TextColor3="TextSoft"},
Parent=u,
}
n.AuthorPill=u
d.Frame({Name="Spacer",LayoutOrder=4,Parent=t},{
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
if q.Search~=false then
n:HeaderButton("search",nil,{LayoutOrder=5,Parent=t},function()
p:OpenSearch()
end)
end
n:HeaderButton("minus",nil,{LayoutOrder=6,Parent=t},function()
p:Close()
end)
n:MaximizeButton(nil,{LayoutOrder=7,Parent=t})
n:HeaderButton("x",nil,{LayoutOrder=8,Parent=t},function()
p:RequestClose()
end)




local v=d.New("ScrollingFrame",{
Name="TabBar",
BackgroundTransparency=1,
BorderSizePixel=0,
Position=UDim2.fromOffset(18,j+4),
Size=UDim2.new(1,-36,0,k-6),
CanvasSize=UDim2.new(),
AutomaticCanvasSize=Enum.AutomaticSize.X,
ScrollingDirection=Enum.ScrollingDirection.X,
ScrollBarThickness=0,
ZIndex=2,
Parent=o,
})
local w=h.Size.Tab+8
local x=d.New("Frame",{
Name="Track",
Size=UDim2.fromOffset(0,w),
BackgroundTransparency=h.Alpha.Field,
ZIndex=1,
Theme={BackgroundColor3="Outline"},
Parent=v,
},{
d.Corner(h.Radius.Pill),
d.Stroke("Outline",0.92),
})
n.Indicator=d.New("Frame",{
Name="Indicator",
Size=UDim2.fromOffset(0,h.Size.Tab),
Position=UDim2.fromOffset(3,4),
Visible=false,
ZIndex=2,
Theme={BackgroundColor3="TabActive"},
Parent=v,
},{
d.Corner(h.Radius.Pill),
})
local y=d.Frame({
Name="Pills",
Size=UDim2.fromOffset(0,w),
AutomaticSize=Enum.AutomaticSize.X,
ZIndex=3,
Parent=v,
},{
d.Padding(3),
d.List(Enum.FillDirection.Horizontal,2,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
n.TabList=y

n:Give(y:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
local z=y.AbsoluteSize.Y/w
if z>0 then
x.Size=UDim2.fromOffset(math.floor(y.AbsoluteSize.X/z+0.5),w)
end
n:_moveIndicator(n.ActiveButton,false)
end))


local z=q.StatusBar~=false
local A=j+k
n.Pages=d.Frame{
Name="Pages",
Position=UDim2.fromOffset(0,A),
Size=UDim2.new(1,0,1,-(A+(if z then l else 0))),
ZIndex=1,
Parent=o,
}

if z then
n:_buildStatus(o)
end
end

function i._buildStatus(n,o:Frame)
local p=n.Window
local q=d.Frame{
Name="StatusBar",
AnchorPoint=Vector2.new(0,1),
Position=UDim2.fromScale(0,1),
Size=UDim2.new(1,0,0,l),
ZIndex=2,
Parent=o,
}
d.New("Frame",{
Name="Line",
BorderSizePixel=0,
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=h.Alpha.Divider,
Theme={BackgroundColor3="Outline"},
Parent=q,
})
local r=d.Frame({
Name="Row",
Size=UDim2.fromScale(1,1),
Parent=q,
},{
d.Padding(0,18,0,18),
d.List(Enum.FillDirection.Horizontal,10,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
n.StatusDot=n:Dot(6,"Success",1,r)
n.StatusLabel=d.Text{
Text=p.Config.Status or"Connected",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=h.Text.Small,
LayoutOrder=2,
Theme={TextColor3="TextSoft"},
Parent=r,
}
local s=f.ExecutorName()
if s then
d.Text{
Text=s,
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=h.Text.Small,
LayoutOrder=3,
Theme={TextColor3="TextMuted"},
Parent=r,
}
end
if p.Config.Version then
d.Text{
Text=p.Config.Version,
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=h.Text.Small,
LayoutOrder=4,
Theme={TextColor3="TextMuted"},
Parent=r,
}
end
d.Frame({Name="Spacer",LayoutOrder=5,Parent=r},{
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})

if not f.IsTouch()then
n:KeyHint(r,6)
end
end

function i.CreateTabButton(n,o:any):any
return m.new(n,o)
end



function i._moveIndicator(n,o:GuiObject?,p:boolean)
n.ActiveButton=o
local q=n.Indicator
if not o or not o.Parent then
q.Visible=false
return
end
local r=n.TabList
local s=r.AbsoluteSize.Y/(h.Size.Tab+8)
if s<=0 or o.AbsoluteSize.X<=0 then

return
end
local t=(o.AbsolutePosition-r.AbsolutePosition)/s
local u=o.AbsoluteSize.X/s
local v={
Position=UDim2.fromOffset(math.floor(t.X+0.5),math.floor(t.Y+0.5)),
Size=UDim2.fromOffset(math.floor(u+0.5),h.Size.Tab),
}
if p and q.Visible then
d.Tween(q,v,h.Motion.Slide)
else
q.Position=v.Position
q.Size=v.Size
q.Visible=true
end
end


function i.AddGroup(n,o:string):{Order:number}
local p=c.AddGroup(n,o)
if n.Groups>1 or(n._counters and n._counters[0])then
d.New("Frame",{
Name="GroupDivider",
BorderSizePixel=0,
Size=UDim2.fromOffset(1,16),
BackgroundTransparency=0.88,
LayoutOrder=p.Order,
Theme={BackgroundColor3="Outline"},
Parent=n.TabList,
})
end
return p
end

function i.SetStatus(n,o:string,p:string?)
if n.StatusLabel then
n.StatusLabel.Text=o
g.Rebind(n.StatusDot,"BackgroundColor3",p or"Success",h.Motion.Hover)
end
end

function i.SetTitle(n,o:string)
n.TitleLabel.Text=o
end

function i.SetAuthor(n,o:string?)
n.AuthorLabel.Text=o or""
n.AuthorPill.Visible=o~=nil and o~=""
end

return i end function a.G():typeof(__modImpl())local b=a.cache.G if not b then b={c=__modImpl()}a.cache.G=b end return b.c end end do local function __modImpl()




local b=a.a()
local c=a.F()a.t()

local d=a.g()
local e=a.i()
local f=a.e()
local g=a.c()

local h=b.extend(c,"Sidebar")
h.Name="Sidebar"
h.NavWidth=g.Size.SidebarWidth
h.Radius=16
h.DefaultSize=Vector2.new(820,548)
h.MinSize=Vector2.new(600,380)
h.ShowPageHeader=true
h.PagePadding={20,22,20,22}

local i=g.Size.Header


local j=b.extend(nil,"SidebarNavButton")

function j.init(k,l:any,m:any)
k.Tab=m
local n=if m.Group then m.Group.Order+l:_nextInGroup(m.Group)else l:_nextInGroup(nil)
local o=d.New("TextButton",{
Name=m.Title,
Text="",
AutoButtonColor=false,
Size=UDim2.new(1,0,0,30),
BackgroundTransparency=1,
LayoutOrder=n,
Theme={BackgroundColor3="NavActive"},
Parent=l.Nav,
},{
d.Corner(g.Radius.Field),
d.Padding(0,8,0,8),
d.List(Enum.FillDirection.Horizontal,9,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
k.Icon=e.Image(m.Icon or"circle",g.Size.Icon,"Icon",{LayoutOrder=1,Parent=o})
k.Label=d.Text({
Text=m.Title,
Size=UDim2.fromScale(0,1),
TextTruncate=Enum.TextTruncate.AtEnd,
LayoutOrder=2,
Theme={TextColor3="Icon"},
Parent=o,
},{
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
k.Badge=d.Text{
Text=m.Config.Badge or"",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=g.Text.Caption,
LayoutOrder=3,
Theme={TextColor3="TextMuted"},
Parent=o,
}
k.LockIcon=e.Image("lock",12,"TextDisabled",{LayoutOrder=4,Visible=m.Locked,Parent=o})
k.Button=o
k.Connection=o.Activated:Connect(function()
m:Select()
end)
k.HoverIn=o.MouseEnter:Connect(function()
if not m.Selected then
d.Tween(o,{BackgroundTransparency=0.5},g.Motion.Hover)
end
end)
k.HoverOut=o.MouseLeave:Connect(function()
if not m.Selected then
d.Tween(o,{BackgroundTransparency=1},g.Motion.Hover)
end
end)
end

function j.SetActive(k,l:boolean)
local m=g.Motion.Switch
d.Tween(k.Button,{BackgroundTransparency=if l then 0 else 1},m)
f.Rebind(k.Label,"TextColor3",if l then"Text"else"Icon",m)
f.Rebind(k.Icon,"ImageColor3",if l then"Text"else"Icon",m)
end

function j.SetTitle(k,l:string)
k.Label.Text=l
end

function j.SetBadge(k,l:string?)
k.Badge.Text=l or""
end

function j.SetLocked(k,l:boolean)
k.LockIcon.Visible=l
end

function j.Destroy(k)
k.Connection:Disconnect()
k.HoverIn:Disconnect()
k.HoverOut:Disconnect()
k.Button:Destroy()
end

function h._nextInGroup(k,l:any?):number
k._counters=k._counters or{}
local m=if l then l.Order else 0
k._counters[m]=(k._counters[m]or 0)+1
return k._counters[m]
end

function h.Build(k,l:Frame)
k:_buildAside(l)
k:_buildMain(l)
end

function h._buildAside(k,l:Frame)
local m=k.Window
local n=m.Config

local o=d.New("Frame",{
Name="Sidebar",
Size=UDim2.new(0,h.NavWidth,1,0),
ClipsDescendants=true,
ZIndex=2,
Theme={BackgroundColor3="Sidebar"},
Parent=l,
},{
m:Corner(),
})

d.New("Frame",{
Name="Square",
BorderSizePixel=0,
AnchorPoint=Vector2.new(1,0),
Position=UDim2.fromScale(1,0),
Size=UDim2.new(0,h.Radius,1,0),
Theme={BackgroundColor3="Sidebar"},
Parent=o,
})
d.New("Frame",{
Name="Border",
BorderSizePixel=0,
AnchorPoint=Vector2.new(1,0),
Position=UDim2.fromScale(1,0),
Size=UDim2.new(0,1,1,0),
BackgroundTransparency=g.Alpha.Divider,
ZIndex=3,
Theme={BackgroundColor3="Outline"},
Parent=o,
})

d.Glow{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0,10,1,10),
Size=UDim2.fromOffset(380,260),
ImageTransparency=0.8,
ZIndex=1,
Parent=o,
}

local p=d.Frame({
Name="Content",
Size=UDim2.fromScale(1,1),
ZIndex=4,
Parent=o,
},{
d.Padding(14,10,10,10),
d.List(Enum.FillDirection.Vertical,12),
})


local q=d.Frame({
Name="Brand",
Size=UDim2.new(1,0,0,24),
LayoutOrder=1,
Parent=p,
},{
d.Padding(0,6,0,6),
d.List(Enum.FillDirection.Horizontal,8,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
k:Logo(20,{LayoutOrder=1,Parent=q})
k.TitleLabel=d.Text({
Text=n.Title or"SantiHub",
Size=UDim2.fromScale(0,1),
TextSize=g.Text.Large,
FontFace=g.Font(g.Weight.SemiBold),
TextTruncate=Enum.TextTruncate.AtEnd,
LayoutOrder=2,
Parent=q,
},{
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
if n.Version then
d.New("Frame",{
Name="Version",
Size=UDim2.fromOffset(0,18),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,
LayoutOrder=3,
Parent=q,
},{
d.Corner(6),
d.Stroke("Outline",g.Alpha.Outline),
d.Padding(0,6,0,6),
d.Text{
Text=n.Version,
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=g.Text.Caption,
Theme={TextColor3="TextMuted"},
},
})
end


local r=d.New("ScrollingFrame",{
Name="Nav",
BackgroundTransparency=1,
BorderSizePixel=0,
Size=UDim2.fromScale(1,0),
CanvasSize=UDim2.new(),
AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollingDirection=Enum.ScrollingDirection.Y,
ScrollBarThickness=2,
ScrollBarImageTransparency=g.Alpha.Scrollbar,
LayoutOrder=2,
Parent=p,
},{
d.List(Enum.FillDirection.Vertical,2),
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
k.Nav=r


local s=d.Frame{
Name="User",
Size=UDim2.new(1,0,0,46),
LayoutOrder=3,
Visible=n.User~=nil,
Parent=p,
}
d.New("Frame",{
Name="Line",
BorderSizePixel=0,
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=g.Alpha.Divider,
Theme={BackgroundColor3="Outline"},
Parent=s,
})
local t=d.Frame({Size=UDim2.fromScale(1,1),Parent=s},{
d.Padding(9,8,0,8),
d.List(Enum.FillDirection.Horizontal,9,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
local u=d.New("Frame",{
Name="Avatar",
Size=UDim2.fromOffset(26,26),
LayoutOrder=1,
Theme={BackgroundColor3="Surface"},
Parent=t,
},{
d.Corner(g.Radius.Pill),
d.Stroke("Outline",0.92),
})
k.AvatarImage=d.New("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Visible=false,
Parent=u,
},{d.Corner(g.Radius.Pill)})
k.Initials=d.Text{
Size=UDim2.fromScale(1,1),
TextSize=10,
FontFace=g.Font(g.Weight.SemiBold),
TextXAlignment=Enum.TextXAlignment.Center,
Parent=u,
}
local v=d.Frame({
Size=UDim2.fromScale(0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=2,
Parent=t,
},{
d.List(Enum.FillDirection.Vertical,1),
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
k.UserName=d.Text{
Size=UDim2.new(1,0,0,15),
TextSize=g.Text.Small,
FontFace=g.Font(g.Weight.Medium),
TextTruncate=Enum.TextTruncate.AtEnd,
LayoutOrder=1,
Parent=v,
}

k.UserStatus=d.Text{
Size=UDim2.new(1,0,0,14),
TextSize=g.Text.Caption,
RichText=true,
TextTruncate=Enum.TextTruncate.AtEnd,
LayoutOrder=2,
Theme={TextColor3="Warning"},
Parent=v,
}
k.UserBlock=s
k:SetUser(n.User)
end

function h._buildMain(k,l:Frame)
local m=k.Window
local n=m.Config
local o=h.NavWidth

local p=d.Frame{
Name="Main",
Position=UDim2.fromOffset(o,0),
Size=UDim2.new(1,-o,1,0),
ZIndex=2,
Parent=l,
}



if n.Mascot then
local q=d.New("CanvasGroup",{
Name="MascotClip",
BackgroundTransparency=1,
BorderSizePixel=0,
Size=UDim2.fromScale(1,1),
ZIndex=0,
Parent=m.Effects,
},{
m:Corner(),
})
d.Glow{
AnchorPoint=Vector2.new(1,1),
Position=UDim2.new(1,90,1,110),
Size=UDim2.fromOffset(520,480),
ImageTransparency=0.84,
Parent=q,
}
local r=d.New("ImageLabel",{
Name="Mascot",
BackgroundTransparency=1,
Image=e.Get(n.Mascot)or"",
AnchorPoint=Vector2.new(1,1),
Position=UDim2.new(1,-4,1,0),

Size=UDim2.fromScale(1,0.7),
ScaleType=Enum.ScaleType.Fit,
ImageTransparency=n.MascotTransparency or 0.68,
Parent=q,
},{
d.New("UIAspectRatioConstraint",{
AspectRatio=n.MascotAspect or(0.6673913043478261),
DominantAxis=Enum.DominantAxis.Height,
}),

d.Gradient{
Rotation=90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.35,0),
NumberSequenceKeypoint.new(1,0),
},
},
})
k.Mascot=r
end


local q=d.Frame{
Name="Header",
Size=UDim2.new(1,0,0,i),
ZIndex=3,
Parent=p,
}
k.DragHandle=q
d.New("Frame",{
Name="Line",
BorderSizePixel=0,
AnchorPoint=Vector2.new(0,1),
Position=UDim2.fromScale(0,1),
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=g.Alpha.Divider,
Theme={BackgroundColor3="Outline"},
Parent=q,
})
local r=d.Frame({
Name="Crumbs",
Size=UDim2.new(0.5,-130,1,0),
Position=UDim2.fromOffset(20,0),
Parent=q,
},{
d.List(Enum.FillDirection.Horizontal,10,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
k.AuthorLabel=d.Text{
Text=n.Author or"",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
LayoutOrder=1,
Theme={TextColor3="TextMuted"},
Parent=r,
}
k.Slash=d.Text{
Text="/",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
LayoutOrder=2,
Visible=n.Author~=nil and n.Author~="",
Theme={TextColor3="TextDisabled"},
Parent=r,
}
k.CrumbTab=d.Text{
Text="",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
FontFace=g.Font(g.Weight.Medium),
LayoutOrder=3,
Parent=r,
}

if n.Search~=false then
local s=d.New("TextButton",{
Name="Search",
Text="",
AutoButtonColor=false,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(220,30),
BackgroundTransparency=g.Alpha.Field,
Theme={BackgroundColor3="Outline"},
Parent=q,
},{
d.Corner(g.Radius.Field),
d.Stroke("Outline",g.Alpha.Outline),
d.Padding(0,8,0,10),
d.List(Enum.FillDirection.Horizontal,7,{VerticalAlignment=Enum.VerticalAlignment.Center}),
e.Image("search",14,"TextMuted",{LayoutOrder=1}),
d.Text({
Text="Search or jump to…",
Size=UDim2.fromScale(0,1),
TextSize=g.Text.Small,
LayoutOrder=2,
Theme={TextColor3="TextMuted"},
},{
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
}),
})
s.MouseButton1Down:Connect(function()
m:_markButton()
end)
s.Activated:Connect(function()
m:OpenSearch()
end)
end

local s=d.Frame({
Name="Buttons",
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,-12,0,0),
Size=UDim2.new(0,104,1,0),
Parent=q,
},{
d.List(Enum.FillDirection.Horizontal,4,{
VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Right,
}),
})

local function flat(t:TextButton?)
if t then
t:FindFirstChildOfClass"UICorner".CornerRadius=UDim.new(0,g.Radius.Field)
t:FindFirstChildOfClass"UIStroke".Enabled=false
end
end
flat(k:HeaderButton("minus",30,{LayoutOrder=1,BackgroundTransparency=1,Parent=s},function()
m:Close()
end))
flat(k:MaximizeButton(30,{LayoutOrder=2,BackgroundTransparency=1,Parent=s}))
flat(k:HeaderButton("x",30,{LayoutOrder=3,BackgroundTransparency=1,Parent=s},function()
m:RequestClose()
end))

k.Pages=d.Frame{
Name="Pages",
Position=UDim2.fromOffset(0,i),
Size=UDim2.new(1,0,1,-i),
ZIndex=2,
Parent=p,
}
end

function h.CreateTabButton(k,l:any):any
return j.new(k,l)
end


function h.AddGroup(k,l:string):{Order:number}
local m=c.AddGroup(k,l)
d.Text({
Name="Group",
Text=l,
Size=UDim2.new(1,0,0,24),
TextSize=g.Text.Caption,
TextYAlignment=Enum.TextYAlignment.Bottom,
LayoutOrder=m.Order,
Theme={TextColor3="TextMuted"},
Parent=k.Nav,
},{
d.Padding(0,8,4,8),
})
return m
end

function h.OnTabSelected(k,l:any)
k.CrumbTab.Text=l.Title
end

function h.SetUser(k,l:{[string]:any}?)
k.UserBlock.Visible=l~=nil
if not l then
return
end
local m=l.Name or"Player"
k.UserName.Text=m
k.Initials.Text=l.Initials or string.upper(string.sub(m,1,2))
if l.Avatar then
k.AvatarImage.Image=e.Get(l.Avatar)or""
k.AvatarImage.Visible=true
k.Initials.Visible=false
end
local n=l.Status or""
if l.Detail then
local o=f.Color"TextMuted":ToHex()
n..=` <font color="#{o}">· {l.Detail}</font>`
end
k.UserStatus.Text=n
f.Rebind(k.UserStatus,"TextColor3",l.StatusColor or"Warning")
end

function h.SetTitle(k,l:string)
k.TitleLabel.Text=l
end

function h.SetAuthor(k,l:string?)
k.AuthorLabel.Text=l or""
k.Slash.Visible=l~=nil and l~=""
end

return h end function a.H():typeof(__modImpl())local b=a.cache.H if not b then b={c=__modImpl()}a.cache.H=b end return b.c end end do local function __modImpl()




local b=a.a()
local c=a.k()
local d=a.g()
local e=a.l()
local f=a.i()
local g=a.f()
local h=a.c()

local i=b.extend(c,"OpenButton")

function i.init(j,k:any,l:{[string]:any})
c.init(j)
j.Window=k
j.Enabled=if l.Enabled~=nil then l.Enabled else g.IsTouch()

local m=d.New("TextButton",{
Name="OpenButton",
Text="",
AutoButtonColor=false,
AnchorPoint=Vector2.new(0.5,0),
Position=UDim2.new(0.5,0,0,16),
Size=UDim2.fromOffset(0,38),
AutomaticSize=Enum.AutomaticSize.X,
Visible=false,
ZIndex=20,
Theme={BackgroundColor3="Window"},
Parent=k.Gui,
},{
d.Corner(h.Radius.Pill),
d.Stroke("Outline",0.88),
d.Padding(0,14,0,8),
d.List(Enum.FillDirection.Horizontal,8,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
j.Root=m
local n=d.New("Frame",{
Size=UDim2.fromOffset(26,26),
LayoutOrder=1,
Theme={BackgroundColor3="Surface"},
Parent=m,
},{
d.Corner(h.Radius.Pill),
})
j.Logo=f.Image(l.Icon or k.Config.Icon or"shield",15,"Accent",{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Parent=n,
})
j.Label=d.Text{
Text=l.Title or k.Title,
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
FontFace=h.Font(h.Weight.Bold),
LayoutOrder=2,
Parent=m,
}
f.Image("grip-vertical",12,"TextDisabled",{LayoutOrder=3,Parent=m})

local o=e.new(m,m)
j:Give(o)
j:Give(m.Activated:Connect(function()

if not o.Moved then
k:Open()
end
end))
end

function i.Update(j)
if j.Root then
j.Root.Visible=j.Enabled and j.Window.Closed
end
end

function i.Edit(j,k:{[string]:any})
if k.Enabled~=nil then
j.Enabled=k.Enabled
end
if k.Title then
j.Label.Text=k.Title
end
if k.Icon then
j.Logo.Image=f.Get(k.Icon)or""
end
j:Update()
end

return i end function a.I():typeof(__modImpl())local b=a.cache.I if not b then b={c=__modImpl()}a.cache.I=b end return b.c end end do local function __modImpl()





local b=a.a()
local c=a.k()
local d=a.t()
local e=a.g()
local f=a.i()
local g=a.c()

local h=b.extend(c,"Dialog")

local i={
Danger="Danger",
Error="Danger",
Success="Success",
Warning="Warning",
Info="Accent2",
}


function h.Card(j:{[string]:any},k:(any)->()):Frame
local l=i[j.Type or""]or"Accent"
local m=e.New("Frame",{
Name="Card",
Size=UDim2.fromOffset(j.Width or 340,0),
AutomaticSize=Enum.AutomaticSize.Y,
Theme={BackgroundColor3="Surface"},
},{
e.Corner(g.Radius.Dialog),
e.Stroke("Outline",0.92),
e.Padding(18),
e.List(Enum.FillDirection.Vertical,14),
})

local n=e.Frame({
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=1,
Parent=m,
},{
e.List(Enum.FillDirection.Horizontal,12),
})
if j.Icon then
e.New("Frame",{
Name="Badge",
Size=UDim2.fromOffset(34,34),
BackgroundTransparency=0.88,
LayoutOrder=1,
Theme={BackgroundColor3=l},
Parent=n,
},{
e.Corner(g.Radius.Pill),
f.Image(j.Icon,16,l,{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
}),
})
end
local o=e.Frame({
Size=UDim2.fromScale(0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=2,
Parent=n,
},{
e.List(Enum.FillDirection.Vertical,4),
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
e.Text{
Text=j.Title or"",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=g.Text.Dialog,
FontFace=g.Font(g.Weight.Bold),
LayoutOrder=1,
Parent=o,
}
if j.Content then
e.Text{
Text=j.Content,
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
LineHeight=1.15,
LayoutOrder=2,
Theme={TextColor3="TextMuted"},
Parent=o,
}
end

local p=j.Buttons or{{Title="OK",Variant="Primary"}}
local q=e.Frame({
Name="Buttons",
Size=UDim2.new(1,0,0,g.Size.Button),
LayoutOrder=3,
Parent=m,
},{
e.List(Enum.FillDirection.Horizontal,8),
})
for r,s in p do
local t=d.Pill({Title=s.Title,Variant=s.Variant,Icon=s.Icon},{
AutomaticSize=Enum.AutomaticSize.None,
Size=UDim2.fromScale(0,1),
LayoutOrder=r,
Parent=q,
})
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill,Parent=t})
t.Activated:Connect(function()
k(s)
end)
end
return m
end

function h.init(j,k:any,l:{[string]:any})
c.init(j)
j.Window=k
j.Config=l

local m=k.DialogLayer
local n=e.New("TextButton",{
Name="Dialog",
Text="",
AutoButtonColor=false,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
Theme={BackgroundColor3="Overlay"},
Parent=m,
},{
e.Corner(k.LayoutClass.Radius),
})
j.Root=n
e.Tween(n,{BackgroundTransparency=g.Alpha.Overlay},g.Motion.Hover)

local o=h.Card(l,function(o)
j:Close()
if o.Callback then
task.spawn(o.Callback)
end
end)

local p=e.Frame{
Name="Holder",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(o.Size.X.Offset,0),
AutomaticSize=Enum.AutomaticSize.Y,
Parent=n,
}
e.Shadow(30,0.45,0).Parent=p
o.Parent=p
local q=e.New("UIScale",{Scale=0.96,Parent=p})
e.Tween(q,{Scale=1},g.Motion.Switch)

j:Give(k.Destroying:Connect(function()
j:Destroy()
end))
end

function h.Close(j)
j:Destroy()
end

return h end function a.J():typeof(__modImpl())local b=a.cache.J if not b then b={c=__modImpl()}a.cache.J=b end return b.c end end do local function __modImpl()



local b=a.a()
local c=a.k()
local d=a.g()
local e=a.i()
local f=a.f()
local g=a.e()
local h=a.c()

local i=f.UserInputService

local j=b.extend(c,"Search")

local k=460
local l=32
local m=40

local function escape(n:string):string
return(string.gsub(string.gsub(string.gsub(n,"&","&amp;"),"<","&lt;"),">","&gt;"))
end


local function highlight(n:string,o:string):string
if o==""then
return escape(n)
end
local p,q=string.find(string.lower(n),o,1,true)
if not p then
return escape(n)
end
local r=g.Color"AccentText":ToHex()
return escape(string.sub(n,1,p-1))
..`<font color="#{r}">`
..escape(string.sub(n,p,q))
.."</font>"
..escape(string.sub(n,q+1))
end

function j.init(n,o:any)
c.init(n)
n.Window=o
n.Results={}::{any}
n.Selected=1

local p=d.New("TextButton",{
Name="Search",
Text="",
AutoButtonColor=false,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0.45,
Theme={BackgroundColor3="Overlay"},
Parent=o.DialogLayer,
},{
d.Corner(o.LayoutClass.Radius),
})
n.Root=p
n:Give(p.Activated:Connect(function()
n:Destroy()
end))

local q=d.Frame({
Name="Holder",
AnchorPoint=Vector2.new(0.5,0),
Position=UDim2.new(0.5,0,0,40),
Size=UDim2.new(1,-40,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
Parent=p,
},{
d.New("UISizeConstraint",{MaxSize=Vector2.new(k,math.huge)}),
})
d.Shadow(30,0.45,0).Parent=q
local r=d.New("Frame",{
Name="Card",
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
Active=true,
Theme={BackgroundColor3="Surface"},
Parent=q,
},{
d.Corner(h.Radius.Card),
d.Stroke("Outline",0.92),
d.List(Enum.FillDirection.Vertical,0),
})


local s=d.Frame{
Name="Input",
Size=UDim2.new(1,0,0,48),
LayoutOrder=1,
Parent=r,
}
d.New("Frame",{
BorderSizePixel=0,
AnchorPoint=Vector2.new(0,1),
Position=UDim2.fromScale(0,1),
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=h.Alpha.Divider,
Theme={BackgroundColor3="Outline"},
Parent=s,
})
local t=d.Frame({Size=UDim2.fromScale(1,1),Parent=s},{
d.Padding(0,14,0,14),
d.List(Enum.FillDirection.Horizontal,10,{VerticalAlignment=Enum.VerticalAlignment.Center}),
e.Image("search",16,"TextMuted",{LayoutOrder=1}),
})
local u=d.New("TextBox",{
BackgroundTransparency=1,
Text="",
PlaceholderText="Search features…",
ClearTextOnFocus=false,
FontFace=h.Font(),
TextSize=h.Text.Large,
TextXAlignment=Enum.TextXAlignment.Left,
Size=UDim2.fromScale(0,1),
LayoutOrder=2,
Theme={TextColor3="Text",PlaceholderColor3="TextMuted"},
Parent=t,
},{
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
n.Box=u
d.New("Frame",{
Size=UDim2.fromOffset(0,18),
AutomaticSize=Enum.AutomaticSize.X,
BackgroundTransparency=1,
LayoutOrder=3,
Parent=t,
},{
d.Corner(5),
d.Stroke("Outline",0.9),
d.Padding(0,6,0,6),
d.Text{
Text="Esc",
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=h.Text.Caption,
Theme={TextColor3="TextMuted"},
},
})


n.List=d.New("ScrollingFrame",{
Name="Results",
BackgroundTransparency=1,
BorderSizePixel=0,
Size=UDim2.new(1,0,0,0),
CanvasSize=UDim2.new(),
AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollingDirection=Enum.ScrollingDirection.Y,
ScrollBarThickness=3,
ScrollBarImageTransparency=h.Alpha.Scrollbar,
LayoutOrder=2,
Parent=r,
},{
d.Padding(8),
d.List(Enum.FillDirection.Vertical,2),
})


local v=d.Frame({
Name="Footer",
Size=UDim2.new(1,0,0,36),
LayoutOrder=3,
Visible=not f.IsTouch(),
Parent=r,
},{
d.New("Frame",{
BorderSizePixel=0,
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=h.Alpha.Divider,
Theme={BackgroundColor3="Outline"},
}),
})
d.Frame({Size=UDim2.fromScale(1,1),Parent=v},{
d.Padding(0,14,0,14),
d.List(Enum.FillDirection.Horizontal,14,{VerticalAlignment=Enum.VerticalAlignment.Center}),
d.Text{Text="↑↓ to move",AutomaticSize=Enum.AutomaticSize.XY,TextSize=h.Text.Small,Theme={TextColor3="TextMuted"}},
d.Text{Text="Enter to open",AutomaticSize=Enum.AutomaticSize.XY,TextSize=h.Text.Small,Theme={TextColor3="TextMuted"}},
})

n:Give(u:GetPropertyChangedSignal"Text":Connect(function()
n:_update(u.Text)
end))
n:Give(u.FocusLost:Connect(function(w:boolean)
if w then
n:_open(n.Results[n.Selected])
end
end))
n:Give(i.InputBegan:Connect(function(w:InputObject)
local x=w.KeyCode
if x==Enum.KeyCode.Escape then
n:Destroy()
elseif x==Enum.KeyCode.Down then
n:_move(1)
elseif x==Enum.KeyCode.Up then
n:_move(-1)
end
end))
n:Give(o.Destroying:Connect(function()
n:Destroy()
end))

n:_update""
task.defer(function()
if not n.Destroyed then
u:CaptureFocus()
end
end)
end

function j._update(n,o:string)
local p=string.lower((string.gsub(o,"^%s+","")))
for q,r in n.List:GetChildren()do
if r:IsA"GuiObject"then
r:Destroy()
end
end
table.clear(n.Results)
n.Rows={}


local q=0
local r=0
for s,t in n.Window.Tabs do
local u={}
for v,w in n.Window.Index do
if w.Tab==t and not w.Destroyed then
local x=w:SearchText()
if x~=""and(p==""or string.find(x,p,1,true))then
table.insert(u,w)
end
end
end
if#u>0 and r<m then
q+=1
d.Text({
Text=t.Title,
Size=UDim2.new(1,0,0,24),
TextSize=h.Text.Small,
TextYAlignment=Enum.TextYAlignment.Bottom,
LayoutOrder=q,
Theme={TextColor3="TextMuted"},
Parent=n.List,
},{
d.Padding(0,8,4,8),
})
for v,w in u do
if r>=m then
break
end
r+=1
q+=1
n:_row(w,t,p,q)
end
end
end

if r==0 then
d.Text{
Text=if p==""then"Nothing to search yet."else"No results.",
Size=UDim2.new(1,0,0,44),
TextXAlignment=Enum.TextXAlignment.Center,
Theme={TextColor3="TextMuted"},
Parent=n.List,
}
end
local s=math.min(r*(l+2)+(q-r)*26+16,320)
n.List.Size=UDim2.new(1,0,0,math.max(s,60))
n.Selected=1
n:_paint()
end

function j._row(n,o:any,p:any,q:string,r:number)
local s=d.New("TextButton",{
Name=o.Title,
Text="",
AutoButtonColor=false,
Size=UDim2.new(1,0,0,l),
BackgroundTransparency=1,
LayoutOrder=r,
Theme={BackgroundColor3="Accent"},
Parent=n.List,
},{
d.Corner(h.Radius.Option),
d.Padding(0,9,0,9),
d.List(Enum.FillDirection.Horizontal,9,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
local t=d.Stroke("Accent",1)
t.Parent=s
local u=e.Image(p.Icon or"circle",15,"Icon",{LayoutOrder=1,Parent=s})
d.Text({
Text=highlight(o.Title,q),
RichText=true,
Size=UDim2.fromScale(0,1),
TextTruncate=Enum.TextTruncate.AtEnd,
LayoutOrder=2,
Theme={TextColor3="TextSoft"},
Parent=s,
},{
d.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
d.Text{
Text=o.Kind,
Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,
TextSize=h.Text.Small,
LayoutOrder=3,
Theme={TextColor3="TextMuted"},
Parent=s,
}
table.insert(n.Results,o)
local v=#n.Results
table.insert(n.Rows,{row=s,stroke=t,icon=u})
s.MouseEnter:Connect(function()
n.Selected=v
n:_paint()
end)
s.Activated:Connect(function()
n:_open(o)
end)
end

function j._paint(n)
for o,p in n.Rows or{}do
local q=o==n.Selected
p.row.BackgroundTransparency=if q then 0.9 else 1
p.stroke.Transparency=if q then 0.55 else 1
g.Rebind(p.icon,"ImageColor3",if q then"AccentText"else"Icon")
end
end

function j._move(n,o:number)
local p=#n.Results
if p==0 then
return
end
n.Selected=(n.Selected-1+o)%p+1
n:_paint()
local q=n.Rows[n.Selected]
if q then
local r=n.List
local s=n.Window:GetScale()
local t=(q.row.AbsolutePosition.Y-r.AbsolutePosition.Y)/s+r.CanvasPosition.Y
local u=r.AbsoluteSize.Y/s
if t<r.CanvasPosition.Y then
r.CanvasPosition=Vector2.new(0,t-8)
elseif t+l>r.CanvasPosition.Y+u then
r.CanvasPosition=Vector2.new(0,t+l-u+8)
end
end
end

function j._open(n,o:any?)
if not o then
return
end
n:Destroy()
n.Window:Reveal(o)
end

return j end function a.K():typeof(__modImpl())local b=a.cache.K if not b then b={c=__modImpl()}a.cache.K=b end return b.c end end do local function __modImpl()



local b=a.a()
local c=a.k()
local d=a.g()
local e=a.f()
local f=a.c()

local g=e.UserInputService

local h=0.35

local i=b.extend(c,"Tooltip")

function i.init(j,k:any)
c.init(j)
j.Window=k
j._token=0

local l=d.New("Frame",{
Name="Tooltip",
AutomaticSize=Enum.AutomaticSize.XY,
Size=UDim2.fromOffset(0,0),
AnchorPoint=Vector2.new(0,1),
Visible=false,
ZIndex=90,
Theme={BackgroundColor3="SurfaceHigh"},
Parent=k.Overlay,
},{
d.Corner(f.Radius.Field),
d.Stroke("Outline",0.92),
d.Padding(6,9,6,9),
})
j.Label=d.Text({
AutomaticSize=Enum.AutomaticSize.XY,
Size=UDim2.fromOffset(0,0),
TextSize=f.Text.Small,
TextWrapped=true,
LineHeight=1.1,
ZIndex=91,
Parent=l,
},{
d.New("UISizeConstraint",{MaxSize=Vector2.new(220,math.huge)}),
})
j.Root=l
end


function i.Attach(j,k:any,l:GuiObject,m:string)
k:Give(l.MouseEnter:Connect(function()
j._token+=1
local n=j._token
task.delay(h,function()
if n==j._token and not j.Destroyed and not k.Destroyed then
j:Show(m)
end
end)
end))
k:Give(l.MouseLeave:Connect(function()
j:Hide()
end))
end

function i.Show(j,k:string)
if j.Window.Closed then
return
end

local l=g:GetMouseLocation()
local m=j.Window:GetScale()
local n=j.Window.Overlay.AbsolutePosition
local o=(l-n)/m
j.Label.Text=k
j.Root.Position=UDim2.fromOffset(o.X+10,o.Y-10)
j.Root.Visible=true
end

function i.Hide(j)
j._token+=1
if j.Root then
j.Root.Visible=false
end
end

return i end function a.L():typeof(__modImpl())local b=a.cache.L if not b then b={c=__modImpl()}a.cache.L=b end return b.c end end do local function __modImpl()











local b=a.a()
local c=a.k()
local d=a.g()
local e=a.l()
local f=a.f()
local g=a.b()
local h=a.c()
local i=a.E()
local j=a.G()
local k=a.H()
local l=a.I()
local m=a.J()
local n=a.K()
local o=a.L()

local p=f.UserInputService

local q=0.35
local r=0.32

local s=b.extend(c,"Window")

s.Layouts={
Compact=j,
Sidebar=k,
}

function s.init(t,u:any,v:{[string]:any})
c.init(t)
t.Library=u
t.Config=v
t.Title=v.Title or"SantiHub"
t.Tabs={}::{any}
t.SelectedTab=nil
t.Closed=false
t.Index={}::{any}
t.ToggleKey=v.ToggleKey or Enum.KeyCode.RightShift
t.Scale=1
t.Maximized=false
t.Resizing=false
t.Corners={}::{UICorner}

t.Opened=g.new()
t.Hidden=g.new()
t.TabSelected=g.new()
t.Resized=g.new()
t.MaximizeChanged=g.new()

local w=s.Layouts[v.Layout or"Compact"]or j
t.LayoutClass=w
t.Radius=w.Radius
local x=v.Size or UDim2.fromOffset(w.DefaultSize.X,w.DefaultSize.Y)
t.BaseSize=Vector2.new(x.X.Offset,x.Y.Offset)

t.DesignSize=t.BaseSize
t.MinSize=v.MinSize or w.MinSize or Vector2.new(460,320)

t:_buildFrame(w)
t.Layout=w.new(t)
t:Give(t.Layout)
t._lastColumns=t:_columns()


t.DialogLayer=d.Frame{
Name="Dialogs",
Size=UDim2.fromScale(1,1),
ZIndex=50,
Parent=t.Root,
}

t.Drag=e.new(t.Layout.DragHandle or t.Root,t.Holder)
t:Give(t.Drag)
t:_bindDoubleClick()

t.Tooltip=o.new(t)
t:Give(t.Tooltip)
t.OpenButton=l.new(t,v.OpenButton or{})
t:Give(t.OpenButton)

if v.Resizable~=false then
t:_buildResize()
end
t:_bindToggleKey()
t:_bindScale()
if v.Maximized and v.Maximizable~=false then
t:SetMaximized(true,true)
end
t:_animateOpen()
end



function s.Corner(t):UICorner
local u=d.Corner(if t.Maximized then 0 else t.Radius)
table.insert(t.Corners,u)
return u
end

function s._buildFrame(t,u:any)
local v=d.New("ScreenGui",{
Name=tostring(math.random(1e8,1e9)),
ResetOnSpawn=false,
IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
DisplayOrder=999,
})
v.Parent=f.GuiParent()
t.Gui=v
t:Give(v)

local w=d.Frame{
Name="Window",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(t.BaseSize.X,t.BaseSize.Y),
Parent=v,
}
t.Holder=w
t.Scaler=d.New("UIScale",{Parent=w})
t.Shadow=d.Shadow(46,q,0)
t.Shadow.Parent=w




t.Fader=d.New("CanvasGroup",{
Name="Fader",
BackgroundTransparency=1,
BorderSizePixel=0,
Size=UDim2.fromScale(1,1),
ZIndex=1,
Parent=w,
})

local x=d.New("Frame",{
Name="Root",
Size=UDim2.fromScale(1,1),
ClipsDescendants=true,
ZIndex=1,
Theme={BackgroundColor3="Window"},
Parent=w,
},{
t:Corner(),
d.Stroke("Outline",h.Alpha.Outline),
})
t.Root=x



t.Effects=d.Frame{
Name="Effects",
Size=UDim2.fromScale(1,1),
ZIndex=0,
Parent=x,
}


local y=d.Frame{
Name="Overlay",
Size=UDim2.fromScale(1,1),
ZIndex=100,
Parent=v,
}
t.OverlayScaler=d.New("UIScale",{Parent=y})
t.Overlay=y
end


function s._bindScale(t)
local u=workspace.CurrentCamera
local function update()
local v=t.Config.Scale or 1
local w=v
if t.Config.AutoScale~=false and u then
local x=u.ViewportSize
local y=t.DesignSize
local z=math.min(x.X*0.94/y.X,x.Y*0.9/y.Y)
w=math.min(v,z)
end
w=math.max(w,0.3)
t.Scale=w
if not t._animating then
t.Scaler.Scale=w
end
t.OverlayScaler.Scale=w
t.Overlay.Size=UDim2.fromScale(1/w,1/w)

if t.Maximized then
t:_applyMaximized(false)
end
end
update()
if u then
t:Give(u:GetPropertyChangedSignal"ViewportSize":Connect(update))
end
end

function s.GetScale(t):number
return t.Scale
end


function s._columns(t):number
if t.Config.Columns then
return t.Config.Columns
end
local u=t.LayoutClass.PagePadding
local v=t.BaseSize.X-t.LayoutClass.NavWidth-u[2]-u[4]
return if v>=520 then 2 else 1
end


function s._reflow(t)
local u=t:_columns()
if u==t._lastColumns then
return
end
t._lastColumns=u
for v,w in t.Tabs do
w:_relayout(u)
end
end


function s._screenSize(t):Vector2
local u=t.Gui.AbsoluteSize
if u.X<1 then
local v=workspace.CurrentCamera
u=if v then v.ViewportSize else Vector2.new(1280,720)
end
return u/t.Scale
end

function s._setBaseSize(t,u:Vector2)
t.BaseSize=u
t:_reflow()
t.Resized:Fire(u)
end





local t=0.8
local u=0.35

function s._buildResize(v)
local w=h.Size.ResizeEdge
local x=h.Size.ResizeCorner
local y={}
v.Grips=y

local function hint(z:Frame,A:{[string]:any})

local B=d.New("Frame",{
Name="Hint",
BorderSizePixel=0,
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=t,
ZIndex=21,
Theme={BackgroundColor3="Accent2"},
Parent=z,
},{
d.Corner(h.Radius.Pill),
})
for C,D in A do
(B::any)[C]=D
end
return B
end

local function grip(z:string,A:Vector2,B:{[string]:any})
local C=d.Frame{Name=z,Active=true,ZIndex=20,Parent=v.Holder}
for D,E in B do
(C::any)[D]=E
end
local D={Frame=C,Axis=A,Lines={}::{GuiObject}}
table.insert(y,D)
return D
end


local z=w/2

local A=grip("ResizeRight",Vector2.new(1,0),{
Position=UDim2.new(1,-z,0,x),
Size=UDim2.new(0,w,1,-x*2),
})
table.insert(A.Lines,hint(A.Frame,{Position=UDim2.new(0,z,0.5,0),Size=UDim2.new(0,3,0.3,0)}))

local B=grip("ResizeBottom",Vector2.new(0,1),{
Position=UDim2.new(0,x,1,-z),
Size=UDim2.new(1,-x*2,0,w),
})
table.insert(B.Lines,hint(B.Frame,{Position=UDim2.new(0.5,0,0,z),Size=UDim2.new(0.3,0,0,3)}))

local C=grip("ResizeCorner",Vector2.new(1,1),{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(1,1),
Size=UDim2.fromOffset(x*2,x*2),
ZIndex=22,
})
local D=d.New("ImageLabel",{
Name="Arc",
BackgroundTransparency=1,
Image="rbxassetid://120997033468887",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,-16,0.5,-16),
Size=UDim2.fromOffset(96,96),
ImageTransparency=u,
ZIndex=23,
Theme={ImageColor3="TextMuted"},
Parent=C.Frame,
})
table.insert(C.Lines,D)

local E:InputObject?
local F:any
local G=Vector2.zero
local H=v.BaseSize
local I=v.Holder.Position

local function show(J:any,K:boolean)
for L,M in J.Lines do
local N=if M.Name=="Arc"
then{ImageTransparency=if K then 0 else u}
else{BackgroundTransparency=if K then 0.35 else t}
d.Tween(M,N,h.Motion.Hover)
end
end

for J,K in y do
local L=K.Frame
v:Give(L.MouseEnter:Connect(function()
if not E then
show(K,true)
end
end))
v:Give(L.MouseLeave:Connect(function()
if F~=K then
show(K,false)
end
end))
v:Give(L.InputBegan:Connect(function(M:InputObject)
local N=M.UserInputType
if E or v.Maximized or v.Closed then
return
end
if N~=Enum.UserInputType.MouseButton1 and N~=Enum.UserInputType.Touch then
return
end
E=M
F=K
v.Resizing=true
G=Vector2.new(M.Position.X,M.Position.Y)
H=v.BaseSize
I=v.Holder.Position
show(K,true)
end))
end

v:Give(p.InputChanged:Connect(function(J:InputObject)
if not E then
return
end
local K=J.UserInputType
local L=(K==Enum.UserInputType.MouseMovement and E.UserInputType==Enum.UserInputType.MouseButton1)
or J==E
if not L then
return
end
local M=v.Scale
local N=(Vector2.new(J.Position.X,J.Position.Y)-G)/M
local O=F.Axis
local P=v:_screenSize()
local Q=v.MinSize
local R=if O.X~=0 then math.clamp(H.X+N.X,Q.X,math.max(P.X,Q.X))else H.X
local S=if O.Y~=0 then math.clamp(H.Y+N.Y,Q.Y,math.max(P.Y,Q.Y))else H.Y
local T=Vector2.new(math.floor(R+0.5),math.floor(S+0.5))
if T==v.BaseSize then
return
end

local U=(T-H)*M/2
v.Holder.Size=UDim2.fromOffset(T.X,T.Y)
v.Holder.Position=UDim2.new(
I.X.Scale,
I.X.Offset+U.X,
I.Y.Scale,
I.Y.Offset+U.Y
)
v:_setBaseSize(T)
end))

v:Give(p.InputEnded:Connect(function(J:InputObject)
if not E then
return
end
if J==E or J.UserInputType==E.UserInputType then
E=nil
v.Resizing=false
local K=F
F=nil
if K then
show(K,false)
end
end
end))
end

function s._setResizeEnabled(v,w:boolean)
for x,y in v.Grips or{}do
y.Frame.Visible=w
end
end



function s.SetMaximized(v,w:boolean,x:boolean?)
if v.Destroyed or w==v.Maximized then
return
end
if w and v.Config.Maximizable==false then
return
end
if w then
v._restore={Size=v.BaseSize,Position=v.Holder.Position}
end
v.Maximized=w
v.Drag.Enabled=not w
v:_setResizeEnabled(not w)
v:_applyMaximized(not x)
v.Layout:SetMaximized(w)
v.MaximizeChanged:Fire(w)
end

function s.ToggleMaximize(v)
v:SetMaximized(not v.Maximized)
end


function s._applyMaximized(v,w:boolean)
local x=if w then h.Motion.Maximize else TweenInfo.new(0)
local y:Vector2,z:UDim2,A:number
if v.Maximized then
local B=v:_screenSize()
y=Vector2.new(math.floor(B.X),math.floor(B.Y))
z=UDim2.fromScale(0.5,0.5)
A=0
else
local B=v._restore
y=if B then B.Size else v.BaseSize
z=if B then B.Position else v.Holder.Position
A=v.Radius
end
if w then
d.Tween(v.Holder,{Size=UDim2.fromOffset(y.X,y.Y),Position=z},x)
else
v.Holder.Size=UDim2.fromOffset(y.X,y.Y)
v.Holder.Position=z
end
for B,C in v.Corners do
if C.Parent then
if w then
d.Tween(C,{CornerRadius=UDim.new(0,A)},x)
else
C.CornerRadius=UDim.new(0,A)
end
end
end
if not v.Closed and not v._animating then
d.Tween(v.Shadow,{ImageTransparency=v:_shadowAlpha()},x)
end
v:_setBaseSize(y)
end

function s._shadowAlpha(v):number
return if v.Maximized then 1 else q
end


function s._bindDoubleClick(v)
local w=v.Layout.DragHandle
if not w then
return
end
local x=0
v:Give(w.InputBegan:Connect(function(y:InputObject)
if y.UserInputType~=Enum.UserInputType.MouseButton1 then
return
end
local z=os.clock()
if z-(v._buttonAt or 0)<r then
x=0
return
end
if z-x<r then
x=0
v:ToggleMaximize()
else
x=z
end
end))
end


function s._markButton(v)
v._buttonAt=os.clock()
end

function s._bindToggleKey(v)
v:Give(p.InputBegan:Connect(function(w:InputObject)
if w.KeyCode~=v.ToggleKey or w.KeyCode==Enum.KeyCode.Unknown then
return
end
if p:GetFocusedTextBox()then
return
end
v:Toggle()
end))
end

function s.SetToggleKey(v,w:Enum.KeyCode)
v.ToggleKey=w
v.Layout:SetToggleKeyName(w.Name)
end

function s.GetToggleKeyName(v):string
return v.ToggleKey.Name
end



function s._beginFade(v):number
v._animId=(v._animId or 0)+1
v._animating=true
v.Root.Parent=v.Fader
return v._animId
end

function s._endFade(v,w:number):boolean
if v._animId~=w or v.Destroyed then
return false
end
v._animating=false
v.Scaler.Scale=v.Scale
v.Root.Parent=v.Holder
v.Fader.GroupTransparency=0
v.Fader.Position=UDim2.new()
return true
end

function s._animateOpen(v)
local w=v:_beginFade()
v.Holder.Visible=true
v.Fader.GroupTransparency=1
v.Fader.Position=UDim2.fromOffset(0,14)
v.Scaler.Scale=v.Scale*0.94
v.Shadow.ImageTransparency=1
d.Tween(v.Fader,{GroupTransparency=0},h.Motion.WindowFade)
d.Tween(v.Fader,{Position=UDim2.new()},h.Motion.Open)
d.Tween(v.Shadow,{ImageTransparency=v:_shadowAlpha()},h.Motion.Open)
local x=d.Tween(v.Scaler,{Scale=v.Scale},h.Motion.WindowIn)
x.Completed:Once(function()
v:_endFade(w)
end)
end

function s.Open(v)
if v.Destroyed or not v.Closed then
return
end
v.Closed=false
v:_animateOpen()
v.OpenButton:Update()
v.Opened:Fire()
end

function s.Close(v)
if v.Destroyed or v.Closed then
return
end
v.Closed=true
local w=v:_beginFade()
local x=h.Motion.WindowOut
d.Tween(v.Fader,{GroupTransparency=1},x)
d.Tween(v.Fader,{Position=UDim2.fromOffset(0,10)},x)
d.Tween(v.Shadow,{ImageTransparency=1},x)
local y=d.Tween(v.Scaler,{Scale=v.Scale*0.95},x)
y.Completed:Once(function()
if v._animId==w and v.Closed and not v.Destroyed then
v.Holder.Visible=false
end
v:_endFade(w)
end)
v.Tooltip:Hide()
v.OpenButton:Update()
v.Hidden:Fire()
end

function s.Toggle(v)
if v.Closed then
v:Open()
else
v:Close()
end
end


function s.OnOpen(v,w:()->())
return v.Opened:Connect(w)
end

function s.OnClose(v,w:()->())
return v.Hidden:Connect(w)
end

function s.OnDestroy(v,w:()->())
return v.Destroying:Connect(w)
end



function s.Tab(v,w:{[string]:any}?)
local x=i.new(v,w or{})
table.insert(v.Tabs,x)
if not v.SelectedTab and not x.Locked then
v:SelectTab(x)
end
return x
end


function s.Section(v,w:{[string]:any}?)
local x=w or{}
local y=v.Layout:AddGroup(x.Title or"")
local z=v
return{
Title=x.Title,
Group=y,
Tab=function(A,B:{[string]:any}?)
local C=B or{}
C.Group=y
return z:Tab(C)
end,
}
end

function s.Divider(v)
v.Layout:AddGroup""
end

function s.SelectTab(v,w:any)
local x=if typeof(w)=="number"then v.Tabs[w]else w
if not x or x.Locked or x==v.SelectedTab then
return
end
local y=v.SelectedTab
if y and not y.Destroyed then
y:_setSelected(false)
end
v.SelectedTab=x
x:_setSelected(true)
v.Layout:OnTabSelected(x)

local z=0
if y then
local A,B=table.find(v.Tabs,y),table.find(v.Tabs,x)
if A and B then
z=if B>A then 1 else-1
end
end
x.Page.Position=if z==0 then UDim2.fromOffset(0,8)else UDim2.fromOffset(22*z,0)
d.Tween(x.Page,{Position=UDim2.new()},h.Motion.Slide)
v.TabSelected:Fire(x)
end

function s._tabChanged(v,w:any)
if w==v.SelectedTab then
v.Layout:OnTabSelected(w)
end
end

function s._removeTab(v,w:any)
local x=table.find(v.Tabs,w)
if x then
table.remove(v.Tabs,x)
end
if v.SelectedTab==w then
v.SelectedTab=nil
for y,z in v.Tabs do
if not z.Locked then
v:SelectTab(z)
break
end
end
end
end



function s._indexElement(v,w:any)
table.insert(v.Index,w)
end

function s._unindexElement(v,w:any)
local x=table.find(v.Index,w)
if x then
table.remove(v.Index,x)
end
end

function s.OpenSearch(v)
if v.Search and not v.Search.Destroyed then
return
end
v.Search=n.new(v)
end


function s.Reveal(v,w:any)
local x=w.Tab
if x then
v:SelectTab(x)
x:ScrollTo(w)
end
task.delay(0.15,function()
if not w.Destroyed then
w:Highlight()
end
end)
end



function s.Dialog(v,w:{[string]:any})
return m.new(v,w)
end


function s.RequestClose(v)
if v.Config.ConfirmClose==false then
v:Destroy()
return
end
v:Dialog{
Title=`Close {v.Title}?`,
Content="The script stops and features turn off. Run it again to get the menu back.",
Icon="x",
Type="Danger",
Buttons={
{Title="Cancel",Variant="Secondary"},
{
Title="Close",
Variant="Danger",
Callback=function()
v:Destroy()
end,
},
},
}
end

function s.SetStatus(v,w:string,x:string?)
v.Layout:SetStatus(w,x)
end

function s.SetUser(v,w:{[string]:any}?)
v.Config.User=w
v.Layout:SetUser(w)
end

function s.SetTitle(v,w:string)
v.Title=w
v.Layout:SetTitle(w)
end

function s.SetAuthor(v,w:string?)
v.Config.Author=w
v.Layout:SetAuthor(w)
end

function s.SetSize(v,w:UDim2)
local x=Vector2.new(w.X.Offset,w.Y.Offset)
if v.Maximized then

v._restore={Size=x,Position=(v._restore and v._restore.Position)or UDim2.fromScale(0.5,0.5)}
return
end
v.Holder.Size=UDim2.fromOffset(x.X,x.Y)
v:_setBaseSize(x)
end

function s.EditOpenButton(v,w:{[string]:any})
v.OpenButton:Edit(w)
end

function s.Destroy(v)
if v.Destroyed then
return
end
for w,x in table.clone(v.Tabs)do
x:Destroy()
end
if v.Library and v.Library._removeWindow then
v.Library:_removeWindow(v)
end
c.Destroy(v)
v.Opened:DisconnectAll()
v.Hidden:DisconnectAll()
v.TabSelected:DisconnectAll()
v.Resized:DisconnectAll()
v.MaximizeChanged:DisconnectAll()
end

return s end function a.M():typeof(__modImpl())local b=a.cache.M if not b then b={c=__modImpl()}a.cache.M=b end return b.c end end do local function __modImpl()





local b=a.a()
local c=a.k()
local d=a.t()
local e=a.g()
local f=a.i()
local g=a.f()
local h=a.c()

local i=320

local j={
Success={icon="check",token="Success"},
Info={icon="info",token="Accent2"},
Warning={icon="triangle-alert",token="Warning"},
Error={icon="x",token="Danger"},
Loading={icon="loader-circle",token="TextSoft"},
}



local k=b.extend(c,"Notification")

function k.init(l,m:any,n:{[string]:any})
c.init(l)
l.Holder=m
l.Config=n
local o=j[n.Type or"Info"]or j.Info


local p=e.Frame{
Name="Notification",
Size=UDim2.fromOffset(i,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=m:_nextOrder(),
Parent=m.List,
}
l.Root=p

local q=e.New("Frame",{
Name="Toast",
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
Position=UDim2.fromOffset(i+40,0),
ClipsDescendants=true,
Theme={BackgroundColor3="Surface"},
Parent=p,
},{
e.Corner(h.Radius.Toast),
e.Stroke("Outline",0.95),
})
l.Toast=q

local r=e.Frame({
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
Parent=q,
},{
e.Padding(12,32,12,12),
e.List(Enum.FillDirection.Horizontal,10),
})
local s=e.New("Frame",{
Name="Dot",
Size=UDim2.fromOffset(26,26),
BackgroundTransparency=0.88,
LayoutOrder=1,
Theme={BackgroundColor3=o.token},
Parent=r,
},{
e.Corner(h.Radius.Pill),
})
l.Icon=f.Image(n.Icon or o.icon,14,o.token,{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Parent=s,
})

local t=e.Frame({
Size=UDim2.fromScale(0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=2,
Parent=r,
},{
e.List(Enum.FillDirection.Vertical,2),
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
l.TitleLabel=e.Text{
Text=n.Title or"",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
FontFace=h.Font(h.Weight.Medium),
LayoutOrder=1,
Parent=t,
}
l.ContentLabel=e.Text{
Text=n.Content or"",
Visible=n.Content~=nil and n.Content~="",
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=h.Text.Small,
LineHeight=1.1,
LayoutOrder=2,
Theme={TextColor3="TextMuted"},
Parent=t,
}
if n.Buttons and#n.Buttons>0 then
local u=e.Frame({
Size=UDim2.new(1,0,0,28),
LayoutOrder=3,
Parent=t,
},{
e.List(Enum.FillDirection.Horizontal,6),
e.Padding(6,0,0,0),
})
for v,w in n.Buttons do
local x=d.Pill({
Title=w.Title,
Variant=w.Variant,
Height=26,
TextSize=h.Text.Small,
},{LayoutOrder=v,Parent=u})
local y=x:FindFirstChildOfClass"UIPadding"
if y then
y.PaddingLeft=UDim.new(0,12)
y.PaddingRight=UDim.new(0,12)
end
x.Activated:Connect(function()
if w.Callback then
task.spawn(w.Callback)
end
l:Close()
end)
end
end

local u=e.New("ImageButton",{
Name="Close",
BackgroundTransparency=1,
Image=f.Get"x"or"",
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,-10,0,10),
Size=UDim2.fromOffset(14,14),
ZIndex=3,
Theme={ImageColor3="TextMuted"},
Parent=q,
})
l:Give(u.Activated:Connect(function()
l:Close()
end))


local v=n.Duration or 5
if v>0 then
local w=e.New("Frame",{
Name="Timer",
BorderSizePixel=0,
AnchorPoint=Vector2.new(0,1),
Position=UDim2.fromScale(0,1),
Size=UDim2.new(1,0,0,2),
BackgroundTransparency=0.82,
ZIndex=3,
Theme={BackgroundColor3="Outline"},
Parent=q,
})
e.Tween(w,{Size=UDim2.new(0,0,0,2)},TweenInfo.new(v,Enum.EasingStyle.Linear))
l:Give(task.delay(v,function()
l:Close()
end))
end


if n.Type=="Loading"then
l:Give(g.RunService.Heartbeat:Connect(function(w)
l.Icon.Rotation=(l.Icon.Rotation+w*360)%360
end))
end

e.Tween(q,{Position=UDim2.fromOffset(0,0)},h.Motion.Open)
end

function k.SetTitle(l,m:string)
l.TitleLabel.Text=m
end

function k.SetContent(l,m:string)
l.ContentLabel.Text=m
l.ContentLabel.Visible=m~=""
end

function k.Close(l)
if l.Closing or l.Destroyed then
return
end
l.Closing=true
local m=e.Tween(l.Toast,{Position=UDim2.fromOffset(i+40,0)},TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.In))
m.Completed:Once(function()
l:Destroy()
end)
end



local l=b.extend(c,"Notifications")
l.Notification=k

function l.init(m)
c.init(m)
m._order=0

local n=e.New("ScreenGui",{
Name=tostring(math.random(1e8,1e9)),
ResetOnSpawn=false,
IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
DisplayOrder=1000,
})
n.Parent=g.GuiParent()
m.Gui=n
m:Give(n)

m.List=e.Frame({
Name="Notifications",
AnchorPoint=Vector2.new(1,1),
Position=UDim2.new(1,-20,1,-20),
Size=UDim2.new(0,i,1,-40),
Parent=n,
},{
e.List(Enum.FillDirection.Vertical,10,{VerticalAlignment=Enum.VerticalAlignment.Bottom}),
})
local o=e.New("UIScale",{Parent=m.List})
local p=workspace.CurrentCamera
local function fit()
if p then
o.Scale=math.clamp(p.ViewportSize.X/900,0.7,1)
end
end
fit()
if p then
m:Give(p:GetPropertyChangedSignal"ViewportSize":Connect(fit))
end
end

function l._nextOrder(m):number
m._order+=1
return m._order
end

function l.Notify(m,n:{[string]:any})
local o=k.new(m,n)
return o
end

return l end function a.N():typeof(__modImpl())local b=a.cache.N if not b then b={c=__modImpl()}a.cache.N=b end return b.c end end do local function __modImpl()




local b=a.a()
local c=a.k()
local d=a.t()
local e=a.g()
local f=a.i()
local g=a.f()
local h=a.b()
local i=a.c()

local j=b.extend(c,"Popup")

local k=340

function j.init(l,m:{[string]:any})
c.init(l)
l.Config=m
l.Closed=h.new()

local n=e.New("ScreenGui",{
Name=tostring(math.random(1e8,1e9)),
ResetOnSpawn=false,
IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
DisplayOrder=1001,
})
n.Parent=g.GuiParent()
l:Give(n)

local o=e.New("TextButton",{
Text="",
AutoButtonColor=false,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0.45,
Theme={BackgroundColor3="Overlay"},
Parent=n,
})
l.Root=o

local p=e.Frame{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(k,0),
AutomaticSize=Enum.AutomaticSize.Y,
Parent=o,
}
local q=e.New("UIScale",{Scale=0.96,Parent=p})
e.Tween(q,{Scale=1},i.Motion.Switch)
e.Shadow(30,0.4,0).Parent=p


local r=e.New("CanvasGroup",{
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
Theme={BackgroundColor3="Surface"},
Parent=p,
},{
e.Corner(i.Radius.Dialog),
e.Stroke("Outline",0.92),
e.List(Enum.FillDirection.Vertical,0),
})

if m.Banner~=false then
e.New("Frame",{
Name="Banner",
Size=UDim2.new(1,0,0,96),
ClipsDescendants=true,
LayoutOrder=1,
Theme={BackgroundColor3="Window"},
Parent=r,
},{
e.Glow{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0),
Size=UDim2.new(1,40,0,220),
ImageTransparency=0.55,
},
f.Image(m.Icon or"shield",40,"Accent",{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
ZIndex=2,
}),
})
end

local s=e.Frame({
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=2,
Parent=r,
},{
e.Padding(16,18,18,18),
e.List(Enum.FillDirection.Vertical,12),
})
local t=e.Frame({
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=1,
Parent=s,
},{
e.List(Enum.FillDirection.Vertical,4),
})
e.Text{
Text=m.Title or"",
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=i.Text.Dialog,
FontFace=i.Font(i.Weight.Bold),
LayoutOrder=1,
Parent=t,
}
if m.Content then
e.Text{
Text=m.Content,
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
LineHeight=1.15,
LayoutOrder=2,
Theme={TextColor3="TextMuted"},
Parent=t,
}
end

local u=m.Buttons or{{Title="OK",Variant="Primary"}}
local v=e.Frame({
Size=UDim2.new(1,0,0,i.Size.Button),
LayoutOrder=2,
Parent=s,
},{
e.List(Enum.FillDirection.Horizontal,8),
})
for w,x in u do
local y=d.Pill({Title=x.Title,Variant=x.Variant,Icon=x.Icon},{
AutomaticSize=Enum.AutomaticSize.None,
Size=UDim2.fromScale(0,1),
LayoutOrder=w,
Parent=v,
})
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill,Parent=y})
l:Give(y.Activated:Connect(function()
if x.Callback then
task.spawn(x.Callback)
end
l:Close()
end))
end
end

function j.Close(l)
if l.Destroyed then
return
end
l.Closed:Fire()
l:Destroy()
end


function j.Wait(l)
if not l.Destroyed then
l.Closed:Wait()
end
end

return j end function a.O():typeof(__modImpl())local b=a.cache.O if not b then b={c=__modImpl()}a.cache.O=b end return b.c end end do local function __modImpl()









local b=a.a()
local c=a.k()
local d=a.t()
local e=a.g()
local f=a.i()
local g=a.f()
local h=a.b()
local i=a.e()
local j=a.c()

local k=b.extend(c,"KeySystem")

local l,m,n=740,430,290


local function readKey(o:string):string?
local p,q=pcall(function()
if(isfile::any)(o)then
return(readfile::any)(o)
end
return nil
end)
if p and typeof(q)=="string"and q~=""then
return(string.gsub(q,"%s",""))
end
return nil
end

local function writeKey(o:string,p:string?)
pcall(function()
local q=string.match(o,"^(.*)/[^/]+$")
if q and not(isfolder::any)(q)then
(makefolder::any)(q)
end
if p then
(writefile::any)(o,p)
elseif(isfile::any)(o)then
(delfile::any)(o)
end
end)
end

k.ReadSavedKey=readKey


local function act(o:any,p:((string)->())?)
if typeof(o)=="function"then
task.spawn(o)
elseif typeof(o)=="string"then
local q=pcall(function()
(setclipboard::any)(o)
end)
if p then
p(if q then"Link copied to clipboard"else o)
end
end
end

function k.init(o,p:{[string]:any},q:any?)
c.init(o)
o.Config=p
o.Library=q
o.Finished=h.new()
o.File=p.File or"santiui/key.txt"
o.Remember=p.Remember~=false

local r=e.New("ScreenGui",{
Name=tostring(math.random(1e8,1e9)),
ResetOnSpawn=false,
IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
DisplayOrder=1002,
})
r.Parent=g.GuiParent()
o:Give(r)

local s=e.New("Frame",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0.4,
Theme={BackgroundColor3="Overlay"},
Parent=r,
})
o.Root=s

local t=e.Frame{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(l,m),
Parent=s,
}
local u=e.New("UIScale",{Parent=t})
local v=workspace.CurrentCamera
local function fit()
if v then
local w=v.ViewportSize
u.Scale=math.min(1,w.X*0.94/l,w.Y*0.9/m)
end
end
fit()
if v then
o:Give(v:GetPropertyChangedSignal"ViewportSize":Connect(fit))
end
e.Shadow(46,0.3,0).Parent=t


local w=e.New("CanvasGroup",{
Name="KeySystem",
Size=UDim2.fromScale(1,1),
Theme={BackgroundColor3="Window"},
Parent=t,
},{
e.Corner(j.Radius.KeyWindow),
e.Stroke("Outline",j.Alpha.Outline),
})

o:_buildPanel(w)
o:_buildForm(w)


local x=if p.SaveKey~=false then readKey(o.File)else nil
if x then
o.Box.Text=x
end
end

function k._buildPanel(o,p:CanvasGroup)
local q=o.Config
local r=e.New("Frame",{
Name="Panel",
Size=UDim2.new(0,n,1,0),
ClipsDescendants=true,
Theme={BackgroundColor3="SidebarDeep"},
Parent=p,
})
e.New("Frame",{
BorderSizePixel=0,
AnchorPoint=Vector2.new(1,0),
Position=UDim2.fromScale(1,0),
Size=UDim2.new(0,1,1,0),
BackgroundTransparency=j.Alpha.Divider,
ZIndex=5,
Theme={BackgroundColor3="Outline"},
Parent=r,
})

e.Glow{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromOffset(60,0),
Size=UDim2.fromOffset(420,360),
ImageTransparency=0.62,
Parent=r,
}
e.Glow{
AnchorPoint=Vector2.new(0.5,1),
Position=UDim2.new(0.5,0,1,110),
Size=UDim2.new(1.4,0,0,260),
ImageTransparency=0.8,
Parent=r,
}

local s=e.Frame({
Size=UDim2.fromScale(1,1),
ZIndex=2,
Parent=r,
},{
e.Padding(26),
e.List(Enum.FillDirection.Vertical,10),
})
f.Image(q.Icon or"shield",40,"Accent",{LayoutOrder=1,Parent=s})
e.Text({
Text=q.Headline or"One key,\nevery supported game.",
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=24,
FontFace=j.Font(j.Weight.Bold),
LineHeight=1.05,
LayoutOrder=2,
Parent=s,
},{
e.Padding(8,0,0,0),
})
e.Text{
Text=q.Note or"The key locks to this device. You can reset it from the Discord panel.",
Size=UDim2.fromScale(1,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=j.Text.Small,
LineHeight=1.2,
LayoutOrder=3,
Theme={TextColor3="TextMuted"},
Parent=s,
}


e.Text{
Text=q.Footer or"Protected by SantiAuth",
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,26,1,-24),
AutomaticSize=Enum.AutomaticSize.XY,
TextSize=j.Text.Caption,
ZIndex=4,
Theme={TextColor3="TextSoft"},
Parent=r,
}


if q.Mascot then

e.New("Frame",{
Name="Shadow",
BorderSizePixel=0,
AnchorPoint=Vector2.new(1,1),
Position=UDim2.new(1,20,1,10),
Size=UDim2.fromOffset(180,32),
ZIndex=2,
Theme={BackgroundColor3="Shadow"},
Parent=r,
},{
e.Corner(j.Radius.Pill),
e.Gradient{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(1,1),
},
},
})
e.New("ImageLabel",{
Name="Mascot",
BackgroundTransparency=1,
Image=f.Get(q.Mascot)or"",
AnchorPoint=Vector2.new(1,1),
Position=UDim2.new(1,-2,1,4),
Size=UDim2.fromOffset(200*(q.MascotAspect or 0.6673913043478261),200),
ScaleType=Enum.ScaleType.Fit,
ZIndex=3,
Parent=r,
})
end
end

function k._buildForm(o,p:CanvasGroup)
local q=o.Config
local r=e.Frame({
Name="Form",
Position=UDim2.fromOffset(n,0),
Size=UDim2.new(1,-n,1,0),
Parent=p,
},{
e.Padding(26,28,26,28),
e.List(Enum.FillDirection.Vertical,16),
})

local s=e.Frame({Size=UDim2.new(1,0,0,32),LayoutOrder=1,Parent=r},{
e.List(Enum.FillDirection.Horizontal,10,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
e.Text({
Text=q.Title or"Enter your key",
Size=UDim2.fromScale(0,1),
TextSize=j.Text.Heading,
FontFace=j.Font(j.Weight.Bold),
LayoutOrder=1,
Parent=s,
},{
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
local t=d.Icon("x",32,{LayoutOrder=2,Parent=s})
o:Give(t.Activated:Connect(function()
o:_finish(nil)
end))


local u=e.Frame({
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
LayoutOrder=2,
Parent=r,
},{
e.List(Enum.FillDirection.Vertical,8),
})
e.Text{
Text="Key",
Size=UDim2.new(1,0,0,16),
FontFace=j.Font(j.Weight.Medium),
LayoutOrder=1,
Parent=u,
}
local v=e.New("Frame",{
Size=UDim2.new(1,0,0,40),
BackgroundTransparency=j.Alpha.Field,
LayoutOrder=2,
Theme={BackgroundColor3="Field"},
Parent=u,
},{
e.Corner(10),
e.Padding(0,12,0,12),
e.List(Enum.FillDirection.Horizontal,9,{VerticalAlignment=Enum.VerticalAlignment.Center}),
f.Image("key-round",15,"TextMuted",{LayoutOrder=1}),
})
o.FieldStroke=e.Stroke("Outline",j.Alpha.Outline)
o.FieldStroke.Parent=v
o.Box=e.New("TextBox",{
BackgroundTransparency=1,
Text="",
PlaceholderText=q.Placeholder or"Paste your key",
ClearTextOnFocus=false,
FontFace=Font.fromEnum(Enum.Font.Code),
TextSize=j.Text.Body,
TextXAlignment=Enum.TextXAlignment.Left,
Size=UDim2.fromScale(0,1),
LayoutOrder=2,
Theme={TextColor3="Text",PlaceholderColor3="TextMuted"},
Parent=v,
},{
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
o.Error=e.Text{
Text="",
Visible=false,
Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,
TextSize=j.Text.Small,
LayoutOrder=3,
Theme={TextColor3="Danger"},
Parent=u,
}
o:Give(o.Box.Focused:Connect(function()
i.Rebind(o.FieldStroke,"Color","Accent",j.Motion.Hover)
o.FieldStroke.Transparency=0
end))
o:Give(o.Box.FocusLost:Connect(function(w:boolean)
i.Rebind(o.FieldStroke,"Color",if o.Error.Visible then"Danger"else"Outline",j.Motion.Hover)
o.FieldStroke.Transparency=if o.Error.Visible then 0 else j.Alpha.Outline
if w then
o:Submit()
end
end))


local w=e.New("TextButton",{
Text="",
AutoButtonColor=false,
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,18),
LayoutOrder=3,
Parent=r,
},{
e.List(Enum.FillDirection.Horizontal,9,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
local x=e.New("Frame",{
Size=UDim2.fromOffset(18,18),
LayoutOrder=1,
Theme={BackgroundColor3="Accent"},
Parent=w,
},{
e.Corner(j.Radius.Small),
})
local y=e.Stroke("Outline",0.78,1.5)
y.Parent=x
local z=f.Image("check",12,"Knob",{
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Parent=x,
})
e.Text{
Text="Remember this key",
AutomaticSize=Enum.AutomaticSize.X,
Size=UDim2.fromScale(0,1),
LayoutOrder=2,
Theme={TextColor3="TextSoft"},
Parent=w,
}
local function paintRemember()
x.BackgroundTransparency=if o.Remember then 0 else 1
y.Transparency=if o.Remember then 1 else 0.78
z.ImageTransparency=if o.Remember then 0 else 1
end
paintRemember()
o:Give(w.Activated:Connect(function()
o.Remember=not o.Remember
paintRemember()
end))


o.Continue=d.Pill({Title="Continue",Variant="Primary",Height=38},{
AutomaticSize=Enum.AutomaticSize.None,
Size=UDim2.new(1,0,0,38),
LayoutOrder=4,
Parent=r,
})
o:Give(o.Continue.Activated:Connect(function()
o:Submit()
end))


local A=e.Frame({Size=UDim2.new(1,0,0,16),LayoutOrder=5,Parent=r},{
e.List(Enum.FillDirection.Horizontal,10,{VerticalAlignment=Enum.VerticalAlignment.Center}),
})
local function line(B:number)
e.New("Frame",{
BorderSizePixel=0,
Size=UDim2.new(0,0,0,1),
BackgroundTransparency=0.93,
LayoutOrder=B,
Theme={BackgroundColor3="Outline"},
Parent=A,
},{
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill}),
})
end
line(1)
e.Text{
Text="Don’t have a key?",
AutomaticSize=Enum.AutomaticSize.X,
Size=UDim2.fromScale(0,1),
TextSize=j.Text.Small,
LayoutOrder=2,
Theme={TextColor3="TextMuted"},
Parent=A,
}
line(3)

local B=e.Frame({Size=UDim2.new(1,0,0,38),LayoutOrder=6,Parent=r},{
e.List(Enum.FillDirection.Horizontal,8),
})
local C=function(C:string)
if o.Library then
o.Library:Notify{Title=C,Type="Success",Duration=3}
end
end
for D,E in{
{Title="Get key",Icon="external-link",Target=q.GetKey},
{Title="Discord",Icon="message-circle",Target=q.Discord},
}do
if E.Target then
local F=d.Pill({Title=E.Title,Icon=E.Icon,Height=38},{
AutomaticSize=Enum.AutomaticSize.None,
Size=UDim2.fromScale(0,1),
LayoutOrder=D,
Parent=B,
})
e.New("UIFlexItem",{FlexMode=Enum.UIFlexMode.Fill,Parent=F})
o:Give(F.Activated:Connect(function()
act(E.Target,C)
end))
end
end
if not q.GetKey and not q.Discord then
A.Visible=false
B.Visible=false
end
end

function k.SetError(o,p:string?)
o.Error.Text=p or""
o.Error.Visible=p~=nil
i.Rebind(o.FieldStroke,"Color",if p then"Danger"else"Outline")
o.FieldStroke.Transparency=if p then 0 else j.Alpha.Outline
end


function k.Submit(o)
if o.Busy or o.Destroyed then
return
end
local p=string.gsub(o.Box.Text,"%s","")
if p==""then
o:SetError"Paste your key first."
return
end
o.Busy=true
local q=o.Continue:FindFirstChild"Label"::TextLabel?
if q then
q.Text="Checking…"
end
task.spawn(function()
local r,s,t=true,true
if o.Config.Validate then
r,s,t=pcall(o.Config.Validate,p)
end
if o.Destroyed then
return
end
o.Busy=false
if q then
q.Text="Continue"
end
if not r then
o:SetError"Couldn’t check the key. Try again."
warn("[SantiUI] KeySystem.Validate:",s)
return
end
if not s then
o:SetError(t or"This key is not valid.")
return
end
if o.Config.SaveKey~=false then
writeKey(o.File,if o.Remember then p else nil)
end
o:_finish(p)
end)
end

function k._finish(o,p:string?)
if o.Destroyed then
return
end
o.Result=p
o.Done=true
o.Finished:Fire(p)
o:Destroy()
end

function k.Close(o)
o:_finish(nil)
end


function k.Wait(o):string?
if o.Done then
return o.Result
end
return o.Finished:Wait()
end

return k end function a.P():typeof(__modImpl())local b=a.cache.P if not b then b={c=__modImpl()}a.cache.P=b end return b.c end end do local function __modImpl()









local b=a.e()
local c=a.i()
local d=a.a()
local e=a.M()
local f=a.N()
local g=a.O()
local h=a.P()

local i={}
i.Version="0.2.0"
i.Windows={}::{any}


i.Class=d
i.Theme=b
i.Icons=c
i.Layouts=e.Layouts


b.Themes.Dark=b.Themes.Santi


function i.CreateWindow(j,k:{[string]:any})
k=k or{}
if k.Theme then
b.Set(k.Theme)
end
if k.KeySystem then
local l=j:KeySystem(k.KeySystem)
if not l then
return nil
end
k.Key=l
end
local l=e.new(j,k)
table.insert(j.Windows,l)
return l
end

function i._removeWindow(j,k:any)
local l=table.find(j.Windows,k)
if l then
table.remove(j.Windows,l)
end
end

function i.Notify(j,k:{[string]:any})
if not j._notifications or j._notifications.Destroyed then
j._notifications=f.new()
end
return j._notifications:Notify(k or{})
end

function i.Popup(j,k:{[string]:any})
return g.new(k or{})
end


function i.KeySystem(j,k:{[string]:any}):string?
if k.SaveKey~=false and k.Validate then
local l=h.ReadSavedKey(k.File or"santiui/key.txt")
if l then
local m,n=pcall(k.Validate,l)
if m and n then
return l
end
end
end
return h.new(k,j):Wait()
end

function i.SetTheme(j,k:string):boolean
return b.Set(k)
end

function i.AddTheme(j,k:{[string]:any})
return b.Add(k)
end

function i.GetThemes(j):{string}
return b.List()
end

function i.GetCurrentTheme(j):string
return b.Get()
end

function i.AddIcons(j,k:{[string]:string|number})
c.Add(k)
end


function i.Destroy(j)
for k,l in table.clone(j.Windows)do
l:Destroy()
end
if j._notifications then
j._notifications:Destroy()
j._notifications=nil
end
end

return i end function a.Q():typeof(__modImpl())local b=a.cache.Q if not b then b={c=__modImpl()}a.cache.Q=b end return b.c end end end




local b=a.Q()

local c="Sidebar"

local d=b:CreateWindow{
Title="SantiHub",
Author="Silent Killer",
Version="v0.4.1",
Icon="shield",
Layout=c,
ToggleKey=Enum.KeyCode.RightShift,
User={Name="Player",Initials="PL",Status="Premium",Detail="30d left"},

}

local e=d:Section{Title="Main"}
local f=e:Tab{Title="Farm",Icon="zap",Desc="Mission farming on autopilot. Changes apply right away.",Badge="On"}
local g=e:Tab{Title="Teleport",Icon="map-pin"}
local h=d:Section{Title="Combat"}
local i=h:Tab{Title="Combat",Icon="crosshair"}
local j=d:Section{Title="System"}:Tab{Title="Settings",Icon="sliders-horizontal"}


local k=f:Section{Title="Auto farm"}
k:Toggle{Title="Auto farm",Desc="Runs missions in a loop",Value=true,Callback=function(l)
print("auto farm",l)
end}
k:Toggle{Title="Collect keys",Desc="Picks up keys on every map",Value=true}
k:Toggle{Title="Heavy mode",Desc="Faster, but easier to notice",Tooltip="Use it on an alt account"}

local l=f:Section{Title="Movement"}
l:Slider{Title="Walk speed",Value={Min=16,Max=60,Default=24}}
l:Dropdown{Title="Move profile",Values={"Loose","Normal","Strict",{Title="Legit",Locked=true}},Value="Normal"}
l:Keybind{Title="Toggle menu",Value="RightShift"}

local m=f:Section{Title="Session",Side="Wide"}
local n=m:ProgressBar{Title="Mission progress",Value=64}
m:ProgressBar{Title="Loading map",Indeterminate=true,IndeterminateText="Indeterminate"}


local o=i:Section{Title="Silent aim"}
o:Toggle{Title="Enabled",Value=true}
o:Checkbox{Title="Wall check",Value=true}
o:Checkbox{Title="Team check"}
o:Slider{Title="FOV radius",Value={Min=30,Max=300,Default=120},Suffix=" px"}
local p=o:Toggle{Title="Prediction",Desc="Premium feature"}
p:Lock"Premium only"

local q=i:Section{Title="Visuals"}
q:Dropdown{Title="ESP targets",Multi=true,Values={"Players","Keys","Cameras","Exits"},Value={"Players","Keys","Exits"}}
q:Colorpicker{Title="ESP color",Default=Color3.fromHex"#3360ff",Transparency=0}


g:Button{Title="Teleport to exit",Desc="Uses the current move profile",Icon="map-pin",Callback=function()
b:Notify{Title="Teleported",Content="You are at the exit.",Type="Success"}
end}
g:Button{Title="Rejoin server",RightIcon="refresh-cw"}


local r=j:Section{Title="About"}
r:Paragraph{
Title="Welcome to SantiHub",
Desc="Your settings save to the active profile. Join the Discord for updates and key help.",
Tags={{Title="New",Color="Accent"},{Title="Premium",Color="Accent2"},{Title="Beta",Color="Warning"},"v0.4.1"},
Buttons={
{Title="Copy Discord",Variant="Secondary"},
{Title="Open changelog",Variant="Primary",Callback=function()
d:Dialog{Title="Changelog",Content="0.4.1 — new UI library.",Icon="sparkles"}
end},
},
}
local s=j:Section{Title="Profile"}
s:Input{Title="Config name",Value="Default"}
s:Input{Title="Webhook URL",Placeholder="https://discord.com/api/webhooks/…",Icon="link"}
s:Textarea{Title="Notes",Placeholder="Anything you want to remember about this config"}
s:Code{Title="loader.lua",Code='loadstring(game:HttpGet("https://example.com/loader.lua"))()'}

d:SetStatus"Connected"

task.spawn(function()
for t=64,100,4 do
task.wait(0.5)
n:Set(t)
end
b:Notify{Title="Config saved",Content="Profile “Default” is now active.",Type="Success"}
b:Notify{Title="Update available",Content="SantiHub 0.4.2 fixes teleport on new maps.",Type="Info",Buttons={
{Title="Later"},
{Title="Reload",Variant="Primary"},
}}
end)

return d