local ps  = game:GetService("Players")
local uis = game:GetService("UserInputService")
local run = game:GetService("RunService")
local tw  = game:GetService("TweenService")
local cg  = game:GetService("CoreGui")
local hs  = game:GetService("HttpService")
local lp  = ps.LocalPlayer

local cfg = {
    FREE = "https://raw.githubusercontent.com/truongghh/TT-HUB/refs/heads/main/TT_HUB_blue_lock_free.lua",
    PREM = "https://raw.githubusercontent.com/truongghh/TT-HUB/refs/heads/main/TT_HUBblue_lock_pre.lua",
    API  = "https://key.wispbyte.app/api/check",
    HK   = "123",
}

local function genv()
    return (getgenv and getgenv()) or _G
end

local function get_inject_key()
    local e = genv()
    if e then
        if type(e.PREMIUM) == "string" and e.PREMIUM ~= "" then return e.PREMIUM end
        if type(e.TTHUB_KEY) == "string" and e.TTHUB_KEY ~= "" then return e.TTHUB_KEY end
    end
    return nil
end

local function clear_inject_key()
    pcall(function()
        local e = genv()
        if e then
            e.PREMIUM = nil
            e.TTHUB_KEY = nil
        end
    end)
end

pcall(function()
    if makefolder and not isfolder("TTHUB") then makefolder("TTHUB") end
    if makefolder and not isfolder("TTHUB/licenses") then makefolder("TTHUB/licenses") end
end)

local lpath = "TTHUB/licenses/" .. tostring(lp.UserId) .. ".txt"

local function hlic()
    local ok, v = pcall(function() return isfile(lpath) end)
    return ok and v
end

local function slic(k)
    pcall(function()
        writefile(lpath, hs:JSONEncode({
            id   = lp.UserId,
            name = lp.DisplayName,
            key  = k,
            ts   = os.time(),
        }))
    end)
end

local old = cg:FindFirstChild("TTHUB")
if old then old:Destroy() end

local g = Instance.new("ScreenGui")
g.Name = "TTHUB"
g.ResetOnSpawn = false
g.IgnoreGuiInset = true
g.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
g.DisplayOrder = 999
g.Parent = cg

local r = Instance.new("Frame")
r.Size = UDim2.fromOffset(320, 200)
r.Position = UDim2.new(0.5, -160, 0.5, -100)
r.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
r.BorderSizePixel = 0
r.Active = true
r.Parent = g

local rcc = Instance.new("UICorner")
rcc.CornerRadius = UDim.new(0, 16)
rcc.Parent = r

local rss = Instance.new("UIStroke")
rss.Color = Color3.fromRGB(255, 255, 255)
rss.Thickness = 1
rss.Transparency = 0.85
rss.Parent = r

for i = 1, 4 do
    local sh = Instance.new("Frame")
    sh.Size = UDim2.new(1, i * 6, 1, i * 6)
    sh.Position = UDim2.new(0, -i * 3, 0, -i * 3)
    sh.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    sh.BackgroundTransparency = 0.6 + i * 0.08
    sh.BorderSizePixel = 0
    sh.ZIndex = r.ZIndex - i
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 16 + i * 3)
    c.Parent = sh
    sh.Parent = g
end

local ct = Instance.new("Frame")
ct.Size = UDim2.fromScale(1, 1)
ct.BackgroundTransparency = 1
ct.Parent = r

-- ===== PICKER =====
local pk = Instance.new("Frame")
pk.Size = UDim2.fromScale(1, 1)
pk.BackgroundTransparency = 1
pk.Parent = ct

local ti = Instance.new("TextLabel")
ti.Size = UDim2.new(1, -40, 0, 24)
ti.Position = UDim2.fromOffset(20, 24)
ti.BackgroundTransparency = 1
ti.Font = Enum.Font.GothamBold
ti.Text = "TT HUB"
ti.TextColor3 = Color3.fromRGB(255, 255, 255)
ti.TextSize = 15
ti.TextXAlignment = Enum.TextXAlignment.Center
ti.Parent = pk

local su = Instance.new("TextLabel")
su.Size = UDim2.new(1, -40, 0, 16)
su.Position = UDim2.fromOffset(20, 48)
su.BackgroundTransparency = 1
su.Font = Enum.Font.Gotham
su.Text = "choose your version"
su.TextColor3 = Color3.fromRGB(130, 130, 140)
su.TextSize = 11
su.TextXAlignment = Enum.TextXAlignment.Center
su.Parent = pk

local function mkbtn(parent, lbl, ico, pos, primary)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.5, -26, 0, 52)
    b.Position = pos
    b.BackgroundColor3 = primary and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(28, 28, 32)
    b.BorderSizePixel = 0
    b.Text = ""
    b.AutoButtonColor = false
    b.Parent = parent

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 10)
    c.Parent = b

    if not primary then
        local s = Instance.new("UIStroke")
        s.Color = Color3.fromRGB(255, 255, 255)
        s.Thickness = 1
        s.Transparency = 0.7
        s.Parent = b
    end

    local t = Instance.new("TextLabel")
    t.Size = UDim2.fromScale(1, 1)
    t.Position = UDim2.new(0, 0, 0, 4)
    t.BackgroundTransparency = 1
    t.Font = Enum.Font.GothamBold
    t.Text = lbl
    t.TextColor3 = primary and Color3.fromRGB(10, 10, 12) or Color3.fromRGB(255, 255, 255)
    t.TextSize = 13
    t.Parent = b

    local ic = Instance.new("TextLabel")
    ic.Size = UDim2.new(1, 0, 0, 14)
    ic.Position = UDim2.new(0, 0, 1, -18)
    ic.BackgroundTransparency = 1
    ic.Font = Enum.Font.Gotham
    ic.Text = ico
    ic.TextColor3 = primary and Color3.fromRGB(80, 80, 90) or Color3.fromRGB(150, 150, 160)
    ic.TextSize = 9
    ic.Parent = b

    local function p()
        tw:Create(b, TweenInfo.new(0.08), {
            Size = UDim2.new(0.5, -32, 0, 48),
            Position = UDim2.new(pos.X.Scale, pos.X.Offset + 3, pos.Y.Scale, pos.Y.Offset + 2),
        }):Play()
    end
    local function rl()
        tw:Create(b, TweenInfo.new(0.12), {
            Size = UDim2.new(0.5, -26, 0, 52),
            Position = pos,
        }):Play()
    end

    b.MouseButton1Down:Connect(p)
    b.MouseButton1Up:Connect(rl)
    b.MouseLeave:Connect(rl)

    return b
end

local fb = mkbtn(pk, "FREE", "no key required", UDim2.new(0.5, -140, 0, 92), true)
local pb = mkbtn(pk, "PREMIUM", "license key", UDim2.new(0.5, 6, 0, 92), false)

-- ===== KEY INPUT =====
local ki = Instance.new("Frame")
ki.Size = UDim2.fromScale(1, 1)
ki.BackgroundTransparency = 1
ki.Visible = false
ki.Parent = ct

local kt = Instance.new("TextLabel")
kt.Size = UDim2.new(1, -40, 0, 24)
kt.Position = UDim2.fromOffset(20, 18)
kt.BackgroundTransparency = 1
kt.Font = Enum.Font.GothamBold
kt.Text = "LICENSE KEY"
kt.TextColor3 = Color3.fromRGB(255, 255, 255)
kt.TextSize = 15
kt.TextXAlignment = Enum.TextXAlignment.Center
kt.Parent = ki

local ks = Instance.new("TextLabel")
ks.Size = UDim2.new(1, -40, 0, 14)
ks.Position = UDim2.fromOffset(20, 42)
ks.BackgroundTransparency = 1
ks.Font = Enum.Font.Gotham
ks.Text = "enter to verify premium access"
ks.TextColor3 = Color3.fromRGB(130, 130, 140)
ks.TextSize = 11
ks.TextXAlignment = Enum.TextXAlignment.Center
ks.Parent = ki

local kb = Instance.new("TextBox")
kb.Size = UDim2.new(1, -40, 0, 30)
kb.Position = UDim2.fromOffset(20, 66)
kb.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
kb.BorderSizePixel = 0
kb.Font = Enum.Font.Gotham
kb.PlaceholderText = "..."
kb.Text = ""
kb.TextColor3 = Color3.fromRGB(255, 255, 255)
kb.PlaceholderColor3 = Color3.fromRGB(90, 90, 100)
kb.TextSize = 12
kb.ClearTextOnFocus = false
kb.Parent = ki

local kbc = Instance.new("UICorner")
kbc.CornerRadius = UDim.new(0, 8)
kbc.Parent = kb

local kbs = Instance.new("UIStroke")
kbs.Color = Color3.fromRGB(255, 255, 255)
kbs.Thickness = 1
kbs.Transparency = 0.7
kbs.Parent = kb

local ke = Instance.new("TextLabel")
ke.Size = UDim2.new(1, -40, 0, 14)
ke.Position = UDim2.fromOffset(20, 102)
ke.BackgroundTransparency = 1
ke.Font = Enum.Font.Gotham
ke.Text = ""
ke.TextColor3 = Color3.fromRGB(220, 90, 90)
ke.TextSize = 10
ke.TextXAlignment = Enum.TextXAlignment.Center
ke.Parent = ki

local sg = Instance.new("TextButton")
sg.Size = UDim2.new(1, -40, 0, 34)
sg.Position = UDim2.fromOffset(20, 122)
sg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sg.BorderSizePixel = 0
sg.Font = Enum.Font.GothamBold
sg.Text = "VERIFY"
sg.TextColor3 = Color3.fromRGB(10, 10, 12)
sg.TextSize = 12
sg.AutoButtonColor = false
sg.Parent = ki

local sgc = Instance.new("UICorner")
sgc.CornerRadius = UDim.new(0, 8)
sgc.Parent = sg

local bk = Instance.new("TextButton")
bk.Size = UDim2.new(1, -40, 0, 16)
bk.Position = UDim2.fromOffset(20, 168)
bk.BackgroundTransparency = 1
bk.Font = Enum.Font.Gotham
bk.Text = "← back"
bk.TextColor3 = Color3.fromRGB(130, 130, 140)
bk.TextSize = 11
bk.Parent = ki

-- ===== LOADING =====
local ls = Instance.new("Frame")
ls.Size = UDim2.fromScale(1, 1)
ls.BackgroundTransparency = 1
ls.Visible = false
ls.Parent = ct

local sh = Instance.new("Frame")
sh.Size = UDim2.fromOffset(64, 64)
sh.Position = UDim2.new(0.5, -32, 0.5, -50)
sh.BackgroundTransparency = 1
sh.Parent = ls

local dc = 8
local dots = {}
for i = 1, dc do
    local d = Instance.new("Frame")
    d.Size = UDim2.fromOffset(6, 6)
    d.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    d.BorderSizePixel = 0
    d.AnchorPoint = Vector2.new(0.5, 0.5)
    d.Parent = sh
    local dcc = Instance.new("UICorner")
    dcc.CornerRadius = UDim.new(1, 0)
    dcc.Parent = d
    dots[i] = { f = d, a = (i - 1) * (math.pi * 2 / dc), al = i / dc }
end

local sa = 0
local spn = false
local scc

local function ud()
    for _, d in ipairs(dots) do
        local a = d.a + sa
        d.f.Position = UDim2.new(0.5, math.cos(a) * 22 - 3, 0.5, math.sin(a) * 22 - 3)
        d.f.BackgroundTransparency = 1 - d.al * 0.9
    end
end

local function ss()
    spn = true
    scc = run.RenderStepped:Connect(function(dt)
        sa = sa + dt * 5
        ud()
    end)
end

local function esp()
    spn = false
    if scc then scc:Disconnect(); scc = nil end
end

ud()

local ll = Instance.new("TextLabel")
ll.Size = UDim2.new(1, -40, 0, 20)
ll.Position = UDim2.new(0, 20, 0.5, 20)
ll.BackgroundTransparency = 1
ll.Font = Enum.Font.GothamBold
ll.Text = "loading…"
ll.TextColor3 = Color3.fromRGB(255, 255, 255)
ll.TextSize = 13
ll.TextXAlignment = Enum.TextXAlignment.Center
ll.Parent = ls

local sl = Instance.new("TextLabel")
sl.Size = UDim2.new(1, -40, 0, 16)
sl.Position = UDim2.new(0, 20, 0.5, 42)
sl.BackgroundTransparency = 1
sl.Font = Enum.Font.Gotham
sl.Text = "fetching script"
sl.TextColor3 = Color3.fromRGB(130, 130, 140)
sl.TextSize = 11
sl.TextXAlignment = Enum.TextXAlignment.Center
sl.Parent = ls

local function setl(m, s)
    ll.Text = m
    if s then sl.Text = s end
end

-- ===== TRANSITIONS =====
local function fade_pk(cb)
    local o = TweenInfo.new(0.25)
    tw:Create(ti, o, {TextTransparency = 1}):Play()
    tw:Create(su, o, {TextTransparency = 1}):Play()
    tw:Create(fb, o, {BackgroundTransparency = 1}):Play()
    tw:Create(pb, o, {BackgroundTransparency = 1}):Play()
    for _, b in ipairs({fb, pb}) do
        for _, ch in ipairs(b:GetChildren()) do
            if ch:IsA("TextLabel") then tw:Create(ch, o, {TextTransparency = 1}):Play() end
            if ch:IsA("UIStroke") then tw:Create(ch, o, {Transparency = 1}):Play() end
        end
    end
    task.delay(0.25, cb)
end

local function show_key()
    fade_pk(function()
        pk.Visible = false
        ki.Visible = true
        local o = TweenInfo.new(0.25)
        kt.TextTransparency = 1
        ks.TextTransparency = 1
        kb.BackgroundTransparency = 1
        kb.TextTransparency = 1
        kbs.Transparency = 1
        sg.BackgroundTransparency = 1
        sg.TextTransparency = 1
        bk.TextTransparency = 1
        ke.TextTransparency = 0
        ke.Text = ""
        sg.Text = "VERIFY"
        tw:Create(kt, o, {TextTransparency = 0}):Play()
        tw:Create(ks, o, {TextTransparency = 0}):Play()
        tw:Create(kb, o, {BackgroundTransparency = 0, TextTransparency = 0}):Play()
        tw:Create(kbs, o, {Transparency = 0.7}):Play()
        tw:Create(sg, o, {BackgroundTransparency = 0, TextTransparency = 0}):Play()
        tw:Create(bk, o, {TextTransparency = 0}):Play()
    end)
end

local function show_load(lbl)
    local o = TweenInfo.new(0.25)
    if pk.Visible then
        fade_pk(function() pk.Visible = false end)
    elseif ki.Visible then
        tw:Create(kt, o, {TextTransparency = 1}):Play()
        tw:Create(ks, o, {TextTransparency = 1}):Play()
        tw:Create(kb, o, {BackgroundTransparency = 1, TextTransparency = 1}):Play()
        tw:Create(kbs, o, {Transparency = 1}):Play()
        tw:Create(sg, o, {BackgroundTransparency = 1, TextTransparency = 1}):Play()
        tw:Create(bk, o, {TextTransparency = 1}):Play()
        tw:Create(ke, o, {TextTransparency = 1}):Play()
        task.delay(0.25, function() ki.Visible = false end)
    end
    task.delay(0.25, function()
        ls.Visible = true
        setl("loading " .. lbl .. "…", "fetching script")
        ss()
    end)
end

-- ===== CLOSE =====
local cl = false
local close

close = function()
    if cl then return end
    cl = true
    esp()
    local o = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    tw:Create(r, o, {BackgroundTransparency = 1, Size = UDim2.fromOffset(300, 180)}):Play()
    tw:Create(rss, o, {Transparency = 1}):Play()
    for _, ch in ipairs(g:GetChildren()) do
        if ch:IsA("Frame") and ch.ZIndex < r.ZIndex then
            tw:Create(ch, o, {BackgroundTransparency = 1}):Play()
        end
    end
    task.delay(0.35, function() g:Destroy() end)
end

-- ===== API =====
local function vkey(k)
    local fn = request or (syn and syn.request) or (http and http.request)
    if not fn then return false, "no request fn" end
    local ok, res = pcall(fn, {
        Url = cfg.API,
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json",
            ["X-Api-Key"] = cfg.HK,
        },
        Body = hs:JSONEncode({key = k}),
    })
    if not ok then return false, "req fail: " .. tostring(res):sub(1, 40) end
    if not res or res.StatusCode ~= 200 then
        return false, "http " .. tostring(res and res.StatusCode or "?")
    end
    local pok, data = pcall(hs.JSONDecode, hs, res.Body)
    if not pok then return false, "bad json" end
    if type(data) ~= "table" then return false, "bad resp" end
    return data.valid == true, data
end

-- ===== FETCH + EXEC =====
local function fetch(url)
    local ok, body = pcall(game.HttpGet, game, url, true)
    if not ok or not body or #body < 10 then
        return nil, tostring(body)
    end
    return body
end

local function run_script(lbl, url)
    show_load(lbl)
    task.spawn(function()
        local body, err = fetch(url)
        if not body then
            esp()
            setl("fetch failed", tostring(err):sub(1, 40))
            task.wait(1.8); close(); return
        end
        setl("executing…", "loading into game")
        task.wait(0.2)
        local fn, ce = loadstring(body, "=" .. lbl)
        if not fn then
            esp()
            setl("syntax error", "script corrupt")
            task.wait(1.8); close(); return
        end
        local ok, re = pcall(fn)
        esp()
        if ok then
            setl("✓ loaded", lbl .. " ready")
            task.wait(0.6)
        else
            setl("runtime error", tostring(re):sub(1, 40))
            task.wait(2)
        end
        close()
    end)
end

-- ===== HANDLERS =====
fb.MouseButton1Click:Connect(function()
    run_script("free", cfg.FREE)
end)

pb.MouseButton1Click:Connect(function()
    if hlic() then
        run_script("premium", cfg.PREM)
        return
    end

    local ik = get_inject_key()
    if ik then
        show_key()
        kb.Text = ik
        task.spawn(function()
            ke.Text = "checking injected key…"
            ke.TextColor3 = Color3.fromRGB(226, 162, 74)
            sg.Text = "VERIFING…"
            local valid, data = vkey(ik)
            if valid then
                slic(ik)
                clear_inject_key()
                ke.Text = "✓ injected key valid"
                ke.TextColor3 = Color3.fromRGB(60, 200, 160)
                task.wait(0.4)
                run_script("premium", cfg.PREM)
            else
                local msg
                if type(data) == "string" then msg = data
                elseif type(data) == "table" and data.reason then msg = tostring(data.reason)
                else msg = "rejected" end
                ke.Text = "injected invalid: " .. msg:sub(1, 40)
                ke.TextColor3 = Color3.fromRGB(220, 90, 90)
                sg.Text = "VERIFY"
            end
        end)
        return
    end

    show_key()
end)

local ver = false
sg.MouseButton1Click:Connect(function()
    if ver then return end
    local k = kb.Text:gsub("^%s+", ""):gsub("%s+$", "")
    if k == "" then
        ke.Text = "enter a key first"
        ke.TextColor3 = Color3.fromRGB(226, 162, 74)
        return
    end
    ver = true
    ke.Text = "checking…"
    ke.TextColor3 = Color3.fromRGB(226, 162, 74)
    sg.Text = "verifing…"
    task.spawn(function()
        local valid, data = vkey(k)
        ver = false
        if valid then
            slic(k)
            clear_inject_key()
            ke.Text = "✓ verified"
            ke.TextColor3 = Color3.fromRGB(60, 200, 160)
            task.wait(0.4)
            run_script("premium", cfg.PREM)
        else
            local msg
            if type(data) == "string" then msg = data
            elseif type(data) == "table" and data.reason then msg = tostring(data.reason)
            else msg = "rejected" end
            ke.Text = "invalid: " .. msg:sub(1, 40)
            ke.TextColor3 = Color3.fromRGB(220, 90, 90)
            sg.Text = "VERIFY"
        end
    end)
end)

bk.MouseButton1Click:Connect(function()
    local o = TweenInfo.new(0.25)
    tw:Create(kt, o, {TextTransparency = 1}):Play()
    tw:Create(ks, o, {TextTransparency = 1}):Play()
    tw:Create(kb, o, {BackgroundTransparency = 1, TextTransparency = 1}):Play()
    tw:Create(kbs, o, {Transparency = 1}):Play()
    tw:Create(sg, o, {BackgroundTransparency = 1, TextTransparency = 1}):Play()
    tw:Create(bk, o, {TextTransparency = 1}):Play()
    tw:Create(ke, o, {TextTransparency = 1}):Play()
    task.delay(0.25, function()
        ki.Visible = false
        pk.Visible = true
        ti.TextTransparency = 1
        su.TextTransparency = 1
        fb.BackgroundTransparency = 1
        pb.BackgroundTransparency = 1
        for _, b in ipairs({fb, pb}) do
            for _, ch in ipairs(b:GetChildren()) do
                if ch:IsA("TextLabel") then ch.TextTransparency = 1 end
                if ch:IsA("UIStroke") then ch.Transparency = 1 end
            end
        end
        tw:Create(ti, o, {TextTransparency = 0}):Play()
        tw:Create(su, o, {TextTransparency = 0}):Play()
        tw:Create(fb, o, {BackgroundTransparency = 0}):Play()
        tw:Create(pb, o, {BackgroundTransparency = 0}):Play()
        for _, b in ipairs({fb, pb}) do
            for _, ch in ipairs(b:GetChildren()) do
                if ch:IsA("TextLabel") then tw:Create(ch, o, {TextTransparency = 0}):Play() end
                if ch:IsA("UIStroke") then tw:Create(ch, o, {Transparency = 0.7}):Play() end
            end
        end
    end)
end)

-- ===== INTRO =====
r.BackgroundTransparency = 1
rss.Transparency = 1
for _, ch in ipairs(g:GetChildren()) do
    if ch:IsA("Frame") and ch.ZIndex < r.ZIndex then
        ch.BackgroundTransparency = 1
    end
end
ti.TextTransparency = 1
su.TextTransparency = 1
fb.BackgroundTransparency = 1
pb.BackgroundTransparency = 1
for _, b in ipairs({fb, pb}) do
    for _, ch in ipairs(b:GetChildren()) do
        if ch:IsA("TextLabel") then ch.TextTransparency = 1 end
        if ch:IsA("UIStroke") then ch.Transparency = 1 end
    end
end

r.Size = UDim2.fromOffset(300, 180)
r.Position = UDim2.new(0.5, -150, 0.5, -90)

local intro = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
tw:Create(r, intro, {BackgroundTransparency = 0, Size = UDim2.fromOffset(320, 200), Position = UDim2.new(0.5, -160, 0.5, -100)}):Play()
tw:Create(rss, intro, {Transparency = 0.85}):Play()
for _, ch in ipairs(g:GetChildren()) do
    if ch:IsA("Frame") and ch.ZIndex < r.ZIndex then
        tw:Create(ch, intro, {BackgroundTransparency = 0.6 + (r.ZIndex - ch.ZIndex) * 0.08}):Play()
    end
end
tw:Create(ti, intro, {TextTransparency = 0}):Play()
tw:Create(su, intro, {TextTransparency = 0}):Play()
for _, b in ipairs({fb, pb}) do
    tw:Create(b, intro, {BackgroundTransparency = 0}):Play()
    for _, ch in ipairs(b:GetChildren()) do
        if ch:IsA("TextLabel") then tw:Create(ch, intro, {TextTransparency = 0}):Play() end
        if ch:IsA("UIStroke") then tw:Create(ch, intro, {Transparency = 0.7}):Play() end
    end
end

-- ===== AUTO-RUN FROM INJECT =====
task.delay(0.6, function()
    local e = genv()

    if e and e.TTHUB_MODE == "free" then
        run_script("free", cfg.FREE)
        return
    end

    local ik = get_inject_key()
    if ik and not hlic() then
        show_load("premium")
        task.spawn(function()
            setl("verifying key…", "injected license")
            local valid, data = vkey(ik)
            if valid then
                slic(ik)
                clear_inject_key()
                setl("✓ verified", "running premium")
                task.wait(0.3)
                esp()
                close()
                task.wait(0.4)
                run_script("premium", cfg.PREM)
            else
                esp()
                local msg
                if type(data) == "string" then msg = data
                elseif type(data) == "table" and data.reason then msg = tostring(data.reason)
                else msg = "rejected" end
                setl("invalid key", msg:sub(1, 40))
                task.wait(1.8)
                close()
            end
        end)
        return
    end

    if ik and hlic() then
        clear_inject_key()
        run_script("premium", cfg.PREM)
        return
    end

    if e and e.TTHUB_MODE == "premium" and hlic() then
        run_script("premium", cfg.PREM)
        return
    end
end)

-- ===== DRAG =====
local dr, ds, sp
r.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dr = true
        ds = input.Position
        sp = r.Position
    end
end)
uis.InputChanged:Connect(function(input)
    if not dr then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        local d = input.Position - ds
        r.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
    end
end)
uis.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dr = false
    end
end)
