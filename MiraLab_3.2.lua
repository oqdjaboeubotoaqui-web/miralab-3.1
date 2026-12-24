local CREDITS = {"Dev"}
local __ok,__err=xpcall(function()
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local ATTRIBUTE = "CrosshairPackV4"                                                 
local PALETTE = {
	{name="Branco",color=Color3.fromRGB(245,247,255)},
	{name="Vermelho",color=Color3.fromRGB(255,60,60)},
	{name="Verde",color=Color3.fromRGB(60,255,120)},
	{name="Ciano",color=Color3.fromRGB(60,220,255)},
	{name="Amarelo",color=Color3.fromRGB(255,220,60)},
	{name="Rosa",color=Color3.fromRGB(255,90,220)},
	{name="Laranja",color=Color3.fromRGB(255,150,40)},
	{name="Roxo",color=Color3.fromRGB(170,90,255)},
}

local OUTLINE=Color3.fromRGB(10,12,16)
local DARK=Color3.fromRGB(30,62,100)
local GREEN=Color3.fromRGB(70,205,235)
local BLUE=Color3.fromRGB(86,170,240)
local RED=Color3.fromRGB(150,40,45)
local WHITE=Color3.fromRGB(245,247,255)
local GOOD=Color3.fromRGB(60,255,120)
local WARN=Color3.fromRGB(255,220,60)
local BAD=Color3.fromRGB(255,80,80)
local BONE=Color3.fromRGB(238,238,232)
local SOCKET=Color3.fromRGB(18,20,26)
local VISOR=Color3.fromRGB(155,220,240)
local AMBER=Color3.fromRGB(255,178,36)
local STRIP=Color3.fromRGB(60,125,190)
local DOCK_ACTIONS={
	{id="fly",label="VOAR",toggle="fly"},
	{id="speed",label="SPEED",toggle="speed"},
	{id="noclip",label="NOCLIP",toggle="noclip"},
	{id="jump",label="PULO",toggle="jump"},
	{id="uppercut",label="UPPERCUT",toggle="uppercut"},
	{id="grav",label="GRAV.",toggle="grav"},
	{id="fov",label="FOV",toggle="fov"},
	{id="ijump",label="PULO INF.",toggle="ijump"},
	{id="ctp",label="TP TOQUE",toggle="ctp"},
	{id="antivoid",label="ANTI-VOID",toggle="antivoid"},
	{id="zoom",label="ZOOM",toggle="zoom"},
	{id="shiftlock",label="SHIFT",toggle="shiftlock"},
	{id="savePos",label="SALVAR",command="savePos"},
	{id="gotoPos",label="VOLTAR",command="gotoPos"},
	{id="gotoPlayer",label="IR ALVO",command="gotoPlayer"},
	{id="cleanRam",label="LIMPAR RAM",command="cleanRam"},
}
local DOCK_ACTION_BY_ID={}
for _,action in ipairs(DOCK_ACTIONS) do DOCK_ACTION_BY_ID[action.id]=action end
local THEMES={
	{name="Azul Claro",dark=Color3.fromRGB(22,29,43),blue=Color3.fromRGB(83,156,255),green=Color3.fromRGB(42,199,145),strip=Color3.fromRGB(30,45,67),text=Color3.fromRGB(242,246,255),muted=Color3.fromRGB(163,177,198),track=Color3.fromRGB(44,54,72),border=Color3.fromRGB(81,100,129),knob=Color3.fromRGB(248,250,255),bad=Color3.fromRGB(255,91,105),font=Enum.Font.GothamBold,corner=12,fontScale=1.02},
	{name="Padrão",dark=Color3.fromRGB(25,30,40),blue=Color3.fromRGB(92,116,232),green=Color3.fromRGB(45,190,138),strip=Color3.fromRGB(38,47,63),text=Color3.fromRGB(243,245,250),muted=Color3.fromRGB(166,176,194),track=Color3.fromRGB(49,57,73),border=Color3.fromRGB(83,96,121),knob=Color3.fromRGB(250,251,255),bad=Color3.fromRGB(255,99,110),font=Enum.Font.GothamBold,corner=12,fontScale=1},
	{name="Sangue",dark=Color3.fromRGB(29,15,20),blue=Color3.fromRGB(218,63,78),green=Color3.fromRGB(231,82,96),strip=Color3.fromRGB(69,26,34),text=Color3.fromRGB(255,242,244),muted=Color3.fromRGB(206,166,172),track=Color3.fromRGB(67,39,45),border=Color3.fromRGB(123,57,67),knob=Color3.fromRGB(255,247,248),bad=Color3.fromRGB(255,118,126),font=Enum.Font.GothamBold,corner=12,fontScale=1},
	{name="Vidro Fosco",dark=Color3.fromRGB(25,39,54),blue=Color3.fromRGB(85,177,220),green=Color3.fromRGB(62,204,195),strip=Color3.fromRGB(42,72,95),text=Color3.fromRGB(235,247,255),muted=Color3.fromRGB(168,199,215),track=Color3.fromRGB(49,70,86),border=Color3.fromRGB(112,167,190),knob=Color3.fromRGB(245,252,255),bad=Color3.fromRGB(255,110,125),font=Enum.Font.GothamMedium,corner=14,fontScale=1.02,glass=true},
	{name="WhatsApp",dark=Color3.fromRGB(18,37,32),blue=Color3.fromRGB(37,211,102),green=Color3.fromRGB(0,168,132),strip=Color3.fromRGB(15,77,63),text=Color3.fromRGB(239,250,244),muted=Color3.fromRGB(160,198,179),track=Color3.fromRGB(40,68,56),border=Color3.fromRGB(74,135,112),knob=Color3.fromRGB(246,255,249),bad=Color3.fromRGB(255,112,112),font=Enum.Font.Roboto,corner=14,fontScale=1},
	{name="Lavanda",dark=Color3.fromRGB(31,24,48),blue=Color3.fromRGB(157,126,255),green=Color3.fromRGB(190,139,255),strip=Color3.fromRGB(70,54,105),text=Color3.fromRGB(248,244,255),muted=Color3.fromRGB(190,178,215),track=Color3.fromRGB(57,48,78),border=Color3.fromRGB(109,92,148),knob=Color3.fromRGB(255,251,255),bad=Color3.fromRGB(255,112,140),font=Enum.Font.GothamMedium,corner=14,fontScale=1.02},
}
local UITheme=THEMES[1]

local DEFAULTS = {
	       
	style=1,color=1,targetColor=2,size=1,alpha=1,gap=0,
	outline=true,dot=false,rainbow=false,anim=true,interactive=true,hidden=false,
	                             
	open=true,compact=false,edit=false,tab=1,hubX=12,hubY=70,hubScale=1,
	                                  
	profile=0,quality=5,savedQuality=false,
	stripParticles=true,stripShadows=true,stripEffects=true,stripWater=true,stripTextures=false,iyAntiLag=false,
	eco=false,autoPerf=false,netSaver=true,

	grade=1,

	theme=1,themeVersion=2,uiVersion=2,hubAlpha=.15,rot=0,teamColor=true,lowHp=true,
	                                                   
	speedVal=70,speedMode=1,flyVal=90,jumpVal=100,gravVal=80,fovVal=95,
	lockBtn=false,menuHotkey=true,
	autoReconnect=false,
	autoCleanInterval=60,
	mobileDock=false,mobileDockKeepOpen=true,mobileDockSide=1,mobileDockAction1="speed",mobileDockAction2="fly",mobileDockAction3="shiftlock",dockActionsVersion=2,
}
local config = table.clone(DEFAULTS)

                                                                  
local previous = playerGui:FindFirstChild("CrosshairUI")
if previous then
	local s = previous:FindFirstChild("Shutdown")
	if s and s:IsA("BindableEvent") then s:Fire() end
	previous:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name="CrosshairUI"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; gui.Parent=playerGui

local shutdown=Instance.new("BindableEvent"); shutdown.Name="Shutdown"; shutdown.Parent=gui

local connections = {}
local running = true
local updateUI, updateLayout, persist, setProfile, applyProfile, applyTheme
local MV,themeBlur
local markFPSActivity=function() end

local function connect(sig, cb)
	local c = sig:Connect(cb); table.insert(connections, c); return c
end

local UIFX={pageStates=setmetatable({},{__mode="k"}),errorStates=setmetatable({},{__mode="k"}),observedErrors=setmetatable({},{__mode="k"})}
function UIFX.press(button)
	local scale=Instance.new("UIScale")
	scale.Name="FeedbackScale"; scale.Scale=1; scale.Parent=button
	local activeTween,pressed=nil,false
	local function setScale(value)
		if activeTween then activeTween:Cancel() end
		activeTween=TweenService:Create(scale,TweenInfo.new(.1,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=value})
		activeTween:Play()
	end
	connect(button.InputBegan,function(input)
		if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
			pressed=true; setScale(.95)
		end
	end)
	connect(button.InputEnded,function(input)
		if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
			pressed=false; setScale(1)
		end
	end)
	connect(button.MouseLeave,function()
		if pressed then pressed=false; setScale(1) end
	end)
end
function UIFX.switch(button,text)
	button.Text=""; button.TextXAlignment=Enum.TextXAlignment.Left; button.AutoButtonColor=false
	local label=Instance.new("TextLabel")
	label.Name="SwitchLabel"; label.Position=UDim2.fromOffset(9,0); label.Size=UDim2.new(1,-52,1,0)
	label.BackgroundTransparency=1; label.Font=UITheme.font or Enum.Font.GothamBold; label.TextSize=button.TextSize
	label.TextColor3=UITheme.text; label.TextXAlignment=Enum.TextXAlignment.Left; label.TextTruncate=Enum.TextTruncate.AtEnd
	label.Text=text; label:SetAttribute("MiraThemeRole","text"); label.Parent=button
	local track=Instance.new("Frame")
	track.Name="SwitchTrack"; track.AnchorPoint=Vector2.new(1,.5); track.Position=UDim2.new(1,-7,.5,0)
	track.Size=UDim2.fromOffset(36,18); track.BackgroundColor3=UITheme.track; track.BorderSizePixel=0
	track:SetAttribute("MiraThemeRole","switchTrack"); track.Parent=button
	local trackCorner=Instance.new("UICorner"); trackCorner.CornerRadius=UDim.new(1,0); trackCorner.Parent=track
	local trackStroke=Instance.new("UIStroke"); trackStroke.Color=UITheme.border; trackStroke.Transparency=.45
	trackStroke.Thickness=1; trackStroke:SetAttribute("MiraThemeRole","border"); trackStroke.Parent=track
	local knob=Instance.new("Frame")
	knob.Name="SwitchKnob"; knob.AnchorPoint=Vector2.new(.5,.5); knob.Position=UDim2.new(0,8,.5,0)
	knob.Size=UDim2.fromOffset(12,12); knob.BackgroundColor3=UITheme.knob; knob.BorderSizePixel=0
	knob:SetAttribute("MiraThemeRole","switchKnob"); knob.Parent=track
	local knobCorner=Instance.new("UICorner"); knobCorner.CornerRadius=UDim.new(1,0); knobCorner.Parent=knob
	local switch={track=track,knob=knob,state=nil}
	function switch:set(on,instant)
		on=on==true
		if self.state==on then return end
		self.state=on
		local trackColor=on and UITheme.green or UITheme.track
		local knobPosition=on and UDim2.new(1,-8,.5,0) or UDim2.new(0,8,.5,0)
		if instant then
			track.BackgroundColor3=trackColor; knob.Position=knobPosition
		else
			local info=TweenInfo.new(.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
			TweenService:Create(track,info,{BackgroundColor3=trackColor}):Play()
			TweenService:Create(knob,info,{Position=knobPosition}):Play()
		end
	end
	return switch
end
function UIFX.transitionPages(pages,host,target,animate)
	local state=UIFX.pageStates[host]
	if not state then state={current=nil,token=0,tweens={},restores={}}; UIFX.pageStates[host]=state end
	if state.current==target then return end
	local previous=state.current
	state.token+=1
	local token=state.token
	for _,restore in ipairs(state.restores) do pcall(restore) end
	state.restores={}
	for _,tween in ipairs(state.tweens) do pcall(function() tween:Cancel() end) end
	state.tweens={}
	local base=UDim2.fromOffset(0,36)
	local newPage=pages[target]
	if not newPage then return end
	if not previous or not animate or not pages[previous] or not pages[previous].Visible then
		for index,page in ipairs(pages) do page.Visible=index==target; page.Position=base end
		state.current=target
		return
	end
	local oldPage=pages[previous]
	for index,page in ipairs(pages) do
		if index~=previous and index~=target then page.Visible=false; page.Position=base end
	end
	local direction=target>previous and 1 or -1
	local offset=direction*30
	oldPage.Visible=true; oldPage.Position=base
	newPage.Visible=true; newPage.Position=UDim2.fromOffset(offset,36)
	local info=TweenInfo.new(.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
	local function fadePage(page,fadeIn)
		local saved={}
		local function capture(object,property)
			local value=object[property]
			table.insert(saved,{object=object,property=property,value=value})
			if fadeIn then object[property]=1 end
			local goal=fadeIn and value or 1
			if value~=goal then
				local tween=TweenService:Create(object,info,{[property]=goal})
				table.insert(state.tweens,tween); tween:Play()
			end
		end
		local function collect(object)
			if object:IsA("GuiObject") then
				capture(object,"BackgroundTransparency")
				if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then capture(object,"TextTransparency") end
				if object:IsA("ImageLabel") or object:IsA("ImageButton") then capture(object,"ImageTransparency") end
			elseif object:IsA("UIStroke") then
				capture(object,"Transparency")
			end
		end
		collect(page)
		for _,object in ipairs(page:GetDescendants()) do collect(object) end
		local restored=false
		return function()
			if restored then return end
			restored=true
			for _,entry in ipairs(saved) do
				if entry.object.Parent then pcall(function() entry.object[entry.property]=entry.value end) end
			end
		end
	end
	state.restores={fadePage(oldPage,false),fadePage(newPage,true)}
	local outTween=TweenService:Create(oldPage,info,{Position=UDim2.fromOffset(-offset,36)})
	local inTween=TweenService:Create(newPage,info,{Position=base})
	table.insert(state.tweens,outTween); table.insert(state.tweens,inTween); state.current=target
	outTween:Play(); inTween:Play()
	task.delay(.22,function()
		if state.token==token then
			for _,restore in ipairs(state.restores) do pcall(restore) end
			state.restores={}; oldPage.Visible=false; oldPage.Position=base; newPage.Position=base; state.tweens={}
		end
	end)
end
function UIFX.isError(message)
	local text=tostring(message or ""):lower()
	return text:find("✗",1,true) or text:find("erro",1,true) or text:find("falha",1,true)
		or text:find("inválid",1,true) or text:find("indispon",1,true) or text:find("não foi possível",1,true)
end
function UIFX.shakeError(target)
	if not target or not target.Parent then return end
	local state=UIFX.errorStates[target]
	if not state then
		local stroke=target:FindFirstChildOfClass("UIStroke")
		local created=false
		if not stroke then
			stroke=Instance.new("UIStroke"); stroke.Name="FeedbackErrorStroke"; stroke.Parent=target
			stroke.Color=UITheme.border; stroke.Transparency=1; stroke.Thickness=1
			stroke:SetAttribute("MiraThemeRole","border"); created=true
		end
		state={token=0,basePosition=target.Position,stroke=stroke,created=created,color=stroke.Color,transparency=stroke.Transparency,thickness=stroke.Thickness,active=false}
		UIFX.errorStates[target]=state
	end
	if not state.active then
		state.basePosition=target.Position; state.color=state.stroke.Color
		state.transparency=state.stroke.Transparency; state.thickness=state.stroke.Thickness
	end
	state.active=true; state.token+=1
	local token=state.token; local stroke=state.stroke
	stroke.Color=UITheme.bad or BAD; stroke.Transparency=.02; stroke.Thickness=2
	task.spawn(function()
		for _,offset in ipairs({-5,5,-4,4,-2,2,0}) do
			if not target.Parent or state.token~=token then return end
			local base=state.basePosition
			local position=UDim2.new(base.X.Scale,base.X.Offset+offset,base.Y.Scale,base.Y.Offset)
			local tween=TweenService:Create(target,TweenInfo.new(.03,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{Position=position})
			tween:Play(); task.wait(.03)
		end
		if target.Parent and state.token==token then
			target.Position=state.basePosition
			local restore=TweenService:Create(stroke,TweenInfo.new(.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),
				{Color=state.color,Transparency=state.transparency,Thickness=state.thickness})
			restore:Play(); state.active=false
		end
	end)
end
function UIFX.observeError(target,message)
	local text=tostring(message or "")
	local previous=UIFX.observedErrors[target]
	if previous==text then return end
	UIFX.observedErrors[target]=text
	if UIFX.isError(text) then UIFX.shakeError(target) end
end

                                                             
local function newRig()
	return {movers={},growers={},tint={},outlines={},spin=nil,among=nil,stick=nil,compass=nil,
		idle=0,sit=0,phase=0,spread=0,lastTotal=-1}
end
local function reg(rig,obj,stroke) table.insert(rig.tint,{obj=obj,stroke=stroke==true,dark=false}) end

local function addLine(rig,parent,color,w,h,x,y,rot,noTint)
	local f=Instance.new("Frame")
	f.BorderSizePixel=0; f.AnchorPoint=Vector2.new(.5,.5)
	f.Size=UDim2.fromOffset(w,h); f.Position=UDim2.fromOffset(x,y)
	f.Rotation=rot or 0; f.BackgroundColor3=color; f.Parent=parent
	local s=Instance.new("UIStroke"); s.Color=OUTLINE; s.Transparency=.35; s.Thickness=1; s.Parent=f
	table.insert(rig.outlines,s)
	if not noTint then reg(rig,f,false) end
	return f
end
local function addRound(rig,parent,color,w,h,x,y,r,noTint)
	local f=addLine(rig,parent,color,w,h,x,y,0,noTint)
	local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r); c.Parent=f
	return f
end
local function addDot(rig,parent,color,d,x,y,noTint)
	return addRound(rig,parent,color,d,d,x or 0,y or 0,math.ceil(d/2),noTint)
end
local function addRing(rig,parent,color,d,th)
	local f=Instance.new("Frame")
	f.AnchorPoint=Vector2.new(.5,.5); f.Size=UDim2.fromOffset(d,d)
	f.Position=UDim2.fromOffset(0,0); f.BackgroundTransparency=1; f.Parent=parent
	local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(1,0); c.Parent=f
	local s=Instance.new("UIStroke"); s.Color=color; s.Thickness=th; s.Parent=f
	reg(rig,s,true); table.insert(rig.growers,{frame=f,base=d})
	return f
end
local function addEllipse(rig,parent,color,w,h,th)
	local f=Instance.new("Frame")
	f.AnchorPoint=Vector2.new(.5,.5); f.Size=UDim2.fromOffset(w,h)
	f.Position=UDim2.fromOffset(0,0); f.BackgroundTransparency=1; f.Parent=parent
	local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(1,0); c.Parent=f
	local s=Instance.new("UIStroke"); s.Color=color; s.Thickness=th; s.Parent=f
	reg(rig,s,true)
	return f
end
local function addPivot(rig,parent)
	local f=Instance.new("Frame")
	f.AnchorPoint=Vector2.new(.5,.5); f.Size=UDim2.fromOffset(0,0)
	f.Position=UDim2.fromOffset(0,0); f.BackgroundTransparency=1; f.Parent=parent
	return f
end
local function addLimb(rig,parent,color,w,h,x,y)
	local f=addRound(rig,parent,color,w,h,x,y,math.ceil(w/2))
	f.AnchorPoint=Vector2.new(.5,0)
	return f
end
local function mv(rig,f,dx,dy)
	table.insert(rig.movers,{frame=f,x=f.Position.X.Offset,y=f.Position.Y.Offset,dx=dx,dy=dy})
end
local function shade(c) return Color3.new(c.R*.62,c.G*.62,c.B*.62) end
local DIAG=.7071

local function cross(rig,p,c,gap,len,th,skipTop)
	local h=len/2
	if not skipTop then mv(rig,addLine(rig,p,c,th,len,0,-(gap+h)),0,-1) end
	mv(rig,addLine(rig,p,c,th,len,0,gap+h),0,1)
	mv(rig,addLine(rig,p,c,len,th,-(gap+h),0),-1,0)
	mv(rig,addLine(rig,p,c,len,th,gap+h,0),1,0)
end

                                                                 
local STYLES = {
{name="Cruz",build=function(r,p,c) cross(r,p,c,6,10,2,false) end},
{name="Ponto",build=function(r,p,c) addDot(r,p,c,5) end},
{name="Círculo",build=function(r,p,c) addRing(r,p,c,22,2) end},
{name="Círculo+Ponto",build=function(r,p,c) addRing(r,p,c,22,2); addDot(r,p,c,4) end},
{name="X",build=function(r,p,c)
	for _,sx in ipairs({-1,1}) do for _,sy in ipairs({-1,1}) do
		mv(r,addLine(r,p,c,11,2,sx*7.4,sy*7.4,sx==sy and 45 or -45),sx*DIAG,sy*DIAG)
	end end
end},
{name="Cantos",build=function(r,p,c)
	for _,sx in ipairs({-1,1}) do for _,sy in ipairs({-1,1}) do
		mv(r,addLine(r,p,c,8,2,sx*7,sy*11),sx*DIAG,sy*DIAG)
		mv(r,addLine(r,p,c,2,8,sx*11,sy*7),sx*DIAG,sy*DIAG)
	end end
end},
{name="Chevron",build=function(r,p,c)
	mv(r,addLine(r,p,c,12,2,-4.2,3.8,45),-DIAG,DIAG)
	mv(r,addLine(r,p,c,12,2,4.2,3.8,-45),DIAG,DIAG)
	addDot(r,p,c,3)
end},
{name="T",build=function(r,p,c) cross(r,p,c,6,10,2,true) end},
{name="Dinâmica",build=function(r,p,c) cross(r,p,c,5,12,2,false) end},
{name="Sniper",build=function(r,p,c)
	addRing(r,p,c,40,2)
	mv(r,addLine(r,p,c,16,2,-28,0),-1,0); mv(r,addLine(r,p,c,16,2,28,0),1,0)
	mv(r,addLine(r,p,c,2,16,0,-28),0,-1); mv(r,addLine(r,p,c,2,16,0,28),0,1)
	mv(r,addLine(r,p,c,6,2,-11,0),-1,0); mv(r,addLine(r,p,c,6,2,11,0),1,0)
	mv(r,addLine(r,p,c,2,6,0,-11),0,-1); mv(r,addLine(r,p,c,2,6,0,11),0,1)
	addDot(r,p,c,3)
end},
{name="Among Us",build=function(r,p,c)
	addRound(r,p,c,5,10,-9,1,2)
	r.tint[#r.tint].dark=true                                                           
	local body=addRound(r,p,c,14,17,0,-1,6)
	local lL=addRound(r,p,c,5,5,-3.5,9,2)
	local lR=addRound(r,p,c,5,5,3.5,9,2)
	local visor=addRound(r,p,VISOR,9,6,2.5,-4,3,true)
		local vs=Instance.new("UIStroke"); vs.Color=VISOR; vs.Thickness=1.5; vs.Transparency=.4; vs.Parent=visor
		r.among={body=body,lL=lL,lR=lR,stroke=vs}
	end},
	{name="Pares",build=function(r,p,c)
		addDot(r,p,c,4,-7,0); addDot(r,p,c,4,7,0)
		addLine(r,p,c,2,18,0,0)
	end},
	{name="Diamante",build=function(r,p,c)
		for _,sx in ipairs({-1,1}) do for _,sy in ipairs({-1,1}) do
			mv(r,addLine(r,p,c,2,10,sx*4,sy*4,sx==sy and 45 or -45),sx*DIAG,sy*DIAG)
		end end
		addDot(r,p,c,3)
	end},

}

                                                        
local CROSS_PRESETS = {
	{name="Competitiva",style=1,color=3,targetColor=2,size=.9,alpha=1,gap=1,outline=true,dot=false,rainbow=false,interactive=true,anim=true},
	{name="Minimalista",style=2,color=1,targetColor=2,size=1,alpha=.9,gap=0,outline=true,dot=false,rainbow=false,interactive=false,anim=false},
	{name="Sniper",style=10,color=2,targetColor=5,size=1.1,alpha=1,gap=0,outline=true,dot=false,rainbow=false,interactive=false,anim=false},
	{name="Neon",style=4,color=4,targetColor=6,size=1.2,alpha=1,gap=0,outline=false,dot=false,rainbow=true,interactive=true,anim=true},
	{name="Discreta",style=6,color=1,targetColor=2,size=.9,alpha=.6,gap=2,outline=false,dot=false,rainbow=false,interactive=true,anim=false},
	{name="Diversão",style=11,color=6,targetColor=5,size=1.4,alpha=1,gap=0,outline=true,dot=false,rainbow=false,interactive=true,anim=true},
	{name="Pares",style=12,color=4,targetColor=2,size=1,alpha=1,gap=1,outline=true,dot=false,rainbow=false,interactive=false,anim=false},
}
local presetIdx=0

                                                                                
local holder=Instance.new("Frame")
holder.Name="CrosshairHolder"; holder.AnchorPoint=Vector2.new(.5,.5)
holder.Position=UDim2.fromScale(.5,.5); holder.Size=UDim2.fromOffset(0,0)
holder.BackgroundTransparency=1; holder.ZIndex=5; holder.Parent=gui
local holderScale=Instance.new("UIScale"); holderScale.Parent=holder

local art,artScale,rig
local previewParent
local previewArt,previewScale,previewRig
local pulse,aimAmount=0,0
local aimState={friend=false,hp=false}

local function buildInto(parent,style,color)
	local r=newRig()
	local a=Instance.new("Frame")
	a.Name="Art"; a.Size=UDim2.fromOffset(0,0); a.BackgroundTransparency=1; a.Parent=parent
	local sc=Instance.new("UIScale"); sc.Parent=a
	STYLES[style].build(r,a,color)
	if config.dot and style~=2 then addDot(r,a,color,3) end
	return a,sc,r
end

local function applyStyle()
	if art then art:Destroy() end
	art,artScale,rig=buildInto(holder,config.style,PALETTE[config.color].color)
	if previewArt then previewArt:Destroy(); previewArt=nil end
	if previewParent then
		previewArt,previewScale,previewRig=buildInto(previewParent,config.style,PALETTE[config.color].color)
		previewScale.Scale=.85
	end
	aimAmount=0
	holder.Visible=not config.hidden
end

                     
                                                                                                
local function applyTint(r,col)
	local alpha,outline=config.alpha,config.outline
	if r.lastCol==col and r.lastAlpha==alpha and r.lastOutline==outline then return end
	r.lastCol,r.lastAlpha,r.lastOutline=col,alpha,outline
	local tr=1-alpha
	local dark=shade(col)
	for _,t in ipairs(r.tint) do
		local c=t.dark and dark or col
		if t.stroke then t.obj.Color=c; t.obj.Transparency=tr
		else t.obj.BackgroundColor3=c; t.obj.BackgroundTransparency=tr end
	end
	local ot=1-(1-.35)*alpha
	for _,o in ipairs(r.outlines) do o.Enabled=outline; o.Transparency=ot end
end

local function animateRig(r,a,sc,dt,speed,pulseV,aim,interactive)
	if not r or not a then return end
	local wantSpread = interactive and (math.clamp(speed*.14,0,14)+pulseV*10) or 0
	r.spread += (wantSpread-r.spread)*math.min(dt*10,1)
	local wantScale = interactive and (1+pulseV*.14+math.clamp(speed*.0015,0,.06)) or 1
	sc.Scale += (wantScale-sc.Scale)*math.min(dt*12,1)

	local total=r.spread+config.gap
	if math.abs(total-r.lastTotal)>.02 then
		r.lastTotal=total
		for _,m in ipairs(r.movers) do
			m.frame.Position=UDim2.fromOffset(m.x+m.dx*total,m.y+m.dy*total)
		end
		for _,g in ipairs(r.growers) do
			local d=g.base+total*2
			g.frame.Size=UDim2.fromOffset(d,d)
		end
	end

	local base
	if config.rainbow then base=Color3.fromHSV((os.clock()*.25)%1,.85,1)
	else base=PALETTE[config.color].color end
	local tgt=aimState.friend and GOOD or PALETTE[config.targetColor].color
	local col=aim>.01 and base:Lerp(tgt,aim) or base
	if aimState.hp then col=col:Lerp(BAD,.5+.5*math.sin(os.clock()*9)) end
	applyTint(r,col)

	if r.compass then
		local cam=Workspace.CurrentCamera
		if cam then
			local l=cam.CFrame.LookVector
			r.compass.Rotation = -math.deg(math.atan2(l.X,l.Z))
		end
	end

	if not config.anim then return end

	local walk=math.clamp(speed/18,0,1)
	r.phase += dt*(5+speed*.3)

	if r.spin then r.spin.f.Rotation += dt*r.spin.speed*(.35+walk) end
	if r.breathe then
		local d=r.breathe.base*(1+math.sin(os.clock()*3)*.14)
		r.breathe.f.Size=UDim2.fromOffset(d,d)
	end

	if r.among then
		local s1=math.sin(r.phase)*2.2*walk
		r.among.lL.Position=UDim2.fromOffset(-3.5,9+s1)
		r.among.lR.Position=UDim2.fromOffset(3.5,9-s1)
		r.among.body.Position=UDim2.fromOffset(0,-1-math.abs(s1)*.4)
		r.among.stroke.Transparency=.25+math.abs(math.sin(r.phase*.6))*.45
		a.Rotation=math.sin(r.phase*.5)*3*walk
	elseif r.stick then
		local s=r.stick
		if speed<2 then r.idle+=dt else r.idle=0 end
		local want=(r.idle>=10) and 1 or 0
		r.sit += (want-r.sit)*math.min(dt*2.5,1)
		local sw=math.sin(r.phase)*38*walk*(1-r.sit)
		local bob=math.abs(math.sin(r.phase))*2*walk*(1-r.sit)
		local drop=r.sit*7
		s.head.f.Position=UDim2.fromOffset(s.head.x,s.head.y+drop-bob)
		s.head.f.Rotation=math.sin(r.phase*.5)*5*walk*(1-r.sit)+r.sit*6
		s.torso.f.Position=UDim2.fromOffset(s.torso.x,s.torso.y+drop-bob)
		s.torso.f.Size=UDim2.fromOffset(3,14-r.sit*4)
		s.torso.f.Rotation=r.sit*10
		s.aL.f.Position=UDim2.fromOffset(s.aL.x,s.aL.y+drop-bob)
		s.aR.f.Position=UDim2.fromOffset(s.aR.x,s.aR.y+drop-bob)
		s.aL.f.Rotation=sw*.7*(1-r.sit)+r.sit*28
		s.aR.f.Rotation=-sw*.7*(1-r.sit)-r.sit*28
		s.lL.f.Position=UDim2.fromOffset(s.lL.x,s.lL.y+drop-bob)
		s.lR.f.Position=UDim2.fromOffset(s.lR.x,s.lR.y+drop-bob)
		s.lL.f.Rotation=(-sw)*(1-r.sit)+(-78)*r.sit
		s.lR.f.Rotation=(sw)*(1-r.sit)+(-72)*r.sit
		s.bench.BackgroundTransparency=1-r.sit
	end
end

                                                      
local lastAimPlayer = nil

                                      
local gfx={active=false,snap=nil,created={},conns={},count=0,token=0,scanning=false,P=nil}

local PARTICLES={ParticleEmitter=true,Trail=true,Beam=true,Smoke=true,Fire=true,Sparkles=true}
local HEAVY={BlurEffect=true,DepthOfFieldEffect=true,SunRaysEffect=true}

local PROFILES={
	[0]={name="OFF",desc="Nenhuma alteração gráfica."},
	{name="LOW",desc="Leve: sem partículas/efeitos/sombras, água parada e névoa curta.",
		quality=1,soft=true,prior=false,shadows=false,particles="strip",pfactor=0,effects="none",water="flat",env=0,softness=0,fog=700,decor=false},
	{name="MÉDIO",desc="Equilibrado: metade das partículas, sem blur/DoF/raios de sol.",
		quality=5,soft=true,prior=true,shadows=true,particles="limit",pfactor=.5,effects="light",water="calm",env=.5,softness=.15},
	{name="BONITO",desc="Visual máximo: Bloom, cores, atmosfera e água rica.",
		quality=10,soft=false,prior=true,shadows=true,particles="keep",pfactor=1,effects="full",water="rich",env=1,softness=.2},
	{name="COMPETITIVO",desc="FPS estável com boa visibilidade: sem efeitos, partículas e sombras.",
		quality=3,soft=true,prior=false,shadows=false,particles="strip",pfactor=0,effects="none",water="flat",env=.3,softness=0,decor=false},
	{name="CELULAR",desc="Para aparelhos fracos: poucas partículas, sem efeitos, névoa média.",
		quality=2,soft=true,prior=false,shadows=false,particles="limit",pfactor=.25,effects="none",water="flat",env=0,softness=0,fog=500,decor=false},
	{name="BATATA",desc="Máximo desempenho: tudo desligado, névoa bem curta.",
		quality=1,soft=true,prior=false,shadows=false,particles="strip",pfactor=0,effects="none",water="flat",env=0,softness=0,fog=300,decor=false},
}
local PROFILE_COUNT=#PROFILES
local AUTO_NEXT={[0]=4,[3]=2,[2]=4,[1]=6,[4]=5,[5]=6}

                                                                         
local GRADES = {
	{ Name = "Nenhuma" },
	{ Name = "Cinema", Contrast = 0.18, Saturation = 0.2, Brightness = 0.01, Tint = Color3.fromRGB(255, 246, 236) },
	{ Name = "Frio", Contrast = 0.12, Saturation = 0.05, Brightness = 0, Tint = Color3.fromRGB(200, 225, 255) },
	{ Name = "Quente", Contrast = 0.1, Saturation = 0.15, Brightness = 0.02, Tint = Color3.fromRGB(255, 225, 190) },
		{ Name = "P&B", Contrast = 0.2, Saturation = -1, Brightness = 0, Tint = Color3.new(1, 1, 1) },
		{ Name = "Vivo", Contrast = 0.15, Saturation = 0.5, Brightness = 0.03, Tint = Color3.new(1, 1, 1) },
		{ Name = "Sombrio", Contrast = 0.25, Saturation = -0.35, Brightness = -0.06, Tint = Color3.fromRGB(210, 205, 225) },
		{ Name = "Âmbar", Contrast = 0.12, Saturation = 0.22, Brightness = 0.01, Tint = Color3.fromRGB(255, 214, 165) },
		{ Name = "Maré", Contrast = 0.16, Saturation = 0.12, Brightness = 0.01, Tint = Color3.fromRGB(180, 225, 245) },
}
local gradeCC                                           

local function clearGrade()
	if gradeCC then
		pcall(function() gradeCC:Destroy() end)
		gradeCC = nil
	end
end

local function applyGrade(i)
	i = math.clamp(math.floor(tonumber(i) or 1), 1, #GRADES)
	config.grade = i
	local g = GRADES[i]
	markFPSActivity("CORREÇÃO DE COR",g and g.Name or "Nenhuma")
	if not g or i == 1 or not g.Contrast then
		clearGrade()
		return
	end
	if not gradeCC or not gradeCC.Parent then
		local e = Instance.new("ColorCorrectionEffect")
		e.Name = "CH_ColorGrade"
		e.Parent = Lighting
		gradeCC = e
	end
	gradeCC.Contrast = g.Contrast
	gradeCC.Saturation = g.Saturation
	gradeCC.Brightness = g.Brightness
	gradeCC.TintColor = g.Tint
end

                                                                                                       
local function snap(obj,prop)
	local s=gfx.snap
	if not s then return false end
	local rec=s.objects[obj]
	if not rec then rec={}; s.objects[obj]=rec end
	if rec[prop]==nil then rec[prop]=obj[prop]; return true end
	return false
end

local function setManaged(obj,prop,value)
	if not snap(obj,prop) then return false end
	local ok=pcall(function() obj[prop]=value end)
	if not ok then return false end
	local readOk,current=pcall(function() return obj[prop] end)
	if not readOk or current~=value then return false end
	local s=gfx.snap
	if not s then return false end
	local rec=s.applied[obj]
	if not rec then rec={}; s.applied[obj]=rec end
		rec[prop]=value
		return true
	end

	local function setIYManaged(obj,prop,value)
		local changed=setManaged(obj,prop,value)
		local s=gfx.snap
		if not s then return false end
		local rec=s.objects[obj]
		local applied=s.applied[obj]
		if rec and rec[prop]~=nil and applied and applied[prop]==value then
			local force=s.forceRestore[obj]
			if not force then force={}; s.forceRestore[obj]=force end
			force[prop]=true
			return changed
		end
		return false
	end

	local function removeTextureAssets(obj)
		local cls=obj.ClassName
		local changed=false
	local function clear(prop)
		local ok,value=pcall(function() return obj[prop] end)
		if ok and value~="" and setManaged(obj,prop,"") then changed=true end
	end
	if cls=="Decal" or cls=="Texture" then
		clear("Texture")
	elseif cls=="MeshPart" then
		clear("TextureID")
	elseif cls=="SpecialMesh" then
		clear("TextureId")
	elseif cls=="SurfaceAppearance" then
		for _,prop in ipairs({"ColorMap","MetalnessMap","NormalMap","RoughnessMap"}) do clear(prop) end
	elseif cls=="Shirt" then
		clear("ShirtTemplate")
	elseif cls=="Pants" then
		clear("PantsTemplate")
	elseif cls=="ShirtGraphic" then
		clear("Graphic")
	elseif cls=="ParticleEmitter" or cls=="Trail" or cls=="Beam" then
		clear("Texture")
	end
		return changed
	end

		local function handleObject(obj,isAdded)
			local P=gfx.P
			if not gfx.active or not P then return end
			local cls=obj.ClassName
			if config.stripTextures then
				if removeTextureAssets(obj) then gfx.count+=1 end
			end
			if config.iyAntiLag then
				if cls=="Decal" or cls=="Texture" then
					if setIYManaged(obj,"Transparency",1) then gfx.count+=1 end
				elseif obj:IsA("BasePart") and obj:IsDescendantOf(Workspace) then
				if setIYManaged(obj,"CastShadow",false) then gfx.count+=1 end
				if setIYManaged(obj,"Material",Enum.Material.Plastic) then gfx.count+=1 end
				if not isAdded and setIYManaged(obj,"Reflectance",0) then gfx.count+=1 end
			elseif obj:IsA("PostEffect") and obj:IsDescendantOf(Lighting) then
				if setIYManaged(obj,"Enabled",false) then gfx.count+=1 end
			elseif obj:IsDescendantOf(Workspace) then
				local initialEffect=not isAdded and (cls=="ParticleEmitter" or cls=="Trail" or cls=="Sparkles" or cls=="Smoke" or cls=="Fire")
				local addedEffect=isAdded and (cls=="ParticleEmitter" or cls=="Trail" or cls=="Sparkles" or cls=="Smoke" or cls=="Fire" or cls=="Beam")
				if (initialEffect or addedEffect) and setIYManaged(obj,"Enabled",false) then gfx.count+=1 end
			end
		end
		if config.profile==0 then return end
	if PARTICLES[cls] then
		if not config.stripParticles then return end
		if P.particles=="strip" then
			if obj.Enabled and setManaged(obj,"Enabled",false) then gfx.count+=1 end
		elseif P.particles=="limit" and cls=="ParticleEmitter" then
			local newRate=obj.Rate*P.pfactor
			if setManaged(obj,"Rate",newRate) then gfx.count+=1 end
		end
	elseif obj:IsA("PostEffect") then
		if not config.stripEffects then return end
		local e=P.effects
		if obj.Enabled and (e=="none" or (e=="light" and HEAVY[cls])) and setManaged(obj,"Enabled",false) then
			gfx.count+=1
		end
	elseif obj:IsA("Light") then
		if config.stripShadows and not P.shadows and obj.Shadows and setManaged(obj,"Shadows",false) then
			gfx.count+=1
		end
	elseif cls=="Explosion" then
		if config.stripParticles and P.particles=="strip" and obj.Visible then
			setManaged(obj,"Visible",false)
		end
	end
end

                                                                                               
                                                                                         
local function scanTree(root,token)
	local stack={root}
	local n,t0=0,os.clock()
	while #stack>0 do
		if token~=gfx.token or not gfx.active or not running then return end
			local inst=table.remove(stack)
			handleObject(inst,false)
			for _,ch in ipairs(inst:GetChildren()) do stack[#stack+1]=ch end
			n+=1
		if n%64==0 and os.clock()-t0>.004 then
			task.wait(); t0=os.clock()
		end
	end
end

local function setQuality(q)
	local level=Enum.QualityLevel["Level"..string.format("%02d",math.clamp(q*2-1,1,21))]
	pcall(function()
		settings().Rendering.QualityLevel=level
		if gfx.snap and settings().Rendering.QualityLevel==level then gfx.snap.renderApplied=level end
	end)
	if config.savedQuality then
		if gfx.snap and gfx.snap.saved==nil then
			pcall(function() gfx.snap.saved=UserSettings():GetService("UserGameSettings").SavedQualityLevel end)
		end
		local savedLevel=Enum.SavedQualitySetting["QualityLevel"..q]
		pcall(function()
			local ugs=UserSettings():GetService("UserGameSettings")
			ugs.SavedQualityLevel=savedLevel
			if gfx.snap and ugs.SavedQualityLevel==savedLevel then gfx.snap.savedApplied=savedLevel end
		end)
		end
	end

	local function setIYQuality()
		local s=gfx.snap
		if not s then return false end
		local level=Enum.QualityLevel.Level01
		local ok=pcall(function()
			if s.render==nil then s.render=settings().Rendering.QualityLevel end
			settings().Rendering.QualityLevel=level
			if settings().Rendering.QualityLevel==level then
				s.renderApplied=level
				s.renderForceRestore=true
			end
		end)
		return ok and s.renderApplied==level
	end

	local function restoreGfx()
		gfx.token+=1
	gfx.scanning=false
	if not gfx.active then return end
	gfx.active=false
	for _,c in ipairs(gfx.conns) do c:Disconnect() end
	table.clear(gfx.conns)
	local s=gfx.snap
	local lightingOrig=MV and MV.getGfxOriginal and MV.getGfxOriginal()
	gfx.snap=nil; gfx.P=nil
	if s then
		for obj,rec in pairs(s.objects) do
			local applied=s.applied[obj]
				if applied then
					local force=s.forceRestore[obj]
					for prop,val in pairs(rec) do
						local expected=applied[prop]
						if expected~=nil then
							pcall(function()
								if (force and force[prop]) or prop=="Material" or prop=="CastShadow" or prop=="Reflectance" or obj[prop]==expected then obj[prop]=val end
							end)
						end
					end
				end
		end
			for prop,val in pairs(s.lighting) do
				local expected=s.lightingApplied[prop]
				local controlledByNoFog=(MV and MV.on.nofog and (prop=="FogStart" or prop=="FogEnd"))
				if controlledByNoFog then
					if s.iyAntiLag then
						if s.nofogAtStart then
							local f=lightingOrig and lightingOrig.fog
							local value=f and f.applied and (prop=="FogStart" and f.applied.st or f.applied.e)
							if value~=nil then pcall(function() Lighting[prop]=value end) end
						elseif lightingOrig and lightingOrig.fog then
							if prop=="FogStart" then lightingOrig.fog.st=val else lightingOrig.fog.e=val end
						end
					elseif lightingOrig and lightingOrig.fog then
						if prop=="FogStart" then lightingOrig.fog.st=val else lightingOrig.fog.e=val end
					end
				elseif s.iyAntiLag and prop=="GlobalShadows" and MV and MV.on.fullbright then
					pcall(function() Lighting.GlobalShadows=false end)
				elseif s.lightingForce and s.lightingForce[prop] then
					local preserveNoFogRestore=s.iyAntiLag and s.nofogAtStart and not (MV and MV.on.nofog) and (not lightingOrig or lightingOrig.fog==nil) and (prop=="FogStart" or prop=="FogEnd")
					if not preserveNoFogRestore then pcall(function() Lighting[prop]=val end) end
				elseif expected~=nil then
					pcall(function() if Lighting[prop]==expected then Lighting[prop]=val end end)
				end
			end
		if s.terrain then
			for prop,val in pairs(s.terrain.props) do
				local expected=s.terrain.applied[prop]
				if expected~=nil then
					pcall(function() if s.terrain.forceRestore or s.terrain.obj[prop]==expected then s.terrain.obj[prop]=val end end)
				end
			end
		end
			if s.render~=nil and s.renderApplied~=nil then
				pcall(function()
					if s.renderForceRestore or settings().Rendering.QualityLevel==s.renderApplied then settings().Rendering.QualityLevel=s.render end
				end)
		end
		if s.saved~=nil and s.savedApplied~=nil then
			pcall(function()
				local ugs=UserSettings():GetService("UserGameSettings")
				if ugs.SavedQualityLevel==s.savedApplied then ugs.SavedQualityLevel=s.saved end
			end)
		end
	end
	for _,obj in ipairs(gfx.created) do pcall(function() obj:Destroy() end) end
	table.clear(gfx.created)
end

local function ensureEffect(class,props)
	if Lighting:FindFirstChildOfClass(class) then return end                                
	local ok,obj=pcall(function()
		local e=Instance.new(class)
		for k,v in pairs(props) do e[k]=v end
		e.Parent=Lighting
		return e
	end)
	if ok and obj then table.insert(gfx.created,obj) end
end

applyProfile=function()
	restoreGfx()
	gfx.count=0
	if config.profile==0 and not config.stripTextures and not config.iyAntiLag then return end
	local P=PROFILES[config.profile]
	if not P then return end
	gfx.token+=1
	local token=gfx.token
	gfx.active=true; gfx.P=P
		gfx.snap={objects=setmetatable({},{__mode="k"}),applied=setmetatable({},{__mode="k"}),forceRestore=setmetatable({},{__mode="k"}),lighting={},lightingApplied={},lightingForce={},terrain=nil,render=nil,renderApplied=nil,saved=nil,savedApplied=nil}
		local s=gfx.snap
		s.iyAntiLag=config.iyAntiLag==true
		s.nofogAtStart=MV and MV.on.nofog==true

	if config.profile~=0 then
	local function setLighting(prop,val)
		pcall(function()
			if s.lighting[prop]==nil then s.lighting[prop]=Lighting[prop] end
			Lighting[prop]=val
			if Lighting[prop]==val then s.lightingApplied[prop]=val end
		end)
	end
			if config.stripShadows then
			if not (MV and MV.on.fullbright) then setLighting("GlobalShadows",P.shadows) end
		setLighting("EnvironmentDiffuseScale",P.env)
		setLighting("EnvironmentSpecularScale",P.env)
		setLighting("ShadowSoftness",P.softness)
		setLighting("LightingStyle",P.soft and Enum.LightingStyle.Soft or Enum.LightingStyle.Realistic)
		setLighting("PrioritizeLightingQuality",P.prior)
	end
		if P.fog and Lighting.FogEnd>P.fog and not (MV and MV.on.nofog) then
			setLighting("FogStart",math.min(Lighting.FogStart,P.fog*.6))
			setLighting("FogEnd",P.fog)
		end

	local t=Workspace:FindFirstChildOfClass("Terrain")
	if t and (config.stripWater or P.decor==false) then
		s.terrain={obj=t,props={},applied={}}
		for _,prop in ipairs({"WaterReflectance","WaterWaveSize","WaterWaveSpeed","Decoration"}) do
			pcall(function() s.terrain.props[prop]=t[prop] end)
		end
		local function setTerrain(prop,val)
			pcall(function()
				t[prop]=val
				if t[prop]==val then s.terrain.applied[prop]=val end
			end)
		end
		if config.stripWater then
			if P.water=="flat" then
				setTerrain("WaterReflectance",0); setTerrain("WaterWaveSize",0); setTerrain("WaterWaveSpeed",0)
			elseif P.water=="calm" then
				setTerrain("WaterReflectance",.3); setTerrain("WaterWaveSize",.1); setTerrain("WaterWaveSpeed",5)
			else
				setTerrain("WaterReflectance",.85); setTerrain("WaterWaveSize",.35); setTerrain("WaterWaveSpeed",12)
			end
		end
		if P.decor==false then setTerrain("Decoration",false) end
	end
	pcall(function() s.render=settings().Rendering.QualityLevel end)
	if config.savedQuality then
		pcall(function() s.saved=UserSettings():GetService("UserGameSettings").SavedQualityLevel end)
	end
	setQuality(config.quality)

	if P.effects=="full" and config.stripEffects then
		ensureEffect("BloomEffect",{Intensity=.9,Size=26,Threshold=1.1})
		ensureEffect("ColorCorrectionEffect",{Saturation=.14,Contrast=.08,Brightness=.02})
		ensureEffect("SunRaysEffect",{Intensity=.11,Spread=.6})
		ensureEffect("DepthOfFieldEffect",{FarIntensity=.12,FocusDistance=60,InFocusRadius=45})
		ensureEffect("Atmosphere",{Density=.28,Offset=.1,Haze=1.1,Glare=.12,
			Color=Color3.fromRGB(199,210,230),Decay=Color3.fromRGB(92,105,130)})
	end

		end

		if config.iyAntiLag then
			setIYQuality()
			local function setYieldLighting(prop,value)
				pcall(function()
					if s.lighting[prop]==nil then
						local original=Lighting[prop]
						local mvOrig=MV and MV.getGfxOriginal and MV.getGfxOriginal()
						if prop=="GlobalShadows" and MV and MV.on.fullbright and mvOrig and mvOrig.fb and mvOrig.fb.GlobalShadows~=nil then original=mvOrig.fb.GlobalShadows end
						s.lighting[prop]=original
					end
					Lighting[prop]=value
					if Lighting[prop]==value then
						s.lightingApplied[prop]=value
						s.lightingForce[prop]=true
					end
				end)
			end
			setYieldLighting("GlobalShadows",false)
			setYieldLighting("FogStart",9e9)
			setYieldLighting("FogEnd",9e9)
			local t=Workspace:FindFirstChildOfClass("Terrain")
			if t then
			if not s.terrain then s.terrain={obj=t,props={},applied={},forceRestore=true} else s.terrain.forceRestore=true end
			for _,prop in ipairs({"WaterWaveSize","WaterWaveSpeed","WaterReflectance","WaterTransparency"}) do
				if s.terrain.props[prop]==nil then pcall(function() s.terrain.props[prop]=t[prop] end) end
			end
			local function setYieldTerrain(prop,value)
				pcall(function()
					t[prop]=value
					if t[prop]==value then s.terrain.applied[prop]=value end
				end)
			end
			setYieldTerrain("WaterWaveSize",0)
			setYieldTerrain("WaterWaveSpeed",0)
			setYieldTerrain("WaterReflectance",0)
			setYieldTerrain("WaterTransparency",1)
		end
	end

		table.insert(gfx.conns,Workspace.DescendantAdded:Connect(function(obj) handleObject(obj,true) end))
		table.insert(gfx.conns,Lighting.DescendantAdded:Connect(function(obj) handleObject(obj,true) end))

	gfx.scanning=true
	task.spawn(function()
		scanTree(Workspace,token)
		scanTree(Lighting,token)
		if token==gfx.token then gfx.scanning=false end
		if updateUI and running then updateUI() end
	end)
end

                                                  
local AL={}
function AL.vacuumOnce()
	local n=0
	for _,d in ipairs(Workspace:GetDescendants()) do
		if d:IsA("Explosion") then pcall(function() d:Destroy() end); n+=1 end
	end
		return n
	end

            
                                                                                                                      
local function finiteNumber(v)
	return type(v)=="number" and v==v and v>-math.huge and v<math.huge
end

local SYNC_KEYS={"style","color","targetColor","size","alpha","gap","outline","dot","rainbow","anim","interactive"}
local function syncPayload(data)
	local payload={}
	for _,key in ipairs(SYNC_KEYS) do
		local value=data[key]
		local default=DEFAULTS[key]
		if typeof(value)==typeof(default) and (type(value)~="number" or finiteNumber(value)) then
			payload[key]=value
		end
	end
	return payload
end
local function syncEqual(a,b)
	if not a or not b then return false end
	for _,key in ipairs(SYNC_KEYS) do
		if a[key]~=b[key] then return false end
	end
	return true
end
local remoteSave,saveStatus,saveQueued,dirty,lastSynced=nil,"local",false,false,nil
local userConfigRevision,retryCount=0,0
local flush,scheduleSave
                                                              
local CFG_FILE="CrosshairHub_Config.json"
local function saveCfgFile()
	if type(writefile)~="function" or type(readfile)~="function" then return false end
	local t={}
	for k in pairs(DEFAULTS) do t[k]=config[k] end
	t._v="3.2"
	local encoded=HttpService:JSONEncode(t)
	local ok,result=pcall(writefile,CFG_FILE,encoded)
	if not ok or result==false then return false end
	local readOk,raw=pcall(readfile,CFG_FILE)
	return readOk and raw==encoded
end
local function readCfgFile()
	if not readfile then return nil end
	local ok,raw=pcall(readfile,CFG_FILE)
	if not ok or type(raw)~="string" or raw=="" then return nil end
	local ok2,d=pcall(function() return HttpService:JSONDecode(raw) end)
	if ok2 and type(d)=="table" then return d end
end
local AUTO_HUB_FILE="MiraLab_AutoHub.lua"
local AUTO_HUB_URL="https://raw.githubusercontent.com/oqdjaboeubotoaqui-web/miralab-3.1/main/MiraLab_3.2.lua"
local function queueHub()
	if type(writefile)~="function" or type(readfile)~="function" then
		return false,"readfile/writefile indisponíveis; AutoHub exige suporte a arquivos"
	end
	local loader=table.concat({
		"local url="..string.format("%q",AUTO_HUB_URL),
		"local ok,source=pcall(function() return game:HttpGet(url) end)",
		"if not ok or type(source)~=\"string\" then warn(\"MiraLab AutoHub: Raw indisponível\"); return end",
		"if not string.find(source,\"MiraLab 3.2\",1,true) then warn(\"MiraLab AutoHub: versão 3.2 não confirmada\"); return end",
		"if type(loadstring)~=\"function\" then warn(\"MiraLab AutoHub: loadstring indisponível\"); return end",
		"local compiled,chunk=pcall(loadstring,source)",
		"if not compiled or type(chunk)~=\"function\" then warn(\"MiraLab AutoHub: falha ao compilar\"); return end",
		"local ran,err=pcall(chunk); if not ran then warn(\"MiraLab AutoHub: \"..tostring(err)) end",
	},"\n")
	local wrote,writeResult=pcall(writefile,AUTO_HUB_FILE,loader)
	if not wrote or writeResult==false then return false,"não foi possível criar o loader em workspace/"..AUTO_HUB_FILE end
	local readOk,saved=pcall(readfile,AUTO_HUB_FILE)
	if not readOk or saved~=loader then return false,"o arquivo foi gravado, mas a leitura de verificação falhou" end
	local fetched,source=pcall(function() return game:HttpGet(AUTO_HUB_URL) end)
	if not fetched or type(source)~="string" or not string.find(source,"MiraLab 3.2",1,true) then
		return false,"loader salvo em workspace/"..AUTO_HUB_FILE.."; a URL Raw 3.2 ainda não está publicada ou acessível"
	end
	if type(loadstring)~="function" then return false,"loadstring indisponível neste executor" end
	local compiled,chunk=pcall(loadstring,source)
	if not compiled or type(chunk)~="function" then return false,"o Raw 3.2 foi encontrado, mas não compilou neste executor" end
	local queue=queue_on_teleport or queueonteleport or (syn and (syn.queue_on_teleport or syn.queueonteleport))
	if type(queue)~="function" then return false,"loader salvo e verificado, mas queue_on_teleport indisponível" end
	local queued,queueResult=pcall(queue,loader)
	if not queued or queueResult==false then return false,"loader salvo, mas o executor recusou a fila de teleport" end
	return true,"loader salvo e validado; retorno automático enfileirado"
end
flush=function()
	if not dirty then return end
	dirty=false
	local failed=false
	if config.autoReconnect and not saveCfgFile() then failed=true end
	local attrOk=pcall(function() player:SetAttribute(ATTRIBUTE,HttpService:JSONEncode(config)) end)
	if not attrOk then failed=true end
	if remoteSave then
		local payload=syncPayload(config)
		if not syncEqual(payload,lastSynced) then
			local ok,result=pcall(function() return remoteSave:FireServer(payload) end)
			if ok and result~=false then
				lastSynced=payload
				saveStatus="enviado (somente mira)"
			else
				saveStatus="falhou; nova tentativa"
				failed=true
			end
		else
			saveStatus="sem alterações da mira"
		end
	else
		saveStatus="local"
	end
	if failed then
		dirty=true; retryCount=math.min(retryCount+1,6)
		if scheduleSave then scheduleSave(math.min(30,2^retryCount)) end
	else
		retryCount=0
	end
end

scheduleSave=function(delaySeconds)
	if saveQueued then return end
	saveQueued=true
	task.delay(delaySeconds or (config.netSaver and 5 or 1.5),function()
		saveQueued=false
		if not running then return end
		flush()
		if updateUI then updateUI() end
	end)
end
persist=function()
	userConfigRevision+=1
	dirty=true
	if remoteSave and not syncEqual(syncPayload(config),lastSynced) then saveStatus="pendente" end
	scheduleSave(config.netSaver and 5 or 1.5)
end

local function adopt(data)
	if type(data)~="table" then return end
	if data.antilag==true and data.iyAntiLag==nil then data.iyAntiLag=true end
	                                                                    
	local themeVersion=tonumber(data.themeVersion) or 1
	if themeVersion<2 and type(data.theme)=="number" then
		local oldTheme=math.floor(data.theme)
		if oldTheme==4 then data.theme=1 elseif oldTheme>4 then data.theme=oldTheme-1 end
	end
	data.themeVersion=2
	for k,d in pairs(DEFAULTS) do
		local v=data[k]
		if typeof(v)==typeof(d) and (type(v)~="number" or finiteNumber(v)) then config[k]=v end
	end
	config.mobileDockSide=config.mobileDockSide==2 and 2 or 1
	if (tonumber(data.dockActionsVersion) or 1)<2 then
		local oldDockDefaults={"fly","jump","noclip"}
		for i=1,3 do
			local key="mobileDockAction"..i
			if config[key]==oldDockDefaults[i] then config[key]=DEFAULTS[key] end
		end
		config.dockActionsVersion=2
	end
	for i=1,3 do
		local key="mobileDockAction"..i
		if not DOCK_ACTION_BY_ID[config[key]] then config[key]=DEFAULTS[key] end
	end
	config.style=math.clamp(math.floor(config.style),1,#STYLES)
	config.color=math.clamp(math.floor(config.color),1,#PALETTE)
	config.targetColor=math.clamp(math.floor(config.targetColor),1,#PALETTE)
	config.quality=math.clamp(math.floor(config.quality),1,10)
	config.profile=math.clamp(math.floor(config.profile),0,PROFILE_COUNT)
	if (tonumber(data.uiVersion) or 1)<2 then
		local oldTab=math.floor(tonumber(config.tab) or 1)
		if oldTab>4 then config.tab=oldTab-1 end
		config.uiVersion=2
	end
	config.tab=math.clamp(math.floor(config.tab),1,6)
	config.size=math.clamp(config.size,.6,2)
	config.alpha=math.clamp(config.alpha,.2,1)
	config.gap=math.clamp(config.gap,0,8)
	config.hubScale=math.clamp(config.hubScale,.6,1.6)
config.autoCleanInterval=math.clamp(math.floor(config.autoCleanInterval),10,600)
	config.theme=math.clamp(math.floor(config.theme),1,#THEMES)
	config.grade=math.clamp(math.floor(config.grade or 1),1,#GRADES)
	config.rot=math.clamp(math.floor(config.rot/15+.5)*15,-90,90)
	config.hubAlpha=math.clamp(config.hubAlpha,0,.6)
	config.speedVal=math.clamp(config.speedVal,0,200)
	config.speedMode=math.clamp(math.floor(config.speedMode),1,3)
	config.flyVal=math.clamp(config.flyVal,0,200)
	config.jumpVal=math.clamp(config.jumpVal,0,250)
	config.gravVal=math.clamp(config.gravVal,0,400)
	config.fovVal=math.clamp(config.fovVal,30,120)
	config.edit=false
end

                                                                           
MV=(function()
	local M={on={},msg="Pronto",saved=nil,list={},idx=1,up=false,down=false}
	local KEYS={"speed","fly","jump","grav","fov","noclip","ijump","ctp","antivoid","uppercut","shiftlock","zoom","fullbright","nofog","espAll","esp","spec","antifling"}
	for _,k in ipairs(KEYS) do M.on[k]=false end
	local orig,ncSet,esp,espConns={},{},{},{}
	function M.getGfxOriginal() return orig end
	local lastSafe
	local afSet,afLast,afFrame={},nil,0
	local acc=0
	local S={}
	local rayP=RaycastParams.new(); rayP.FilterType=Enum.RaycastFilterType.Exclude
	local Teleport=game:GetService("TeleportService")
	local uppercutKeyDown=false
	local uppercutInputMode=nil
	local virtualInput

	local function releaseUppercutKey()
		if not uppercutKeyDown then return end
		if uppercutInputMode=="executor" then
			if type(keyrelease)=="function" then pcall(keyrelease,0x20) end
		elseif uppercutInputMode=="virtual" and virtualInput then
			pcall(function() virtualInput:SendKeyEvent(false,Enum.KeyCode.Space,false,game) end)
		end
		uppercutKeyDown=false
		uppercutInputMode=nil
		virtualInput=nil
	end

	local function pressUppercutKey()
		if uppercutKeyDown then return true end
		if type(keypress)=="function" and type(keyrelease)=="function" then
			local ok=pcall(keypress,0x20)
			if ok then
				uppercutInputMode="executor"
				uppercutKeyDown=true
				return true
			end
		end
		local ok,service=pcall(function() return game:GetService("VirtualInputManager") end)
		if ok and service then
			local sent=pcall(function() service:SendKeyEvent(true,Enum.KeyCode.Space,false,game) end)
			if sent then
				virtualInput=service
				uppercutInputMode="virtual"
				uppercutKeyDown=true
				return true
			end
		end
		return false
	end

	local function getChar()
		local c=player.Character
		return c,c and c:FindFirstChildOfClass("Humanoid"),c and c:FindFirstChild("HumanoidRootPart")
	end
	local function refresh() if updateUI then updateUI() end end
	local function say(t) M.msg=t; refresh() end


	                                                                                      
	                                                                                
	local LOCK_OFFSET=Vector3.new(1.75,.25,0)
	local lockBtn=Instance.new("TextButton")
	lockBtn.Name="ShiftLockButton"; lockBtn.Size=UDim2.fromOffset(56,56)
	lockBtn.BackgroundTransparency=.1; lockBtn.TextSize=26; lockBtn.Font=Enum.Font.GothamBold
		lockBtn.TextColor3=WHITE; lockBtn.AutoButtonColor=false; lockBtn.Text="🔓"
		lockBtn.ZIndex=20; lockBtn.Visible=false; lockBtn.Parent=gui
		UIFX.press(lockBtn)
		do
		local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(1,0); c.Parent=lockBtn
		local st=Instance.new("UIStroke"); st.Color=WHITE; st.Transparency=.6; st.Thickness=1.5; st.Parent=lockBtn
	end
	local function screenSize()
		local v=gui.AbsoluteSize
		if v.X<=0 then
			local cam=Workspace.CurrentCamera
			v=cam and cam.ViewportSize or Vector2.new(800,400)
		end
		return v
	end
	local function lockClamp(x,y)
		local v=screenSize()
		return math.clamp(x,4,math.max(4,v.X-60)),math.clamp(y,4,math.max(4,v.Y-60))
	end
	do
		local v=screenSize()
		local x,y=lockClamp(v.X-84,v.Y*.55)
		lockBtn.Position=UDim2.fromOffset(x,y)
	end
	function M.lockVisual()
		local on=M.on.shiftlock==true
		lockBtn.Visible=config.lockBtn==true
		lockBtn.Text=on and "🔒" or "🔓"
		lockBtn.BackgroundColor3=on and BLUE or DARK
	end
	local function applyShift(on)
		local _,h=getChar()
		if on then
			if h and (not orig.shift or orig.shift.humanoid~=h) then
				orig.shift={humanoid=h,autoRotate=h.AutoRotate,cameraOffset=h.CameraOffset}
			end
			if h then h.AutoRotate=false; h.CameraOffset=LOCK_OFFSET end
			if UserInputService.MouseEnabled then
				if orig.mouseBehavior==nil then orig.mouseBehavior=UserInputService.MouseBehavior end
				if orig.mouseIconEnabled==nil then orig.mouseIconEnabled=UserInputService.MouseIconEnabled end
				UserInputService.MouseBehavior=Enum.MouseBehavior.LockCenter
				UserInputService.MouseIconEnabled=false
			end
		else
			if h and orig.shift and orig.shift.humanoid==h then
				h.AutoRotate=orig.shift.autoRotate
				h.CameraOffset=orig.shift.cameraOffset
			end
			orig.shift=nil
			if UserInputService.MouseEnabled then
				if orig.mouseBehavior~=nil then UserInputService.MouseBehavior=orig.mouseBehavior end
				if orig.mouseIconEnabled~=nil then UserInputService.MouseIconEnabled=orig.mouseIconEnabled end
			end
			orig.mouseBehavior=nil; orig.mouseIconEnabled=nil
		end
	end
	function S.shiftlock(on)
		M.on.shiftlock=on
		applyShift(on)
		M.lockVisual()
	end
	connect(RunService.RenderStepped,function()
		if not M.on.shiftlock then return end
		local cam=Workspace.CurrentCamera
		local _,h,r=getChar()
		if not (cam and h and r) or h.Health<=0 then return end
		if h.AutoRotate then h.AutoRotate=false end
		if h.CameraOffset~=LOCK_OFFSET then h.CameraOffset=LOCK_OFFSET end
		if UserInputService.MouseEnabled and UserInputService.MouseBehavior~=Enum.MouseBehavior.LockCenter then
			UserInputService.MouseBehavior=Enum.MouseBehavior.LockCenter
		end
		if h.SeatPart then return end                                  
		local look=cam.CFrame.LookVector
		local flat=Vector3.new(look.X,0,look.Z)
		if flat.Magnitude>.01 then r.CFrame=CFrame.lookAt(r.Position,r.Position+flat) end
	end)
	                                                               
	local lockDrag
	connect(lockBtn.InputBegan,function(input)
		if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
			lockDrag={input=input,mouse=input.UserInputType==Enum.UserInputType.MouseButton1,
				start=Vector2.new(input.Position.X,input.Position.Y),
				pos=Vector2.new(lockBtn.AbsolutePosition.X,lockBtn.AbsolutePosition.Y),moved=false}
		end
	end)
	connect(UserInputService.InputChanged,function(input)
		local d=lockDrag
		if not d then return end
		if input==d.input or (d.mouse and input.UserInputType==Enum.UserInputType.MouseMovement) then
			local delta=Vector2.new(input.Position.X,input.Position.Y)-d.start
			if d.moved or delta.Magnitude>8 then
				d.moved=true
				local x,y=lockClamp(d.pos.X+delta.X,d.pos.Y+delta.Y)
				lockBtn.Position=UDim2.fromOffset(x,y)
			end
		end
	end)
	connect(UserInputService.InputEnded,function(input)
		local d=lockDrag
		if not d then return end
		if input==d.input or (d.mouse and input.UserInputType==Enum.UserInputType.MouseButton1) then
			lockDrag=nil
			if not d.moved then M.toggle("shiftlock") end
		end
	end)

	                             
	function S.speed(on) M.on.speed=on end
		function S.fly(on)
			M.on.fly=on
			if not on then
				local _,_,r=getChar()
				if orig.flyHumanoid and orig.flyHumanoid.Parent and orig.flyPlatformStand~=nil then
					pcall(function() if orig.flyHumanoid.PlatformStand==true then orig.flyHumanoid.PlatformStand=orig.flyPlatformStand end end)
				end
				orig.flyHumanoid=nil; orig.flyPlatformStand=nil
				if r then r.AssemblyLinearVelocity=Vector3.zero end
			end
		end
	function S.jump(on)
		M.on.jump=on
		local _,h=getChar()
		if on then
			if h and orig.jp==nil then orig.jp=h.JumpPower; orig.ujp=h.UseJumpPower end
		else
			if h and orig.jp~=nil then h.UseJumpPower=orig.ujp; h.JumpPower=orig.jp end
			orig.jp=nil; orig.ujp=nil
		end
	end
	function S.grav(on)
		M.on.grav=on
		if on then
			if orig.grav==nil then orig.grav=Workspace.Gravity end
		elseif orig.grav~=nil then
			Workspace.Gravity=orig.grav; orig.grav=nil
		end
	end
	function S.fov(on)
		M.on.fov=on
		local cam=Workspace.CurrentCamera
		if on then
			if cam and orig.fov==nil then orig.fov=cam.FieldOfView end
		elseif cam and orig.fov~=nil then
			cam.FieldOfView=orig.fov; orig.fov=nil
		end
	end
		local function restoreCollision(set)
			for part,state in pairs(set) do
				if part.Parent then pcall(function() if part.CanCollide==state.applied then part.CanCollide=state.original end end) end
			end
			table.clear(set)
		end
		function S.noclip(on)
			M.on.noclip=on
			if not on then restoreCollision(ncSet) end
		end
	
		function S.antifling(on)
			M.on.antifling=on; afLast=nil
			if not on then restoreCollision(afSet) end
		end
	function S.ijump(on) M.on.ijump=on end
	function S.ctp(on) M.on.ctp=on end
	function S.antivoid(on) M.on.antivoid=on; lastSafe=nil end
	function S.uppercut(on)
		if on then
			if pressUppercutKey() then
				M.on.uppercut=true
			else
				M.on.uppercut=false
				say("Uppercut: simulação de Espaço indisponível")
			end
		else
			M.on.uppercut=false
			releaseUppercutKey()
		end
	end
	function S.zoom(on)
		M.on.zoom=on
		if on then
			if orig.zmax==nil then orig.zmax=player.CameraMaxZoomDistance; orig.zmin=player.CameraMinZoomDistance end
			player.CameraMaxZoomDistance=5000; player.CameraMinZoomDistance=.5
		elseif orig.zmax~=nil then
			player.CameraMaxZoomDistance=orig.zmax; player.CameraMinZoomDistance=orig.zmin
			orig.zmax=nil; orig.zmin=nil
		end
	end
	local FB={"Brightness","ClockTime","GlobalShadows","Ambient","OutdoorAmbient"}
		function S.fullbright(on)
			M.on.fullbright=on
			if on then
				orig.fb=orig.fb or {}
				orig.fbApplied={Brightness=2,ClockTime=14,Ambient=Color3.fromRGB(190,190,190),OutdoorAmbient=Color3.fromRGB(190,190,190)}
				for k in pairs(orig.fbApplied) do if orig.fb[k]==nil then orig.fb[k]=Lighting[k] end end
				if not gfx.active then
					if orig.fb.GlobalShadows==nil then orig.fb.GlobalShadows=Lighting.GlobalShadows end
					orig.fbApplied.GlobalShadows=false
				elseif gfx.snap and gfx.snap.iyAntiLag and gfx.snap.lighting.GlobalShadows~=nil then
					if orig.fb.GlobalShadows==nil then orig.fb.GlobalShadows=gfx.snap.lighting.GlobalShadows end
					orig.fbApplied.GlobalShadows=false
				end
				for k,v in pairs(orig.fbApplied) do pcall(function() Lighting[k]=v end) end
			elseif orig.fb then
				for k,v in pairs(orig.fb) do
					local applied=orig.fbApplied and orig.fbApplied[k]
					if applied~=nil and not (k=="GlobalShadows" and config.iyAntiLag) then pcall(function() if Lighting[k]==applied then Lighting[k]=v end end) end
				end
				if config.iyAntiLag then pcall(function() Lighting.GlobalShadows=false end) end
				orig.fb=nil; orig.fbApplied=nil
			end
		end
		function S.nofog(on)
			M.on.nofog=on
			if on then
				if not orig.fog then
					local fogEnd,fogStart=Lighting.FogEnd,Lighting.FogStart
					local s=gfx.snap
					if config.iyAntiLag and s and s.iyAntiLag then
						if s.lighting.FogEnd~=nil then fogEnd=s.lighting.FogEnd end
						if s.lighting.FogStart~=nil then fogStart=s.lighting.FogStart end
					end
					orig.fog={e=fogEnd,st=fogStart,atm={},applied={e=1e6,st=0}}
					for _,a in ipairs(Lighting:GetChildren()) do
						if a:IsA("Atmosphere") then orig.fog.atm[a]={original={a.Density,a.Haze},applied={0,0}} end
					end
				end
				Lighting.FogEnd=orig.fog.applied.e; Lighting.FogStart=orig.fog.applied.st
				for a in pairs(orig.fog.atm) do if a.Parent then a.Density=0; a.Haze=0 end end
			elseif orig.fog then
				local f=orig.fog
				pcall(function() if Lighting.FogEnd==f.applied.e then Lighting.FogEnd=f.e end end)
				pcall(function() if Lighting.FogStart==f.applied.st then Lighting.FogStart=f.st end end)
				for a,v in pairs(f.atm) do if a.Parent then
					pcall(function() if a.Density==v.applied[1] then a.Density=v.original[1] end end)
					pcall(function() if a.Haze==v.applied[2] then a.Haze=v.original[2] end end)
				end end
					orig.fog=nil
					if gfx.active and (config.profile~=0 or config.stripTextures or config.iyAntiLag) and applyProfile then applyProfile() end
				end
			end
			                                                                                                              
			local espToken=0
			local function espRem(p)
				local e=esp[p]
				if e then
					pcall(function() e.hl:Destroy() end); pcall(function() e.bb:Destroy() end)
					esp[p]=nil
				end
			end
			local function espWanted(p)
				return p~=player and (M.on.espAll or (M.on.esp and p==M.list[M.idx]))
			end
			local function espBuild(p,char,token)
				if p==player or not char or not espWanted(p) or token~=espToken then return end
				local current=esp[p]
				if current and current.head and current.head.Parent and current.head:IsDescendantOf(char) then return end
				espRem(p)
				local head=char:FindFirstChild("Head") or char:WaitForChild("Head",3)
				if not head or not espWanted(p) or token~=espToken or p.Character~=char then return end
				local col=p.Team and p.TeamColor.Color or Color3.fromRGB(255,70,70)
				local hl=Instance.new("Highlight")
				hl.FillColor=col; hl.OutlineColor=WHITE; hl.FillTransparency=.7
				hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop; hl.Parent=char
				local bb=Instance.new("BillboardGui")
				bb.Adornee=head; bb.AlwaysOnTop=true; bb.Size=UDim2.fromOffset(140,18)
				bb.StudsOffset=Vector3.new(0,2.4,0); bb.Parent=head
				local tl=Instance.new("TextLabel")
				tl.Size=UDim2.fromScale(1,1); tl.BackgroundTransparency=1; tl.Font=Enum.Font.GothamBold
				tl.TextSize=12; tl.TextColor3=col; tl.TextStrokeTransparency=0; tl.Text=p.DisplayName; tl.Parent=bb
				esp[p]={hl=hl,bb=bb,label=tl,head=head}
			end
			local function espAttach(p)
				if not espWanted(p) then return end
				if not espConns[p] then
					espConns[p]=p.CharacterAdded:Connect(function(char)
						local token=espToken
						task.spawn(espBuild,p,char,token)
					end)
				end
				if p.Character then task.spawn(espBuild,p,p.Character,espToken) end
			end
			local function updateESP()
				espToken+=1
				for p,c in pairs(espConns) do
					if not espWanted(p) or p.Parent~=Players then c:Disconnect(); espConns[p]=nil end
				end
				for p in pairs(esp) do
					if not espWanted(p) or p.Parent~=Players then espRem(p) end
				end
				for _,p in ipairs(Players:GetPlayers()) do if espWanted(p) then espAttach(p) end end
			end
			function S.esp(on)
				M.on.esp=on
				updateESP()
			end
			function S.espAll(on)
				M.on.espAll=on
				updateESP()
			end

		                              
		function M.refreshPlayers()
			local cur=M.list[M.idx]
			local oldIndex=M.idx
			table.clear(M.list)
			for _,p in ipairs(Players:GetPlayers()) do if p~=player then M.list[#M.list+1]=p end end
				table.sort(M.list,function(a,b) return a.Name:lower()<b.Name:lower() end)
				local kept=cur and table.find(M.list,cur)
				M.idx=math.clamp(kept or oldIndex,1,math.max(#M.list,1))
				if M.on.esp or M.on.espAll then updateESP() end
		end
	function M.playerLabel()
		local p=M.list[M.idx]
		if not p then return "nenhum jogador" end
		return string.format("%d/%d %s",M.idx,#M.list,p.DisplayName)
	end
		local specConn,specTarget=nil,nil
		local function clearSpecConn()
			if specConn then specConn:Disconnect(); specConn=nil end
			specTarget=nil
		end
		function S.spec(on)
			local cam=Workspace.CurrentCamera
			if not cam then return end
			if on then
				local p=M.list[M.idx]
				if not p then M.on.spec=false; say("Nenhum jogador selecionado"); return end
				clearSpecConn()
				M.on.spec=true; specTarget=p
				local function follow(char)
					task.spawn(function()
						local h=char and (char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid",10))
						if M.on.spec and M.list[M.idx]==p and p.Character==char and h and Workspace.CurrentCamera then
							Workspace.CurrentCamera.CameraSubject=h
						end
					end)
				end
				specConn=p.CharacterAdded:Connect(follow)
				if p.Character then follow(p.Character) else say("Aguardando personagem do jogador") end
			else
				M.on.spec=false
				clearSpecConn()
				local _,h=getChar()
				if h then cam.CameraSubject=h end
			end
		end
		function M.step(d)
				if #M.list==0 then return end
				M.idx=(M.idx-1+d)%#M.list+1
				if M.on.spec then S.spec(true) end
				if M.on.esp or M.on.espAll then updateESP() end
				refresh()
		end
		function M.gotoPlayer()
			local p=M.list[M.idx]
			local tr=p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
			local _,_,r=getChar()
			if tr and r then r.CFrame=tr.CFrame*CFrame.new(0,0,3); markFPSActivity("IR ALVO","executado"); say("Teleportado até "..p.DisplayName)
			else say("Não foi possível teleportar") end
		end
		function M.savePos()
			local _,_,r=getChar()
			if r then M.saved=r.CFrame; markFPSActivity("SALVAR POSIÇÃO","executado"); say("Posição salva") end
		end
		function M.gotoPos()
			local _,_,r=getChar()
			if r and M.saved then r.CFrame=M.saved; markFPSActivity("VOLTAR À POSIÇÃO","executado"); say("Voltou à posição salva")
			else say("Nenhuma posição salva") end
	end
		function M.rejoin()
			markFPSActivity("REENTRADA NO SERVIDOR","executada")
			say("Reentrando no servidor...")
			pcall(function() Teleport:Teleport(game.PlaceId,player) end)
	end

		function M.set(k,on)
			local f=S[k]
			if f then
				local before=M.on[k]
				f(on)
				if before~=M.on[k] then
					local action=DOCK_ACTION_BY_ID[k]
					markFPSActivity(action and action.label or ("Movimento "..tostring(k)),M.on[k] and "ativado" or "desativado")
				end
			end
			refresh()
		end
		function M.toggle(k) M.set(k,not M.on[k]) end
		function M.resetAll()
			for _,k in ipairs(KEYS) do if M.on[k] then S[k](false); markFPSActivity("Movimento "..k,"desativado") end end
			say("Tudo desligado")
	end
	function M.cleanup()
		pcall(M.resetAll)
		pcall(releaseUppercutKey)
		
		pcall(function() lockBtn:Destroy() end)
	end

	                                
	local function flatDir(v)
		local f=Vector3.new(v.X,0,v.Z)
		return f.Magnitude>.01 and f.Unit or Vector3.zero
	end
	local function keyMove(cf)
		local v=Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then v+=cf.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then v-=cf.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then v+=cf.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then v-=cf.RightVector end
		return v
	end

	connect(RunService.Heartbeat,function(dt)
		local c,h,r=getChar()
		if not (h and r) then return end
		local cam=Workspace.CurrentCamera
		if M.on.grav and Workspace.Gravity~=config.gravVal then Workspace.Gravity=config.gravVal end
		if M.on.jump then
			if orig.jp==nil then orig.jp=h.JumpPower; orig.ujp=h.UseJumpPower end
			if not h.UseJumpPower or h.JumpPower~=config.jumpVal then h.UseJumpPower=true; h.JumpPower=config.jumpVal end
		end
			if M.on.fly and cam then
				if orig.flyHumanoid~=h then orig.flyHumanoid=h; orig.flyPlatformStand=h.PlatformStand end
				h.PlatformStand=true
			local md=h.MoveDirection
			local look=cam.CFrame.LookVector
			local flat=flatDir(look)
			local dir=Vector3.zero
			if md.Magnitude>.01 then
				local fwd=flat.Magnitude>0 and md:Dot(flat) or 0
				dir=md+Vector3.new(0,look.Y*fwd,0)
			end
			if dir.Magnitude>1 then dir=dir.Unit end
			local pos=r.Position+dir*config.flyVal*dt
			if flat.Magnitude>0 then r.CFrame=CFrame.lookAt(pos,pos+flat)
			else r.CFrame=CFrame.new(pos)*(r.CFrame-r.CFrame.Position) end
			r.AssemblyLinearVelocity=Vector3.zero; r.AssemblyAngularVelocity=Vector3.zero
		elseif M.on.speed then
			local dir=Vector3.zero
			local m=config.speedMode
			if m==1 then dir=h.MoveDirection
			elseif cam then
				dir=flatDir(m==2 and keyMove(cam.CFrame) or cam.CFrame.LookVector)
			end
			if dir.Magnitude>.01 then r.CFrame=r.CFrame+dir*config.speedVal*dt end
		end

		if M.on.antifling and not M.on.fly then
			                                                                
			local v=r.AssemblyLinearVelocity
			if r.AssemblyAngularVelocity.Magnitude>40 then r.AssemblyAngularVelocity=Vector3.zero end
			if afLast then
				local dh=Vector3.new(v.X-afLast.X,0,v.Z-afLast.Z)
				if dh.Magnitude>100 or v.Magnitude>600 then
					r.AssemblyLinearVelocity=Vector3.new(afLast.X,math.clamp(v.Y,-200,200),afLast.Z)
					v=r.AssemblyLinearVelocity
				end
			end
			afLast=v
		else
			afLast=nil
		end
		if M.on.antivoid then
			local limit=Workspace.FallenPartsDestroyHeight
			if h.FloorMaterial~=Enum.Material.Air and r.Position.Y>limit+150 then
				lastSafe=r.CFrame
			elseif lastSafe and r.Position.Y<limit+100 then
				r.CFrame=lastSafe+Vector3.new(0,5,0); r.AssemblyLinearVelocity=Vector3.zero
				say("Anti-void: voltou ao último chão")
			end
		end
			acc+=dt
			if acc>=.5 then
				acc=0
				if M.on.esp or M.on.espAll then
					for p,e in pairs(esp) do
					if e.head and e.head.Parent then
						e.label.Text=string.format("%s [%dm]",p.DisplayName,math.floor((e.head.Position-r.Position).Magnitude))
					end
				end
			end
		end
	end)

	connect(RunService.RenderStepped,function()
		if M.on.fov then
			local cam=Workspace.CurrentCamera
			if cam then cam.FieldOfView=config.fovVal end
		end
	end)

	connect(RunService.Stepped,function()
		if not M.on.noclip then return end
		local c=player.Character
		if not c then return end
		for _,p in ipairs(c:GetDescendants()) do
				if p:IsA("BasePart") and p.CanCollide then
					if not ncSet[p] then ncSet[p]={original=p.CanCollide,applied=false} end
					p.CanCollide=false
				end
		end
	end)

	connect(RunService.Stepped,function()
		if not M.on.antifling then return end
		afFrame+=1
		if afFrame%2~=0 then return end
		if afFrame%600==0 then
			for d in pairs(afSet) do if not d.Parent then afSet[d]=nil end end
		end
		for _,p in ipairs(Players:GetPlayers()) do
			if p~=player and p.Character then
				for _,d in ipairs(p.Character:GetDescendants()) do
						if d:IsA("BasePart") and d.CanCollide then
							if not afSet[d] then afSet[d]={original=d.CanCollide,applied=false} end
							d.CanCollide=false
						end
				end
			end
		end
	end)

	connect(UserInputService.JumpRequest,function()
		if M.on.ijump then
			local _,h=getChar()
			if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
		end
	end)

	local function tpRay(ray)
		local c,_,r=getChar()
		if not r then return end
		rayP.FilterDescendantsInstances={c}
		local hit=Workspace:Raycast(ray.Origin,ray.Direction*3000,rayP)
		if hit then r.CFrame=CFrame.new(hit.Position+Vector3.new(0,4,0)) end
	end
	connect(UserInputService.TouchTapInWorld,function(pos,processed)
		local cam=Workspace.CurrentCamera
		if M.on.ctp and not processed and cam then tpRay(cam:ScreenPointToRay(pos.X,pos.Y)) end
	end)
	connect(UserInputService.InputBegan,function(i,processed)
		if M.on.ctp and not processed and i.UserInputType==Enum.UserInputType.MouseButton1
			and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			local cam=Workspace.CurrentCamera
			local m=UserInputService:GetMouseLocation()
			if cam then tpRay(cam:ViewportPointToRay(m.X,m.Y)) end
		end
	end)

	connect(player.CharacterAdded,function(c)
		orig.anch=nil; orig.jp=nil; orig.ujp=nil; lastSafe=nil
		task.spawn(function()
			local h=c:WaitForChild("Humanoid",10)
			local r=c:WaitForChild("HumanoidRootPart",10)
			if not h or not r then return end
			task.wait(.2)
			if M.on.shiftlock then applyShift(true) end
			if M.on.spec then M.on.spec=false; refresh() end
		end)
	end)

	connect(Players.PlayerAdded,function() M.refreshPlayers(); refresh() end)
	connect(Players.PlayerRemoving,function(p)
		if M.on.spec and M.list[M.idx]==p then S.spec(false) end
		task.defer(function() M.refreshPlayers(); refresh() end)
	end)
	M.refreshPlayers()
	return M
end)()

                                                                    
local SV=(function()
	local H={on={auto=false,arejoin=false,autohub=false},msg="Pronto",ramMsg="",scanMsg="",busy=false,junkActive=false,autoInterval=60}
		local junkState={active=false,token=0,snapshot=setmetatable({},{__mode="k"})}
	local TeleportService=game:GetService("TeleportService")
		local startClock=os.clock()
	local arConn
	local autoToken=0
	

	local function refresh() if updateUI then updateUI() end end
	local function say(t) H.msg=t; refresh() end
	local function clip(t)
		local f=setclipboard or toclipboard or (syn and syn.write_clipboard)
		if not f then return false end
		return (pcall(f,t))
	end
	local function ramMB()
		local ok,v=pcall(function() return Stats:GetTotalMemoryUsageMb() end)
		return ok and v or 0
	end
	local function st(k)
		local ok,v=pcall(function() return Stats[k] end)
		return (ok and tonumber(v)) or 0
	end
	local function fmtTime(sec)
		sec=math.max(0,math.floor(sec))
		return string.format("%02d:%02d:%02d",sec//3600,(sec%3600)//60,sec%60)
	end
	local function myRoot()
		local c=player.Character
		return c and c:FindFirstChild("HumanoidRootPart")
	end

	                          
	function H.info()
local ping=0
pcall(function() ping=player:GetNetworkPing()*1000 end)
local stype="Público"
if game.PrivateServerId~="" then stype=(game.PrivateServerOwnerId==0) and "Reservado" or "Privado" end
return string.format(
"Jogadores: %d/%d   •   Ping: %d ms\nUptime do server: %s   •   Sessão: %s\nRede: ↓ %.1f  ↑ %.1f KB/s   •   RAM: %d MB\nInstâncias: %d   •   Partes: %d\nTipo: %s   •   Streaming: %s",
#Players:GetPlayers(),Players.MaxPlayers,math.floor(ping+.5),
fmtTime(Workspace.DistributedGameTime),fmtTime(os.clock()-startClock),
st("DataReceiveKbps"),st("DataSendKbps"),math.floor(ramMB()),
math.floor(st("InstanceCount")),math.floor(st("PrimitivesCount")),
stype,Workspace.StreamingEnabled and "ON" or "OFF")
end
local function httpGet(url)
		local req=(syn and syn.request) or request or http_request
		if req then
			local ok,r=pcall(req,{Url=url,Method="GET"})
			if ok and type(r)=="table" and r.Body then return r.Body end
		end
		local ok,body=pcall(function() return game:HttpGet(url) end)
		if ok then return body end
	end
		function H.hop(order,random)
			if H.busy then return end
			markFPSActivity("SERVER HOP","solicitado")
			H.busy=true; say("Buscando servidores...")
		task.spawn(function()
			local url=string.format("https://games.roblox.com/v1/games/%s/servers/Public?sortOrder=%s&limit=100",tostring(game.PlaceId),order)
			local body=httpGet(url)
			local ok,d=false,nil
			if body then ok,d=pcall(function() return HttpService:JSONDecode(body) end) end
			H.busy=false
			if not ok or type(d)~="table" or type(d.data)~="table" then say("✗ Falha ao listar servidores (HTTP/limite)"); return end
				local c={}
				for _,sv in ipairs(d.data) do
					if sv.id~=game.JobId and type(sv.playing)=="number" and type(sv.maxPlayers)=="number" and sv.playing<sv.maxPlayers then c[#c+1]=sv end
			end
			if #c==0 then say("✗ Nenhum servidor disponível"); return end
			local pick
			if random then
				pick=c[math.random(#c)]
			else
				table.sort(c,function(a,b)
					if a.playing==b.playing then return a.maxPlayers>b.maxPlayers end
					return a.playing<b.playing
				end)
				pick=c[1]
			end
			say(string.format("Indo para servidor %d/%d...",pick.playing,pick.maxPlayers))
			pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId,pick.id,player) end)
		end)
	end
		function H.rejoinSame()
			markFPSActivity("REENTRADA NO MESMO SERVIDOR","executada")
			say("Reentrando no mesmo servidor...")
		pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId,game.JobId,player) end)
	end

	                        
		function H.cleanRam()
			if H.busy then return end
			markFPSActivity("LIMPEZA RAM","iniciada")
			H.busy=true
		local before=ramMB()
		H.ramMsg="Limpando RAM..."; refresh()
		task.spawn(function()
			pcall(collectgarbage,"collect"); pcall(collectgarbage)
			task.wait(1.2)
			local after=ramMB()
			local lua=0
			pcall(function() lua=collectgarbage("count")/1024 end)
			H.ramMsg=string.format("RAM %d → %d MB (%+d) • Lua %.1f MB",math.floor(before),math.floor(after),math.floor(after-before),lua)
			H.busy=false; refresh()
		end)
	end
	local CLEANABLE_EFFECTS={ParticleEmitter=true,Trail=true,Beam=true,Smoke=true,Fire=true,Sparkles=true}
	local function restoreJunk()
		junkState.token+=1
		local restored=0
		for obj,rec in pairs(junkState.snapshot) do
			if obj.Parent then
				pcall(function()
					if obj[rec.prop]==rec.applied then
						obj[rec.prop]=rec.original
						restored+=1
					end
				end)
			end
		end
		table.clear(junkState.snapshot)
		junkState.active=false; H.junkActive=false; H.busy=false
		H.ramMsg=string.format("Efeitos restaurados: %d • nenhum objeto destruído",restored)
		refresh()
		end
		function H.cleanJunk()
			if H.busy then return end
			if junkState.active then markFPSActivity("LIMPEZA DE EFEITOS","restauração executada"); restoreJunk(); return end
			markFPSActivity("LIMPEZA DE EFEITOS","desativação temporária iniciada")
			H.busy=true; H.ramMsg="Desativando efeitos reversivelmente..."; refresh()
		junkState.snapshot=setmetatable({},{__mode="k"})
		local snapshot=junkState.snapshot
		junkState.token+=1
		local token=junkState.token
		junkState.active=true; H.junkActive=true
		task.spawn(function()
			local n,i=0,0
			local ok=pcall(function()
				for _,d in ipairs(Workspace:GetDescendants()) do
					if token~=junkState.token or not running then break end
					i+=1
					if CLEANABLE_EFFECTS[d.ClassName] and d.Enabled then
						snapshot[d]={prop="Enabled",original=true,applied=false}
						local wrote=pcall(function() d.Enabled=false end)
						local readOk,after=pcall(function() return d.Enabled end)
						if wrote and readOk and after==false then
							n+=1
						else
							snapshot[d]=nil
						end
					end
					if i%800==0 then task.wait() end
				end
			end)
			H.busy=false
			if not ok then
				restoreJunk()
				H.ramMsg="Falha ao limpar; alterações revertidas quando possível"
				refresh()
				return
			end
			if token~=junkState.token then return end
			if not running then restoreJunk(); return end
			if n==0 then
				table.clear(snapshot); junkState.active=false; H.junkActive=false
				H.ramMsg="Nenhum efeito ativo elegível encontrado"
			else
				H.ramMsg=string.format("Efeitos desativados temporariamente: %d • toque para restaurar",n)
			end
			refresh()
		end)
	end
	local function setAuto(on)
H.on.auto=on; autoToken+=1
local tok=autoToken
H.autoInterval=math.clamp(math.floor(config.autoCleanInterval),10,600)
if on then
task.spawn(function()
			while running and H.on.auto and tok==autoToken do
				task.wait(H.autoInterval)
				if running and H.on.auto and tok==autoToken then
					pcall(collectgarbage,"collect")
					markFPSActivity("LIMPEZA AUTOMÁTICA","coleta executada; intervalo "..tostring(H.autoInterval).." s")
				end
end
end)
end
end
function H.setAutoInterval(seconds)
local value=tonumber(seconds)
if not value then return false end
			config.autoCleanInterval=math.clamp(math.floor(value+.5),10,600)
			H.autoInterval=config.autoCleanInterval
			if H.on.auto then setAuto(true) end
			markFPSActivity("INTERVALO DA LIMPEZA AUTOMÁTICA",tostring(H.autoInterval).." s")
			say(string.format("Coleta automática definida para %d s",H.autoInterval))
return true
end
		function H.scan()
			if H.busy then return end
			markFPSActivity("SCANNER DO JOGO","executado")
			H.busy=true; H.scanMsg="Escaneando..."; refresh()
		task.spawn(function()
			local counts,total,parts={},0,0
			for i,d in ipairs(game:GetDescendants()) do
				total+=1
				local cn=d.ClassName
				counts[cn]=(counts[cn] or 0)+1
				if d:IsA("BasePart") then parts+=1 end
				if i%1500==0 then task.wait() end
			end
			local top={}
			for k,v in pairs(counts) do top[#top+1]={k,v} end
			table.sort(top,function(a,b) return a[2]>b[2] end)
			local tt={}
			for i=1,math.min(5,#top) do tt[#tt+1]=top[i][1].." "..top[i][2] end
			local function c(k) return counts[k] or 0 end
			H.scanMsg=string.format("Total: %d • Partes: %d\nRemoteEvents: %d • RemoteFunctions: %d\nScripts: %d • Locais: %d • Módulos: %d\nTop: %s",
				total,parts,c("RemoteEvent"),c("RemoteFunction"),c("Script"),c("LocalScript"),c("ModuleScript"),table.concat(tt,", "))
			H.busy=false; refresh()
		end)
	end

	                              
		local function setArejoin(on)
			H.on.arejoin=on
			if arConn then arConn:Disconnect(); arConn=nil end
			if on then
				arConn=GuiService.ErrorMessageChanged:Connect(function(msg)
					local lower=type(msg)=="string" and string.lower(msg) or ""
					local looksDisconnected=lower:find("disconnect",1,true) or lower:find("connection",1,true)
						or lower:find("error code 277",1,true) or lower:find("error code 279",1,true)
					if not looksDisconnected then return end
					task.delay(2,function()
						if not running or not H.on.arejoin or not player.Parent then return end
						local current=""
						pcall(function() current=GuiService.ErrorMessage end)
						if current==msg then
							say("Desconexão confirmada: tentando reentrar...")
							pcall(function() TeleportService:Teleport(game.PlaceId,player) end)
						end
					end)
				end)
			end
		end

	                        
	function H.inspect()
		local p=MV.list[MV.idx]
		if not p then return "Nenhum jogador selecionado." end
		local c=p.Character
		local h=c and c:FindFirstChildOfClass("Humanoid")
		local r=c and c:FindFirstChild("HumanoidRootPart")
		local mr=myRoot()
		local dist=(r and mr) and (math.floor((r.Position-mr.Position).Magnitude).." studs") or "—"
		local tool=c and c:FindFirstChildOfClass("Tool")
		return string.format("%s (@%s)\nID: %s • Conta: %d dias\nTime: %s • Vida: %s\nDistância: %s • Item: %s",
			p.DisplayName,p.Name,tostring(p.UserId),p.AccountAge,p.Team and p.Team.Name or "—",
			h and (math.floor(h.Health).."/"..math.floor(h.MaxHealth)) or "—",dist,tool and tool.Name or "—")
	end
		function H.tpXYZ(text)
			local n={}
			for token in (tostring(text)..","):gmatch("(.-),") do
				token=token:match("^%s*(.-)%s*$")
				local value=tonumber(token)
				if token=="" or not finiteNumber(value) then n={}; break end
				n[#n+1]=value
			end
			local r=myRoot()
			if #n~=3 or not r then say("✗ Use três números: x, y, z"); return end
			r.CFrame=CFrame.new(n[1],n[2],n[3])
			markFPSActivity("TELEPORTE POR COORDENADAS","executado")
			say(string.format("✓ Teleportado para %.2f, %.2f, %.2f",n[1],n[2],n[3]))
		end
	function H.copyPos()
local r=myRoot()
if not r then say("✗ Sem personagem"); return end
local p=r.Position
say(clip(string.format("%.1f, %.1f, %.1f",p.X,p.Y,p.Z)) and "✓ Posição copiada" or "✗ setclipboard indisponível")
end
function H.copyFPSReport(text)
return clip(text)
end
local function setAutoHub(on)
			if on then
				if type(writefile)~="function" or type(readfile)~="function" then
					H.on.autohub=false; config.autoReconnect=false
					say("✗ AutoHub exige readfile/writefile")
					return
				end
				config.autoReconnect=true
				if not saveCfgFile() then
					config.autoReconnect=false
					say("✗ Falha ao salvar/verificar a configuração do AutoHub")
					return
				end
				local ok,msg=queueHub()
				if not ok then
					H.on.autohub=false; config.autoReconnect=false
					saveCfgFile()
					say("✗ "..msg)
					return
				end
				H.on.autohub=true
				say("✓ "..msg)
else
H.on.autohub=false; config.autoReconnect=false
			saveCfgFile()
			say("Auto-hub desligado")
		end
		if persist then persist() end
	end
	local T={auto=setAuto,arejoin=setArejoin,autohub=setAutoHub}
		function H.toggle(k)
			local f=T[k]
			if f then
				local before=H.on[k]
				f(not H.on[k])
				if before~=H.on[k] then markFPSActivity("Servidor/limpeza "..k,H.on[k] and "ativado" or "desativado") end
			end
			refresh()
		end
	function H.setAutoHub(on) setAutoHub(on==true) end
		function H.resetAll()
			for k,v in pairs(H.on) do if v and k~="autohub" then T[k](false); markFPSActivity("Servidor/limpeza "..k,"desativado") end end
		setAutoHub(false)
		if junkState.active then restoreJunk() end
	end
	function H.cleanup() pcall(H.resetAll) end
	return H
end)()

            
                                                                                                     
local hubScale,settings,clampHub,updateStats
local function buildUI()
local inset=GuiService:GetGuiInset()
local PAGE_H=312
local SETTINGS_H=36+PAGE_H+4

local hub=Instance.new("Frame")
hub.Name="Hub"; hub.Position=UDim2.fromOffset(config.hubX,config.hubY)
hub.Size=UDim2.fromOffset(300,40+SETTINGS_H+46); hub.BackgroundTransparency=1
hub.ZIndex=10; hub.Parent=gui
hubScale=Instance.new("UIScale"); hubScale.Parent=hub

local function box(parent,y,h,trans)
	local f=Instance.new("Frame")
	f.Position=UDim2.fromOffset(0,y); f.Size=UDim2.fromOffset(300,h)
	f.BackgroundColor3=DARK; f.BackgroundTransparency=trans or .2; f:SetAttribute("MiraThemeRole","surface")
	f.BorderSizePixel=0; f.Parent=parent
	local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,12); c.Parent=f
	return f
end

local dragStrip=box(hub,0,22,.05)
dragStrip.BackgroundColor3=STRIP
local dragLabel=Instance.new("TextLabel")
dragLabel.Size=UDim2.new(1,0,1,0); dragLabel.BackgroundTransparency=1
dragLabel.Font=Enum.Font.GothamBold; dragLabel.TextSize=11; dragLabel.TextColor3=WHITE
dragLabel.Text="⠿ MIRALAB 3.2 • ARRASTE"; dragLabel.Parent=dragStrip

local topBar=box(hub,0,40,.15)
                                                                                         
settings=Instance.new("Frame")
settings.Size=UDim2.fromOffset(300,SETTINGS_H); settings.BackgroundColor3=DARK
settings.BackgroundTransparency=.15; settings.BorderSizePixel=0; settings.Parent=hub
settings.ClipsDescendants=true; settings:SetAttribute("MiraThemeRole","surface")
local sc=Instance.new("UICorner"); sc.CornerRadius=UDim.new(0,12); sc.Parent=settings

local resize=Instance.new("TextButton")
resize.Size=UDim2.fromOffset(22,22); resize.Position=UDim2.new(1,-22,1,-22)
resize.BackgroundColor3=BLUE; resize.Text="◢"; resize.TextSize=12
resize.TextColor3=WHITE; resize.Font=Enum.Font.GothamBold; resize.ZIndex=12; resize.Parent=settings
resize:SetAttribute("MiraThemeRole","accent"); UIFX.press(resize)
local rc=Instance.new("UICorner"); rc.CornerRadius=UDim.new(0,6); rc.Parent=resize

local function btn(parent,text,x,y,w,h,size)
	local b=Instance.new("TextButton")
	b.Position=UDim2.fromOffset(x,y); b.Size=UDim2.fromOffset(w,h)
	b.BackgroundColor3=DARK; b.TextColor3=UITheme.text; b.Text=text
	b.TextSize=size or 11; b.Font=Enum.Font.GothamBold
	b.AutoButtonColor=false; b:SetAttribute("MiraThemeRole","button"); b.Parent=parent
	local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,8); c.Parent=b
	local s=Instance.new("UIStroke"); s.Color=UITheme.border; s.Transparency=.68; s.Thickness=1; s:SetAttribute("MiraThemeRole","border"); s.Parent=b
	UIFX.press(b)
	return b
end
local function lbl(parent,text,x,y,w,h,align,size)
	local l=Instance.new("TextLabel")
	l.Position=UDim2.fromOffset(x,y); l.Size=UDim2.fromOffset(w,h)
	l.BackgroundTransparency=1; l.Font=UITheme.font or Enum.Font.GothamBold; l.TextSize=size or 11
	l.TextXAlignment=align or Enum.TextXAlignment.Left; l.TextColor3=UITheme.text; l:SetAttribute("MiraThemeRole","text")
	l.TextStrokeTransparency=.6; l.TextWrapped=true; l.Text=text; l.Parent=parent
	return l
end
local function stepper(parent,y,text)
	local d=btn(parent,"−",8,y,34,26,14)
	local l=lbl(parent,text,46,y,208,26,Enum.TextXAlignment.Center,11)
	local u=btn(parent,"+",258,y,34,26,14)
	return d,l,u
end

local hubBtn=btn(topBar,"HUB",6,6,52,28)
local compactBtn=btn(topBar,"▣",62,6,28,28,13)
local fpsLabel=lbl(topBar,"FPS --",94,6,56,28,nil,12)
local pingLabel=lbl(topBar,"--±--",152,6,76,28,Enum.TextXAlignment.Center,12)
local ramLabel=lbl(topBar,"--MB",230,6,64,28,Enum.TextXAlignment.Right,12)

              
local TAB_NAMES={"MIRA","GFX","SERVER","EXTRA","PLAYER","TOOLS"}
local tabBtns,pages={},{}
local TAB_PITCH=54
local tabShown=0
local tabScroll=Instance.new("ScrollingFrame")
tabScroll.Position=UDim2.fromOffset(4,5); tabScroll.Size=UDim2.fromOffset(292,28)
tabScroll.BackgroundTransparency=1; tabScroll.BorderSizePixel=0; tabScroll.ScrollBarThickness=0
tabScroll.CanvasSize=UDim2.fromOffset(#TAB_NAMES*TAB_PITCH,0)
tabScroll.ScrollingDirection=Enum.ScrollingDirection.X; tabScroll.Parent=settings
for i=1,#TAB_NAMES do
	tabBtns[i]=btn(tabScroll,TAB_NAMES[i],(i-1)*TAB_PITCH,1,50,26,9)
		local f
			if i==2 or i==3 or i==4 or i==5 or i==6 then
				f=Instance.new("ScrollingFrame")
				f.CanvasSize=UDim2.fromOffset(0,i==2 and 350 or (i==3 and 700 or (i==4 and 284 or (i==5 and 810 or 552))))
			f.ScrollBarThickness=3; f.BorderSizePixel=0; f.ScrollingDirection=Enum.ScrollingDirection.Y
		else
			f=Instance.new("Frame")
	end
	f.Name="Page"..i; f.Position=UDim2.fromOffset(0,36); f.Size=UDim2.fromOffset(300,PAGE_H)
	f.BackgroundTransparency=1; f.ClipsDescendants=true; f.Parent=settings
	pages[i]=f
end
local P1,P2,P3,P5,P6,P7=pages[1],pages[2],pages[3],pages[4],pages[5],pages[6]
	                                                                                                              
local P4s=P3
P3=Instance.new("Frame")
P3.Name="SisBox"; P3.BackgroundTransparency=1; P3.Position=UDim2.fromOffset(0,268)
P3.Size=UDim2.fromOffset(300,408); P3.Parent=P4s

           
local prevBtn=btn(P1,"◀",8,0,34,28,12)
local styleName=lbl(P1,"",46,0,208,28,Enum.TextXAlignment.Center,12)
local nextBtn=btn(P1,"▶",258,0,34,28,12)

local previewBox=Instance.new("Frame")
previewBox.Position=UDim2.fromOffset(8,32); previewBox.Size=UDim2.fromOffset(284,66)
previewBox.BackgroundColor3=Color3.fromRGB(8,11,20); previewBox.BorderSizePixel=0
previewBox.ClipsDescendants=true; previewBox.Parent=P1
local pbc=Instance.new("UICorner"); pbc.CornerRadius=UDim.new(0,9); pbc.Parent=previewBox
local pbs=Instance.new("UIStroke"); pbs.Color=WHITE; pbs.Transparency=.85; pbs.Parent=previewBox
previewParent=Instance.new("Frame")
previewParent.AnchorPoint=Vector2.new(.5,.5); previewParent.Position=UDim2.fromScale(.5,.5)
previewParent.Size=UDim2.fromOffset(0,0); previewParent.BackgroundTransparency=1
previewParent.Parent=previewBox
lbl(previewBox,"PREVIEW",6,4,80,12,nil,9).TextColor3=Color3.fromRGB(110,125,165)

local colorBtn=btn(P1,"COR",8,102,92,26,10)
local targetBtn=btn(P1,"ALVO",104,102,92,26,10)
local visBtn=btn(P1,"ON",200,102,92,26)
local interBtn=btn(P1,"INTER.",8,132,92,26,10)
local animBtn=btn(P1,"ANIM",104,132,92,26,10)
local dotBtn=btn(P1,"PONTO",200,132,92,26,10)
local sizeDown,sizeLabel,sizeUp=stepper(P1,162,"")
local alphaDown,alphaLabel,alphaUp=stepper(P1,192,"")
local gapDown,gapLabel,gapUp=stepper(P1,222,"")
local outlineBtn=btn(P1,"BORDA",8,252,92,26,10)
local rainbowBtn=btn(P1,"RGB",104,252,92,26,10)
local presetBtn=btn(P1,"PRESET",200,252,92,26,10)

                                  
lbl(P2,"PERFIL GRÁFICO",8,0,200,14,nil,11)
local profPrev=btn(P2,"◀",8,16,34,30,12)
local profName=btn(P2,"",46,16,208,30,12)
local profNext=btn(P2,"▶",258,16,34,30,12)
profName.AutoButtonColor=false
local profDesc=lbl(P2,"",8,48,284,28,nil,10)
profDesc.TextColor3=Color3.fromRGB(170,180,210)
	local qDown,qLabel,qUp=stepper(P2,80,"")
	local savedQBtn=btn(P2,"SALVAR QUAL.",8,110,140,26,10)
	local autoBtn=btn(P2,"AUTO-PERFIL",152,110,140,26,10)
	local ecoBtn=btn(P2,"ECONOMIA",8,140,284,26,10)

	lbl(P2,"CORREÇÃO DE COR",8,170,200,12,nil,10)
	local gradePrev=btn(P2,"◀",8,186,34,26,12)
	local gradeName=btn(P2,"Nenhuma",46,186,208,26,11)
	local gradeNext=btn(P2,"▶",258,186,34,26,12)
	gradeName.AutoButtonColor=false

	local alVac=btn(P2,"VACUUM",8,220,140,26,10)
	local gfxInfo=lbl(P2,"",152,220,140,26,nil,9)
	gfxInfo.TextColor3=Color3.fromRGB(170,180,210)
	local tTextures=btn(P2,"",8,282,284,26,10)
	local tTexturesSw=UIFX.switch(tTextures,"TEXTURAS DE PLÁSTICO")
	local tIYAntiLag=btn(P2,"",8,312,284,26,10)
	local tIYAntiLagSw=UIFX.switch(tIYAntiLag,"ANTI-LAG DO YIELD")

                                 
local editBtn=btn(P3,"MOVER",8,0,92,28)
local compactBtn2=btn(P3,"COMPACTO",104,0,92,28)
local resetBtn=btn(P3,"RESET POS",200,0,92,28)
local netBtn=btn(P3,"MODO REDE",8,32,140,28,10)
local saveLabel=lbl(P3,"local",152,32,140,28,Enum.TextXAlignment.Right,11)
local statsLabel=lbl(P3,"",8,66,284,80,nil,10)
statsLabel.TextColor3=Color3.fromRGB(190,200,225)
statsLabel.TextYAlignment=Enum.TextYAlignment.Top
local resetAllBtn=btn(P3,"RESTAURAR PADRÕES",8,150,284,26,10)
local fpsABBtn=btn(P3,"MEDIR A (ANTES)",8,182,284,26,9)
local fpsABInfo=lbl(P3,"A/B: ~20 s por etapa. Mantenha cena/câmera iguais e mude só 1 opção. Ping separado quando confiável; resultado observacional.",8,211,284,54,nil,8)
fpsABInfo.TextColor3=Color3.fromRGB(150,162,192)
fpsABInfo.TextYAlignment=Enum.TextYAlignment.Top
fpsABInfo.TextSize=8

	                          
local fpsBars,fpsHist,fpsSamples={},{},{}
local fpsEvents={}
markFPSActivity=function(name,detail)
	fpsEvents[#fpsEvents+1]={time=os.clock(),name=tostring(name or "Ação"),detail=tostring(detail or "")}
		if #fpsEvents>120 then table.remove(fpsEvents,1) end
	end
	local fpsAB={phase="idle",duration=20,stageSamples={},resultA=nil,resultB=nil,lastError=nil}
	local function roundAB(value)
		return math.floor(value+.5)
	end
	local function medianSorted(values)
		local n=#values
		if n==0 then return nil end
		if n%2==1 then return values[math.floor(n/2)+1] end
		local mid=math.floor(n/2)
		return (values[mid]+values[mid+1])/2
	end
	local function summarizeABWindow(samples,elapsed)
		local fpsValues,pingValues={},{}
		for _,sample in ipairs(samples) do
			if type(sample.fps)=="number" and sample.fps>=0 then fpsValues[#fpsValues+1]=sample.fps end
			if type(sample.ping)=="number" and sample.ping>=0 and sample.ping<=5000 then pingValues[#pingValues+1]=sample.ping end
		end
		if #fpsValues<8 then return nil end
		table.sort(fpsValues)
		table.sort(pingValues)
		local pingMedian
		if #pingValues>=math.max(8,math.ceil(#fpsValues*.6)) then pingMedian=medianSorted(pingValues) end
		return {
			median=medianSorted(fpsValues),
			p10=fpsValues[math.max(1,math.ceil(#fpsValues*.1))],
			minimum=fpsValues[1],
			count=#fpsValues,
			pingMedian=pingMedian,
			pingCount=#pingValues,
			elapsed=elapsed
		}
	end
	local function formatABCompact(tag,result)
		return string.format("%s: med %d • P10 %d • mín %d FPS",tag,roundAB(result.median),roundAB(result.p10),roundAB(result.minimum))
	end
	local function formatABReport(tag,result)
		return string.format("%s: mediana %d FPS; P10 (10º percentil) %d FPS; mínimo %d FPS; n=%d; janela %.1f s.",tag,roundAB(result.median),roundAB(result.p10),roundAB(result.minimum),result.count,result.elapsed)
	end
	local function refreshFPSABInfo()
		local phase=fpsAB.phase
		fpsABBtn.Active=true
		if phase=="idle" then
			fpsABBtn.Text=fpsAB.lastError and "REPETIR A" or "MEDIR A (ANTES)"
			fpsABInfo.Text="A/B: ~20 s por etapa. Mantenha cena/câmera iguais e mude só 1 opção. P10 = faixa baixa; ping separado se confiável. Observacional, não prova causa."..(fpsAB.lastError and ("\n"..fpsAB.lastError) or "")
		elseif phase=="a_wait" then
			fpsABBtn.Text="A: INICIANDO..."; fpsABBtn.Active=false
			fpsABInfo.Text="A começa na próxima amostra. Mantenha a cena e a câmera estáveis."
		elseif phase=="a_measure" or phase=="b_measure" then
			local remaining=math.max(0,math.ceil(fpsAB.duration-(os.clock()-fpsAB.stageStart)))
			local stage=phase=="a_measure" and "A" or "B"
			fpsABBtn.Text=stage..": MEDINDO"; fpsABBtn.Active=false
			fpsABInfo.Text=string.format("%s: ~%d s restantes • %d amostras. Mantenha cena/câmera estáveis.",stage,remaining,#fpsAB.stageSamples)
		elseif phase=="await_b" then
			fpsABBtn.Text=fpsAB.lastError and "REPETIR B" or "MEDIR B (DEPOIS)"
			fpsABInfo.Text=formatABCompact("A",fpsAB.resultA).."\n"..(fpsAB.lastError or "Altere só 1 opção; mantenha a mesma cena/câmera e toque para medir B.")
		elseif phase=="b_wait" then
			fpsABBtn.Text="B: INICIANDO..."; fpsABBtn.Active=false
			fpsABInfo.Text="B começa na próxima amostra. Mantenha a opção alterada e a mesma cena/câmera."
		elseif phase=="complete" then
			fpsABBtn.Text="NOVA COMPARAÇÃO"
			local a,b=fpsAB.resultA,fpsAB.resultB
			local lines={formatABCompact("A",a),formatABCompact("B",b),string.format("Δ B−A: med %+d • P10 %+d FPS",roundAB(b.median-a.median),roundAB(b.p10-a.p10))}
			if a.pingMedian and b.pingMedian then
				lines[#lines+1]=string.format("Ping separado: A %d → B %d ms",roundAB(a.pingMedian),roundAB(b.pingMedian))
			else
				lines[#lines+1]="Ping separado: leituras insuficientes."
			end
			lines[#lines+1]="Observacional; não prova causa."
			fpsABInfo.Text=table.concat(lines,"\n")
		end
	end
	local function startABStage()
		if fpsAB.phase=="idle" or fpsAB.phase=="complete" then
			fpsAB.resultA=nil; fpsAB.resultB=nil; fpsAB.lastError=nil; fpsAB.phase="a_wait"
		elseif fpsAB.phase=="await_b" then
			fpsAB.resultB=nil; fpsAB.lastError=nil; fpsAB.phase="b_wait"
		else
			return
		end
		fpsAB.stageSamples={}; fpsAB.stageStart=nil
		refreshFPSABInfo()
	end
	local function updateABSample(sampleTime,fps,ping)
		if fpsAB.phase=="a_wait" then
			fpsAB.phase="a_measure"; fpsAB.stageStart=sampleTime; fpsAB.stageSamples={}
			refreshFPSABInfo(); return
		elseif fpsAB.phase=="b_wait" then
			fpsAB.phase="b_measure"; fpsAB.stageStart=sampleTime; fpsAB.stageSamples={}
			refreshFPSABInfo(); return
		end
		if fpsAB.phase~="a_measure" and fpsAB.phase~="b_measure" then return end
		fpsAB.stageSamples[#fpsAB.stageSamples+1]={fps=fps,ping=ping}
		local elapsed=sampleTime-fpsAB.stageStart
		if elapsed>=fpsAB.duration then
			local result=summarizeABWindow(fpsAB.stageSamples,elapsed)
			if not result then
				fpsAB.lastError="Poucas amostras de FPS; toque para repetir esta etapa."
				if fpsAB.phase=="a_measure" then
					fpsAB.resultA=nil; fpsAB.resultB=nil; fpsAB.phase="idle"
				else
					fpsAB.resultB=nil; fpsAB.phase="await_b"
				end
			elseif fpsAB.phase=="a_measure" then
				fpsAB.resultA=result; fpsAB.lastError=nil; fpsAB.phase="await_b"
			else
				fpsAB.resultB=result; fpsAB.lastError=nil; fpsAB.phase="complete"
			end
		end
		refreshFPSABInfo()
	end
	refreshFPSABInfo()
	do
		local l=lbl(P3,"FPS (últimos ~20s)",8,266,200,11,nil,9)
		l.TextColor3=Color3.fromRGB(130,142,175)
		for i=1,40 do
			local f=Instance.new("Frame")
			f.AnchorPoint=Vector2.new(0,1); f.Position=UDim2.fromOffset(8+(i-1)*7.1,335)
			f.Size=UDim2.fromOffset(5,2); f.BorderSizePixel=0; f.BackgroundColor3=GOOD
			f.Visible=false; f.Parent=P3
			fpsBars[i]=f
		end
	end

	          
local fpsCopyBtn=btn(P3,"COPIAR HISTÓRICO FPS COMPLETO",8,342,284,26,9)
local fpsCopyMsg=lbl(P3,"",8,370,284,30,nil,9)
fpsCopyMsg.TextColor3=UITheme.muted
local X={}
lbl(P5,"ESTILO DO HUB",8,0,200,12,nil,10)
X.themeD,X.themeL,X.themeU=stepper(P5,14,"")
lbl(P5,"OPÇÕES DO HUB",8,46,284,12,nil,10)
X.team=btn(P5,"COR AMIGO",8,60,140,26,10)
X.hp=btn(P5,"ALERTA HP",152,60,140,26,10)
X.rotD,X.rotL,X.rotU=stepper(P5,90,"")
X.alD,X.alL,X.alU=stepper(P5,120,"")
X.saveFile=btn(P5,"SALVAR JSON",8,150,140,28,10)
X.loadFile=btn(P5,"CARREGAR JSON",152,150,140,28,10)
X.fileMsg=lbl(P5,"Arquivo: workspace/CrosshairHub_Config.json",8,182,284,26,nil,9)
X.fileMsg.TextColor3=Color3.fromRGB(130,142,175); X.fileMsg.TextYAlignment=Enum.TextYAlignment.Top
X.info=lbl(P5,"MiraLab 3.2 • Créditos: Cue, Claude e Qwen",8,212,284,24,nil,9)
X.info.TextColor3=Color3.fromRGB(170,180,210); X.info.TextYAlignment=Enum.TextYAlignment.Top

                                                                
local function corner(o,r) local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r); c.Parent=o end
local V={tog={},sl={},drag=nil}
local MODES={"MOVER (joystick/WASD)","CAM + WASD","AUTO (sempre à frente)"}
local function mvToggle(parent,key,text,x,y,w)
	local b=btn(parent,text,x,y,w,26,10)
	V.tog[key]={b=b,t=text,sw=UIFX.switch(b,text)}
	connect(b.Activated,function() MV.toggle(key) end)
	return b
end
mvToggle(P2,"fullbright","LUZ TOTAL",8,252,140); mvToggle(P2,"nofog","SEM NÉVOA",152,252,140)
mvToggle(P1,"shiftlock","SHIFT LOCK",8,282,140)
mvToggle(P5,"uppercut","UPPERCUT",8,242,284)
V.lockTog=btn(P1,"BOTÃO NA TELA",152,282,140,26,10)
local function mvSlider(parent,y,title,min,max,key,fmt)
	local s={}
	local label=lbl(parent,"",8,y,284,12,nil,10)
	local hit=Instance.new("TextButton")
	hit.Text=""; hit.AutoButtonColor=false; hit.BackgroundTransparency=1
	hit.Position=UDim2.fromOffset(8,y+13); hit.Size=UDim2.fromOffset(284,22); hit.Parent=parent
	local track=Instance.new("Frame")
	track.BackgroundColor3=Color3.fromRGB(45,50,64); track.BorderSizePixel=0
	track.Position=UDim2.fromOffset(8,y+21); track.Size=UDim2.fromOffset(284,6); track:SetAttribute("MiraThemeRole","track"); track.Parent=parent
	corner(track,3)
	local fill=Instance.new("Frame")
	fill.BackgroundColor3=GREEN; fill.BorderSizePixel=0; fill.Size=UDim2.fromScale(0,1); fill:SetAttribute("MiraThemeRole","accent"); fill.Parent=track
	corner(fill,3)
	local knob=Instance.new("Frame")
	knob.BackgroundColor3=WHITE; knob.BorderSizePixel=0; knob.AnchorPoint=Vector2.new(.5,.5)
	knob.Size=UDim2.fromOffset(14,14); knob.Position=UDim2.fromScale(0,.5); knob:SetAttribute("MiraThemeRole","switchKnob"); knob.Parent=track
	corner(knob,7)
	function s.refresh()
		local p=(config[key]-min)/(max-min)
		fill.Size=UDim2.fromScale(math.clamp(p,0,1),1)
		knob.Position=UDim2.fromScale(math.clamp(p,0,1),.5)
		label.Text=title..": "..string.format(fmt or "%d",config[key])
	end
	function s.setX(x)
		local w=track.AbsoluteSize.X
		if w<=0 then return end
		local p=math.clamp((x-track.AbsolutePosition.X)/w,0,1)
		config[key]=math.floor(min+p*(max-min)+.5)
		s.refresh()
	end
	connect(hit.InputBegan,function(i)
		if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
			V.drag={s=s,input=i,mouse=(i.UserInputType==Enum.UserInputType.MouseButton1)}
			s.setX(i.Position.X)
		end
	end)
	V.sl[#V.sl+1]=s
	return s
end
connect(UserInputService.InputChanged,function(i)
	local d=V.drag
	if d and (i==d.input or (d.mouse and i.UserInputType==Enum.UserInputType.MouseMovement)) then d.s.setX(i.Position.X) end
end)
connect(UserInputService.InputEnded,function(i)
	local d=V.drag
	if d and (i==d.input or (d.mouse and i.UserInputType==Enum.UserInputType.MouseButton1)) then V.drag=nil; persist() end
end)

                                              
V.tog2={}
local function svToggle(parent,key,text,x,y,w)
	local b=btn(parent,text,x,y,w,26,10)
	V.tog2[key]={b=b,t=text,sw=UIFX.switch(b,text)}
	connect(b.Activated,function() SV.toggle(key) end)
	return b
end
local function secLabel(parent,text,y)
	local l=lbl(parent,text,8,y,284,12,nil,10)
	l.TextColor3=UITheme.muted; l:SetAttribute("MiraThemeRole","muted")
	return l
end
local function infoLabel(parent,x,y,w,h,size)
	local l=lbl(parent,"",x,y,w,h,nil,size or 10)
	l.TextColor3=UITheme.muted; l:SetAttribute("MiraThemeRole","muted"); l.TextYAlignment=Enum.TextYAlignment.Top
	return l
end
secLabel(P4s,"SERVIDOR",0)
V.srv=infoLabel(P4s,8,14,284,104)
V.hop=btn(P4s,"SERVER HOP",8,122,140,26,10)
V.small=btn(P4s,"MENOS CHEIO",152,122,140,26,10)
V.rejoinSame=btn(P4s,"REJOIN",8,152,140,26,10)
svToggle(P4s,"autohub","AUTO-HUB",152,152,140)
svToggle(P4s,"arejoin","AUTO-REJOIN",8,182,140)
V.srvMsg=infoLabel(P4s,152,182,140,26,9)
secLabel(P6,"MOVIMENTO",0)
mvToggle(P6,"speed","SPEED",8,14,92); mvToggle(P6,"fly","FLY",104,14,92); mvToggle(P6,"noclip","NOCLIP",200,14,92)
mvSlider(P6,44,"SPEED (studs/s)",0,200,"speedVal")
V.mode=btn(P6,"",8,82,284,26,10)
mvSlider(P6,110,"VELOCIDADE DO FLY",0,200,"flyVal")
secLabel(P6,"CÂMERA",154)
mvToggle(P6,"zoom","ZOOM LIVRE",8,168,140); mvToggle(P6,"fov","FOV",152,168,140)
mvSlider(P6,198,"FOV (campo de visão)",30,120,"fovVal")
secLabel(P6,"FÍSICA",238)
mvToggle(P6,"jump","PULO",8,252,92); mvToggle(P6,"grav","GRAVIDADE",104,252,92); mvToggle(P6,"ijump","PULO INF.",200,252,92)
mvSlider(P6,282,"FORÇA DO PULO",0,250,"jumpVal")
mvSlider(P6,320,"GRAVIDADE",0,400,"gravVal")
mvToggle(P6,"antifling","ANTI-FLING",8,360,140); mvToggle(P6,"antivoid","ANTI-VOID",152,360,140)
secLabel(P6,"TELEPORTE",394)
mvToggle(P6,"ctp","TP TOQUE",8,408,92)
V.savePos=btn(P6,"SALVAR POS",104,408,92,26,10)
V.goPos=btn(P6,"IR P/ POS",200,408,92,26,10)
secLabel(P6,"JOGADOR",442)
V.pd,V.pl,V.pu=stepper(P6,456,"")
V.go=btn(P6,"IR ATÉ",8,486,92,26,10)
mvToggle(P6,"spec","OBSERVAR",104,486,92)
V.refreshP=btn(P6,"ATUALIZAR",200,486,92,26,10)
mvToggle(P6,"espAll","ESP TODOS",8,516,140); mvToggle(P6,"esp","ESP SELEC.",152,516,140)
V.inspect=infoLabel(P6,8,546,284,50)
secLabel(P6,"COORDENADAS",600)
V.xyz=Instance.new("TextBox")
V.xyz.PlaceholderText="x, y, z"; V.xyz.Text=""; V.xyz.ClearTextOnFocus=false
V.xyz.Font=Enum.Font.Gotham; V.xyz.TextSize=11; V.xyz.TextColor3=WHITE
V.xyz.PlaceholderColor3=Color3.fromRGB(130,142,175); V.xyz.BackgroundColor3=DARK
V.xyz.Position=UDim2.fromOffset(8,614); V.xyz.Size=UDim2.fromOffset(196,26); V.xyz.Parent=P6
corner(V.xyz,8)
V.goXYZ=btn(P6,"IR",208,614,84,26,10)
V.copyPos=btn(P6,"COPIAR POSIÇÃO",8,644,140,26,10)
V.resetAll=btn(P6,"DESLIGAR TUDO",152,644,140,26,10)
V.msg=infoLabel(P6,8,676,284,44)
secLabel(P6,"MEU STATUS (SOMENTE LEITURA)",728)
V.meInfo=infoLabel(P6,8,742,284,44,10)
V.updateSelf=function()
	local c=player.Character
	local h=c and c:FindFirstChildOfClass("Humanoid")
	local r=c and c:FindFirstChild("HumanoidRootPart")
	if not h or not r then V.meInfo.Text="Personagem ainda não está disponível."; return end
	local p=r.Position
	V.meInfo.Text=string.format("Vida %d/%d • WalkSpeed %.1f\nPosição: %.1f, %.1f, %.1f • %s",
		math.floor(h.Health+.5),math.floor(h.MaxHealth+.5),h.WalkSpeed,p.X,p.Y,p.Z,h:GetState().Name)
end

                                                   
secLabel(P7,"LIMPEZA",0)
V.cleanRam=btn(P7,"LIMPAR RAM",8,14,92,26,10)
V.cleanJunk=btn(P7,"LIMPAR LIXO",104,14,92,26,10)
svToggle(P7,"auto","AUTO LIMPEZA",200,14,92)
V.autoCleanSlider=mvSlider(P7,44,"INTERVALO DA COLETA",10,600,"autoCleanInterval","%d s")
V.applyAutoClean=btn(P7,"APLICAR TEMPO",8,78,136,26,10)
V.autoCleanStatus=infoLabel(P7,152,78,140,26,9)
V.ramMsg=infoLabel(P7,8,108,284,28)
secLabel(P7,"SCANNER",140)
V.scan=btn(P7,"ESCANEAR JOGO",8,154,284,26,10)
V.scanMsg=infoLabel(P7,8,184,284,70)
V.unload=btn(P7,"DESCARREGAR HUB",8,260,284,26,10)
V.unload.BackgroundColor3=Color3.fromRGB(110,30,40)
V.hMsg=infoLabel(P7,8,290,284,30,9)
secLabel(P7,"ATALHO",322)
V.hotkey=btn(P7,"ATALHO F6",8,336,284,26,10)
secLabel(P7,"DOCK MÓVEL",372)
V.dockToggle=btn(P7,"",8,386,284,26,10)
V.dockToggleSw=UIFX.switch(V.dockToggle,"DOCK DE UMA MÃO")
V.dockSide=btn(P7,"",8,416,284,26,10)
V.dockEdit=btn(P7,"EDITAR DOCK",8,446,284,26,10)
V.dockInfo=infoLabel(P7,8,478,284,24,9)
V.dockInfo.Text="Defina uma ação por slot no editor; escolha o lado neste controle."
V.dockKeepOpen=btn(P7,"",8,508,284,26,10)
V.dockKeepOpenSw=UIFX.switch(V.dockKeepOpen,"MANTER COM HUB FECHADO")

local dockFrame=Instance.new("Frame")
dockFrame.Name="OneHandDock"; dockFrame.Size=UDim2.fromOffset(252,54)
dockFrame.BackgroundColor3=DARK; dockFrame.BackgroundTransparency=.05
dockFrame.BorderSizePixel=0; dockFrame.ZIndex=20; dockFrame.Visible=false; dockFrame.Parent=gui
corner(dockFrame,10)
local dockStroke=Instance.new("UIStroke")
dockStroke.Color=UITheme.border; dockStroke.Transparency=.45; dockStroke.Thickness=1; dockStroke.Parent=dockFrame
local dockButtons={}
for i=1,3 do
	local b=btn(dockFrame,"",8+(i-1)*80,7,76,40,9)
	b.ZIndex=21
	dockButtons[i]=b
end

local selectedDockSlot=1
local DOCK_EDITOR_ROW_PITCH=42
local function layoutDockButtons()
	local cam=Workspace.CurrentCamera
	local viewport=cam and cam.ViewportSize or Vector2.new(390,844)
	local dockWidth=math.min(252,math.max(160,viewport.X-16))
	local buttonWidth=(dockWidth-24)/3
	dockFrame.Size=UDim2.fromOffset(dockWidth,54)
	for i,b in ipairs(dockButtons) do
		b.Position=UDim2.fromOffset(8+(i-1)*(buttonWidth+4),7)
		b.Size=UDim2.fromOffset(buttonWidth,40)
		b.TextSize=buttonWidth<48 and 7 or (buttonWidth<62 and 8 or 9)
	end
end
local dockEditorBackdrop=Instance.new("TextButton")
dockEditorBackdrop.Name="DockEditorBackdrop"; dockEditorBackdrop.Size=UDim2.fromScale(1,1)
dockEditorBackdrop.BackgroundColor3=Color3.fromRGB(0,0,0); dockEditorBackdrop.BackgroundTransparency=.42
dockEditorBackdrop.Text=""; dockEditorBackdrop.AutoButtonColor=false; dockEditorBackdrop.ZIndex=40
dockEditorBackdrop.Visible=false; dockEditorBackdrop.Parent=gui
local dockEditorPanel=Instance.new("Frame")
dockEditorPanel.Name="DockEditor"; dockEditorPanel.AnchorPoint=Vector2.new(.5,.5)
dockEditorPanel.Position=UDim2.fromScale(.5,.5); dockEditorPanel.Size=UDim2.fromOffset(284,420)
dockEditorPanel.BackgroundColor3=DARK; dockEditorPanel.BackgroundTransparency=.04
dockEditorPanel.BorderSizePixel=0; dockEditorPanel.ClipsDescendants=true; dockEditorPanel.ZIndex=41
dockEditorPanel:SetAttribute("MiraThemeRole","surface"); dockEditorPanel.Visible=false; dockEditorPanel.Parent=gui
corner(dockEditorPanel,12)
local dockEditorStroke=Instance.new("UIStroke")
dockEditorStroke.Color=UITheme.border; dockEditorStroke.Transparency=.35; dockEditorStroke.Thickness=1
dockEditorStroke:SetAttribute("MiraThemeRole","border"); dockEditorStroke.Parent=dockEditorPanel
local dockEditorTitle=lbl(dockEditorPanel,"EDITAR DOCK",8,8,208,20,nil,12)
dockEditorTitle.ZIndex=42
local dockEditorClose=btn(dockEditorPanel,"FECHAR",220,8,56,26,8)
dockEditorClose.ZIndex=42
local dockEditorStatus=lbl(dockEditorPanel,"",8,96,268,18,nil,9)
dockEditorStatus.ZIndex=42
local updateDockEditor
local dockSlotButtons={}
for i=1,3 do
	local slot=i
	local b=btn(dockEditorPanel,"SLOT "..slot,8+(slot-1)*91,50,85,40,9)
	b.ZIndex=42; dockSlotButtons[slot]=b
	connect(b.Activated,function() selectedDockSlot=slot; updateDockEditor() end)
end
local dockEditorList=Instance.new("ScrollingFrame")
dockEditorList.Name="DockActionList"; dockEditorList.Position=UDim2.fromOffset(8,120)
dockEditorList.Size=UDim2.new(1,-16,0,286); dockEditorList.BackgroundTransparency=1
dockEditorList.BorderSizePixel=0; dockEditorList.ScrollBarThickness=4
dockEditorList.ScrollingDirection=Enum.ScrollingDirection.Y; dockEditorList.CanvasSize=UDim2.fromOffset(0,#DOCK_ACTIONS*DOCK_EDITOR_ROW_PITCH+4)
dockEditorList.ZIndex=42; dockEditorList.Parent=dockEditorPanel
local dockEditorActions={}
updateDockEditor=function()
	local current=DOCK_ACTION_BY_ID[config["mobileDockAction"..selectedDockSlot]] or DOCK_ACTION_BY_ID[DEFAULTS["mobileDockAction"..selectedDockSlot]]
	dockEditorStatus.Text=string.format("Slot %d atual: %s",selectedDockSlot,current.label)
	for i,b in ipairs(dockSlotButtons) do
		local selected=i==selectedDockSlot
		b.BackgroundColor3=selected and BLUE or DARK
		b:SetAttribute("MiraThemeRole",selected and "accent" or "button")
	end
	for _,entry in ipairs(dockEditorActions) do
		local selected=entry.action.id==config["mobileDockAction"..selectedDockSlot]
		entry.button.Text=(selected and "✓  " or "   ")..entry.action.label
		entry.button.BackgroundColor3=selected and GREEN or DARK
		entry.button:SetAttribute("MiraThemeRole",selected and "accent" or "button")
	end
end
for i,action in ipairs(DOCK_ACTIONS) do
	local actionId=action.id
	local actionLabel=action.label
	local b=btn(dockEditorList,action.label,4,(i-1)*DOCK_EDITOR_ROW_PITCH+1,252,DOCK_EDITOR_ROW_PITCH-2,10)
	b.TextXAlignment=Enum.TextXAlignment.Left; b.ZIndex=43
	local entry={button=b,action=action}; dockEditorActions[i]=entry
	connect(b.Activated,function()
		local slot=selectedDockSlot
		config["mobileDockAction"..slot]=actionId
		markFPSActivity("AÇÃO DOCK SLOT "..slot,actionLabel)
		persist(); updateUI()
	end)
end
local function layoutDockEditor()
	local cam=Workspace.CurrentCamera
	local viewport=cam and cam.ViewportSize or Vector2.new(390,844)
	local width=math.min(284,math.max(180,viewport.X-16))
	local height=math.min(420,math.max(220,viewport.Y-24))
	dockEditorPanel.Size=UDim2.fromOffset(width,height)
	dockEditorTitle.Size=UDim2.new(1,-76,0,20)
	dockEditorClose.Position=UDim2.new(1,-64,0,8)
	dockEditorStatus.Position=UDim2.fromOffset(8,96)
	dockEditorStatus.Size=UDim2.new(1,-16,0,18)
	local slotWidth=(width-28)/3
	for i,b in ipairs(dockSlotButtons) do
		b.Position=UDim2.fromOffset(8+(i-1)*(slotWidth+6),50)
		b.Size=UDim2.fromOffset(slotWidth,40)
	end
	dockEditorList.Position=UDim2.fromOffset(8,120)
	dockEditorList.Size=UDim2.new(1,-16,0,math.max(80,height-134))
	dockEditorList.CanvasSize=UDim2.fromOffset(0,#DOCK_ACTIONS*DOCK_EDITOR_ROW_PITCH+4)
	for _,entry in ipairs(dockEditorActions) do entry.button.Size=UDim2.new(1,-8,0,DOCK_EDITOR_ROW_PITCH-2) end
end
local function setDockEditorVisible(visible)
	dockEditorBackdrop.Visible=visible
	dockEditorPanel.Visible=visible
	if visible then layoutDockEditor(); updateDockEditor() end
end
connect(dockEditorBackdrop.Activated,function() setDockEditorVisible(false) end)
connect(dockEditorClose.Activated,function() setDockEditorVisible(false) end)

local function safeDockBounds()
local cam=Workspace.CurrentCamera
local viewport=cam and cam.ViewportSize or Vector2.new(1280,720)
local topLeft,bottomRight=GuiService:GetGuiInset()
topLeft=topLeft or Vector2.zero; bottomRight=bottomRight or Vector2.zero
local dockWidth=dockFrame.Size.X.Offset
local dockHeight=dockFrame.Size.Y.Offset
local minX=math.max(8,topLeft.X+8)
local maxX=math.max(minX,viewport.X-math.max(0,bottomRight.X)-dockWidth-8)
local minY=math.max(8,topLeft.Y+8)
local y=math.max(minY,viewport.Y-math.max(0,bottomRight.Y)-dockHeight-8)
return minX,maxX,y
end
local function updateDockLayout()
layoutDockButtons()
local minX,maxX,y=safeDockBounds()
dockFrame.Visible=config.mobileDock and ((config.open and not config.compact) or config.mobileDockKeepOpen)
local x=config.mobileDockSide==2 and maxX or minX
dockFrame.Position=UDim2.fromOffset(x,y)
end

local function runDockAction(index)
	local action=DOCK_ACTION_BY_ID[config["mobileDockAction"..index]]
	if not action then return end
	if action.toggle then
		MV.toggle(action.toggle)
	elseif action.command=="savePos" then
		MV.savePos()
	elseif action.command=="gotoPos" then
		MV.gotoPos()
	elseif action.command=="gotoPlayer" then
		MV.gotoPlayer()
	elseif action.command=="cleanRam" then
		SV.cleanRam()
	end
end
for i,b in ipairs(dockButtons) do
	local actionIndex=i
	connect(b.Activated,function() runDockAction(actionIndex) end)
end
connect(V.dockEdit.Activated,function() setDockEditorVisible(true) end)
connect(V.dockToggle.Activated,function()
	config.mobileDock=not config.mobileDock
	markFPSActivity("DOCK MÓVEL",config.mobileDock and "ativada" or "desativada")
	updateUI(); persist()
end)
connect(V.dockSide.Activated,function()
	config.mobileDockSide=config.mobileDockSide==1 and 2 or 1
	markFPSActivity("LADO DA DOCK",config.mobileDockSide==1 and "esquerdo" or "direito")
	updateUI(); persist()
end)
connect(V.dockKeepOpen.Activated,function()
	config.mobileDockKeepOpen=not config.mobileDockKeepOpen
	markFPSActivity("VISIBILIDADE DA DOCK",config.mobileDockKeepOpen and "manter aberta com Hub fechado" or "ocultar com Hub fechado")
	updateUI(); persist()
end)

updateLayout=function()
	local editing=config.edit and not config.compact
	dragStrip.Visible=editing
	resize.Visible=editing
	local off=editing and 26 or 0
	local showSettings=config.open and not config.compact
	topBar.Position=UDim2.fromOffset(0,off)
	settings.Position=UDim2.fromOffset(0,off+46)
	settings.Visible=showSettings
	hub.Size=UDim2.fromOffset(300,off+(showSettings and 46+SETTINGS_H or 40))
	hub.Position=UDim2.fromOffset(config.hubX,config.hubY)
	if clampHub then clampHub() end
	updateDockLayout()
end

clampHub=function()
	local cam=Workspace.CurrentCamera
	local v=cam and cam.ViewportSize or Vector2.new(1280,720)
	local size=hub.AbsoluteSize
	config.hubX=math.clamp(config.hubX,4,math.max(4,v.X-size.X-4))
	config.hubY=math.clamp(config.hubY,inset.Y+4,math.max(inset.Y+4,v.Y-size.Y-4))
	hub.Position=UDim2.fromOffset(config.hubX,config.hubY)
end
connect(hubScale:GetPropertyChangedSignal("Scale"),function() clampHub() end)

local viewportConn
local function watchViewport()
	if viewportConn then viewportConn:Disconnect(); viewportConn=nil end
	inset=GuiService:GetGuiInset()
	local cam=Workspace.CurrentCamera
	if cam then
			viewportConn=connect(cam:GetPropertyChangedSignal("ViewportSize"),function()
				inset=GuiService:GetGuiInset()
				clampHub()
				updateDockLayout()
				if dockEditorBackdrop.Visible then layoutDockEditor() end
			end)
	end
	task.defer(clampHub)
end
watchViewport()
connect(Workspace:GetPropertyChangedSignal("CurrentCamera"),watchViewport)
local drag=nil
local function beginDrag(kind,input)
	if not config.edit then return end
	if input.UserInputType~=Enum.UserInputType.Touch and input.UserInputType~=Enum.UserInputType.MouseButton1 then return end
	drag={kind=kind,input=input,mouse=input.UserInputType==Enum.UserInputType.MouseButton1,
		p0=Vector2.new(input.Position.X,input.Position.Y),x0=config.hubX,y0=config.hubY,s0=config.hubScale}
end
connect(dragStrip.InputBegan,function(i) beginDrag("move",i) end)
connect(resize.InputBegan,function(i) beginDrag("resize",i) end)
connect(UserInputService.InputChanged,function(i)
	if not drag then return end
	if i==drag.input or (drag.mouse and i.UserInputType==Enum.UserInputType.MouseMovement) then
		local d=Vector2.new(i.Position.X,i.Position.Y)-drag.p0
		if drag.kind=="move" then
			config.hubX=drag.x0+d.X; config.hubY=drag.y0+d.Y; clampHub()
		else
			config.hubScale=math.clamp(drag.s0+d.X/300,.6,1.6)
		end
	end
end)
connect(UserInputService.InputEnded,function(i)
	if not drag then return end
	if i==drag.input or (drag.mouse and i.UserInputType==Enum.UserInputType.MouseButton1) then
		drag=nil; persist()
	end
end)

                                 
local frameCount,statElapsed,lastPing,jitter=0,0,nil,0
local fpsAvg,memPeak=60,0
local pingBuf,pingN,pingIdx={},0,0
local lowStreak,autoCool=0,os.clock()+15
local lastMem,lastFps=0,0

local function readPing()
	local ok,s=pcall(function() return player:GetNetworkPing() end)
	if ok and type(s)=="number" then return s*1000 end
	local ok2,ms=pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
	if ok2 and type(ms)=="number" then return ms end
	return nil
end

local function pingStats()
	if pingN==0 then return nil end
	local sum,mn,mx=0,math.huge,0
	for i=1,pingN do
		local v=pingBuf[i]
		sum+=v; mn=math.min(mn,v); mx=math.max(mx,v)
	end
	return sum/pingN,mn,mx
end

local function refreshStatsLabel()
	local avg,mn,mx=pingStats()
	local line1
	if avg then
		line1=string.format("Ping: %d ms (média %d • mín %d • máx %d) • jitter %d ms",
			math.floor((lastPing or avg)+.5),math.floor(avg+.5),math.floor(mn+.5),math.floor(mx+.5),math.floor(jitter+.5))
	else
		line1="Ping: indisponível"
	end
	local line3=""
	if avg and (avg>180 or jitter>50) then
		line3="\n⚠ Rede instável: feche downloads/streams, prefira cabo ou Wi-Fi 5GHz e servidores mais próximos."
	end
	statsLabel.Text=string.format("%s\nFPS: %d (média %d) • RAM: %.0fMB (pico %.0fMB)%s",
		line1,lastFps,math.floor(fpsAvg+.5),lastMem,memPeak,line3)
end

local function buildFPSReport()
if #fpsSamples==0 then return nil end
local lines={"MiraLab • Gráfico FPS • intervalo real entre amostras","Δt é medido entre amostras consecutivas; cada █ representa cerca de 10 FPS."}
local start=fpsSamples[1].time
for i,sample in ipairs(fpsSamples) do
local blocks=math.clamp(math.floor(sample.fps/10),1,24)
local interval=i>1 and sample.interval and string.format("Δt %.2f s",sample.interval) or "início"
lines[#lines+1]=string.format("%5.1f s | %s | %3d FPS | %s",sample.time-start,interval,sample.fps,string.rep("█",blocks))
end
local changes={}
for i=2,#fpsSamples do
local before,current=fpsSamples[i-1],fpsSamples[i]
local delta=current.fps-before.fps
local threshold=math.max(4,math.floor(before.fps*.1+.5))
if math.abs(delta)>=threshold then
local signals={}
if before.ram and current.ram then
local ramDelta=current.ram-before.ram
if math.abs(ramDelta)>=math.max(8,before.ram*.04) then
signals[#signals+1]=string.format("RAM também %s %.0f MB",ramDelta>0 and "subiu" or "caiu",math.abs(ramDelta))
end
end
if before.ping and current.ping then
local pingDelta=current.ping-before.ping
if math.abs(pingDelta)>=15 then
signals[#signals+1]=string.format("ping também %s %.0f ms",pingDelta>0 and "subiu" or "caiu",math.abs(pingDelta))
end
end
if before.jitter and current.jitter and math.abs(current.jitter-before.jitter)>=10 then
signals[#signals+1]=string.format("jitter mudou %.0f ms",math.abs(current.jitter-before.jitter))
end
local movement=delta>0 and "Subida" or "Queda"
local detail=#signals>0 and table.concat(signals,", ") or "sem sinal simultâneo detectável nas métricas de RAM/ping/jitter"
changes[#changes+1]=string.format("%s: %d → %d FPS (%+d); %s",movement,before.fps,current.fps,delta,detail)
end
end
lines[#lines+1]="Variações relevantes observadas (limiar: 10% ou 4 FPS):"
if #changes==0 then
lines[#lines+1]="Nenhuma variação relevante detectada neste histórico."
else
for i=1,#changes do lines[#lines+1]=changes[i] end
end
lines[#lines+1]="Eventos próximos às amostras (coincidência temporal; não comprova causa):"
local eventCount=0
local function sampleSummary(event,sample)
	local offset=sample.time-event.time
	local timing=offset<0 and string.format("%.2f s antes",math.abs(offset)) or string.format("%.2f s depois",offset)
	local metrics={string.format("%d FPS",sample.fps)}
	if sample.ram~=nil then metrics[#metrics+1]=string.format("%.0f MB RAM",sample.ram) end
	if sample.ping~=nil then metrics[#metrics+1]=string.format("%.0f ms ping",sample.ping) end
	if sample.jitter~=nil then metrics[#metrics+1]=string.format("%.0f ms jitter",sample.jitter) end
	return timing.." ("..table.concat(metrics,", ")..")"
end
for _,event in ipairs(fpsEvents) do
	local before,after=nil,nil
	for _,sample in ipairs(fpsSamples) do
		if sample.time<=event.time and event.time-sample.time<=2.5 then before=sample end
		if sample.time>=event.time and sample.time-event.time<=2.5 and not after then after=sample end
	end
	local nearby={}
	if before then nearby[#nearby+1]=sampleSummary(event,before) end
	if after and after~=before then nearby[#nearby+1]=sampleSummary(event,after) end
	if #nearby>0 then
		local label=event.name
		if event.detail~="" then label=label.." — "..event.detail end
		lines[#lines+1]=string.format("%+6.1f s • %s; amostras próximas: %s",event.time-start,label,table.concat(nearby,"; "))
		eventCount+=1
	end
end
if eventCount==0 then lines[#lines+1]="Nenhum evento registrado a até 2,5 s das amostras deste histórico." end
lines[#lines+1]="RAM, ping e jitter são observações associadas temporalmente; não comprovam a causa de mudanças de FPS."
if fpsAB.resultA or fpsAB.resultB or fpsAB.lastError then
	lines[#lines+1]=""
	lines[#lines+1]="Medição A/B de FPS (~20 s por etapa):"
	if fpsAB.resultA then lines[#lines+1]=formatABReport("A",fpsAB.resultA) end
	if fpsAB.resultB then lines[#lines+1]=formatABReport("B",fpsAB.resultB) end
	if fpsAB.resultA and fpsAB.resultB then
		lines[#lines+1]=string.format("Diferença B−A: mediana %+d FPS; P10 %+d FPS.",roundAB(fpsAB.resultB.median-fpsAB.resultA.median),roundAB(fpsAB.resultB.p10-fpsAB.resultA.p10))
		if fpsAB.resultA.pingMedian and fpsAB.resultB.pingMedian then
			lines[#lines+1]=string.format("Ping mediano separado (não compõe FPS): A %.0f ms (n=%d) → B %.0f ms (n=%d).",fpsAB.resultA.pingMedian,fpsAB.resultA.pingCount,fpsAB.resultB.pingMedian,fpsAB.resultB.pingCount)
		else
			lines[#lines+1]="Ping separado não incluído: leituras insuficientes em uma ou ambas as etapas."
		end
	else
		lines[#lines+1]=fpsAB.lastError or "Etapa B ainda não concluída."
	end
	lines[#lines+1]="P10 é o 10º percentil da faixa baixa; o mínimo é uma única amostra. Comparação observacional, não prova causalidade."
end
return table.concat(lines,"\n")
end
updateStats=function(dt)
	frameCount+=1; statElapsed+=dt
	if statElapsed<(config.eco and 1 or .5) then return end
	local win=statElapsed
	local fps=math.floor(frameCount/win+.5)
	frameCount,statElapsed=0,0
	lastFps=fps
	fpsAvg+=(fps-fpsAvg)*.15
	fpsLabel.Text="FPS "..fps
	fpsLabel.TextColor3=fps>=50 and GOOD or fps>=30 and WARN or BAD
	fpsHist[#fpsHist+1]=fps
	if #fpsHist>40 then table.remove(fpsHist,1) end
	if settings.Visible and config.tab==3 then
		for i=1,40 do
			local v,b=fpsHist[i],fpsBars[i]
			if v then
				b.Size=UDim2.fromOffset(5,math.clamp(v/60,0,1)*54+2)
				b.BackgroundColor3=v>=50 and GOOD or v>=30 and WARN or BAD
				b.Visible=true
			else b.Visible=false end
		end
	end

	local ping=readPing()
	if ping then
		if lastPing then jitter+=(math.abs(ping-lastPing)-jitter)*.35 end
		lastPing=ping
		pingIdx=pingIdx%24+1; pingBuf[pingIdx]=ping; pingN=math.min(pingN+1,24)
		pingLabel.Text=string.format("%d±%d",math.floor(ping+.5),math.floor(jitter+.5))
		pingLabel.TextColor3=(ping<=100 and jitter<30) and GOOD or (ping<=200 and jitter<55) and WARN or BAD
	else
		pingLabel.Text="--±--"; pingLabel.TextColor3=WHITE
	end

	local ok,mem=pcall(function() return Stats:GetTotalMemoryUsageMb() end)
	if ok then lastMem=mem; memPeak=math.max(memPeak,mem) end
local sampleTime=os.clock()
local previousSample=fpsSamples[#fpsSamples]
local sampleInterval=previousSample and (sampleTime-previousSample.time) or nil
fpsSamples[#fpsSamples+1]={time=sampleTime,interval=sampleInterval,window=win,fps=fps,ram=ok and mem or nil,ping=ping,jitter=jitter}
updateABSample(sampleTime,fps,ping)
if #fpsSamples>40 then table.remove(fpsSamples,1) end
local oldestEventTime=fpsSamples[1].time-2.5
while fpsEvents[1] and fpsEvents[1].time<oldestEventTime do table.remove(fpsEvents,1) end
			ramLabel.Text=ok and string.format("%.0fMB",mem) or "--MB"
		ramLabel.TextColor3=(ok and mem>1200) and BAD or (ok and mem>800) and WARN or WHITE

	                                                                              
	if config.autoPerf and os.clock()>autoCool then
		if fps<28 then lowStreak+=win else lowStreak=0 end
		if lowStreak>=2 then
			lowStreak=0
			local nxt=AUTO_NEXT[config.profile]
			if nxt and nxt~=config.profile then
				autoCool=os.clock()+10
				setProfile(nxt)
			end
		end
	else
		lowStreak=0
	end

	if settings.Visible and config.tab==3 then refreshStatsLabel() end
end

                       
local function sub(b,on,t) b.Text=t..(on and " ✓" or " ✕"); b.BackgroundColor3=on and GREEN or DARK end

updateUI=function()
	UIFX.transitionPages(pages,settings,config.tab,settings.Visible and config.open and not config.compact)
	for i=1,#TAB_NAMES do
		if pages[i] then
			if tabBtns[i] then tabBtns[i].BackgroundColor3=(config.tab==i) and BLUE or DARK end
		end
	end

	       
	styleName.Text=string.format("%d/%d %s",config.style,#STYLES,STYLES[config.style].name)
	colorBtn.Text="COR "..PALETTE[config.color].name
	colorBtn.BackgroundColor3=PALETTE[config.color].color; colorBtn.TextColor3=OUTLINE
	targetBtn.Text="ALVO "..PALETTE[config.targetColor].name
	targetBtn.BackgroundColor3=PALETTE[config.targetColor].color; targetBtn.TextColor3=OUTLINE
	visBtn.Text=config.hidden and "OFF" or "ON"
	visBtn.BackgroundColor3=config.hidden and DARK or GREEN
	sub(interBtn,config.interactive,"INTER."); sub(animBtn,config.anim,"ANIM"); sub(dotBtn,config.dot,"PONTO")
	sub(outlineBtn,config.outline,"BORDA"); sub(rainbowBtn,config.rainbow,"RGB")
	sizeLabel.Text=string.format("TAMANHO %.1fx",config.size)
	alphaLabel.Text=string.format("OPACIDADE %d%%",math.floor(config.alpha*100+.5))
	gapLabel.Text=string.format("ESPAÇO %d",math.floor(config.gap+.5))
	presetBtn.Text=presetIdx==0 and "PRESET ▸" or CROSS_PRESETS[presetIdx].name

	           
	local P=PROFILES[config.profile]
	profName.Text=string.format("%d/%d %s",config.profile,PROFILE_COUNT,P.name)
	profName.BackgroundColor3=config.profile==0 and DARK or (config.profile==3 and Color3.fromRGB(120,70,200) or GREEN)
	profDesc.Text=P.desc
	tTexturesSw:set(config.stripTextures)
		tIYAntiLagSw:set(config.iyAntiLag)
	qLabel.Text=config.profile==0 and "QUALIDADE (escolha um perfil)" or ("QUALIDADE "..config.quality)
	sub(savedQBtn,config.savedQuality,"SALVAR QUAL."); sub(autoBtn,config.autoPerf,"AUTO-PERFIL")
	sub(ecoBtn,config.eco,"ECONOMIA")
	local g=GRADES[config.grade] or GRADES[1]
	gradeName.Text=string.format("%d/%d %s",config.grade,#GRADES,g.Name)
	gradeName.BackgroundColor3=config.grade==1 and DARK or BLUE
	gfxInfo.Text=string.format("%d obj%s",gfx.count,gfx.scanning and "…" or "")

	          
	editBtn.Text=config.edit and "TRAVAR" or "MOVER"
	editBtn.BackgroundColor3=config.edit and GREEN or DARK
	compactBtn2.Text=config.compact and "EXPANDIR" or "COMPACTO"
	compactBtn2.BackgroundColor3=config.compact and GREEN or DARK
	compactBtn.BackgroundColor3=config.compact and GREEN or DARK
	sub(netBtn,config.netSaver,"MODO REDE")
	saveLabel.Text=saveStatus
	hubBtn.Text=(config.open and not config.compact) and "FECHAR" or "HUB"
	hubBtn.BackgroundColor3=(config.open and not config.compact) and GREEN or DARK
	if config.tab==3 then refreshStatsLabel() end


	X.themeL.Text=string.format("%d/%d %s",config.theme,#THEMES,THEMES[config.theme].name)
	sub(X.team,config.teamColor,"COR AMIGO"); sub(X.hp,config.lowHp,"ALERTA HP")
	X.rotL.Text=string.format("GIRO DA MIRA %d°",config.rot)
	X.alL.Text=string.format("TRANSP. HUB %d%%",math.floor(config.hubAlpha*100+.5))
	for k,t in pairs(V.tog) do t.sw:set(MV.on[k]) end
	sub(V.lockTog,config.lockBtn,"BOTÃO NA TELA")
	MV.lockVisual()
	SV.on.autohub=(config.autoReconnect==true)
		for k,t in pairs(V.tog2) do t.sw:set(SV.on[k]) end
			V.dockToggleSw:set(config.mobileDock)
			V.dockSide.Text="LADO: "..(config.mobileDockSide==1 and "ESQUERDO" or "DIREITO")
			V.dockSide.BackgroundColor3=BLUE
			V.dockEdit.BackgroundColor3=BLUE
			V.dockKeepOpenSw:set(config.mobileDockKeepOpen)
			dockFrame.BackgroundColor3=DARK
			updateDockEditor()
			for i,b in ipairs(dockButtons) do
			local action=DOCK_ACTION_BY_ID[config["mobileDockAction"..i]] or DOCK_ACTION_BY_ID[DEFAULTS["mobileDockAction"..i]]
			b.Text=action.label
			b.BackgroundColor3=action.toggle and MV.on[action.toggle] and GREEN or DARK
		end
	V.autoCleanStatus.Text=string.format("%d s • %s",config.autoCleanInterval,SV.on.auto and "ativo" or "pausado")
V.srvMsg.Text=SV.msg; V.hMsg.Text=SV.msg
		V.ramMsg.Text=SV.ramMsg; V.scanMsg.Text=SV.scanMsg
		UIFX.observeError(V.srvMsg,SV.msg); UIFX.observeError(V.ramMsg,SV.ramMsg); UIFX.observeError(V.scanMsg,SV.scanMsg)
		V.cleanJunk.Text=SV.junkActive and "RESTAURAR" or "EFEITOS OFF"
		sub(V.hotkey,config.menuHotkey,"ATALHO F6")
		if V.updateSelf then V.updateSelf() end
	if tabShown~=config.tab then
		tabShown=config.tab
		tabScroll.CanvasPosition=Vector2.new(math.clamp((config.tab-1)*TAB_PITCH-120,0,math.max(0,#TAB_NAMES*TAB_PITCH-292)),0)
	end
		for _,sl in ipairs(V.sl) do sl.refresh() end
		V.mode.Text="MODO DO SPEED: "..MODES[config.speedMode]
		V.pl.Text=MV.playerLabel()
	V.msg.Text=MV.msg.."\nTP TOQUE: toque no mapa (PC: Ctrl+clique)."
	UIFX.observeError(V.msg,MV.msg)
	local activeTheme=THEMES[config.theme] or THEMES[1]
	local panelAlpha=activeTheme.glass and math.max(config.hubAlpha,.38) or config.hubAlpha
		settings.BackgroundTransparency=panelAlpha
		topBar.BackgroundTransparency=panelAlpha
		updateLayout()
	end

local function changed() applyStyle(); updateUI(); persist() end
local function setPanel(open)
	config.open=open
	if open then config.compact=false end
	updateUI(); persist()
end
setProfile=function(i)
	config.profile=i
	if i~=0 then config.quality=PROFILES[i].quality end
	markFPSActivity("PERFIL GRÁFICO",PROFILES[i] and PROFILES[i].name or "Padrão")
	applyProfile(); updateUI(); persist()
end
local function toggleCompact()
	config.compact=not config.compact
	if not config.compact then config.open=true end
	updateUI(); persist()
end
local simpleNames={autoPerf="AUTO-PERFIL",eco="ECONOMIA",netSaver="MODO REDE",teamColor="COR AMIGO",lowHp="ALERTA DE VIDA",menuHotkey="ATALHO F6",interactive="INTERATIVIDADE",anim="ANIMAÇÃO",dot="PONTO",outline="BORDA",rainbow="RGB"}
local function simple(key,rebuild)
	config[key]=not config[key]
	markFPSActivity(simpleNames[key] or ("OPÇÃO "..tostring(key)),config[key] and "ativada" or "desativada")
	if rebuild then applyStyle() end
	updateUI(); persist()
end
local function subToggle(k)
	config[k]=not config[k]
	local graphicNames={stripTextures="TEXTURAS DE PLÁSTICO",iyAntiLag="ANTI-LAG DO YIELD"}
	markFPSActivity("GRÁFICOS "..(graphicNames[k] or tostring(k)),config[k] and "ativados" or "desativados")
	if config.profile~=0 or k=="stripTextures" or k=="iyAntiLag" then applyProfile() end
	updateUI(); persist()
end
local function setQ(delta)
	if config.profile==0 then return end
	config.quality=math.clamp(config.quality+delta,1,10)
	markFPSActivity("QUALIDADE GRÁFICA",tostring(config.quality))
	setQuality(config.quality)
	if config.iyAntiLag then setIYQuality() end
	updateUI(); persist()
end

for i=1,#TAB_NAMES do
	connect(tabBtns[i].Activated,function() config.tab=i; updateUI(); persist() end)
end
connect(hubBtn.Activated,function() setPanel(not (config.open and not config.compact)) end)
connect(compactBtn.Activated,toggleCompact)
connect(compactBtn2.Activated,toggleCompact)
connect(nextBtn.Activated,function() config.style=config.style%#STYLES+1; presetIdx=0; changed() end)
connect(prevBtn.Activated,function() config.style=(config.style-2)%#STYLES+1; presetIdx=0; changed() end)
connect(colorBtn.Activated,function() config.color=config.color%#PALETTE+1; changed() end)
connect(targetBtn.Activated,function() config.targetColor=config.targetColor%#PALETTE+1; updateUI(); persist() end)
connect(visBtn.Activated,function() config.hidden=not config.hidden; holder.Visible=not config.hidden; updateUI(); persist() end)
connect(interBtn.Activated,function() simple("interactive") end)
connect(animBtn.Activated,function() simple("anim",true) end)
connect(dotBtn.Activated,function() simple("dot",true) end)
connect(outlineBtn.Activated,function() simple("outline") end)
connect(rainbowBtn.Activated,function() simple("rainbow") end)
connect(sizeDown.Activated,function() config.size=math.clamp(config.size-.1,.6,2); updateUI(); persist() end)
connect(sizeUp.Activated,function() config.size=math.clamp(config.size+.1,.6,2); updateUI(); persist() end)
connect(alphaDown.Activated,function() config.alpha=math.clamp(config.alpha-.1,.2,1); updateUI(); persist() end)
connect(alphaUp.Activated,function() config.alpha=math.clamp(config.alpha+.1,.2,1); updateUI(); persist() end)
connect(gapDown.Activated,function() config.gap=math.clamp(config.gap-1,0,8); updateUI(); persist() end)
connect(gapUp.Activated,function() config.gap=math.clamp(config.gap+1,0,8); updateUI(); persist() end)
connect(presetBtn.Activated,function()
	presetIdx=presetIdx%#CROSS_PRESETS+1
	for k,v in pairs(CROSS_PRESETS[presetIdx]) do
		if k~="name" then config[k]=v end
	end
	changed()
end)

connect(profPrev.Activated,function() setProfile((config.profile-1)%(PROFILE_COUNT+1)) end)
connect(profNext.Activated,function() setProfile((config.profile+1)%(PROFILE_COUNT+1)) end)
connect(tTextures.Activated,function() subToggle("stripTextures") end)
connect(tIYAntiLag.Activated,function() subToggle("iyAntiLag") end)
connect(qDown.Activated,function() setQ(-1) end)
connect(qUp.Activated,function() setQ(1) end)
		connect(savedQBtn.Activated,function()
			config.savedQuality=not config.savedQuality
			if config.profile~=0 then setQuality(config.quality) end
			if config.iyAntiLag then setIYQuality() end
			if not config.savedQuality and gfx.snap and gfx.snap.saved~=nil and gfx.snap.savedApplied~=nil then
				pcall(function()
					local ugs=UserSettings():GetService("UserGameSettings")
					if ugs.SavedQualityLevel==gfx.snap.savedApplied then ugs.SavedQualityLevel=gfx.snap.saved end
				end)
				gfx.snap.saved=nil; gfx.snap.savedApplied=nil
			end
			updateUI(); persist()
		end)
connect(autoBtn.Activated,function() simple("autoPerf") end)
connect(ecoBtn.Activated,function() simple("eco") end)
connect(gradePrev.Activated,function()
	applyGrade((config.grade-2)%#GRADES+1); updateUI(); persist()
end)
connect(gradeNext.Activated,function()
	applyGrade(config.grade%#GRADES+1); updateUI(); persist()
end)
connect(gradeName.Activated,function()
	applyGrade(config.grade%#GRADES+1); updateUI(); persist()
end)
connect(alVac.Activated,function()
	local n=AL.vacuumOnce()
	gfxInfo.Text="Vacuum: "..tostring(n).." explosions"
end)


connect(editBtn.Activated,function() config.edit=not config.edit; updateUI(); clampHub(); persist() end)
connect(resetBtn.Activated,function() config.hubX=12; config.hubY=inset.Y+10; config.hubScale=1; updateUI(); clampHub(); persist() end)
connect(netBtn.Activated,function() simple("netSaver") end)
connect(resetAllBtn.Activated,function()
	for k,v in pairs(DEFAULTS) do config[k]=v end
	presetIdx=0
	applyStyle(); applyProfile(); applyGrade(1); applyTheme(config.theme)
		MV.resetAll(); SV.resetAll()
	updateUI(); clampHub(); persist()
end)

                                   
local themeDefaults={fonts={},corners={},strokes={},textColors={},textSizes={},backgrounds={}}
local function setThemeBlur(enabled)
	if enabled then
		if not themeBlur or not themeBlur.Parent then
			local ok,e=pcall(function()
				local b=Instance.new("BlurEffect"); b.Name="MiraLabThemeBlur"; b.Size=6; b.Parent=Lighting; return b
			end)
			if ok then themeBlur=e end
		end
	elseif themeBlur then
		pcall(function() themeBlur:Destroy() end); themeBlur=nil
	end
end
applyTheme=function(i)
	i=math.clamp(math.floor(tonumber(i) or 1),1,#THEMES)
	local T=THEMES[i] or THEMES[1]
	local oldDark,oldBlue,oldGreen,oldStrip=DARK,BLUE,GREEN,STRIP
	DARK,BLUE,GREEN,STRIP=T.dark,T.blue,T.green,T.strip
	UITheme=T
	for _,d in ipairs(hub:GetDescendants()) do
		local role=d:GetAttribute("MiraThemeRole")
		if d:IsA("GuiObject") then
			local c=d.BackgroundColor3
			if c==oldDark then d.BackgroundColor3=DARK
			elseif c==oldBlue then d.BackgroundColor3=BLUE
			elseif c==oldGreen then d.BackgroundColor3=GREEN
			elseif c==oldStrip then d.BackgroundColor3=STRIP end
			if role=="surface" then d.BackgroundColor3=T.dark
			elseif role=="strip" then d.BackgroundColor3=T.strip
			elseif role=="accent" then d.BackgroundColor3=T.blue
			elseif role=="track" or role=="switchTrack" then d.BackgroundColor3=T.track
			elseif role=="switchKnob" then d.BackgroundColor3=T.knob end
			if themeDefaults.backgrounds[d]==nil then themeDefaults.backgrounds[d]=d.BackgroundTransparency end
			local baseTransparency=themeDefaults.backgrounds[d]
			if T.glass and (d:IsA("Frame") or d:IsA("TextButton")) and baseTransparency<1 then
				d.BackgroundTransparency=math.max(baseTransparency,.22)
			else
				d.BackgroundTransparency=baseTransparency
			end
		end
		if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
			if themeDefaults.fonts[d]==nil then themeDefaults.fonts[d]=d.Font end
			if themeDefaults.textColors[d]==nil then themeDefaults.textColors[d]=d.TextColor3 end
			if themeDefaults.textSizes[d]==nil then themeDefaults.textSizes[d]=d.TextSize end
			local baseSize=themeDefaults.textSizes[d]
			d.TextSize=math.max(9,math.floor(baseSize*(T.fontScale or 1)+.5))
			d.Font=T.font or themeDefaults.fonts[d]
			d.TextColor3=role=="muted" and T.muted or ((role=="text" or role=="button") and T.text or themeDefaults.textColors[d])
		elseif d:IsA("UICorner") then
			if themeDefaults.corners[d]==nil then themeDefaults.corners[d]=d.CornerRadius end
			d.CornerRadius=T.corner and UDim.new(0,T.corner) or themeDefaults.corners[d]
		elseif d:IsA("UIStroke") then
			if themeDefaults.strokes[d]==nil then themeDefaults.strokes[d]={Color=d.Color,Transparency=d.Transparency,Thickness=d.Thickness} end
			if role=="border" then
				d.Color=T.border; d.Transparency=T.glass and .42 or .62; d.Thickness=1
			elseif role=="error" then
				d.Color=T.bad or BAD
			elseif T.glass then
				d.Color=Color3.fromRGB(220,238,248); d.Transparency=.5; d.Thickness=1
			else
				local st=themeDefaults.strokes[d]
				d.Color=st.Color; d.Transparency=st.Transparency; d.Thickness=st.Thickness
			end
		end
	end
	setThemeBlur(T.glass==true)
end

local function stepAlpha(d)
	config.hubAlpha=math.clamp(math.floor((config.hubAlpha+d)*100+.5)/100,0,.6)
	updateUI(); persist()
end

connect(X.themeD.Activated,function() config.theme=(config.theme-2)%#THEMES+1; applyTheme(config.theme); updateUI(); persist() end)
connect(X.themeU.Activated,function() config.theme=config.theme%#THEMES+1; applyTheme(config.theme); updateUI(); persist() end)
connect(X.team.Activated,function() simple("teamColor") end)
connect(X.hp.Activated,function() simple("lowHp") end)
connect(X.rotD.Activated,function() config.rot=math.clamp(config.rot-15,-90,90); updateUI(); persist() end)
connect(X.rotU.Activated,function() config.rot=math.clamp(config.rot+15,-90,90); updateUI(); persist() end)
connect(X.alD.Activated,function() stepAlpha(-.05) end)
connect(X.alU.Activated,function() stepAlpha(.05) end)

connect(V.mode.Activated,function()
	config.speedMode=config.speedMode%3+1
	markFPSActivity("MODO SPEED",MODES[config.speedMode])
	updateUI(); persist()
end)
connect(V.savePos.Activated,function() MV.savePos() end)
connect(V.goPos.Activated,function() MV.gotoPos() end)
connect(V.pd.Activated,function() MV.step(-1) end)
connect(V.pu.Activated,function() MV.step(1) end)
connect(V.go.Activated,function() MV.gotoPlayer() end)
		connect(V.refreshP.Activated,function() MV.refreshPlayers(); updateUI() end)
connect(V.resetAll.Activated,function() MV.resetAll() end)

                                                                   
local CFG_FILE="CrosshairHub_Config.json"
local function fileMsg(t,ok) X.fileMsg.Text=t; X.fileMsg.TextColor3=ok and GOOD or BAD end
connect(X.saveFile.Activated,function()
		if type(writefile)~="function" or type(readfile)~="function" then fileMsg("✗ writefile/readfile indisponíveis neste executor",false); return end
		local t={}
		for k in pairs(DEFAULTS) do t[k]=config[k] end
		t._v="3.2"
		local encoded=HttpService:JSONEncode(t)
		local wrote,result=pcall(writefile,CFG_FILE,encoded)
		local readOk,raw=pcall(readfile,CFG_FILE)
		local ok=wrote and result~=false and readOk and raw==encoded
		fileMsg(ok and ("✓ Salvo/verificado em workspace/"..CFG_FILE) or "✗ Falha ao salvar/verificar o arquivo",ok)
end)
connect(X.loadFile.Activated,function()
	if not readfile then fileMsg("✗ readfile indisponível neste executor",false); return end
	local ok,raw=pcall(readfile,CFG_FILE)
	if not ok or type(raw)~="string" or raw=="" then fileMsg("✗ Arquivo não encontrado: salve primeiro",false); return end
	local ok2,d=pcall(function() return HttpService:JSONDecode(raw) end)
	if not ok2 or type(d)~="table" then fileMsg("✗ JSON inválido",false); return end
		adopt(d)
		presetIdx=0
			applyStyle(); applyProfile(); applyGrade(config.grade); applyTheme(config.theme)
			SV.setAutoHub(config.autoReconnect)
	updateUI(); clampHub(); persist()
	fileMsg("✓ Configuração carregada",true)
end)

connect(V.hop.Activated,function() SV.hop("Asc",true) end)
connect(V.small.Activated,function() SV.hop("Asc",false) end)
connect(V.cleanRam.Activated,function() SV.cleanRam() end)
connect(V.cleanJunk.Activated,function() SV.cleanJunk() end)
connect(V.applyAutoClean.Activated,function()
SV.setAutoInterval(config.autoCleanInterval)
updateUI(); persist()
end)
connect(fpsCopyBtn.Activated,function()
local report=buildFPSReport()
if not report then fpsCopyMsg.Text="Aguardando amostras de FPS..."; return end
local copied=SV.copyFPSReport(report)
fpsCopyMsg.Text=copied and "✓ Histórico FPS completo copiado" or "✗ setclipboard indisponível"
end)
connect(fpsABBtn.Activated,startABStage)
connect(V.scan.Activated,function() SV.scan() end)
connect(V.rejoinSame.Activated,function() SV.rejoinSame() end)
connect(V.goXYZ.Activated,function()
	SV.tpXYZ(V.xyz.Text)
	if UIFX.isError(SV.msg) then UIFX.shakeError(V.xyz) end
end)
connect(V.copyPos.Activated,function() SV.copyPos() end)
connect(V.unload.Activated,function() shutdown:Fire() end)
task.spawn(function()
	while running do
		task.wait(.5)
			if settings.Visible then
				if config.tab==3 then V.srv.Text=SV.info() end
				if config.tab==6 then V.inspect.Text=SV.inspect() end
				if config.tab==6 then V.updateSelf() end
			end
	end
end)

connect(V.lockTog.Activated,function()
	config.lockBtn=not config.lockBtn
	updateUI(); persist()
end)
connect(V.hotkey.Activated,function() simple("menuHotkey") end)
connect(UserInputService.InputBegan,function(input,processed)
	if processed then return end
	if input.KeyCode==Enum.KeyCode.F6 and config.menuHotkey then
		setPanel(not (config.open and not config.compact))
		return
	end
	local t=input.UserInputType
	if t==Enum.UserInputType.MouseButton1 or t==Enum.UserInputType.Touch then pulse=1 end
end)

end                  
buildUI()

                                
local aimParams=RaycastParams.new()
aimParams.FilterType=Enum.RaycastFilterType.Exclude
aimParams.IgnoreWater=true
local function setAimFilter(char) aimParams.FilterDescendantsInstances=char and {char} or {} end
setAimFilter(player.Character)
connect(player.CharacterAdded,setAimFilter)

local aimTimer=0
local function updateAim(dt)
	aimTimer+=dt
	if aimTimer<(config.eco and .2 or .1) then return end
	aimTimer=0; lastAimPlayer=nil; aimState.friend=false
	if config.hidden or not config.interactive then return end
	local cam=Workspace.CurrentCamera
	if not cam then return end
	local hit=Workspace:Raycast(cam.CFrame.Position,cam.CFrame.LookVector*400,aimParams)
	if not hit then return end
	local inst=hit.Instance
	while inst and inst~=Workspace do
		if inst:IsA("Model") then
			local p=Players:GetPlayerFromCharacter(inst)
			if p and p~=player then lastAimPlayer=p; aimState.friend=config.teamColor and p.Team~=nil and p.Team==player.Team; break end
		end
		inst=inst.Parent
	end
end

                 
connect(RunService.RenderStepped,function(dt)
	local cam=Workspace.CurrentCamera
	local base=cam and math.clamp(math.min(cam.ViewportSize.Y/720,cam.ViewportSize.X/420),.65,1) or 1
	holderScale.Scale=base*config.size
	holder.Rotation=config.rot
	hubScale.Scale=base*config.hubScale*1.08

	updateStats(dt); updateAim(dt)
	if pulse>0 then pulse=math.max(0,pulse-dt*4) end

	local speed=0
	local char=player.Character
	local hum=config.lowHp and char and char:FindFirstChildOfClass("Humanoid")
	aimState.hp=(hum and hum.Health>0 and hum.MaxHealth>0 and hum.Health/hum.MaxHealth<.3) or false
	local root=char and char:FindFirstChild("HumanoidRootPart")
	if root then
		local v=root.AssemblyLinearVelocity
		speed=Vector3.new(v.X,0,v.Z).Magnitude
	end

	local wantAim=(lastAimPlayer and config.interactive) and 1 or 0
	aimAmount+=(wantAim-aimAmount)*math.min(dt*12,1)

	if not config.hidden then
		animateRig(rig,art,artScale,dt,speed,pulse,aimAmount,config.interactive)
	end
	                                                  
	if previewRig and settings.Visible and config.tab==1 then
		animateRig(previewRig,previewArt,previewScale,dt,speed,pulse,aimAmount,true)
		previewScale.Scale=.85
	end
end)

                          
local function cleanup()
	if not running then return end
	running=false
	dirty=true; flush()                                                      
	pcall(MV.cleanup)
	restoreGfx()
		clearGrade()
		if themeBlur then pcall(function() themeBlur:Destroy() end); themeBlur=nil end
	pcall(SV.cleanup)
	for _,c in ipairs(connections) do c:Disconnect() end
	table.clear(connections)
end
connect(shutdown.Event,function() cleanup(); gui:Destroy() end)
connect(gui.Destroying,cleanup)
if script and typeof(script)=="Instance" then
	connect(script.Destroying,function() cleanup(); gui:Destroy() end)
end

         
applyStyle(); updateUI()

task.spawn(function()
		local revisionAtLoad=userConfigRevision
		local raw=player:GetAttribute(ATTRIBUTE)
	if type(raw)=="string" then
		local ok,d=pcall(function() return HttpService:JSONDecode(raw) end)
			if ok and userConfigRevision==revisionAtLoad then adopt(d) end
	end
	local lf=ReplicatedStorage:WaitForChild("CrosshairHubLoad",3)
	local se=ReplicatedStorage:WaitForChild("CrosshairHubSave",3)
	if lf and se and lf:IsA("RemoteFunction") and se:IsA("RemoteEvent") then
		local ok,d=pcall(function() return lf:InvokeServer() end)
			if ok and type(d)=="table" then
				if userConfigRevision==revisionAtLoad then adopt(syncPayload(d)) end
				lastSynced=syncPayload(d)
				remoteSave=se
				saveStatus=userConfigRevision==revisionAtLoad and "carregado ✓" or "local preservado; sincronização pendente"
		end
	end
		local fd=readCfgFile()
		if fd and fd.autoReconnect==true and userConfigRevision==revisionAtLoad then adopt(fd) end
	if not running then return end
	applyStyle()
	if config.profile~=0 or config.stripTextures or config.iyAntiLag then applyProfile() end
	applyGrade(config.grade or 1)
	applyTheme(config.theme)
	if config.autoReconnect then SV.setAutoHub(true) end
	updateUI(); clampHub()
end)
end,function(e) return debug.traceback(tostring(e),2) end)

if not __ok then
	warn("[MiraLab] erro ao iniciar:\n"..tostring(__err))
	pcall(function()
		local pg=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
		local g=Instance.new("ScreenGui"); g.Name="CrosshairError"; g.ResetOnSpawn=false
		g.IgnoreGuiInset=true; g.DisplayOrder=999; g.Parent=pg
		local t=Instance.new("TextLabel")
		t.Size=UDim2.new(1,-20,0,160); t.Position=UDim2.fromOffset(10,40)
		t.BackgroundColor3=Color3.fromRGB(120,20,25); t.BackgroundTransparency=.1
		t.TextColor3=Color3.new(1,1,1); t.Font=Enum.Font.Code; t.TextSize=13
		t.TextWrapped=true; t.TextXAlignment=Enum.TextXAlignment.Left
		t.TextYAlignment=Enum.TextYAlignment.Top
		t.Text="MIRALAB - ERRO AO INICIAR:\n"..tostring(__err); t.Parent=g
	end)
	end
