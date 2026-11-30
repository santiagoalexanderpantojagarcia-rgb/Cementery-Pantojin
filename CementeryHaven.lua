local ok, gui = pcall(function()
	if type(gethui) == "function" then local h = gethui(); if h then return h end end
	local p = game:GetService("Players").LocalPlayer
	return (p and p:FindFirstChildOfClass("PlayerGui")) or game:GetService("CoreGui")
end)
if not ok or not gui then return end
pcall(function() local x = gui:FindFirstChild("PantoHub"); if x then x:Destroy() end end)

local sg = Instance.new("ScreenGui"); sg.Name = "PantoHub"; sg.ResetOnSpawn = false
pcall(function() sg.DisplayOrder = 999999; sg.IgnoreGuiInset = true end); sg.Parent = gui

local f = Instance.new("Frame"); f.Size = UDim2.new(0,245,0,220); f.Position = UDim2.new(0.05,0,0.2,0)
f.BackgroundColor3 = Color3.fromRGB(20,22,28); f.BorderSizePixel = 0; f.Active = true; f.Draggable = true; f.Parent = sg

local top = Instance.new("Frame"); top.Size = UDim2.new(1,0,0,28); top.BackgroundColor3 = Color3.fromRGB(34,40,52); top.BorderSizePixel = 0; top.Parent = f
local t = Instance.new("TextLabel"); t.Size = UDim2.new(1,-54,1,0); t.Position = UDim2.new(0,8,0,0); t.BackgroundTransparency = 1
t.Text = "pantojinpinpin"; t.TextColor3 = Color3.new(1,1,1); t.Font = Enum.Font.GothamBold; t.TextSize = 13; t.TextXAlignment = Enum.TextXAlignment.Left; t.Parent = top

local minBtn = Instance.new("TextButton"); minBtn.Size = UDim2.new(0,22,0,20); minBtn.Position = UDim2.new(1,-48,0,4)
minBtn.BackgroundColor3 = Color3.fromRGB(68,78,96); minBtn.BorderSizePixel = 0; minBtn.Text = "-"; minBtn.TextColor3 = Color3.new(1,1,1); minBtn.Font = Enum.Font.GothamBold; minBtn.TextSize = 13; minBtn.Parent = top

local closeBtn = Instance.new("TextButton"); closeBtn.Size = UDim2.new(0,22,0,20); closeBtn.Position = UDim2.new(1,-24,0,4)
closeBtn.BackgroundColor3 = Color3.fromRGB(155,48,58); closeBtn.BorderSizePixel = 0; closeBtn.Text = "X"; closeBtn.TextColor3 = Color3.new(1,1,1); closeBtn.Font = Enum.Font.GothamBold; closeBtn.TextSize = 12; closeBtn.Parent = top

local s = Instance.new("ScrollingFrame"); s.Size = UDim2.new(1,-8,1,-34); s.Position = UDim2.new(0,4,0,32)
s.BackgroundTransparency = 1; s.BorderSizePixel = 0; s.CanvasSize = UDim2.new(0,0,0,180); s.ScrollBarThickness = 4; s.Parent = f
Instance.new("UIListLayout", s).Padding = UDim.new(0,4)

local mini = false
minBtn.MouseButton1Click:Connect(function()
	mini = not mini; s.Visible = not mini
	f.Size = mini and UDim2.new(0,245,0,28) or UDim2.new(0,245,0,220); minBtn.Text = mini and "+" or "-"
end)
closeBtn.MouseButton1Click:Connect(function() pcall(function() sg:Destroy() end) end)

local function btn(txt, col, fn)
	local b = Instance.new("TextButton"); b.Size = UDim2.new(1,-4,0,30); b.BackgroundColor3 = col; b.BorderSizePixel = 0
	b.Text = txt; b.TextColor3 = Color3.new(1,1,1); b.Font = Enum.Font.GothamSemibold; b.TextSize = 11; b.TextWrapped = true; b.Parent = s
	b.MouseButton1Click:Connect(function() pcall(function() task.spawn(fn) end) end)
end

local ws = game:GetService("Workspace"); local lp = game:GetService("Players").LocalPlayer
local base, y0, folder = Vector3.new(120,0,120), 0, nil
local nichos, nIdx, ataud, tapaAbierta, tok = {}, 1, nil, true, 0
local nombres = {"Rodriguez Guevara Maicol Edinson","Santiago Morales","Sebastian Rojas","Alejandro Vargas"}
local fechas = {"01-08-1995  10-05-2025","12 Feb 1997 - 19 Oct 2025"}
local ids = {1,2,15,26,76,156,261}
local pjs = {
	{Color3.fromRGB(245,205,48),Color3.fromRGB(23,107,239),Color3.fromRGB(75,151,75),Color3.fromRGB(42,28,18)},
	{Color3.fromRGB(224,184,156),Color3.fromRGB(36,40,48),Color3.fromRGB(48,54,66),Color3.fromRGB(24,20,18)},
	{Color3.fromRGB(245,205,48),Color3.fromRGB(196,40,28),Color3.fromRGB(52,58,72),Color3.fromRGB(92,54,28)}
}

local function mk(sz, cf, col, mat, par)
	local p = Instance.new("Part"); p.Anchored = true; p.Size = sz; p.CFrame = cf; p.Color = col
	p.Material = mat or Enum.Material.SmoothPlastic; p.Parent = par or folder; return p
end

local function lapidaCel(part)
	pcall(function()
		part.Color = Color3.fromRGB(135,202,250); part.Material = Enum.Material.SmoothPlastic
		local g = part:FindFirstChildOfClass("SurfaceGui") or Instance.new("SurfaceGui", part)
		g.Face = Enum.NormalId.Back; g.CanvasSize = Vector2.new(320,210); g.AlwaysOnTop = false
		for _, c in ipairs(g:GetChildren()) do c:Destroy() end
		local bg = Instance.new("Frame", g); bg.Size = UDim2.new(1,0,1,0); bg.BackgroundColor3 = Color3.new(1,1,1); bg.BorderSizePixel = 0
		local gr = Instance.new("UIGradient", bg); gr.Rotation = 90
		gr.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(68,154,238)),ColorSequenceKeypoint.new(0.55,Color3.fromRGB(158,216,252)),ColorSequenceKeypoint.new(1,Color3.fromRGB(242,248,255))})
		local im = Instance.new("ImageLabel", bg); im.Size = UDim2.new(0,56,0,56); im.Position = UDim2.new(0.5,-28,0.07,0)
		im.BackgroundColor3 = Color3.fromRGB(225,242,255); im.BorderSizePixel = 0; Instance.new("UICorner", im).CornerRadius = UDim.new(0,8)
		im.Image = "rbxthumb://type=AvatarHeadShot&id="..ids[math.random(1,#ids)].."&w=150&h=150"
		local n = Instance.new("TextLabel", bg); n.Size = UDim2.new(0.92,0,0.24,0); n.Position = UDim2.new(0.04,0,0.44,0); n.BackgroundTransparency = 1
		n.Text = nombres[math.random(1,#nombres)]; n.TextColor3 = Color3.fromRGB(16,38,72); n.Font = Enum.Font.GothamBold; n.TextScaled = true
		local f2 = Instance.new("TextLabel", bg); f2.Size = UDim2.new(0.92,0,0.18,0); f2.Position = UDim2.new(0.04,0,0.72,0); f2.BackgroundTransparency = 1
		f2.Text = fechas[math.random(1,#fechas)]; f2.TextColor3 = Color3.fromRGB(36,72,118); f2.Font = Enum.Font.GothamSemibold; f2.TextScaled = true
	end)
end

local function lapidaNeg(part)
	pcall(function()
		part.Color = Color3.fromRGB(22,24,28); part.Material = Enum.Material.Marble
		local g = part:FindFirstChildOfClass("SurfaceGui") or Instance.new("SurfaceGui", part)
		g.Face = Enum.NormalId.Back; g.CanvasSize = Vector2.new(320,210); g.AlwaysOnTop = false
		for _, c in ipairs(g:GetChildren()) do c:Destroy() end
		local bg = Instance.new("Frame", g); bg.Size = UDim2.new(1,0,1,0); bg.BackgroundColor3 = Color3.fromRGB(20,22,26); bg.BorderSizePixel = 0
		local im = Instance.new("ImageLabel", bg); im.Size = UDim2.new(0,56,0,56); im.Position = UDim2.new(0.5,-28,0.08,0)
		im.BackgroundColor3 = Color3.fromRGB(42,46,54); im.BorderSizePixel = 1; im.BorderColor3 = Color3.fromRGB(190,162,92)
		Instance.new("UICorner", im).CornerRadius = UDim.new(0,8)
		im.Image = "rbxthumb://type=AvatarHeadShot&id="..ids[math.random(1,#ids)].."&w=150&h=150"
		local n = Instance.new("TextLabel", bg); n.Size = UDim2.new(0.9,0,0.23,0); n.Position = UDim2.new(0.05,0,0.45,0); n.BackgroundTransparency = 1
		n.Text = nombres[math.random(1,#nombres)]; n.TextColor3 = Color3.fromRGB(246,247,250); n.Font = Enum.Font.GothamBold; n.TextScaled = true
		local f2 = Instance.new("TextLabel", bg); f2.Size = UDim2.new(0.9,0,0.17,0); f2.Position = UDim2.new(0.05,0,0.72,0); f2.BackgroundTransparency = 1
		f2.Text = fechas[math.random(1,#fechas)]; f2.TextColor3 = Color3.fromRGB(214,186,112); f2.Font = Enum.Font.GothamSemibold; f2.TextScaled = true
	end)
end

local function aplLap(nObj) if nObj then if nObj[6] == "negro" then lapidaNeg(nObj[3]) else lapidaCel(nObj[3]) end end end

local function setTapa(ab)
	tapaAbierta = ab
	if not ataud or not ataud.PrimaryPart then return end
	local cf = ataud.PrimaryPart.CFrame
	local tCF = ab and (cf * CFrame.new(-3.5,2.85,-2.55) * CFrame.Angles(0,0,math.rad(105))) or (cf * CFrame.new(0,2.02,-2.55))
	for _, nm in ipairs({"TapaMovil","TapaMoldura","TapaEmblema"}) do
		local pt = ataud:FindFirstChild(nm)
		if pt then pt.CFrame = (nm=="TapaMovil") and tCF or (nm=="TapaMoldura" and tCF*CFrame.new(0,0.11,0) or tCF*CFrame.new(0,-0.13,0)) end
	end
end

local function ponerPj(m, cf)
	local old = m:FindFirstChild("PersonajeInterior"); if old then old:Destroy() end
	local pj = Instance.new("Model", m); pj.Name = "PersonajeInterior"
	local p = pjs[math.random(1,#pjs)]; local bp = cf * CFrame.new(0,1.18,-1.85)
	mk(Vector3.new(1.9,0.9,1.9), bp*CFrame.new(0,0,-0.2), p[2], nil, pj)
	mk(Vector3.new(0.92,0.84,1.9), bp*CFrame.new(-1.42,-0.02,-0.2), p[1], nil, pj)
	mk(Vector3.new(0.92,0.84,1.9), bp*CFrame.new(1.42,-0.02,-0.2), p[1], nil, pj)
	mk(Vector3.new(0.92,0.84,1.9), bp*CFrame.new(-0.48,-0.02,1.65), p[3], nil, pj)
	mk(Vector3.new(0.92,0.84,1.9), bp*CFrame.new(0.48,-0.02,1.65), p[3], nil, pj)
	local h = mk(Vector3.new(1.24,0.96,1.24), bp*CFrame.new(0,0.08,-1.75), p[1], nil, pj)
	mk(Vector3.new(1.28,0.22,0.52), h.CFrame*CFrame.new(0,0.52,-0.36), p[4], nil, pj)
end

local function asegAtaud(cf, ab, nuevoPj)
	if not folder or not folder.Parent then folder = Instance.new("Folder", ws); folder.Name = "PantojinpinpinWorld" end
	if ataud and ataud.Parent and ataud.PrimaryPart then
		ataud:PivotTo(cf); setTapa(ab)
		if nuevoPj or not ataud:FindFirstChild("PersonajeInterior") then ponerPj(ataud, cf) end
		return
	end
	local m = Instance.new("Model", folder); m.Name = "AtaudCaobaVirgen"
	local c1, c2, c3, whC, hr = Color3.fromRGB(128,42,28), Color3.fromRGB(82,24,16), Color3.fromRGB(156,56,36), Color3.fromRGB(246,246,248), Color3.fromRGB(218,186,104)
	m.PrimaryPart = mk(Vector3.new(4.24,0.3,8.95), cf, c2, Enum.Material.Wood, m)
	mk(Vector3.new(4.56,0.16,9.26), cf*CFrame.new(0,0.08,0), c2, Enum.Material.WoodPlanks, m)
	mk(Vector3.new(0.24,1.48,8.78), cf*CFrame.new(-1.96,0.92,0), c1, Enum.Material.WoodPlanks, m)
	mk(Vector3.new(0.24,1.48,8.78), cf*CFrame.new(1.96,0.92,0), c1, Enum.Material.WoodPlanks, m)
	mk(Vector3.new(4.18,1.48,0.24), cf*CFrame.new(0,0.92,-4.28), c1, Enum.Material.WoodPlanks, m)
	mk(Vector3.new(4.18,1.48,0.24), cf*CFrame.new(0,0.92,4.28), c1, Enum.Material.WoodPlanks, m)
	mk(Vector3.new(3.64,0.42,8.32), cf*CFrame.new(0,0.42,0), whC, Enum.Material.Fabric, m)
	mk(Vector3.new(2.35,0.24,1.15), cf*CFrame.new(0,0.72,-3.65), whC, Enum.Material.Fabric, m)
	for _, s in ipairs({-2.18,2.18}) do for _, z in ipairs({-2.55,0,2.55}) do
		mk(Vector3.new(0.08,0.36,1.2), cf*CFrame.new(s,0.96,z), hr, Enum.Material.Metal, m)
	end end
	local rLid = mk(Vector3.new(4.32,0.2,5.2), cf*CFrame.new(0,2.02,1.75), c1, Enum.Material.WoodPlanks, m)
	mk(Vector3.new(1.55,0.08,2.15), rLid.CFrame*CFrame.new(0,0.16,0.1), hr, Enum.Material.Metal, m)
	mk(Vector3.new(0.95,0.1,1.55), rLid.CFrame*CFrame.new(0,0.22,0.1), Color3.fromRGB(168,52,62), nil, m)
	local top = mk(Vector3.new(4.32,0.2,3.6), cf*CFrame.new(0,2.02,-2.55), c1, Enum.Material.WoodPlanks, m); top.Name = "TapaMovil"
	local trm = mk(Vector3.new(3.52,0.1,2.85), top.CFrame*CFrame.new(0,0.11,0), c3, Enum.Material.Wood, m); trm.Name = "TapaMoldura"
	local bdg = mk(Vector3.new(2.7,0.08,2.2), top.CFrame*CFrame.new(0,-0.13,0), whC, Enum.Material.Fabric, m); bdg.Name = "TapaEmblema"
	ataud = m; ponerPj(m, cf); setTapa(ab)
end

local function animM(m, dst, dur, myTok)
	if not m or not m.PrimaryPart then return end
	local p0 = m.PrimaryPart.CFrame; local st = math.max(math.floor(dur*25),6)
	for i = 1, st do if myTok and tok~=myTok then return end; if not m.Parent or not m.PrimaryPart then return end
		m:PivotTo(p0:Lerp(dst,i/st)); setTapa(tapaAbierta); task.wait(dur/st)
	end
end

local function animP(pt, dst, dur, myTok)
	if not pt or not pt.Parent then return end
	local p0 = pt.Position; local st = math.max(math.floor(dur*25),6)
	for i = 1, st do if myTok and tok~=myTok then return end; if not pt.Parent then return end
		pt.Position = p0:Lerp(dst,i/st); task.wait(dur/st)
	end
end

local function construir()
	tok = tok + 1
	pcall(function() if lp and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then base = lp.Character.HumanoidRootPart.Position + Vector3.new(0,-3,-36) end end)
	y0 = base.Y; if folder and folder.Parent then folder:Destroy() end; if ataud and ataud.Parent then ataud:Destroy(); ataud = nil end
	nichos = {}; folder = Instance.new("Folder", ws); folder.Name = "PantojinpinpinWorld"
	mk(Vector3.new(146,1,54), CFrame.new(base.X,y0-0.5,base.Z+10), Color3.fromRGB(165,168,172), Enum.Material.Concrete)
	local wh = Color3.fromRGB(242,244,248)
	mk(Vector3.new(148,7.5,2.2), CFrame.new(base.X,y0+3.75,base.Z+38), wh, Enum.Material.Marble)
	mk(Vector3.new(2.2,7.5,54), CFrame.new(base.X-72,y0+3.75,base.Z+11), wh, Enum.Material.Marble)
	mk(Vector3.new(2.2,7.5,54), CFrame.new(base.X+72,y0+3.75,base.Z+11), wh, Enum.Material.Marble)
	local id = 0
	for _, pw in ipairs({{x=base.X-35,est="negro"},{x=base.X+35,est="cielo"}}) do
		for r = 0, 1 do for c = 0, 3 do
			id = id + 1; local nc = Vector3.new(pw.x-11.1+c*7.4, 2.675+r*5.35, base.Z)
			mk(Vector3.new(7.4,0.65,9.6), CFrame.new(nc+Vector3.new(0,-2.35,-4.4)), wh, Enum.Material.Concrete)
			mk(Vector3.new(7.4,0.65,9.6), CFrame.new(nc+Vector3.new(0,2.35,-4.4)), wh, Enum.Material.Concrete)
			mk(Vector3.new(0.65,5.35,9.6), CFrame.new(nc+Vector3.new(-3.375,0,-4.4)), wh, Enum.Material.Concrete)
			mk(Vector3.new(0.65,5.35,9.6), CFrame.new(nc+Vector3.new(3.375,0,-4.4)), wh, Enum.Material.Concrete)
			mk(Vector3.new(7.4,5.35,0.65), CFrame.new(nc+Vector3.new(0,0,-8.9)), wh, Enum.Material.Concrete)
			local pOff, pOn = nc+Vector3.new(5.4,0,0.8), nc+Vector3.new(0,0,0.65)
			local pl = mk(Vector3.new(6.1,4.05,0.35), CFrame.new((id%3==1) and pOff or pOn), wh)
			nichos[id] = {CFrame.new(nc+Vector3.new(0,-1.825,6.2)), CFrame.new(nc+Vector3.new(0,-1.825,-4.2)), pl, pOff, pOn, pw.est}
			aplLap(nichos[id])
		end end
	end
	if nichos[nIdx] then asegAtaud(nichos[nIdx][1], true, true) end
end

btn("Construir Nichos", Color3.fromRGB(35,125,85), construir)
btn("Cambiar Nicho", Color3.fromRGB(50,75,115), function() tok=tok+1; local t0=tok; nIdx=(nIdx%math.max(#nichos,1))+1; if nichos[nIdx] then asegAtaud(nichos[nIdx][1],true,true); animM(ataud,nichos[nIdx][1],0.8,t0) end end)
btn("Ataud (Poner / Abrir-Cerrar)", Color3.fromRGB(115,50,65), function() local cf=(ataud and ataud.PrimaryPart and ataud.PrimaryPart.CFrame) or (nichos[nIdx] and nichos[nIdx][1]) or CFrame.new(base.X,y0+0.25,base.Z+12); asegAtaud(cf,not tapaAbierta,false) end)
btn("Meter Ataud al Nicho y Tapar", Color3.fromRGB(35,105,120), function() local n=nichos[nIdx]; if not n then return end; tok=tok+1; local t0=tok; asegAtaud(n[1],false,false); aplLap(n); animP(n[3],n[4],0.6,t0); animM(ataud,n[1],0.8,t0); animM(ataud,n[2],1.2,t0); animP(n[3],n[5],0.7,t0) end)
btn("Quitar Tapa y Sacar Ataud", Color3.fromRGB(120,75,40), function() local n=nichos[nIdx]; if not n then return end; tok=tok+1; local t0=tok; asegAtaud(n[2],false,false); animP(n[3],n[4],0.7,t0); animM(ataud,n[1],1.1,t0) end)
