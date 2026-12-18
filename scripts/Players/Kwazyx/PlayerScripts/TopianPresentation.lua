-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local AssetImages = require(ReplicatedStorage.Shared.AssetImages);
local TopianNames = require(ReplicatedStorage.Shared.TopianNames);
local AdventureTitle = require(ReplicatedStorage.Shared.AdventureTitle);
local WorldNames = require(ReplicatedStorage.Shared.WorldNames);
local TileConfig = require(ReplicatedStorage.Shared.TileConfig);
local TileMath = require(ReplicatedStorage.Shared.TileMath);
local TopianAnimator = require(ReplicatedStorage.Character.TopianAnimator);
local FireHoseRenderer = require(ReplicatedStorage.Character.FireHoseRenderer);
local ItemEffects = require(ReplicatedStorage.Shared.ItemEffects);
local ClientSettings = require(ReplicatedStorage.Shared.ClientSettings);
local GraphicsSettings = require(ReplicatedStorage.Shared.GraphicsSettings);
local ShaderMaterials = require(ReplicatedStorage.Shared.ShaderMaterials);
local WorldSprites = require(ReplicatedStorage.Shared.WorldSprites);
local MovePrediction = require(ReplicatedStorage.Shared.MovePrediction);
local LocalActions = require(ReplicatedStorage.Shared.LocalActions);
local ScreenOverscan = require(ReplicatedStorage.Shared.ScreenOverscan);
local StaffVisibility = require(ReplicatedStorage.Shared.StaffVisibility);
local ItemAtlas = require(ReplicatedStorage.Shared.ItemAtlas);
local ItemIcon = require(ReplicatedStorage.Shared.ItemIcon);
local CreatorTitle = require(ReplicatedStorage.Shared.CreatorTitle);
local SupporterTitle = require(ReplicatedStorage.Shared.SupporterTitle);
local SupremeName = require(ReplicatedStorage.Shared.SupremeName);
local ZenithTitle = require(ReplicatedStorage.Shared.ZenithTitle);
local DoctorTitle = require(ReplicatedStorage.Shared.DoctorTitle);
local HeadChefTitle = require(ReplicatedStorage.Shared.HeadChefTitle);
local DungeonTitle = require(ReplicatedStorage.Shared.DungeonTitle);
local BonfireTitle = require(ReplicatedStorage.Shared.BonfireTitle);
local RiftTitle = require(ReplicatedStorage.Shared.RiftTitle);
local FireflyTitle = require(ReplicatedStorage.Shared.FireflyTitle);
local VoidTerminalTitle = require(ReplicatedStorage.Shared.VoidTerminalTitle);
local GhostbreakerTitle = require(ReplicatedStorage.Shared.GhostbreakerTitle);
local ReefChampionTitle = require(ReplicatedStorage.Shared.ReefChampionTitle);
local GuildTag = require(ReplicatedStorage.Shared.GuildTag);
local RoleQuests = require(ReplicatedStorage.Shared.RoleQuests);
local CosmeticStyles = require(ReplicatedStorage.Shared.CosmeticStyles);
local GameAudio = require(ReplicatedStorage.Shared.GameAudio);
local HarvestBonfireConfig = require(ReplicatedStorage.Shared.HarvestBonfireConfig);
local BonfireWearables = require(ReplicatedStorage.Shared.BonfireWearables);
local ChatCompatibility = require(ReplicatedStorage.Shared.ChatCompatibility);
ChatCompatibility.Start();
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local WrenchPlayer = ReplicatedStorage:WaitForChild("Events"):WaitForChild("WrenchPlayer");
local u1 = TileConfig.TILE_SIZE_Y / 32;
local u2 = {};
local u3 = FireHoseRenderer.new();
local u4 = nil;
local u5 = nil;
local os_clock_ret = os.clock();
local u6 = WorldSprites.Clock();
local TopianEffects = workspace:FindFirstChild("TopianEffects");

if not TopianEffects then
    TopianEffects = Instance.new("Folder");
    TopianEffects.Name = "TopianEffects";
    TopianEffects.Parent = workspace;
end;

local u7 = {};
local u8 = WorldSprites.Layer("AvatarParticles");
local u9 = WorldSprites.Clock();
local u10 = AssetImages.Get("particles.png");
local u11 = AssetImages.Get("battle_particle_spark.png");
local Vector2_new_ret = Vector2.new(32, 32);
local Vector2_new_ret2 = Vector2.new(64, 64);
local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 84);
local Color3_fromRGB_ret2 = Color3.fromRGB(192, 96, 255);
local Color3_new_ret = Color3.new(1, 1, 1);

local function spawnAvatarParticle(p12: vector, p13: number, p14: string, p15: vector?, p16: number?, p17: number?, p18: number?, p19) -- Line: 143
    -- upvalues: u1 (copy), WorldSprites (copy), u8 (copy), u11 (copy), Vector2_new_ret2 (copy), u10 (copy), Vector2_new_ret (copy), Color3_new_ret (copy), u7 (copy)
    local v20 = p14 == "FloatingLeaf" and true or p14 == "AutumnLeaf";
    local v21 = p14 == "Ember";

    if not p15 then
        if v20 then
            local v22 = math.random(-12, 12) * u1;
            p15 = Vector3.new(v22, -16 * u1, 0.16);
        elseif v21 then
            local v23 = math.random(-10, 10) * u1;
            local v24 = math.random(-6, 12) * u1;
            p15 = Vector3.new(v23, v24, 0.2);
        else
            p15 = Vector3.new(p13 * 5 * u1, -6 * u1, 0.16);
        end;
    end;

    local v25 = p12 + p15;
    local v26 = WorldSprites.Acquire(u8, v25.Z);

    if not v26 then
        return;
    end;

    if v21 then
        local math_random_ret = math.random(0, 3);
        WorldSprites.Look(v26, u11, Vector2.new(math_random_ret % 2 * 64, math_random_ret // 2 * 64), Vector2_new_ret2);
    else
        local Look = WorldSprites.Look;
        local v27;

        if v20 then
            v27 = Vector2.new(math.random(1, 4) * 32, 160);
        else
            v27 = Vector2.new(320, 0);
        end;

        Look(v26, u10, v27, Vector2_new_ret);
    end;

    WorldSprites.Tint(v26, p19 or Color3_new_ret);
    local v28 = {
        sprite = v26,
        kind = p14,
        birth = os.clock()
    };
    local v29;

    if v21 then
        v29 = 0.55 + math.random() * 0.35;
    else
        v29 = v20 and 0.85 or 0.5;
    end;

    v28.duration = v29;
    v28.facing = p16 or p13;
    v28.initialRotation = math.random(0, 360);
    v28.basePosition = v25;

    if not p18 then
        if v21 then
            p18 = 8 + math.random() * 6;
        else
            p18 = v20 and 18 or 3.2;
        end;
    end;

    v28.size = p18 * u1;
    v28.rise = p17;
    table.insert(u7, v28);
end;

local function spawnDeathAngelParticle(p30: vector, p31: number) -- Line: 173
    -- upvalues: WorldSprites (copy), u8 (copy), Color3_new_ret (copy), u7 (copy), u1 (copy)
    local v32 = p30 + Vector3.new(0, 0.6, 0.18);
    local v33 = WorldSprites.Acquire(u8, v32.Z, 2);

    if not v33 then
        return;
    end;

    WorldSprites.Tint(v33, Color3_new_ret);
    local v34 = {
        kind = "Angel",
        duration = 7.5,
        initialRotation = 0,
        sprite = v33,
        birth = os.clock(),
        facing = p31,
        basePosition = v32,
        size = 32 * u1
    };
    table.insert(u7, v34);
end;

local function stepCosmeticAura(p35: table, p36: any, p37: boolean, p38: boolean, p39: number, p40: vector, p41: number, p42: number, p43: boolean) -- Line: 194
    -- upvalues: CosmeticStyles (copy), AssetImages (copy), GuiService (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), spawnAvatarParticle (copy), u1 (copy)
    local v44 = CosmeticStyles.Of(p35.player, "aura");
    local v45;

    if v44 == "none" or (not p37 or p38) then
        v45 = nil;
    else
        v45 = CosmeticStyles.GetAura(v44);
    end;

    if not (v45 and (v45.backSheet and v45.frontSheet)) then
        if p35.auraBack then
            p35.auraBack.Visible = false;
        end;

        if p35.auraFront then
            p35.auraFront.Visible = false;
        end;

        return;
    end;

    if not p35.auraBack then
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "CosmeticAuraBack";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.ZIndex = 4;
        ImageLabel.Parent = p36.gui;
        p35.auraBack = ImageLabel;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "CosmeticAuraFront";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.ZIndex = 65;
        ImageLabel2.Parent = p36.gui;
        p35.auraFront = ImageLabel2;
    end;

    local auraBack = p35.auraBack;
    local auraFront = p35.auraFront;

    if p35.auraId ~= v45.id then
        p35.auraId = v45.id;
        local v46;

        if v45.pixelated then
            v46 = Enum.ResamplerMode.Pixelated;
        else
            v46 = Enum.ResamplerMode.Default;
        end;

        local v47 = v45.displaySize / 416;
        local UDim2_fromScale_ret = UDim2.fromScale(v47, v47);
        auraBack.Image = AssetImages.Get(v45.backSheet);
        auraFront.Image = AssetImages.Get(v45.frontSheet);
        auraBack.ImageRectSize = Vector2.new(v45.cellSize, v45.cellSize);
        auraFront.ImageRectSize = Vector2.new(v45.cellSize, v45.cellSize);
        auraBack.Size = UDim2_fromScale_ret;
        auraFront.Size = UDim2_fromScale_ret;
        auraBack.ResampleMode = v46;
        auraFront.ResampleMode = v46;
    end;

    local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5 + (v45.offsetY + p36.torsoY * 0.35) / 416);
    auraBack.Position = UDim2_fromScale_ret;
    auraFront.Position = UDim2_fromScale_ret;
    auraBack.Visible = true;
    auraFront.Visible = true;
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v48 = CosmeticStyles.AuraFrame(v45, p39, ReducedMotionEnabled);
    local Vector2_new_ret3 = Vector2.new(v48 % v45.cols * v45.cellSize, v48 // v45.cols * v45.cellSize);
    auraBack.ImageRectOffset = Vector2_new_ret3;
    auraFront.ImageRectOffset = Vector2_new_ret3;

    if (p35.nextAuraParticleAt or 0) <= p39 then
        local v49 = p43 or p42 > 1.2;
        p35.nextAuraParticleAt = p39 + (ReducedMotionEnabled and 0.58 or (p43 and 0.11 or (v49 and 0.14 or 0.28)));
        local v50 = v45.id == "aura_eclipse";
        local v51;

        if v50 then
            local v52 = not p35.auraParticleToggle;
            p35.auraParticleToggle = v52;

            if v52 then
                v51 = Color3_fromRGB_ret;
            else
                v51 = Color3_fromRGB_ret2;
            end;
        else
            v51 = nil;
        end;

        local v53;

        if v49 then
            v53 = -p41 * math.random(6, 20);
        else
            v53 = math.random(-20, 20);
        end;

        local v54;

        if v50 then
            v54 = math.random(-12, 24);
        else
            v54 = math.random(-14, 12);
        end;

        local v55;

        if v49 then
            v55 = -p41 * (0.75 + math.random() * 0.55);
        else
            v55 = (math.random() - 0.5) * 0.65;
        end;

        local Vector3_new_ret = Vector3.new(v53 * u1, v54 * u1, 0.2);
        local v56;

        if v50 then
            v56 = 18 + math.random(0, 10);
        else
            v56 = 16 + math.random(0, 8);
        end;

        local v57;

        if v49 then
            v57 = 7 + math.random(0, 4);
        else
            v57 = 6 + math.random(0, 3);
        end;

        spawnAvatarParticle(p40, p41, "Ember", Vector3_new_ret, v55, v56, v57, v51);
    end;
end;

local u58 = nil;

local function getDeathScreen() -- Line: 284
    -- upvalues: u58 (ref), PlayerGui (copy)
    local v59 = u58 and (u58.Parent and u58:FindFirstChild("Flash"));

    if v59 then
        return v59;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "TopianDeathScreen";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 100;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.Parent = PlayerGui;
    u58 = ScreenGui;
    local Frame = Instance.new("Frame");
    Frame.Name = "Flash";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.fromRGB(240, 50, 50);
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;

    return Frame;
end;

local function showDeathScreen() -- Line: 307
    -- upvalues: getDeathScreen (copy), TweenService (copy)
    local v60 = getDeathScreen();
    v60.BackgroundTransparency = 0.45;
    TweenService:Create(v60, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play();
end;

local function interpolate(p61: table, p62: number) -- Line: 318
    local samples = p61.samples;
    local v63 = samples[#samples];
    local Position = p61.root.Position;
    local Character = p61.player.Character;
    local v64;

    if Character then
        v64 = Character:GetAttribute("WorldEpoch");
    else
        v64 = nil;
    end;

    if v64 ~= p61.epoch or (Position - v63.position).Magnitude > 10 then
        p61.epoch = v64;
        table.clear(samples);
        samples[1] = {
            time = p62,
            position = Position
        };

        return Position;
    end;

    if Position ~= v63.position then
        if p62 - v63.time > 0.12 then
            samples[#samples + 1] = {
                time = p62 - 0.03333333333333333,
                position = v63.position
            };
        end;

        samples[#samples + 1] = {
            time = p62,
            position = Position
        };
    end;

    local v65 = p62 - 0.065;

    while #samples > 1 and samples[2].time <= v65 do
        table.remove(samples, 1);
    end;

    local v66 = samples[1];
    local v67 = samples[2];

    if not v67 then
        return v66.position;
    end;

    local math_clamp_ret = math.clamp((v65 - v66.time) / (v67.time - v66.time), 0, 1);

    return v66.position:Lerp(v67.position, math_clamp_ret);
end;

local u68 = false;
local u69 = nil;
local u70 = "";

local function hasWorldAccess(p71: number) -- Line: 355
    -- upvalues: u70 (ref)
    local v72;

    if u70 == "" then
        v72 = false;
    else
        v72 = string.find("," .. u70 .. ",", "," .. p71 .. ",", 1, true) ~= nil;
    end;

    return v72;
end;

local u73 = {};
local u74 = ClientSettings.Get("dt") == true;
ClientSettings.Changed:Connect(function(p75: string?) -- Line: 360
    -- upvalues: ClientSettings (copy), u74 (ref), u73 (copy)
    if p75 ~= nil and p75 ~= "dt" then
        return;
    end;

    local v76 = ClientSettings.Get("dt") == true;

    if v76 ~= u74 then
        u74 = v76;

        for _, v in pairs(u73) do
            v();
        end;
    end;
end);
task.spawn(function() -- Line: 368
    -- upvalues: WorldNames (copy), LocalPlayer (copy), u68 (ref), u69 (ref), u70 (ref), u73 (copy)
    while true do
        task.wait(0.25);
        local v77 = WorldNames.Folder(LocalPlayer);
        local v78;

        if v77 == nil then
            v78 = false;
        else
            v78 = v77:GetAttribute("ShowUserIds") == true;
        end;

        local v79;

        if v77 then
            v79 = v77:GetAttribute("OwnerUserId");
        else
            v79 = nil;
        end;

        if typeof(v79) ~= "number" or v79 == 0 then
            v79 = nil;
        end;

        local v80;

        if v77 then
            v80 = v77:GetAttribute("AccessUserIds");
        else
            v80 = nil;
        end;

        local v81 = typeof(v80) ~= "string" and "" or v80;

        if v78 ~= u68 or (v79 ~= u69 or v81 ~= u70) then
            u68 = v78;
            u69 = v79;
            u70 = v81;

            for _, v in pairs(u73) do
                v();
            end;
        end;
    end;
end);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 214, 94);
local Color3_fromRGB_ret4 = Color3.fromRGB(248, 180, 66);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 247, 214);
local u82 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 1.05 or 1.12;
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_fromRGB_ret6 = Color3.fromRGB(4, 12, 20);

local function shadowRichText(p83: string) -- Line: 414
    return p83:gsub("(<font%s+[^>]-)color%s*=%s*\"[^\"]*\"", "%1color=\"#040c14\""):gsub("(<font%s+[^>]-)color%s*=%s*\'[^\']*\'", "%1color=\'#040c14\'");
end;

local u84 = nil;
task.spawn(function() -- Line: 424
    -- upvalues: Font_new_ret (copy), u84 (ref)
    local TextService = game:GetService("TextService");
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Font = Font_new_ret;
    GetTextBoundsParams.Size = 15;
    GetTextBoundsParams.Width = 1000;

    local function width(p85: string) -- Line: 430
        -- upvalues: GetTextBoundsParams (copy), TextService (copy)
        GetTextBoundsParams.Text = p85;
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

        if success then
            return result.X;
        end;

        return nil;
    end;

    local v86 = {};

    for i = 1, 9 do
        local v87 = ("of Legend"):sub(i, i);
        local v88;

        if v87 == " " then
            v88 = i;
        else
            GetTextBoundsParams.Text = ("of Legend"):sub(1, i);
            local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
            local v89;

            if success then
                v89 = result.X;
            else
                v89 = nil;
            end;

            GetTextBoundsParams.Text = v87;
            local success2, result2 = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
            local v90;

            if success2 then
                v90 = result2.X;
            else
                v90 = nil;
            end;

            if not (v89 and v90) then
                return;
            end;

            local v91 = v89 - v90;
            local v92 = {
                char = v87,
                x = math.floor(v91 + 0.5),
                center = v91 + v90 / 2
            };
            table.insert(v86, v92);
            v88 = i;
        end;
    end;

    u84 = v86;
end);
local u93 = {};

local function nameText(p94: userdata, p95: number, p96: boolean?) -- Line: 467
    -- upvalues: Font_new_ret (copy), Color3_fromRGB_ret6 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromOffset(0, 24);
    TextLabel.ZIndex = p95;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 15;

    if p96 then
        TextLabel.Position = UDim2.fromOffset(1, 1);
        TextLabel.TextColor3 = Color3_fromRGB_ret6;
        TextLabel.TextTransparency = 0.58;
    else
        TextLabel.TextColor3 = Color3.new(1, 1, 1);
    end;

    TextLabel.Parent = p94;

    return TextLabel;
end;

local function pixel(p97: userdata, p98: number, p99: number) -- Line: 486
    -- upvalues: Color3_fromRGB_ret3 (copy)
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(p99, p99);
    Frame.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p98;
    Frame.Visible = false;
    Frame.Parent = p97;

    return Frame;
end;

local function makeLegendFx(u100: userdata, p101: userdata, p102: userdata, p103: userdata) -- Line: 498
    -- upvalues: Color3_fromRGB_ret3 (copy), ItemIcon (copy), ItemAtlas (copy), Color3_fromRGB_ret5 (copy), Font_new_ret (copy), Color3_fromRGB_ret6 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "LegendOrb";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(22, 22);
    Frame.LayoutOrder = -1;
    Frame.Visible = false;
    Frame.Parent = p102;

    local function disc(p104: number, p105: number, p106: number) -- Line: 506
        -- upvalues: Color3_fromRGB_ret3 (ref), Frame (copy)
        local Frame2 = Instance.new("Frame");
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Position = UDim2.fromScale(0.5, 0.5);
        Frame2.Size = UDim2.fromOffset(p104, p104);
        Frame2.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame2.BackgroundTransparency = p105;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = p106;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(1, 0);
        UICorner.Parent = Frame2;
        Frame2.Parent = Frame;

        return Frame2;
    end;

    local v107 = disc(28, 0.9, 1);
    local v108 = disc(18, 0.72, 2);
    ItemIcon.Draw(Frame, ItemAtlas[1794], UDim2.fromOffset(20, 20), true);
    local ItemIcon2 = Frame:FindFirstChild("ItemIcon");
    ItemIcon2.ZIndex = 3;
    ItemIcon2.ResampleMode = Enum.ResamplerMode.Default;
    local v109 = {};

    for i = 1, 3 do
        local Frame2 = Instance.new("Frame");
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Size = UDim2.fromOffset(2, 2);
        Frame2.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 4;
        Frame2.Visible = false;
        Frame2.Parent = Frame;
        Frame2.Name = "LegendMote";
        Frame2.BackgroundColor3 = Color3_fromRGB_ret5;
        table.insert(v109, Frame2);
        local _ = i;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromOffset(0, 24);
    TextLabel.ZIndex = 3;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 15;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.Parent = p103;
    TextLabel.Name = "LegendShine";
    TextLabel.TextColor3 = Color3_fromRGB_ret5;
    TextLabel.Visible = false;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 18;
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.4, 1),
        NumberSequenceKeypoint.new(0.5, 0.05),
        NumberSequenceKeypoint.new(0.6, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Offset = Vector2.new(-1, 0);
    UIGradient.Parent = TextLabel;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "LegendWord";
    Frame2.LayoutOrder = 2;
    Frame2.BackgroundTransparency = 1;
    Frame2.AutomaticSize = Enum.AutomaticSize.X;
    Frame2.Size = UDim2.fromOffset(0, 24);
    Frame2.Visible = false;
    Frame2.Parent = p102;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel2.Size = UDim2.fromOffset(0, 24);
    TextLabel2.ZIndex = 1;
    TextLabel2.FontFace = Font_new_ret;
    TextLabel2.TextSize = 15;
    TextLabel2.Position = UDim2.fromOffset(1, 1);
    TextLabel2.TextColor3 = Color3_fromRGB_ret6;
    TextLabel2.TextTransparency = 0.58;
    TextLabel2.Parent = Frame2;
    TextLabel2.Text = "of Legend";
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel3.Size = UDim2.fromOffset(0, 24);
    TextLabel3.ZIndex = 2;
    TextLabel3.FontFace = Font_new_ret;
    TextLabel3.TextSize = 15;
    TextLabel3.TextColor3 = Color3.new(1, 1, 1);
    TextLabel3.Parent = Frame2;
    TextLabel3.Text = "of Legend";
    TextLabel3.TextColor3 = Color3_fromRGB_ret3;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "LegendIds";
    Frame3.LayoutOrder = 3;
    Frame3.BackgroundTransparency = 1;
    Frame3.AutomaticSize = Enum.AutomaticSize.X;
    Frame3.Size = UDim2.fromOffset(0, 24);
    Frame3.Visible = false;
    Frame3.Parent = p102;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel4.Size = UDim2.fromOffset(0, 24);
    TextLabel4.ZIndex = 1;
    TextLabel4.FontFace = Font_new_ret;
    TextLabel4.TextSize = 15;
    TextLabel4.Position = UDim2.fromOffset(1, 1);
    TextLabel4.TextColor3 = Color3_fromRGB_ret6;
    TextLabel4.TextTransparency = 0.58;
    TextLabel4.Parent = Frame3;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel5.Size = UDim2.fromOffset(0, 24);
    TextLabel5.ZIndex = 2;
    TextLabel5.FontFace = Font_new_ret;
    TextLabel5.TextSize = 15;
    TextLabel5.TextColor3 = Color3.new(1, 1, 1);
    TextLabel5.Parent = Frame3;
    TextLabel5.RichText = true;

    local function layer(p110: string, p111: number) -- Line: 584
        -- upvalues: u100 (copy)
        local Frame4 = Instance.new("Frame");
        Frame4.Name = p110;
        Frame4.BackgroundTransparency = 1;
        Frame4.Size = UDim2.fromScale(1, 1);
        Frame4.ZIndex = p111;
        Frame4.Visible = false;
        Frame4.Parent = u100;

        return Frame4;
    end;

    local Frame4 = Instance.new("Frame");
    Frame4.Name = "LegendBack";
    Frame4.BackgroundTransparency = 1;
    Frame4.Size = UDim2.fromScale(1, 1);
    Frame4.ZIndex = 0;
    Frame4.Visible = false;
    Frame4.Parent = u100;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "LegendFront";
    Frame5.BackgroundTransparency = 1;
    Frame5.Size = UDim2.fromScale(1, 1);
    Frame5.ZIndex = 6;
    Frame5.Visible = false;
    Frame5.Parent = u100;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "LegendPulse";
    Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame6.BackgroundTransparency = 1;
    Frame6.Visible = false;
    Frame6.Parent = Frame4;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame6;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret3;
    UIStroke.Parent = Frame6;
    local v112 = {};
    local v113 = {};

    for i = 1, 6 do
        local Frame7 = Instance.new("Frame");
        Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame7.Size = UDim2.fromOffset(2, 2);
        Frame7.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame7.BorderSizePixel = 0;
        Frame7.ZIndex = 1;
        Frame7.Visible = false;
        Frame7.Parent = Frame5;
        Frame7.Name = "LegendSpark";
        Frame7.BackgroundColor3 = Color3_fromRGB_ret5;
        v112[i] = Frame7;
        v113[i] = 0;
        local _ = i;
    end;

    local v114 = {};

    for i = 1, 10 do
        local Frame7 = Instance.new("Frame");
        Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame7.Size = UDim2.fromOffset(2, 2);
        Frame7.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame7.BorderSizePixel = 0;
        Frame7.ZIndex = 1;
        Frame7.Visible = false;
        Frame7.Parent = Frame4;
        Frame7.Name = "LegendEmber";
        table.insert(v114, {
            born = (-1 / 0),
            life = 1,
            x = 0,
            y = 0,
            rise = 0,
            sway = 0,
            frame = Frame7
        });
        local _ = i;
    end;

    local v115 = {};

    for i = 1, 4 do
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "LegendStar";
        Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame7.BackgroundTransparency = 1;
        Frame7.Visible = false;
        Frame7.Parent = Frame5;
        local _ = i;

        for _, v in ipairs({ UDim2.new(1, 0, 0, 1), UDim2.new(0, 1, 1, 0) }) do
            local Frame8 = Instance.new("Frame");
            Frame8.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame8.Position = UDim2.fromScale(0.5, 0.5);
            Frame8.Size = v;
            Frame8.BackgroundColor3 = Color3_fromRGB_ret5;
            Frame8.BackgroundTransparency = 0.15;
            Frame8.BorderSizePixel = 0;
            Frame8.ZIndex = 2;
            Frame8.Parent = Frame7;
        end;

        table.insert(v115, {
            born = (-1 / 0),
            root = Frame7
        });
    end;

    local os_clock_ret2 = os.clock();
    local u116 = nil;

    local function remeasure() -- Line: 648
        -- upvalues: u116 (ref)
        u116.geometry = nil;
    end;

    for _, v in ipairs({
        p102,
        p103,
        Frame2,
        Frame,
        u100
    }) do
        v:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    end;

    u116 = {
        active = false,
        burst = -1,
        letters = nil,
        geometry = nil,
        born = os_clock_ret2,
        rng = Random.new(),
        nextEmber = os_clock_ret2,
        nextTwinkle = os_clock_ret2 + 0.4,
        scale = p101,
        row = p102,
        holder = Frame,
        orb = ItemIcon2,
        halo = v108,
        glow = v107,
        motes = v109,
        nameHolder = p103,
        shine = TextLabel,
        gradient = UIGradient,
        word = Frame2,
        wordLabel = TextLabel3,
        wordShadow = TextLabel2,
        ids = Frame3,
        idsLabel = TextLabel5,
        idsShadow = TextLabel4,
        back = Frame4,
        front = Frame5,
        ring = Frame6,
        ringStroke = UIStroke,
        sparks = v112,
        sparkAngles = v113,
        embers = v114,
        twinkles = v115
    };

    return u116;
end;

local function buildLetters(p117: table, p118: table) -- Line: 665
    -- upvalues: Font_new_ret (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret3 (copy)
    local v119 = {};

    for _, v in ipairs(p118) do
        local word = p117.word;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.Size = UDim2.fromOffset(0, 24);
        TextLabel.ZIndex = 1;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.TextSize = 15;
        TextLabel.Position = UDim2.fromOffset(1, 1);
        TextLabel.TextColor3 = Color3_fromRGB_ret6;
        TextLabel.TextTransparency = 0.58;
        TextLabel.Parent = word;
        TextLabel.Text = v.char;
        local word2 = p117.word;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel2.Size = UDim2.fromOffset(0, 24);
        TextLabel2.ZIndex = 2;
        TextLabel2.FontFace = Font_new_ret;
        TextLabel2.TextSize = 15;
        TextLabel2.TextColor3 = Color3.new(1, 1, 1);
        TextLabel2.Parent = word2;
        TextLabel2.Text = v.char;
        TextLabel2.TextColor3 = Color3_fromRGB_ret3;
        table.insert(v119, {
            label = TextLabel2,
            shadow = TextLabel,
            x = v.x,
            center = v.center
        });
    end;

    p117.wordLabel.TextTransparency = 1;
    p117.wordShadow.TextTransparency = 1;
    p117.letters = v119;
end;

local function hideLegendParticles(p120: table) -- Line: 681
    p120.ring.Visible = false;

    for _, v in ipairs(p120.sparks) do
        v.Visible = false;
    end;

    for _, v in ipairs(p120.embers) do
        v.frame.Visible = false;
        v.born = (-1 / 0);
    end;

    for _, v in ipairs(p120.twinkles) do
        v.root.Visible = false;
        v.born = (-1 / 0);
    end;

    for _, v in ipairs(p120.motes) do
        v.Visible = false;
    end;
end;

local function smooth(p121: number) -- Line: 689
    return p121 * p121 * (3 - p121 * 2);
end;

local u122 = 0;
RunService.RenderStepped:Connect(function() -- Line: 693
    -- upvalues: u93 (copy), u122 (ref), GraphicsSettings (copy), GuiService (copy), u84 (ref), buildLetters (copy), hideLegendParticles (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret5 (copy)
    if next(u93) == nil then
        return;
    end;

    local os_clock_ret2 = os.clock();

    if os_clock_ret2 < u122 then
        return;
    end;

    u122 = os_clock_ret2 + GraphicsSettings.AnimationInterval();
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v123 = GraphicsSettings.ParticleRate();
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i, v in pairs(u93) do
        if v.active and (i.Enabled and not GraphicsSettings.CrowdLite(i)) then
            local Adornee = i.Adornee;

            if not (workspace_CurrentCamera and (Adornee and (Adornee:IsA("BasePart") and (Adornee.Position - workspace_CurrentCamera.CFrame.Position).Magnitude > i.MaxDistance))) then
                local v124 = u84;

                if v124 and not v.letters then
                    buildLetters(v, v124);
                end;

                local v125 = os_clock_ret2 - v.born;
                local v126 = v125 % 4.6;
                local v127 = ReducedMotionEnabled and 1 or v126 / 0.55;
                local math_max_ret = math.max(0, 1 - v127);
                local v128 = ReducedMotionEnabled and 0.5 or (math.sin(v125 * 2.6) + 1) / 2;
                local v129 = ReducedMotionEnabled and 0 or math.sin(v125 * 2.1) * 1.5;
                local UDim2_new_ret = UDim2.new(0.5, 0, 0.5, v129);
                v.orb.Position = UDim2_new_ret;
                local glow = v.glow;
                v.halo.Position = UDim2_new_ret;
                glow.Position = UDim2_new_ret;
                local v130 = v128 * 5 + 16 + math_max_ret * 7;
                local v131 = v128 * 9 + 24 + math_max_ret * 12;
                v.halo.Size = UDim2.fromOffset(v130, v130);
                v.halo.BackgroundTransparency = 0.8 - v128 * 0.16 - math_max_ret * 0.3;
                v.glow.Size = UDim2.fromOffset(v131, v131);
                v.glow.BackgroundTransparency = 0.93 - v128 * 0.06 - math_max_ret * 0.12;

                if ReducedMotionEnabled then
                    v.gradient.Offset = Vector2.new(-1, 0);
                    hideLegendParticles(v);
                    local letters = v.letters;

                    if letters then
                        for i2, v2 in ipairs(letters) do
                            local v132 = (math.sin(-i2 * 0.55) + 1) / 2;
                            v2.label.TextColor3 = Color3_fromRGB_ret4:Lerp(Color3_fromRGB_ret3, v132);
                            v2.label.Position = UDim2.fromOffset(v2.x, 0);
                            v2.shadow.Position = UDim2.fromOffset(v2.x + 1, 1);
                        end;
                    end;
                else
                    local v133 = v;

                    for i2, v2 in ipairs(v.motes) do
                        local v134 = v125 * 2.4 + i2 * 2.0943951023931953;
                        local v135 = math.sin(v134) > 0;
                        v2.Visible = true;
                        local UDim2_new = UDim2.new;
                        local v136 = math.cos(v134) * 13;
                        local math_round_ret = math.round(v136);
                        local v137 = v129 + math.sin(v134) * 4;
                        v2.Position = UDim2_new(0.5, math_round_ret, 0.5, (math.round(v137)));
                        v2.ZIndex = v135 and 4 or 0;
                        v2.BackgroundTransparency = v135 and 0 or 0.5;
                    end;

                    local geometry = v133.geometry;

                    if not geometry then
                        local AbsolutePosition = v133.back.AbsolutePosition;
                        local Scale = v133.scale.Scale;

                        local function place(p138: userdata) -- Line: 758
                            -- upvalues: AbsolutePosition (copy), Scale (copy)
                            return (p138.AbsolutePosition - AbsolutePosition) / Scale, p138.AbsoluteSize / Scale;
                        end;

                        local row = v133.row;
                        local holder = v133.holder;
                        local word = v133.word;
                        local nameHolder = v133.nameHolder;
                        geometry = {
                            rowPos = (row.AbsolutePosition - AbsolutePosition) / Scale,
                            rowSize = row.AbsoluteSize / Scale,
                            holderPos = (holder.AbsolutePosition - AbsolutePosition) / Scale,
                            holderSize = holder.AbsoluteSize / Scale,
                            wordPos = (word.AbsolutePosition - AbsolutePosition) / Scale,
                            wordSize = word.AbsoluteSize / Scale,
                            namePos = (nameHolder.AbsolutePosition - AbsolutePosition) / Scale,
                            nameSize = nameHolder.AbsoluteSize / Scale
                        };
                        v133.geometry = geometry;
                    end;

                    local rowPos = geometry.rowPos;
                    local v139 = geometry.holderPos + geometry.holderSize / 2;
                    local wordPos = geometry.wordPos;
                    local X = wordPos.X;
                    local v140 = wordPos.X + geometry.wordSize.X;
                    local namePos = geometry.namePos;
                    local nameSize = geometry.nameSize;
                    local v141 = rowPos.Y + geometry.rowSize.Y / 2;
                    local math_floor_ret = math.floor(v125 / 4.6);

                    if math_floor_ret ~= v133.burst then
                        v133.burst = math_floor_ret;

                        for i2 in ipairs(v133.sparkAngles) do
                            v133.sparkAngles[i2] = (i2 + v133.rng:NextNumber(-0.35, 0.35)) * 1.0471975511965976;
                        end;
                    end;

                    if v127 < 1 then
                        local v142 = 1 - (1 - v127) ^ 3;
                        local v143 = 18 + v142 * 40;
                        v133.ring.Visible = true;
                        v133.ring.Position = UDim2.fromOffset(v139.X, v139.Y);
                        v133.ring.Size = UDim2.fromOffset(v143, v143);
                        v133.ringStroke.Thickness = 2 - v127 * 1.2;
                        v133.ringStroke.Transparency = 0.15 + v127 * 0.85;

                        for i2, v2 in ipairs(v133.sparks) do
                            local v144 = v133.sparkAngles[i2];
                            local v145 = 6 + v142 * 22;
                            v2.Visible = true;
                            local UDim2_fromOffset = UDim2.fromOffset;
                            local v146 = v139.X + math.cos(v144) * v145;
                            local math_round_ret = math.round(v146);
                            local v147 = v139.Y + math.sin(v144) * v145;
                            v2.Position = UDim2_fromOffset(math_round_ret, (math.round(v147)));
                            v2.BackgroundTransparency = v127 * v127;
                        end;
                    elseif v133.ring.Visible then
                        v133.ring.Visible = false;

                        for _, v2 in ipairs(v133.sparks) do
                            v2.Visible = false;
                        end;
                    end;

                    local v148 = (v126 - 0.1) / 0.95;
                    local v149;

                    if v148 >= 0 and v148 <= 1 then
                        local v150 = v139.X + 8;
                        v149 = v150 + (v140 + 6 - v150) * (v148 * v148 * (3 - v148 * 2));
                    else
                        v149 = (-1 / 0);
                    end;

                    local X2 = nameSize.X;
                    v133.gradient.Offset = Vector2.new((v149 == (-1 / 0) or X2 < 1) and -1 or (v149 - namePos.X) / X2 - 0.5, 0);
                    local letters = v133.letters;

                    if letters then
                        for i2, v2 in ipairs(letters) do
                            local v151 = (math.sin(v125 * 2.2 - i2 * 0.55) + 1) / 2;
                            local v152 = Color3_fromRGB_ret4:Lerp(Color3_fromRGB_ret3, v151);

                            if v151 > 0.75 then
                                v152 = v152:Lerp(Color3_fromRGB_ret5, (v151 - 0.75) * 2);
                            end;

                            local v153 = 1 - math.abs(v149 - (X + v2.center)) / 9;
                            local math_max_ret2 = math.max(0, v153);
                            local v154 = math.sin(v125 * 3 - i2 * 0.6) * 1.2 - math_max_ret2 * 2.5;
                            local math_round_ret = math.round(v154);
                            v2.label.TextColor3 = v152:Lerp(Color3_fromRGB_ret5, math_max_ret2);
                            v2.label.Position = UDim2.fromOffset(v2.x, math_round_ret);
                            v2.shadow.Position = UDim2.fromOffset(v2.x + 1, math_round_ret + 1);
                        end;
                    end;

                    if v123 > 0.05 and (v133.nextEmber <= os_clock_ret2 and v140 - rowPos.X > 8) then
                        v133.nextEmber = os_clock_ret2 + v133.rng:NextNumber(0.08, 0.16) / v123;

                        for _, v2 in ipairs(v133.embers) do
                            if os_clock_ret2 - v2.born >= v2.life then
                                local v155 = v133.rng:NextNumber(0.9, 1.5);
                                v2.born = os_clock_ret2;
                                v2.life = v155;
                                v2.x = v133.rng:NextNumber(rowPos.X + 4, v140 - 4);
                                v2.y = v141 + v133.rng:NextNumber(2, 8);
                                local v156 = v133.rng:NextNumber(14, 26);
                                local v157 = v133.rng:NextNumber(0, 6.283185307179586);
                                v2.rise = v156;
                                v2.sway = v157;
                                local v158 = v133.rng:NextNumber() < 0.35 and 1 or 2;
                                v2.frame.Size = UDim2.fromOffset(v158, v158);
                                break;
                            end;
                        end;
                    end;

                    for _, v2 in ipairs(v133.embers) do
                        local v159 = os_clock_ret2 - v2.born;
                        local frame = v2.frame;

                        if v2.life <= v159 then
                            if frame.Visible then
                                frame.Visible = false;
                            end;
                        else
                            local v160 = v159 / v2.life;
                            frame.Visible = true;
                            local UDim2_fromOffset = UDim2.fromOffset;
                            local v161 = v2.x + math.sin(v2.sway + v159 * 5) * 2;
                            frame.Position = UDim2_fromOffset(math.round(v161), (math.round(v2.y - v2.rise * v159)));
                            frame.BackgroundColor3 = Color3_fromRGB_ret5:Lerp(Color3_fromRGB_ret4, v160);
                            frame.BackgroundTransparency = 1 - math.min(1, v160 / 0.12) * (1 - v160) * 0.9;
                        end;
                    end;

                    if v123 > 0.05 and (v133.nextTwinkle <= os_clock_ret2 and v140 - rowPos.X > 8) then
                        v133.nextTwinkle = os_clock_ret2 + v133.rng:NextNumber(0.22, 0.55) / v123;

                        for _, v2 in ipairs(v133.twinkles) do
                            if os_clock_ret2 - v2.born >= 0.6 then
                                v2.born = os_clock_ret2;
                                local root = v2.root;
                                local UDim2_fromOffset = UDim2.fromOffset;
                                local v162 = v133.rng:NextNumber(rowPos.X, v140 + 4);
                                local math_round_ret = math.round(v162);
                                local v163 = v141 + v133.rng:NextNumber(-15, 13);
                                root.Position = UDim2_fromOffset(math_round_ret, (math.round(v163)));
                                break;
                            end;
                        end;
                    end;

                    for _, v2 in ipairs(v133.twinkles) do
                        local v164 = (os_clock_ret2 - v2.born) / 0.6;

                        if v164 >= 1 then
                            if v2.root.Visible then
                                v2.root.Visible = false;
                            end;
                        else
                            local v165 = math.sin(3.141592653589793 * v164) * 3.5;
                            local v166 = math.floor(v165) * 2 + 1;
                            v2.root.Visible = true;
                            v2.root.Size = UDim2.fromOffset(v166, v166);
                        end;
                    end;
                end;
            end;
        end;
    end;
end);

local function addNameplate(u167: userdata, u168: userdata) -- Line: 889
    -- upvalues: PlayerGui (copy), Font_new_ret (copy), Color3_fromRGB_ret6 (copy), u74 (ref), u82 (copy), RiftTitle (copy), GhostbreakerTitle (copy), ReefChampionTitle (copy), BonfireTitle (copy), GuildTag (copy), TopianNames (copy), CreatorTitle (copy), FireflyTitle (copy), VoidTerminalTitle (copy), SupporterTitle (copy), SupremeName (copy), ZenithTitle (copy), makeLegendFx (copy), u93 (copy), hideLegendParticles (copy), RoleQuests (copy), AssetImages (copy), AdventureTitle (copy), DoctorTitle (copy), HarvestBonfireConfig (copy), u69 (ref), u70 (ref), u68 (ref), DungeonTitle (copy), HeadChefTitle (copy), u73 (copy), ChatCompatibility (copy), LocalPlayer (copy), WrenchPlayer (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "TopianNameplate";
    BillboardGui.Size = UDim2.fromOffset(340, 88);
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 2.72, 0.2);
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 110;
    BillboardGui.Adornee = u167;
    BillboardGui.Active = true;
    BillboardGui.Enabled = false;
    BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    BillboardGui.Parent = PlayerGui;
    local Frame = Instance.new("Frame");
    Frame.Name = "Content";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundTransparency = 1;
    Frame.Parent = BillboardGui;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.AutomaticSize = Enum.AutomaticSize.X;
    Frame2.Size = UDim2.fromOffset(0, 40);
    Frame2.BackgroundTransparency = 1;
    Frame2.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 4);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame2;
    Frame2:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 932, Name: fitWidth
        -- upvalues: Frame2 (copy), BillboardGui (copy)
        local v169 = math.ceil(Frame2.AbsoluteSize.X) + 110;
        local math_max_ret = math.max(340, v169);

        if BillboardGui.Size.X.Offset ~= math_max_ret then
            BillboardGui.Size = UDim2.new(0, math_max_ret, BillboardGui.Size.Y.Scale, BillboardGui.Size.Y.Offset);
        end;
    end);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "FlagSlot";
    Frame3.BackgroundTransparency = 1;
    Frame3.Parent = Frame2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel.Position = UDim2.fromScale(0, 0.5);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromOffset(24, 17);
    ImageLabel.ImageRectSize = Vector2.new(16, 11);
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Parent = Frame3;
    local Frame4 = Instance.new("Frame");
    Frame4.LayoutOrder = 1;
    Frame4.BackgroundTransparency = 1;
    Frame4.AutomaticSize = Enum.AutomaticSize.X;
    Frame4.Size = UDim2.fromOffset(0, 24);
    Frame4.Parent = Frame2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromOffset(0, 24);
    TextLabel.Position = UDim2.fromOffset(1, 1);
    TextLabel.ZIndex = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 15;
    TextLabel.TextColor3 = Color3_fromRGB_ret6;
    TextLabel.TextTransparency = 0.58;
    TextLabel.Parent = Frame4;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel2.Size = UDim2.fromOffset(0, 24);
    TextLabel2.ZIndex = 2;
    TextLabel2.FontFace = Font_new_ret;
    TextLabel2.TextSize = 15;
    TextLabel2.TextColor3 = Color3.new(1, 1, 1);
    TextLabel2.RichText = true;
    TextLabel2.Parent = Frame4;
    local u170 = nil;
    local u171 = nil;
    local u172 = nil;
    local u173 = nil;
    local u174 = nil;
    local u175 = nil;
    local u176 = nil;
    local u177 = nil;
    local u178 = nil;
    local u179 = nil;
    local u180 = nil;
    local u181 = nil;
    local u182 = nil;
    local u183 = nil;
    local u184 = nil;
    local u185 = nil;
    local u186 = false;

    local function u187() -- Line: 1005
    end;

    local function placeContent() -- Line: 1008
        -- upvalues: u74 (ref), u168 (copy), u82 (ref), UIScale (copy), u177 (ref), u178 (ref), u180 (ref), u181 (ref), RiftTitle (ref), u184 (ref), GhostbreakerTitle (ref), u186 (ref), ReefChampionTitle (ref), BonfireTitle (ref), u185 (ref), BillboardGui (copy), GuildTag (ref), Frame (copy), u167 (copy)
        local v188 = not u74 and u168:GetAttribute("LegendTitle") == true;
        local v189 = (v188 and 1.25 or 1) * u82;
        UIScale.Scale = v189;
        local v190 = u177 ~= nil and u177.worn;

        if not v190 then
            if u178 == nil then
                v190 = false;
            else
                v190 = u178.worn;
            end;
        end;

        local v191;

        if u180 == nil then
            v191 = false;
        else
            v191 = u180.worn;
        end;

        local v192;

        if u181 == nil then
            v192 = false;
        else
            v192 = RiftTitle.HasRibbon(u181);
        end;

        local v193 = u184 ~= nil;

        if u177 then
            GhostbreakerTitle.Place(u177, u186);
        end;

        if u178 then
            ReefChampionTitle.Place(u178, u186);
        end;

        if u180 then
            BonfireTitle.PlaceRibbon(u180, u186, v190);
        end;

        if u181 then
            RiftTitle.PlaceRibbon(u181, u186, v190, v191);
        end;

        if u185 then
            u185.frame.Position = UDim2.new(0.5, 0, 0.5, v193 and 26 or 10);
        end;

        local v194 = v193 and 168 or 88;

        if BillboardGui.Size.Y.Offset ~= v194 then
            BillboardGui.Size = UDim2.fromOffset(BillboardGui.Size.X.Offset, v194);
        end;

        local v195 = (v188 and -3 or 0) - (not u186 and 0 or math.round(GuildTag.LIFT * v189)) - (not v190 and 0 or math.round(GhostbreakerTitle.LIFT * v189)) - (not v191 and 0 or math.round(BonfireTitle.LIFT * v189)) - (not v192 and 0 or math.round(RiftTitle.LIFT * v189)) - (not v193 and 0 or math.round(v189 * 15));
        Frame.Position = UDim2.new(0.5, 0, 0.5, v195);
        u167:SetAttribute("TopianNameTopLift", math.max(0, -v195) + math.ceil((v193 and 38 or 15) * v189));
    end;

    local function updateGuild() -- Line: 1036
        -- upvalues: u168 (copy), GuildTag (ref), u185 (ref), Frame (copy), u186 (ref), placeContent (copy)
        local v196;

        if u168:GetAttribute(GuildTag.HIDDEN_ATTRIBUTE) == true then
            v196 = nil;
        else
            v196 = u168:GetAttribute("GuildName");
        end;

        if typeof(v196) == "string" and (v196 ~= "" and not u185) then
            u185 = GuildTag.new(Frame);
        end;

        local v197;

        if u185 then
            v197 = GuildTag.Set(u185, v196, u168:GetAttribute("GuildRank"), u168:GetAttribute("GuildMascot"));
        else
            v197 = false;
        end;

        if v197 ~= u186 then
            u186 = v197;
            placeContent();
        end;
    end;

    local function updateFlag() -- Line: 1046
        -- upvalues: u74 (ref), TopianNames (ref), u168 (copy), CreatorTitle (ref), u171 (ref), BillboardGui (copy), Frame3 (copy), Frame4 (copy), FireflyTitle (ref), VoidTerminalTitle (ref), SupporterTitle (ref), u173 (ref), SupremeName (ref), Frame (copy), UIScale (copy), Frame2 (copy), u187 (ref), u172 (ref), ZenithTitle (ref), u174 (ref), TextLabel2 (copy), TextLabel (copy), u170 (ref), makeLegendFx (ref), u93 (ref), placeContent (copy), hideLegendParticles (ref), RoleQuests (ref), ImageLabel (copy), AssetImages (ref)
        local v198 = u74 or TopianNames.NickRaw(u168) ~= nil;
        local v199 = not v198 and u168:GetAttribute("LegendTitle") == true;
        local v200 = not v198 and u168:GetAttribute(CreatorTitle.ATTRIBUTE) == true;

        if v200 and not u171 then
            u171 = CreatorTitle.new(BillboardGui, Frame3, Frame4);
        end;

        local v201 = not v198;

        if v201 then
            if u168:GetAttribute(FireflyTitle.ATTRIBUTE) == true or u168:GetAttribute(VoidTerminalTitle.ATTRIBUTE) == true then
                v201 = TopianNames.Nick(u168) == nil;
            else
                v201 = false;
            end;
        end;

        local v202;

        if v198 then
            v202 = nil;
        else
            v202 = u168:GetAttribute(SupporterTitle.ATTRIBUTE);
        end;

        local v203 = v202 == 1 and 1 or (v202 == 2 and 2 or (v202 == 3 and 3 or 0));
        local v204 = v203 > 2 and 0 or v203;

        if v203 == 3 and not (v201 or u173) then
            u173 = SupremeName.new(BillboardGui, Frame, UIScale, Frame2, Frame4, function() -- Line: 1064
                -- upvalues: u187 (ref)
                u187();
            end);
        end;

        if u173 then
            local v205;

            if v203 == 3 then
                v205 = not v201;
            else
                v205 = false;
            end;

            SupremeName.SetWorn(u173, v205);
        end;

        if v204 > 0 and not u172 then
            local v206 = SupporterTitle.new(BillboardGui, Frame, UIScale, Frame2);
            v206.badge.LayoutOrder = -2;
            v206.badge.Parent = Frame2;
            v206.word.LayoutOrder = 6;
            v206.word.Parent = Frame2;
            u172 = v206;
        end;

        if u172 then
            SupporterTitle.SetTier(u172, v204);
        end;

        local v207 = not v198 and u168:GetAttribute(ZenithTitle.ATTRIBUTE) == true;
        local v208;

        if v207 then
            v208 = not u174;
        else
            v208 = v207;
        end;

        if v208 then
            u174 = ZenithTitle.new(BillboardGui, Frame, UIScale, Frame2, Frame4, TextLabel2, TextLabel);
        end;

        if u174 then
            ZenithTitle.SetWorn(u174, v207);
        end;

        if v208 then
            u187();
        end;

        if v199 and not u170 then
            u170 = makeLegendFx(Frame, UIScale, Frame2, Frame4);
            u93[BillboardGui] = u170;
        end;

        placeContent();
        local v209 = u170;

        if v209 then
            v209.active = v199;
            v209.holder.Visible = v199;

            if not v199 then
                v209.shine.Visible = false;
            end;

            v209.word.Visible = v199;
            v209.back.Visible = v199;
            v209.front.Visible = v199;

            if not v199 then
                v209.ids.Visible = false;
                hideLegendParticles(v209);
            end;
        end;

        local v210;

        if TopianNames.Nick(u168) == nil then
            v210 = u168:GetAttribute("RoleIcon");
        else
            v210 = nil;
        end;

        local v211;

        if typeof(v210) == "number" then
            v211 = RoleQuests.BY_ENUM[v210];
        else
            v211 = nil;
        end;

        local Attribute = u168:GetAttribute("TopianCountry");

        if v199 or (v203 ~= 0 or (v201 or not v211)) then
            if v199 or (v203 ~= 0 or (v201 or (typeof(Attribute) ~= "string" or #Attribute ~= 2))) then
                ImageLabel.Visible = false;
            else
                ImageLabel.Image = AssetImages.Get(Attribute:lower() .. ".png");
                ImageLabel.ImageRectSize = Vector2.new(16, 11);
                ImageLabel.Size = UDim2.fromOffset(24, 17);
                ImageLabel.Visible = true;
            end;
        else
            ImageLabel.Image = AssetImages.Get(v211.flagImage);
            ImageLabel.ImageRectSize = Vector2.zero;
            ImageLabel.Size = UDim2.fromOffset(22, 22);
            ImageLabel.Visible = true;
        end;

        Frame3.Size = UDim2.fromOffset(not ImageLabel.Visible and 16 or ImageLabel.Size.X.Offset + (v200 and 8 or 0), 26);
        Frame3.Visible = ImageLabel.Visible or v200;

        if u171 then
            CreatorTitle.SetBadge(u171, v200, ImageLabel.Visible);
        end;
    end;

    local function updateName() -- Line: 1124
        -- upvalues: TopianNames (ref), u168 (copy), u74 (ref), AdventureTitle (ref), DoctorTitle (ref), HarvestBonfireConfig (ref), u69 (ref), u70 (ref), TextLabel2 (copy), u68 (ref), VoidTerminalTitle (ref), u183 (ref), BillboardGui (copy), Frame (copy), UIScale (copy), Frame4 (copy), TextLabel (copy), FireflyTitle (ref), u182 (ref), Frame2 (copy), u187 (ref), u173 (ref), SupremeName (ref), DungeonTitle (ref), u179 (ref), u180 (ref), BonfireTitle (ref), placeContent (copy), RiftTitle (ref), u181 (ref), GhostbreakerTitle (ref), HeadChefTitle (ref), ReefChampionTitle (ref), u171 (ref), CreatorTitle (ref), u170 (ref), u174 (ref), ZenithTitle (ref), u177 (ref), u186 (ref), u178 (ref), u175 (ref), u176 (ref), u184 (ref)
        local v212 = TopianNames.NickRaw(u168);
        local v213 = u74 or v212 ~= nil;
        local v214;

        if v213 then
            v214 = nil;
        else
            v214 = AdventureTitle.Key(u168);
        end;

        local v215 = not v213 and u168:GetAttribute("LegendTitle") == true;
        local v216 = not v213;

        if v216 then
            if u168:GetAttribute(DoctorTitle.ATTRIBUTE) == true then
                v216 = TopianNames.Nick(u168) == nil;
            else
                v216 = false;
            end;
        end;

        local v217 = TopianNames.Get(u168);
        local v218 = (not v216 and "" or DoctorTitle.PREFIX) .. v217;

        if not (v213 or (u168:GetAttribute("Emanator") ~= true or TopianNames.Nick(u168) ~= nil)) then
            v218 = v218 .. " [Emanator]";
        end;

        local v219 = (v213 or TopianNames.Nick(u168) ~= nil) and 0 or (tonumber(u168:GetAttribute(HarvestBonfireConfig.TITLE_ATTR)) or 0);
        local v220 = v219 ~= 1 and (v219 ~= 2 and v219 ~= 3) and 0 or v219;
        local u221 = TopianNames.StaffColor(u168);
        local u222 = not u221 and u69 == u168.UserId;
        local u223 = not (u222 or u221);

        if u223 then
            local UserId = u168.UserId;

            if u70 == "" then
                u223 = false;
            else
                u223 = string.find("," .. u70 .. ",", "," .. UserId .. ",", 1, true) ~= nil;
            end;
        end;

        if u221 then
            v218 = "@" .. v218;
        end;

        local v224;

        if u222 then
            v224 = Color3.fromHex("#49fc00");
        elseif u223 then
            v224 = Color3.fromHex("#b5ff97");
        elseif u221 == "#" then
            v224 = Color3.fromHex("#ff8ff3");
        elseif u221 == "s" then
            v224 = Color3.fromHex("#9e9e9e");
        else
            v224 = Color3.new(1, 1, 1);
        end;

        TextLabel2.TextColor3 = v224;
        local v225;

        if v212 and TopianNames.HasColor(v212) then
            v225 = TopianNames.RenderColored(v212);
        else
            v225 = v218:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
        end;

        local v226, v227;

        if u68 then
            local v228 = tostring(u168.UserId);
            v226 = "(" .. v228 .. ")";
            v227 = "<font color=\"#ffca6f\">(</font><font color=\"#ffffff\">" .. v228 .. "</font><font color=\"#ffca6f\">)</font>";
        else
            v227 = "";
            v226 = "";
        end;

        local v229 = not v213;

        if v229 then
            if u168:GetAttribute(VoidTerminalTitle.ATTRIBUTE) == true then
                v229 = TopianNames.Nick(u168) == nil;
            else
                v229 = false;
            end;
        end;

        if v229 then
            v218 = VoidTerminalTitle.Reserve(TopianNames.Get(u168));
            v225 = v218:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
            TextLabel2.TextColor3 = Color3.new(1, 1, 1);
        end;

        if v229 and not u183 then
            u183 = VoidTerminalTitle.new(BillboardGui, Frame, UIScale, Frame4, TextLabel2, TextLabel);
        end;

        local v230 = u183;

        if v230 then
            VoidTerminalTitle.Set(v230, v229);

            if v229 then
                VoidTerminalTitle.SetText(v230, TopianNames.Get(u168));
            end;
        end;

        local v231;

        if v230 == nil then
            v231 = false;
        else
            v231 = VoidTerminalTitle.Active(v230);
        end;

        local v232 = not (v229 or v213);

        if v232 then
            if u168:GetAttribute(FireflyTitle.ATTRIBUTE) == true then
                v232 = TopianNames.Nick(u168) == nil;
            else
                v232 = false;
            end;
        end;

        local v233 = v229 or v232;

        if v232 and not u182 then
            u182 = FireflyTitle.new(BillboardGui, Frame, UIScale, Frame2, Frame4, TextLabel2, TextLabel, function() -- Line: 1179
                -- upvalues: u187 (ref)
                u187();
            end);
        end;

        local v234 = u182;

        if v234 then
            FireflyTitle.Set(v234, v232);

            if v232 then
                FireflyTitle.SetText(v234, v218);
            end;
        end;

        local v235;

        if v234 == nil then
            v235 = false;
        else
            v235 = FireflyTitle.Active(v234);
        end;

        local v236 = u173;

        if v236 and (v236.worn and not v233) then
            local v237;

            if u221 or (u222 or u223) then
                v237 = TextLabel2.TextColor3;
            else
                v237 = nil;
            end;

            SupremeName.SetText(v236, v218, v237);
        end;

        local v238 = not v233;

        if v238 then
            if v236 == nil then
                v238 = false;
            else
                v238 = SupremeName.Active(v236);
            end;
        end;

        local v239 = (v213 or TopianNames.Nick(u168)) and 0 or (tonumber(u168:GetAttribute(DungeonTitle.ATTRIBUTE)) or 0);
        local v240 = v233 and 0 or (v239 ~= 1 and (v239 ~= 2 and (v239 ~= 3 and v239 ~= 4)) and 0 or v239);

        if v240 > 0 and not (v238 or u179) then
            u179 = DungeonTitle.new(BillboardGui, Frame, UIScale, Frame2, Frame4, TextLabel2, TextLabel, function() -- Line: 1198
                -- upvalues: u187 (ref)
                u187();
            end);
        end;

        local v241 = u179;

        if v241 then
            DungeonTitle.Set(v241, v238 and 0 or v240);

            if v240 > 0 and not v238 then
                DungeonTitle.SetText(v241, v218, nil);
            end;
        end;

        local v242;

        if v241 == nil then
            v242 = false;
        else
            v242 = DungeonTitle.Active(v241);
        end;

        local v243 = not v233;

        if v243 then
            if v220 == 3 then
                v243 = not v238 and v240 == 0;
            else
                v243 = false;
            end;
        end;

        if v220 == 1 or v220 == 2 then
            v214 = "bonfire" .. v220;
        end;

        if v243 and not u180 then
            u180 = BonfireTitle.new(BillboardGui, Frame, UIScale, Frame2, Frame4, TextLabel2, TextLabel, function() -- Line: 1212
                -- upvalues: u187 (ref)
                u187();
            end);
        end;

        local v244 = u180;

        if v244 then
            local worn = v244.worn;
            BonfireTitle.Set(v244, not v243 and 0 or v220);

            if v243 then
                BonfireTitle.SetText(v244, v218, nil);
            end;

            if v244.worn ~= worn then
                placeContent();
            end;
        end;

        local v245;

        if v244 == nil then
            v245 = false;
        else
            v245 = BonfireTitle.Active(v244);
        end;

        local v246 = false;
        local v247 = (v213 or TopianNames.Nick(u168)) and 0 or (tonumber(u168:GetAttribute(RiftTitle.ATTRIBUTE)) or 0);
        local v248 = v247 ~= 1 and (v247 ~= 2 and v247 ~= 3) and 0 or v247;
        local v249 = not v233;

        if v249 then
            if v248 == 3 then
                v249 = not v238;

                if v249 then
                    if v240 == 0 then
                        v249 = v220 == 0;
                    else
                        v249 = false;
                    end;
                end;
            else
                v249 = false;
            end;
        end;

        if v220 == 0 and (v248 == 1 or v248 == 2) then
            v214 = "rift" .. v248;
        end;

        if v249 and not u181 then
            u181 = RiftTitle.new(BillboardGui, Frame, UIScale, Frame2, Frame4, TextLabel2, TextLabel, function() -- Line: 1231
                -- upvalues: u187 (ref)
                u187();
            end);
        end;

        local v250 = u181;

        if v250 then
            local v251 = RiftTitle.HasRibbon(v250);
            RiftTitle.Set(v250, not v249 and 0 or v248);

            if v249 then
                RiftTitle.SetText(v250, v218, nil);
            end;

            if RiftTitle.HasRibbon(v250) ~= v251 then
                placeContent();
            end;

            v246 = RiftTitle.Active(v250);
        end;

        local v252 = v231 or (v235 or (v238 or (v242 or (v245 or v246))));
        local u253 = not v213;

        if u253 then
            if u168:GetAttribute(GhostbreakerTitle.ATTRIBUTE) == true then
                u253 = TopianNames.Nick(u168) == nil;
            else
                u253 = false;
            end;
        end;

        local v254 = not v213;

        if v254 then
            if u168:GetAttribute(HeadChefTitle.ATTRIBUTE) == true then
                v254 = TopianNames.Nick(u168) == nil;
            else
                v254 = false;
            end;
        end;

        local u255 = not v213;

        if u255 then
            if u168:GetAttribute(ReefChampionTitle.ATTRIBUTE) == true then
                u255 = TopianNames.Nick(u168) == nil;
            else
                u255 = false;
            end;
        end;

        local v256;

        if v252 then
            v256 = "<font transparency=\"1\">" .. v225 .. "</font>";
        else
            v256 = v225;
        end;

        local v257;

        if u171 then
            local v258 = (u221 and "@" or "") .. v217;
            local v259;

            if v213 or (v252 or (v233 or (v216 or (v254 or (u253 or u255))))) then
                v259 = nil;
            else
                v259 = v258;
            end;

            local v260;

            if u221 or (u222 or u223) then
                v260 = v224;
            else
                v260 = nil;
            end;

            v257 = CreatorTitle.SetName(u171, v259, v260);

            if v257 then
                v256 = "<font transparency=\"1\">" .. v258 .. "</font>" .. v225:sub(#v258 + 1);
            end;
        else
            v257 = false;
        end;

        local v261;

        if v252 or v257 then
            v261 = v256:gsub("(<font%s+[^>]-)color%s*=%s*\"[^\"]*\"", "%1color=\"#040c14\""):gsub("(<font%s+[^>]-)color%s*=%s*\'[^\']*\'", "%1color=\'#040c14\'");
        else
            v261 = v218;
        end;

        TextLabel.RichText = v252 or v257;
        local v262 = u170;

        if v215 and v262 then
            TextLabel2.Text = v256;
            TextLabel.Text = v261;
            v262.shine.Text = v218;
            v262.shine.Visible = not v252 and not v257;
            v262.idsLabel.Text = v227;
            v262.idsShadow.Text = v226;
            v262.ids.Visible = u68;
        else
            if u68 then
                v256 = v256 .. " " .. v227;
            end;

            TextLabel2.Text = v256;

            if u68 then
                v261 = v261 .. " " .. v226;
            end;

            TextLabel.Text = v261;
        end;

        if u174 then
            local SetName = ZenithTitle.SetName;
            local v263;

            if u222 or u223 then
                v263 = v224;
            else
                v263 = Color3.new(1, 1, 1);
            end;

            SetName(u174, v263, not v252);
        end;

        local v264;

        if v254 then
            v264 = not v216 and not v252;
        else
            v264 = v254;
        end;

        local u265 = u253 and not v216 and (not v264 and not v252);

        if u253 and not u177 then
            u177 = GhostbreakerTitle.new(BillboardGui, Frame, UIScale, Frame4, TextLabel2, TextLabel);
        end;

        local function setGhost() -- Line: 1292
            -- upvalues: u177 (ref), GhostbreakerTitle (ref), u253 (copy), u265 (copy), u221 (copy), u222 (copy), u223 (copy), u186 (ref), placeContent (ref)
            local v266 = u177;

            if not v266 then
                return;
            end;

            local worn = v266.worn;
            local v267 = u265;

            if v267 then
                v267 = not (u221 or (u222 or u223));
            end;

            GhostbreakerTitle.Set(v266, u253, u265, v267, u186);

            if v266.worn ~= worn then
                placeContent();
            end;
        end;

        local v268 = not u265 and u177;

        if v268 then
            local worn = v268.worn;
            local v269;

            if u265 then
                v269 = not (u221 or (u222 or u223));
            else
                v269 = u265;
            end;

            GhostbreakerTitle.Set(v268, u253, u265, v269, u186);

            if v268.worn ~= worn then
                placeContent();
            end;
        end;

        local u270 = u255 and not (v216 or v264) and (not u265 and not v252);

        if u255 and not u178 then
            u178 = ReefChampionTitle.new(BillboardGui, Frame, UIScale, Frame4, TextLabel2, TextLabel);
        end;

        local function setReef() -- Line: 1306
            -- upvalues: u178 (ref), ReefChampionTitle (ref), u255 (copy), u270 (copy), u221 (copy), u222 (copy), u223 (copy), u186 (ref), placeContent (ref)
            local v271 = u178;

            if not v271 then
                return;
            end;

            local worn = v271.worn;
            local v272 = u270;

            if v272 then
                v272 = not (u221 or (u222 or u223));
            end;

            ReefChampionTitle.Set(v271, u255, u270, v272, u186);

            if v271.worn ~= worn then
                placeContent();
            end;
        end;

        local v273 = not u270 and u178;

        if v273 then
            local worn = v273.worn;
            local v274;

            if u270 then
                v274 = not (u221 or (u222 or u223));
            else
                v274 = u270;
            end;

            ReefChampionTitle.Set(v273, u255, u270, v274, u186);

            if v273.worn ~= worn then
                placeContent();
            end;
        end;

        if v216 and not u175 then
            u175 = DoctorTitle.new(Frame4, TextLabel2, TextLabel);
        end;

        local v275 = u175;

        if v275 then
            local v276;

            if v216 then
                v276 = not v252;
            else
                v276 = v216;
            end;

            local v277;

            if v276 then
                v277 = not (u221 or (u222 or u223));
            else
                v277 = v276;
            end;

            DoctorTitle.Set(v275, v276, v277);
        end;

        if v254 and not u176 then
            u176 = HeadChefTitle.new(Frame4, TextLabel2, TextLabel, Frame2, 5);
        end;

        local v278 = u176;

        if v278 then
            local v279;

            if v254 then
                v279 = not v216 and not v252;
            else
                v279 = v254;
            end;

            local v280;

            if v279 then
                v280 = not (u221 or (u222 or u223));
            else
                v280 = v279;
            end;

            HeadChefTitle.Set(v278, v254, v279, v280);
        end;

        local v281 = u265 and u177;

        if v281 then
            local worn = v281.worn;
            local v282;

            if u265 then
                v282 = not (u221 or (u222 or u223));
            else
                v282 = u265;
            end;

            GhostbreakerTitle.Set(v281, u253, u265, v282, u186);

            if v281.worn ~= worn then
                placeContent();
            end;
        end;

        local v283 = u270 and u178;

        if v283 then
            local worn = v283.worn;
            local v284;

            if u270 then
                v284 = not (u221 or (u222 or u223));
            else
                v284 = u270;
            end;

            ReefChampionTitle.Set(v283, u255, u270, v284, u186);

            if v283.worn ~= worn then
                placeContent();
            end;
        end;

        local v285 = u184 ~= nil;

        if not not (v252 or (v257 or (v233 or (v216 or (v264 or (u265 or (u270 or v215))))))) then
            v214 = nil;
        end;

        if not (u221 or (u222 or u223)) then
            v224 = nil;
        end;

        u184 = AdventureTitle.Set(u184, BillboardGui, Frame2, Frame4, UIScale, v214, v218, v224, v227);

        if v285 ~= (u184 ~= nil) then
            placeContent();
        end;
    end;

    u187 = updateName;

    u73[BillboardGui] = function() -- Line: 1337
        -- upvalues: updateFlag (copy), updateName (copy)
        updateFlag();
        updateName();
    end;

    local u286 = u168:GetAttributeChangedSignal("TopianCountry"):Connect(updateFlag);
    local u287 = u168:GetAttributeChangedSignal("RoleIcon"):Connect(updateFlag);
    local u288 = u168:GetAttributeChangedSignal("TopianTitle"):Connect(updateName);
    local u289 = u168:GetAttributeChangedSignal("WolfTitle"):Connect(updateName);
    local u290 = u168:GetAttributeChangedSignal("LegendTitle"):Connect(function() -- Line: 1345
        -- upvalues: updateFlag (copy), updateName (copy)
        updateFlag();
        updateName();
    end);
    local u291 = u168:GetAttributeChangedSignal("TopianName"):Connect(updateName);
    local u292 = u168:GetAttributeChangedSignal(TopianNames.NICK):Connect(function() -- Line: 1350
        -- upvalues: updateFlag (copy), updateName (copy)
        updateFlag();
        updateName();
    end);
    local u293 = u168:GetAttributeChangedSignal("StaffRole"):Connect(updateName);
    local u294 = u168:GetAttributeChangedSignal("Emanator"):Connect(updateName);
    local u295 = u168:GetAttributeChangedSignal("DoctorTitle"):Connect(updateName);
    local u296 = u168:GetAttributeChangedSignal(HeadChefTitle.ATTRIBUTE):Connect(updateName);
    local u297 = u168:GetAttributeChangedSignal(GhostbreakerTitle.ATTRIBUTE):Connect(updateName);
    local u298 = u168:GetAttributeChangedSignal(ReefChampionTitle.ATTRIBUTE):Connect(updateName);
    local u299 = u168:GetAttributeChangedSignal(DungeonTitle.ATTRIBUTE):Connect(updateName);
    local u300 = u168:GetAttributeChangedSignal(HarvestBonfireConfig.TITLE_ATTR):Connect(updateName);
    local u301 = u168:GetAttributeChangedSignal(RiftTitle.ATTRIBUTE):Connect(updateName);
    local u302 = u168:GetAttributeChangedSignal(FireflyTitle.ATTRIBUTE):Connect(function() -- Line: 1363
        -- upvalues: updateFlag (copy), updateName (copy)
        updateFlag();
        updateName();
    end);
    local u303 = u168:GetAttributeChangedSignal(VoidTerminalTitle.ATTRIBUTE):Connect(function() -- Line: 1367
        -- upvalues: updateFlag (copy), updateName (copy)
        updateFlag();
        updateName();
    end);
    local u304 = u168:GetAttributeChangedSignal("BadTimeTitle"):Connect(updateName);
    local u305 = u168:GetAttributeChangedSignal(CreatorTitle.ATTRIBUTE):Connect(function() -- Line: 1372
        -- upvalues: updateFlag (copy), updateName (copy)
        updateFlag();
        updateName();
    end);
    local u306 = u168:GetAttributeChangedSignal(ZenithTitle.ATTRIBUTE):Connect(function() -- Line: 1376
        -- upvalues: updateFlag (copy), updateName (copy)
        updateFlag();
        updateName();
    end);
    local u307 = u168:GetAttributeChangedSignal(SupporterTitle.ATTRIBUTE):Connect(function() -- Line: 1380
        -- upvalues: updateFlag (copy), updateName (copy)
        updateFlag();
        updateName();
    end);
    local u308 = u168:GetAttributeChangedSignal("GuildName"):Connect(updateGuild);
    local u309 = u168:GetAttributeChangedSignal("GuildRank"):Connect(updateGuild);
    local u310 = u168:GetAttributeChangedSignal("GuildMascot"):Connect(updateGuild);
    local u311 = u168:GetAttributeChangedSignal(GuildTag.HIDDEN_ATTRIBUTE):Connect(updateGuild);
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "ChatMutedIndicator";
    ImageLabel2.LayoutOrder = 8;
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.BorderSizePixel = 0;
    ImageLabel2.Size = UDim2.fromOffset(18, 18);
    ImageLabel2.Image = AssetImages.Get(ChatCompatibility.ICON_IMAGE);
    ImageLabel2.ScaleType = Enum.ScaleType.Fit;
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.Visible = ChatCompatibility.ShouldShowBadge(u168.UserId);
    ImageLabel2.Parent = Frame2;
    local u313 = ChatCompatibility.OnChanged(function(p312: number?) -- Line: 1400
        -- upvalues: u168 (copy), ImageLabel2 (copy), ChatCompatibility (ref)
        if p312 == nil or p312 == u168.UserId then
            ImageLabel2.Visible = ChatCompatibility.ShouldShowBadge(u168.UserId);
        end;
    end);
    BillboardGui.Destroying:Once(function() -- Line: 1406
        -- upvalues: u73 (ref), BillboardGui (copy), u93 (ref), u171 (ref), CreatorTitle (ref), u172 (ref), SupporterTitle (ref), u173 (ref), SupremeName (ref), u174 (ref), ZenithTitle (ref), u175 (ref), DoctorTitle (ref), u176 (ref), HeadChefTitle (ref), u177 (ref), GhostbreakerTitle (ref), u178 (ref), ReefChampionTitle (ref), u179 (ref), DungeonTitle (ref), u180 (ref), BonfireTitle (ref), u181 (ref), RiftTitle (ref), u182 (ref), FireflyTitle (ref), u183 (ref), VoidTerminalTitle (ref), u184 (ref), AdventureTitle (ref), u185 (ref), GuildTag (ref), u308 (copy), u309 (copy), u310 (copy), u311 (copy), u305 (copy), u306 (copy), u307 (copy), u288 (copy), u289 (copy), u290 (copy), u291 (copy), u292 (copy), u293 (copy), u294 (copy), u295 (copy), u296 (copy), u297 (copy), u298 (copy), u299 (copy), u300 (copy), u301 (copy), u302 (copy), u303 (copy), u304 (copy), u286 (copy), u287 (copy), u313 (copy)
        u73[BillboardGui] = nil;
        u93[BillboardGui] = nil;

        if u171 then
            CreatorTitle.Destroy(u171);
        end;

        if u172 then
            SupporterTitle.Destroy(u172);
        end;

        if u173 then
            SupremeName.Destroy(u173);
        end;

        if u174 then
            ZenithTitle.Destroy(u174);
        end;

        if u175 then
            DoctorTitle.Destroy(u175);
        end;

        if u176 then
            HeadChefTitle.Destroy(u176);
        end;

        if u177 then
            GhostbreakerTitle.Destroy(u177);
        end;

        if u178 then
            ReefChampionTitle.Destroy(u178);
        end;

        if u179 then
            DungeonTitle.Destroy(u179);
        end;

        if u180 then
            BonfireTitle.Destroy(u180);
        end;

        if u181 then
            RiftTitle.Destroy(u181);
        end;

        if u182 then
            FireflyTitle.Destroy(u182);
        end;

        if u183 then
            VoidTerminalTitle.Destroy(u183);
        end;

        if u184 then
            AdventureTitle.Destroy(u184);
        end;

        if u185 then
            GuildTag.Destroy(u185);
        end;

        u308:Disconnect();
        u309:Disconnect();
        u310:Disconnect();
        u311:Disconnect();
        u305:Disconnect();
        u306:Disconnect();
        u307:Disconnect();
        u288:Disconnect();
        u289:Disconnect();
        u290:Disconnect();
        u291:Disconnect();
        u292:Disconnect();
        u293:Disconnect();
        u294:Disconnect();
        u295:Disconnect();
        u296:Disconnect();
        u297:Disconnect();
        u298:Disconnect();
        u299:Disconnect();
        u300:Disconnect();
        u301:Disconnect();
        u302:Disconnect();
        u303:Disconnect();
        u304:Disconnect();
        u286:Disconnect();
        u287:Disconnect();

        if u313 then
            u313();
        end;
    end);
    updateFlag();
    updateName();
    updateGuild();
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "WrenchIndicator";
    ImageButton.LayoutOrder = 7;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Size = UDim2.fromOffset(44, 44);
    ImageButton.Active = false;
    ImageButton.Selectable = false;
    ImageButton.AutoButtonColor = false;
    ImageButton.Visible = false;
    ImageButton.Parent = Frame2;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "Icon";
    ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel3.Position = UDim2.fromScale(0.4, 0.5);
    ImageLabel3.Size = UDim2.fromOffset(20, 20);
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Image = AssetImages.Get("tile_grid_overlay.png");
    ImageLabel3.ImageRectOffset = Vector2.new(64, 0);
    ImageLabel3.ImageRectSize = Vector2.new(32, 32);
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel3.Parent = ImageButton;
    ImageButton.Activated:Connect(function() -- Line: 1477
        -- upvalues: LocalPlayer (ref), ImageButton (copy), WrenchPlayer (ref), u168 (copy)
        local Character = LocalPlayer.Character;

        if not (ImageButton.Active and Character) then
            return;
        end;

        WrenchPlayer:FireServer(u168.UserId, Character:GetAttribute("WorldEpoch"));
    end);

    return BillboardGui, ImageButton;
end;

local u314 = {
    typing = AssetImages.Get("busy_chatting.png"),
    voice = AssetImages.Get("busy_voice.png"),
    brb = AssetImages.Get("busy_brb.png")
};
task.spawn(function() -- Line: 1495
    -- upvalues: ReplicatedStorage (copy), PlayerGui (copy), LocalPlayer (copy)
    local PlayerBusy = ReplicatedStorage:WaitForChild("Events"):WaitForChild("PlayerBusy", 30);

    if not (PlayerBusy and PlayerBusy:IsA("RemoteEvent")) then
        return;
    end;

    local u315 = false;
    local u316 = 0;

    local function sendBusy() -- Line: 1500
        -- upvalues: u316 (ref), PlayerGui (ref), LocalPlayer (ref), u315 (ref), PlayerBusy (copy)
        u316 = u316 + 1;
        local u317 = u316;
        task.delay(0.25, function() -- Line: 1503
            -- upvalues: u317 (copy), u316 (ref), PlayerGui (ref), LocalPlayer (ref), u315 (ref), PlayerBusy (ref)
            if u317 ~= u316 then
                return;
            end;

            local v318 = PlayerGui:GetAttribute("DialogOpen") == true;
            LocalPlayer:SetAttribute("TopianBusy", v318 and true or nil);

            if v318 ~= u315 then
                u315 = v318;
                PlayerBusy:FireServer(v318);
            end;
        end);
    end;

    PlayerGui:GetAttributeChangedSignal("DialogOpen"):Connect(sendBusy);
    LocalPlayer.CharacterAdded:Connect(function() -- Line: 1515
        -- upvalues: u315 (ref), u316 (ref), PlayerGui (ref), LocalPlayer (ref), PlayerBusy (copy)
        u315 = false;
        u316 = u316 + 1;
        local u319 = u316;
        task.delay(0.25, function() -- Line: 1503
            -- upvalues: u319 (copy), u316 (ref), PlayerGui (ref), LocalPlayer (ref), u315 (ref), PlayerBusy (ref)
            if u319 ~= u316 then
                return;
            end;

            local v320 = PlayerGui:GetAttribute("DialogOpen") == true;
            LocalPlayer:SetAttribute("TopianBusy", v320 and true or nil);

            if v320 ~= u315 then
                u315 = v320;
                PlayerBusy:FireServer(v320);
            end;
        end);
    end);
    u316 = u316 + 1;
    local u321 = u316;
    task.delay(0.25, function() -- Line: 1503
        -- upvalues: u321 (copy), u316 (ref), PlayerGui (ref), LocalPlayer (ref), u315 (ref), PlayerBusy (copy)
        if u321 ~= u316 then
            return;
        end;

        local v322 = PlayerGui:GetAttribute("DialogOpen") == true;
        LocalPlayer:SetAttribute("TopianBusy", v322 and true or nil);

        if v322 ~= u315 then
            u315 = v322;
            PlayerBusy:FireServer(v322);
        end;
    end);
end);

local function addTypingIndicator(p323: userdata) -- Line: 1522
    -- upvalues: AssetImages (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "TopianTypingIndicator";
    BillboardGui.Size = UDim2.fromOffset(38, 31);
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 110;
    BillboardGui.Enabled = false;
    BillboardGui.Parent = p323;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "TypingSprite";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = AssetImages.Get("busy_chatting.png");
    ImageLabel.ImageRectSize = Vector2.new(32, 26);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Parent = BillboardGui;

    return BillboardGui;
end;

local function track(p324: userdata, p325: userdata) -- Line: 1542
    -- upvalues: u2 (copy), addNameplate (copy), TopianAnimator (copy), addTypingIndicator (copy)
    local HumanoidRootPart = p325:WaitForChild("HumanoidRootPart", 10);

    if HumanoidRootPart and (HumanoidRootPart:IsA("BasePart") and (p325:IsDescendantOf(workspace) and not u2[p325])) then
        local Part = Instance.new("Part");
        Part.Name = "TopianVisualRoot";
        Part.Anchored = true;
        Part.Transparency = 1;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Size = Vector3.new(0.1, 0.1, 0.1);
        Part.Position = HumanoidRootPart.Position;
        Part.Parent = p325;
        local v326, v327 = addNameplate(Part, p324);
        local v328 = TopianAnimator.new(p325, Part);
        u2[p325] = {
            player = p324,
            root = HumanoidRootPart,
            visual = Part,
            nameplate = v326,
            wrench = v327,
            typingIndicator = addTypingIndicator(Part),
            animator = v328,
            rigSize = v328.rig.gui.Size,
            samples = {
                {
                    time = os.clock(),
                    position = HumanoidRootPart.Position
                }
            },
            velocity = Vector2.zero
        };
    end;
end;

Players.PlayerAdded:Connect(function(u329: userdata) -- Line: 1573, Name: observe
    -- upvalues: track (copy)
    u329.CharacterAdded:Connect(function(p330) -- Line: 1574
        -- upvalues: track (ref), u329 (copy)
        track(u329, p330);
    end);
    local Character = u329.Character;

    if Character then
        task.spawn(track, u329, Character);
    end;
end);

for _, v in ipairs(Players:GetPlayers()) do
    v.CharacterAdded:Connect(function(p331) -- Line: 1574
        -- upvalues: track (copy), v (copy)
        track(v, p331);
    end);
    local Character = v.Character;

    if Character then
        task.spawn(track, v, Character);
    end;
end;

local u332 = 0;
local u333 = {};
local u334 = {};

local function setLite(p335: table, p336: boolean) -- Line: 1586
    -- upvalues: GraphicsSettings (copy)
    if p335.lite == true == p336 then
        return;
    end;

    p335.lite = p336;
    p335.animator:SetEffectsVisible(not p336);
    GraphicsSettings.SetCrowdLite(p335.nameplate, p336);
end;

RunService:BindToRenderStep("TopianPresentation", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 1593
    -- upvalues: Players (copy), u2 (copy), track (copy), WorldNames (copy), LocalPlayer (copy), u4 (ref), u5 (ref), u3 (copy), ItemEffects (copy), GraphicsSettings (copy), ShaderMaterials (copy), TileMath (copy), ScreenOverscan (copy), TileConfig (copy), u332 (ref), u333 (copy), u334 (copy), os_clock_ret (ref), PlayerGui (copy), StaffVisibility (copy), interpolate (copy), MovePrediction (copy), spawnDeathAngelParticle (copy), showDeathScreen (copy), spawnAvatarParticle (copy), GuiService (copy), CosmeticStyles (copy), GameAudio (copy), u1 (copy), AssetImages (copy), u314 (copy), stepCosmeticAura (copy), BonfireWearables (copy), LocalActions (copy), WorldSprites (copy), u6 (copy), u7 (copy), u9 (copy), u8 (copy), u10 (copy)
    for _, v in Players:GetPlayers() do
        local Character = v.Character;

        if Character and (Character:FindFirstChild("HumanoidRootPart") and not u2[Character]) then
            track(v, Character);
        end;
    end;

    local os_clock_ret2 = os.clock();
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v337 = WorldNames.Current(LocalPlayer);
    local Character = LocalPlayer.Character;
    local v338;

    if Character then
        v338 = Character:GetAttribute("WorldEpoch");
    else
        v338 = nil;
    end;

    if v337 ~= u4 or v338 ~= u5 then
        u3:Clear();
        ItemEffects.ClearParticles();
        u4 = v337;
        u5 = v338;
    end;

    local v339 = GraphicsSettings.AvatarShadows();
    local v340 = GraphicsSettings.Shaders();
    local v341;

    if v340 then
        v341 = WorldNames.Folder(LocalPlayer);
    else
        v341 = nil;
    end;

    local v342;

    if v341 then
        v342 = v341:GetAttribute("WeatherId");
    else
        v342 = nil;
    end;

    local v343;

    if v340 then
        v343 = ShaderMaterials.WeatherProfile(typeof(v342) ~= "number" and 0 or v342);
    else
        v343 = nil;
    end;

    local v344 = not v343 and 0 or v343.avatarLightInfluence;
    local v345;

    if v343 then
        v345 = v343.shadowColor;
    else
        v345 = Color3.new(0, 0, 0);
    end;

    local v346 = not v343 and 0.5 or math.clamp(1 - v343.shadowAlpha, 0.38, 0.72);
    ItemEffects.ParticleRate = GraphicsSettings.ParticleRate();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Vector2_new_ret3 = Vector2.new((-1 / 0), (-1 / 0));
    local Vector2_new_ret4 = Vector2.new((1 / 0), (1 / 0));

    if workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y > 0 then
        local Position = workspace_CurrentCamera.CFrame.Position;
        local v347 = Position.Z - TileMath.PlaneZ();
        local math_rad_ret = math.rad(workspace_CurrentCamera.FieldOfView / 2);
        local v348 = v347 * math.tan(math_rad_ret);
        local v349 = 2 * v348 / workspace_CurrentCamera.ViewportSize.Y;
        local v350, v351 = ScreenOverscan.Horizontal(workspace_CurrentCamera);
        local v352 = v348 * workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y;
        local v353 = TileConfig.TILE_SIZE_X * 4;
        Vector2_new_ret3 = Vector2.new(Position.X - v352 - v350 * v349 - v353, Position.Y - v348 - v353);
        Vector2_new_ret4 = Vector2.new(Position.X + v352 + v351 * v349 + v353, Position.Y + v348 + v353);
    end;

    u332 = u332 + 1;
    table.clear(u333);
    table.clear(u334);
    local v354 = GraphicsSettings.CrowdMode();
    local v355 = GraphicsSettings.CrowdStep();

    if v354 ~= "off" then
        local v356 = LocalPlayer.Character and u2[LocalPlayer.Character];
        local v357;

        if v356 and v356.lastDrawn then
            v357 = v356.lastDrawn;
        else
            v357 = not workspace_CurrentCamera and Vector3.new(0, 0, 0) or workspace_CurrentCamera.CFrame.Position;
        end;

        for _, v in pairs(u2) do
            local lastDrawn = v.lastDrawn;

            if v.player ~= LocalPlayer and (v.visible and (lastDrawn and (lastDrawn.X >= Vector2_new_ret3.X and (lastDrawn.X <= Vector2_new_ret4.X and (lastDrawn.Y >= Vector2_new_ret3.Y and lastDrawn.Y <= Vector2_new_ret4.Y))))) then
                local Magnitude = (Vector2.new(lastDrawn.X, lastDrawn.Y) - Vector2.new(v357.X, v357.Y)).Magnitude;

                if v.lite then
                    Magnitude = Magnitude + TileConfig.TILE_SIZE_X * 2;
                end;

                table.insert(u334, {
                    presentation = v,
                    distance = Magnitude
                });
            end;
        end;

        local v358 = GraphicsSettings.CrowdFullDetail();

        if v358 < #u334 then
            table.sort(u334, function(p359, p360) -- Line: 1656
                return p359.distance < p360.distance;
            end);

            for i = v358 + 1, #u334 do
                u333[u334[i].presentation] = true;
                local _ = i;
            end;
        end;
    end;

    local math_max_ret = math.max(os_clock_ret2 - os_clock_ret, 0.001);
    local v361 = LocalPlayer:GetAttribute("WrenchActive") == true;
    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");
    local v362 = v361 and not (PlayerGui:GetAttribute("DialogOpen") or PlayerGui:GetAttribute("WorldMenuOpen"));

    if v362 then
        if FireflyTopia_HUD then
            FireflyTopia_HUD = FireflyTopia_HUD:GetAttribute("InventoryOpen");
        end;

        v362 = not FireflyTopia_HUD;
    end;

    local v363 = nil;

    for i, v in pairs(u2) do
        if i:IsDescendantOf(workspace) and v.root.Parent then
            local v364;

            if v337 == nil or i:GetAttribute("WorldName") ~= v337 then
                v364 = false;
            else
                v364 = StaffVisibility.SeenBy(v.player, LocalPlayer);
            end;

            local v365, v366;

            if v364 == v.visible then
                v365 = i;
                v366 = v;
            else
                v.visible = v364;

                if not v364 then
                    v.onScreen = nil;
                end;

                v.lite = false;
                GraphicsSettings.SetCrowdLite(v.nameplate, false);
                v.nameplate.Enabled = v364;
                v.animator:SetEffectsVisible(v364);
                v365 = i;
                v366 = v;

                for _, child in ipairs(v.visual:GetChildren()) do
                    if child:IsA("BillboardGui") then
                        if child.Name == "TopianSpeech" then
                            child:Destroy();
                        else
                            child.Enabled = v364;
                        end;
                    end;
                end;
            end;

            if v364 then
                local v367 = interpolate(v366, os_clock_ret2);

                if v366.player == LocalPlayer then
                    local Current = MovePrediction.Current;
                    local v368;

                    if Current and Current.character == v365 then
                        v368 = Current.RenderPosition();
                    else
                        v368 = nil;
                    end;

                    if v368 and Current then
                        v366.animator.override = Current.Pose();
                        v367 = v368;
                    else
                        v366.animator.override = nil;
                    end;
                end;

                local lastDrawn = v366.lastDrawn;
                v366.lastDrawn = v367;

                if lastDrawn and (v367 - lastDrawn).Magnitude < TileConfig.TILE_SIZE_X * 2 then
                    local v369 = (v367 - lastDrawn) / math_max_ret;
                    v366.velocity = v366.velocity:Lerp(Vector2.new(v369.X, v369.Y), 1 - math.exp(-math_max_ret / 0.05));
                else
                    v366.velocity = Vector2.zero;
                end;

                v366.animator.velocity = v366.velocity;
                local v370;

                if v366.player == LocalPlayer then
                    v370 = true;
                elseif v367.X >= Vector2_new_ret3.X and (v367.X <= Vector2_new_ret4.X and v367.Y >= Vector2_new_ret3.Y) then
                    v370 = v367.Y <= Vector2_new_ret4.Y;
                else
                    v370 = false;
                end;

                local v371 = v365:GetAttribute("TopianRespawning") == true;

                if v371 then
                    table.clear(v366.samples);
                    v366.samples[1] = {
                        time = os_clock_ret2,
                        position = v366.root.Position
                    };
                end;

                local Attribute = v365:GetAttribute("TopianFacing");
                local v372 = typeof(Attribute) == "number" and Attribute < 0 and -1 or 1;
                local Attribute2 = v365:GetAttribute("TopianKilledAt");

                if typeof(Attribute2) == "number" and Attribute2 ~= v366.lastKilledAt then
                    v366.lastKilledAt = Attribute2;

                    if v370 then
                        spawnDeathAngelParticle(v367, v372);
                    end;

                    if v366.player == LocalPlayer then
                        showDeathScreen();
                    end;
                end;

                local v373 = v365:GetAttribute("TopianBurning") == true and true or v365:GetAttribute("TopianFireFlag") == true;
                local Attribute3 = v365:GetAttribute("TopianBurnAt");

                if typeof(Attribute3) == "number" and Attribute3 ~= v366.lastBurnHitAt then
                    v366.lastBurnHitAt = Attribute3;
                    v366.lastBurnParticleAt = os_clock_ret2;

                    if v370 then
                        spawnAvatarParticle(v367, v372, "Lava");
                    end;
                end;

                if v370 then
                    if v366.onScreen == false then
                        v366.onScreen = true;
                        v366.animator:SetEffectsVisible(true);
                    end;

                    local v374 = u333[v366] == true;

                    if v366.lite == true ~= v374 then
                        v366.lite = v374;
                        v366.animator:SetEffectsVisible(not v374);
                        GraphicsSettings.SetCrowdLite(v366.nameplate, v374);
                    end;

                    if v373 and os_clock_ret2 - (v366.lastBurnParticleAt or 0) >= 0.05 then
                        v366.lastBurnParticleAt = os_clock_ret2;
                        spawnAvatarParticle(v367, v372, "Lava");
                    end;

                    local v375 = typeof(Attribute2) ~= "number" and 0 or math.max(0, ServerTimeNow - Attribute2);
                    local v376;

                    if v371 then
                        v376 = v375 < 1.5;
                    else
                        v376 = v371;
                    end;

                    local Attribute4 = v365:GetAttribute("TopianRespawnedAt");
                    local v377 = typeof(Attribute4) ~= "number" and (1 / 0) or math.max(0, ServerTimeNow - Attribute4);
                    local Attribute5 = v365:GetAttribute("MainDoorEnterAt");
                    local v378 = typeof(Attribute5) == "number";
                    local Attribute6 = v365:GetAttribute("DoorArrivedAt");
                    local v379 = typeof(Attribute6) ~= "number" and (1 / 0) or math.max(0, ServerTimeNow - Attribute6);
                    local v380 = 1;
                    local v381 = false;

                    if v371 then
                        if v375 < 1 then
                            v380 = 1;
                        elseif v375 < 1.5 then
                            v380 = math.clamp(1 - (v375 - 1) * 2, 0.01, 1);
                        else
                            v380 = 0;
                        end;
                    elseif v377 < 0.5 then
                        v380 = math.clamp(0.01 + v377 * 2, 0.01, 1);
                    elseif v378 and not GuiService.ReducedMotionEnabled then
                        local Attribute7 = v365:GetAttribute("DoorEnterPos");

                        if typeof(Attribute7) ~= "Vector3" then
                            Attribute7 = nil;
                        end;

                        if not Attribute7 then
                            local v382 = WorldNames.Folder(LocalPlayer);
                            local v383;

                            if v382 then
                                v383 = v382:GetAttribute("SpawnX");
                            else
                                v383 = v382;
                            end;

                            if v382 then
                                v382 = v382:GetAttribute("SpawnY");
                            end;

                            if typeof(v383) == "number" and typeof(v382) == "number" then
                                Attribute7 = TileMath.GridToWorld(v383, v382);
                            end;
                        end;

                        if Attribute7 then
                            local math_clamp_ret = math.clamp((ServerTimeNow - Attribute5) / 0.43, 0, 1);
                            local math_min_ret = math.min(1, math_clamp_ret * 2.2);
                            local math_max_ret2 = math.max(0, (math_clamp_ret - 0.15) / 0.85);
                            v367 = v367:Lerp(Vector3.new(Attribute7.X, Attribute7.Y, v367.Z), math_min_ret) - Vector3.new(0, 0, math_max_ret2 * 0.3);
                            v380 = 1 - math_max_ret2 * 0.85 * math_max_ret2 * (3 - math_max_ret2 * 2);
                            v381 = math_clamp_ret < 1;
                        end;
                    elseif v379 < 0.3 and not GuiService.ReducedMotionEnabled then
                        local v384 = v379 / 0.3 - 1;
                        v380 = math.max(0.05, 1 + 2.70158 * v384 * v384 * v384 + 1.70158 * v384 * v384);
                    end;

                    v366.visual.Position = v367;
                    v366.nameplate.Enabled = not v378;
                    local rig = v366.animator.rig;

                    if v378 and not v381 then
                        v376 = v381;
                    elseif not v371 or v376 then
                        v376 = v380 > 0.001;
                    end;

                    rig.gui.Enabled = v376;

                    if rig.gui.LightInfluence ~= v344 then
                        rig.gui.LightInfluence = v344;
                        rig.backGui.LightInfluence = v344;
                    end;

                    local UDim2_fromScale_ret = UDim2.fromScale(v366.rigSize.X.Scale * v380, v366.rigSize.Y.Scale * v380);

                    if rig.gui.Size ~= UDim2_fromScale_ret then
                        rig.gui.Size = UDim2_fromScale_ret;
                    end;

                    local v385 = false;

                    if typeof(Attribute4) == "number" and Attribute4 ~= v366.lastRespawnAt then
                        v366.lastRespawnAt = Attribute4;
                        v385 = v377 < 1 and true or v385;
                    end;

                    if typeof(Attribute6) == "number" and Attribute6 ~= v366.lastDoorArrivedAt then
                        v366.lastDoorArrivedAt = Attribute6;
                        v385 = v379 < 1 and true or v385;
                    end;

                    if v385 and not GuiService.ReducedMotionEnabled then
                        local v386 = CosmeticStyles.Of(v366.player, "respawn");

                        if v386 ~= "classic" then
                            v366.respawnFxId = v386;
                            v366.respawnFxStart = os_clock_ret2;
                            local Respawn = CosmeticStyles.GetRespawn(v386);
                            local u387;

                            if v366.player == LocalPlayer then
                                u387 = nil;
                            else
                                u387 = v367;
                            end;

                            if Respawn.sound then
                                GameAudio.Play(Respawn.sound, u387, 0.72);
                            end;

                            if Respawn.layerSound then
                                task.delay(0.08, function() -- Line: 1838
                                    -- upvalues: GameAudio (ref), Respawn (copy), u387 (copy)
                                    GameAudio.Play(Respawn.layerSound, u387, 0.48);
                                end);
                            end;

                            local v388 = v386 == "respawn_autumn" and "AutumnLeaf" or "Ember";

                            for i2 = 1, 8 do
                                local v389 = i2 / 8 * 3.141592653589793 * 2;
                                local v390 = math.cos(v389) * 14 * u1;
                                local v391 = (-6 + math.random(-6, 12)) * u1;
                                spawnAvatarParticle(v367, v372, v388, Vector3.new(v390, v391, 0.22), math.cos(v389) * 1.4, 24 + math.random(0, 14), v388 == "Ember" and 11 or 15);
                                local _ = i2;
                            end;
                        end;
                    end;

                    if v366.respawnFxStart and v366.respawnFxId then
                        local Respawn = CosmeticStyles.GetRespawn(v366.respawnFxId);
                        local v392 = (not Respawn or Respawn.fps <= 0) and 1.2 or Respawn.frames / Respawn.fps;
                        local v393 = os_clock_ret2 - v366.respawnFxStart;

                        if Respawn and (Respawn.backSheet and (Respawn.frontSheet and (v393 < v392 and v376))) then
                            local UDim2_fromScale_ret2 = UDim2.fromScale(0.2548076923076923, 0.2548076923076923);
                            local UDim2_fromScale_ret3 = UDim2.fromScale(0.5, 0.45947115384615383);

                            if not v366.respawnBack then
                                local ImageLabel = Instance.new("ImageLabel");
                                ImageLabel.Name = "RespawnFxBack";
                                ImageLabel.BackgroundTransparency = 1;
                                ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                                ImageLabel.Position = UDim2_fromScale_ret3;
                                ImageLabel.Size = UDim2_fromScale_ret2;
                                ImageLabel.ZIndex = 4;
                                ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
                                ImageLabel.Parent = rig.gui;
                                v366.respawnBack = ImageLabel;
                                local ImageLabel2 = Instance.new("ImageLabel");
                                ImageLabel2.Name = "RespawnFxFront";
                                ImageLabel2.BackgroundTransparency = 1;
                                ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
                                ImageLabel2.Position = UDim2_fromScale_ret3;
                                ImageLabel2.Size = UDim2_fromScale_ret2;
                                ImageLabel2.ZIndex = 65;
                                ImageLabel2.ResampleMode = Enum.ResamplerMode.Default;
                                ImageLabel2.Parent = rig.gui;
                                v366.respawnFront = ImageLabel2;
                            end;

                            local respawnBack = v366.respawnBack;
                            local respawnFront = v366.respawnFront;
                            local v394 = AssetImages.Get(Respawn.backSheet);

                            if respawnBack.Image ~= v394 then
                                respawnBack.Image = v394;
                                respawnFront.Image = AssetImages.Get(Respawn.frontSheet);
                                respawnBack.ImageRectSize = Vector2.new(Respawn.cellSize, Respawn.cellSize);
                                respawnFront.ImageRectSize = Vector2.new(Respawn.cellSize, Respawn.cellSize);
                            end;

                            local v395 = Respawn.frames - 1;
                            local math_floor_ret = math.floor(v393 / v392 * Respawn.frames);
                            local math_min_ret = math.min(v395, math_floor_ret);
                            local Vector2_new_ret5 = Vector2.new(math_min_ret % Respawn.cols * Respawn.cellSize, math_min_ret // Respawn.cols * Respawn.cellSize);
                            respawnBack.ImageRectOffset = Vector2_new_ret5;
                            respawnFront.ImageRectOffset = Vector2_new_ret5;
                            respawnBack.Visible = true;
                            respawnFront.Visible = true;
                        else
                            v366.respawnFxStart = nil;

                            if v366.respawnBack then
                                v366.respawnBack.Visible = false;
                            end;

                            if v366.respawnFront then
                                v366.respawnFront.Visible = false;
                            end;
                        end;
                    end;

                    local v396;

                    if v339 then
                        if v376 then
                            v396 = not v374;
                        else
                            v396 = v376;
                        end;
                    else
                        v396 = v339;
                    end;

                    rig.shadowGui.Enabled = v396;

                    if rig.silhouette.GroupColor3 ~= v345 then
                        rig.silhouette.GroupColor3 = v345;
                    end;

                    if rig.silhouette.GroupTransparency ~= v346 then
                        rig.silhouette.GroupTransparency = v346;
                    end;

                    local v397, v398, v399, v400, v401, v402, v403, v404, v405, v406, v407, v408, v409, v410, v411, v412, v413, v414, v415, v416, v417, v418, v419, v420, v421, v422, v423, v424, v425, v426, v427, v428, v429, v430, v431, v432, v433, v434, v435, v436, v437, v438, v439, v440, v441, v442, v443, v444, v445, v446, v447, v448, v449, v450, v451, v452, v453, v454, v455, v456, v457, v458, v459, v460, v461;

                    if v374 then
                        local liteSlot = v366.liteSlot;

                        if not liteSlot then
                            liteSlot = math.random(0, 11);
                            v366.liteSlot = liteSlot;
                        end;

                        if (u332 + liteSlot) % v355 == 0 then
                            if v366.player == LocalPlayer then
                                v397 = v366.player;
                            else
                                v397 = v365;
                            end;

                            if v397:GetAttribute("TopianTyping") == true then
                                v398 = not v371;
                            else
                                v398 = false;
                            end;

                            if v366.player:GetAttribute("TopianSpeaking") == true then
                                v399 = not v371;
                            else
                                v399 = false;
                            end;

                            if v397:GetAttribute("TopianBusy") == true then
                                v400 = not v371;
                            else
                                v400 = false;
                            end;

                            v401 = v398 and "typing" or (v399 and "voice" or (v400 and "brb" or nil));
                            v402 = v366.typingIndicator;

                            if v401 == nil then
                                v403 = false;
                            else
                                v403 = not v378;
                            end;

                            v402.Enabled = v403;

                            if v402.Enabled then
                                if not v363 then
                                    v404 = PlayerGui:GetAttribute("WorldPixelsPerTile");
                                    v405 = (typeof(v404) ~= "number" or v404 <= 1) and 1 or math.clamp(0.24 + 0.76 * (v404 / 72), 0.5, 1.05);
                                    v363 = UDim2.fromOffset(math.round(v405 * 38), (math.round(v405 * 31)));
                                end;

                                if v402.Size ~= v363 then
                                    v402.Size = v363;
                                end;
                            end;

                            if v401 then
                                v406 = v402:FindFirstChild("TypingSprite");

                                if v406 and v406:IsA("ImageLabel") then
                                    if v366.indicatorState ~= v401 then
                                        v366.indicatorState = v401;
                                        v406.Image = u314[v401];
                                        v406.ImageRectOffset = Vector2.zero;
                                    end;

                                    if v401 == "voice" then
                                        v407 = Vector2.new(math.floor(os_clock_ret2 * 7) % 3 * 32, 0);

                                        if v406.ImageRectOffset ~= v407 then
                                            v406.ImageRectOffset = v407;
                                        end;
                                    end;
                                end;

                                v408 = math.sin(os_clock_ret2 * 5) * 0.12 / u1;
                                v409 = math.round(v408) * u1;
                                v410 = Vector3.new(0.95, 1.7 + v409, 0.28);

                                if v402.StudsOffsetWorldSpace ~= v410 then
                                    v402.StudsOffsetWorldSpace = v410;
                                end;
                            end;

                            v411 = v366.player:GetAttribute("StaffMutedUntil") ~= nil and true or v366.player:GetAttribute("PlaymodMuted") == true;
                            v412 = v366.player:GetAttribute("StaffCursedUntil") ~= nil;
                            v413 = v366.animator;

                            if v398 or v399 then
                                v399 = not v411 and not v412;
                            end;

                            v413:Update(ServerTimeNow, v367, v399, v411, v412);
                            v414 = rig.labels.Face;

                            if v414 then
                                if v414.ImageRectSize.X < 0 then
                                    v415 = v414.ImageRectOffset.X - 32;
                                else
                                    v415 = v414.ImageRectOffset.X;
                                end;
                            else
                                v415 = 0;
                            end;

                            v416 = (math.abs(v366.velocity.Y) > 1.2 or v415 == 32) and true or v415 == 64;
                            v417 = math.abs(v366.velocity.X);
                            v418 = stepCosmeticAura;

                            if v376 then
                                v419 = not v374;
                            else
                                v419 = v376;
                            end;

                            v418(v366, rig, v419, v371, os_clock_ret2, v367, v372, v417, v416);

                            if v376 then
                                v420 = v365:GetAttribute("HatId") == BonfireWearables.CROWN_ID;
                            else
                                v420 = v376;
                            end;

                            if v420 then
                                if rig.labels.Hat then
                                    rig.labels.Hat.Visible = false;
                                end;

                                if not v366.crownHd then
                                    v366.crownHd = BonfireWearables.CreateCrownLabel(rig.gui, "AshenCrownPixel");
                                end;

                                v421 = v366.crownHd;
                                v422 = rig.labels.Head;

                                if v422 and v422.Visible then
                                    v423 = v422.Position.Y.Scale * BonfireWearables.CANVAS_PX;
                                else
                                    v423 = 208 + rig.torsoY;
                                end;

                                v421.Position = UDim2.fromScale(0.5, v423 / BonfireWearables.CANVAS_PX);
                                v424 = BonfireWearables.CrownFrame(os_clock_ret2, v416 or v417 > 1.2, GuiService.ReducedMotionEnabled);
                                v425, v426 = BonfireWearables.CrownRect(v424, v372);
                                v421.ImageRectOffset = v425;
                                v421.ImageRectSize = v426;
                                v421.Visible = true;

                                if not (v374 or (GuiService.ReducedMotionEnabled or (v366.nextCrownEmberAt or 0) > os_clock_ret2)) then
                                    v366.nextCrownEmberAt = os_clock_ret2 + ((v416 or v417 > 1.2) and 0.22 or 0.34);
                                    v427 = spawnAvatarParticle;
                                    v428 = math.random(-6, 6) * u1;
                                    v427(v367, v372, "Ember", Vector3.new(v428, 21 * u1, 0.22), -v372 * (v417 > 1.2 and 0.55 or 0.1) + (math.random() - 0.5) * 0.4, 16, 6);
                                end;
                            elseif v366.crownHd then
                                v366.crownHd.Visible = false;
                            end;

                            if v376 then
                                v429 = v365:GetAttribute("BackId") == BonfireWearables.CAPE_ID;
                            else
                                v429 = v376;
                            end;

                            if v429 then
                                if rig.labels.Back then
                                    rig.labels.Back.Visible = false;
                                end;

                                if rig.labels.BackRight then
                                    rig.labels.BackRight.Visible = false;
                                end;

                                if rig.labels.BackFront then
                                    rig.labels.BackFront.Visible = false;
                                end;

                                if not (v366.capeHd and v366.capeCollar) then
                                    v430, v431 = BonfireWearables.CreateCapeLabels(rig.gui, "LanternCapePixel", "LanternCapeCollar");
                                    v366.capeHd = v430;
                                    v366.capeCollar = v431;
                                end;

                                if not v366.capeState then
                                    v366.capeState = BonfireWearables.NewCapeState();
                                end;

                                if v416 and not (v366.wasAirborne or (v374 or GuiService.ReducedMotionEnabled)) then
                                    if v366.player == LocalPlayer then
                                        v432 = nil;
                                    else
                                        v432 = v367;
                                    end;

                                    GameAudio.Play("FlameGo", v432, 0.28, 1.22);

                                    for i2 = 1, 3 do
                                        spawnAvatarParticle(v367, v372, "Ember", Vector3.new(-v372 * (12 + i2 * 6) * u1, (-4 - i2 * 2) * u1, 0.18), -v372 * (0.9 + i2 * 0.35), 16, 8);
                                        v433 = i2;
                                    end;
                                end;

                                v366.wasAirborne = v416;
                                v434, v435, v436 = BonfireWearables.StepCape(v366.capeState, os_clock_ret2, v417, v416, GuiService.ReducedMotionEnabled);
                                v437 = v366.capeHd;
                                v438 = v366.capeCollar;
                                v437.Position = BonfireWearables.CapePosition(rig.torsoY, v372);
                                v439, v440 = BonfireWearables.CapeRect(v434, v372);
                                v437.ImageRectOffset = v439;
                                v437.ImageRectSize = v440;
                                v437.Visible = true;
                                v438.Position = BonfireWearables.CollarPosition(rig.torsoY);
                                v441, v442 = BonfireWearables.CollarRect(v435, v372);
                                v438.ImageRectOffset = v441;
                                v438.ImageRectSize = v442;
                                v438.Visible = true;

                                if not (v374 or (GuiService.ReducedMotionEnabled or (v436 ~= "walk" and v436 ~= "jump" and v436 ~= "open_idle" or (v366.nextCapeEmberAt or 0) > os_clock_ret2))) then
                                    v366.nextCapeEmberAt = os_clock_ret2 + (v436 == "jump" and 0.14 or (v436 == "walk" and 0.24 or 0.48));
                                    v443 = spawnAvatarParticle;
                                    v444 = -v372 * (18 + math.random(0, 10)) * u1;
                                    v445 = (-6 + math.random(-3, 4)) * u1;
                                    v443(v367, v372, "Ember", Vector3.new(v444, v445, 0.18), -v372 * (v436 == "open_idle" and 0.25 or 0.75), 13, 7);
                                end;
                            else
                                if v366.capeHd then
                                    v366.capeHd.Visible = false;
                                end;

                                if v366.capeCollar then
                                    v366.capeCollar.Visible = false;
                                end;

                                if v366.capeState then
                                    BonfireWearables.ResetCapeState(v366.capeState);
                                end;

                                v366.wasAirborne = false;
                            end;

                            v446 = not v420 and 0 or BonfireWearables.CROWN_LIFT_PX * u1;
                            v447 = 2.72 + v366.animator:GetUserNameOffset() * u1 + v446;
                            v448 = Vector3.new(0, v447, 0.2);

                            if v366.nameplate.StudsOffsetWorldSpace ~= v448 then
                                v366.nameplate.StudsOffsetWorldSpace = v448;
                            end;

                            if v366.visual:GetAttribute("TopianNameOffsetY") ~= v447 then
                                v366.visual:SetAttribute("TopianNameOffsetY", v447);
                            end;

                            v449 = v366.visual:FindFirstChild("TopianSpeech");

                            if v449 and v449:IsA("BillboardGui") then
                                v450 = Vector3.new(0, v447, 0.24);

                                if v449.StudsOffsetWorldSpace ~= v450 then
                                    v449.StudsOffsetWorldSpace = v450;
                                end;
                            end;

                            v451 = rig.hoseNozzle;

                            if v451 and v376 then
                                v452 = v365:GetAttribute("TopianPunchAt");
                                v453 = v365:GetAttribute("TopianPunchTarget");
                                v454 = LocalActions.Own("Punch", v365, typeof(v452) ~= "number" and 0 or v452);

                                if v454 then
                                    v452 = v454.at;
                                    v453 = v454.target;
                                end;

                                if typeof(v452) == "number" and typeof(v453) == "Vector3" then
                                    v455 = v367 + rig.gui.StudsOffsetWorldSpace + Vector3.new(v451.X * UDim2_fromScale_ret.X.Scale, -v451.Y * UDim2_fromScale_ret.Y.Scale, 0.08);
                                    v456 = v366.hosePunchAt == v452 and (v366.hoseEmitted or 0) or 0;
                                    v366.hosePunchAt = v452;
                                    v457 = math.floor((ServerTimeNow - v452) / 0.02) + 1;
                                    v458 = math.min(10, v457);

                                    for i2 = v456 + 1, v458 do
                                        u3:Emit(v455, v453, v452 + (i2 - 1) * 0.02);
                                        v459 = i2;
                                    end;

                                    v366.hoseEmitted = v458;
                                end;
                            end;

                            v460 = rig.gui.StudsOffsetWorldSpace.Y;

                            if v376 and not (v374 or (v460 <= 0 or (v365:GetAttribute("FeetId") ~= 3074 or (v366.nextFloatingLeafAt or 0) > os_clock_ret2))) then
                                v366.nextFloatingLeafAt = os_clock_ret2 + 0.18;
                                spawnAvatarParticle(v367 + Vector3.new(0, v460, 0), v372, "FloatingLeaf");
                            end;

                            v461 = v366.wrench;
                            v461.Active = v362;
                            v461.Selectable = v362;

                            if v461.Interactable ~= v362 then
                                v461.Interactable = v362;
                            end;

                            v461.Visible = v361 or v366.player:GetAttribute("WrenchActive") == true;

                            if v461.Visible then
                                v461.Icon.ImageTransparency = v362 and 0 or 0.4 + math.sin(ServerTimeNow * 2 * 3.141592653589793 / 1.25) * 0.3;
                            end;
                        end;
                    else
                        if v366.player == LocalPlayer then
                            v397 = v366.player;
                        else
                            v397 = v365;
                        end;

                        if v397:GetAttribute("TopianTyping") == true then
                            v398 = not v371;
                        else
                            v398 = false;
                        end;

                        if v366.player:GetAttribute("TopianSpeaking") == true then
                            v399 = not v371;
                        else
                            v399 = false;
                        end;

                        if v397:GetAttribute("TopianBusy") == true then
                            v400 = not v371;
                        else
                            v400 = false;
                        end;

                        v401 = v398 and "typing" or (v399 and "voice" or (v400 and "brb" or nil));
                        v402 = v366.typingIndicator;

                        if v401 == nil then
                            v403 = false;
                        else
                            v403 = not v378;
                        end;

                        v402.Enabled = v403;

                        if v402.Enabled then
                            if not v363 then
                                v404 = PlayerGui:GetAttribute("WorldPixelsPerTile");
                                v405 = (typeof(v404) ~= "number" or v404 <= 1) and 1 or math.clamp(0.24 + 0.76 * (v404 / 72), 0.5, 1.05);
                                v363 = UDim2.fromOffset(math.round(v405 * 38), (math.round(v405 * 31)));
                            end;

                            if v402.Size ~= v363 then
                                v402.Size = v363;
                            end;
                        end;

                        if v401 then
                            v406 = v402:FindFirstChild("TypingSprite");

                            if v406 and v406:IsA("ImageLabel") then
                                if v366.indicatorState ~= v401 then
                                    v366.indicatorState = v401;
                                    v406.Image = u314[v401];
                                    v406.ImageRectOffset = Vector2.zero;
                                end;

                                if v401 == "voice" then
                                    v407 = Vector2.new(math.floor(os_clock_ret2 * 7) % 3 * 32, 0);

                                    if v406.ImageRectOffset ~= v407 then
                                        v406.ImageRectOffset = v407;
                                    end;
                                end;
                            end;

                            v408 = math.sin(os_clock_ret2 * 5) * 0.12 / u1;
                            v409 = math.round(v408) * u1;
                            v410 = Vector3.new(0.95, 1.7 + v409, 0.28);

                            if v402.StudsOffsetWorldSpace ~= v410 then
                                v402.StudsOffsetWorldSpace = v410;
                            end;
                        end;

                        v411 = v366.player:GetAttribute("StaffMutedUntil") ~= nil and true or v366.player:GetAttribute("PlaymodMuted") == true;
                        v412 = v366.player:GetAttribute("StaffCursedUntil") ~= nil;
                        v413 = v366.animator;

                        if v398 or v399 then
                            v399 = not v411 and not v412;
                        end;

                        v413:Update(ServerTimeNow, v367, v399, v411, v412);
                        v414 = rig.labels.Face;

                        if v414 then
                            if v414.ImageRectSize.X < 0 then
                                v415 = v414.ImageRectOffset.X - 32;
                            else
                                v415 = v414.ImageRectOffset.X;
                            end;
                        else
                            v415 = 0;
                        end;

                        v416 = (math.abs(v366.velocity.Y) > 1.2 or v415 == 32) and true or v415 == 64;
                        v417 = math.abs(v366.velocity.X);
                        v418 = stepCosmeticAura;

                        if v376 then
                            v419 = not v374;
                        else
                            v419 = v376;
                        end;

                        v418(v366, rig, v419, v371, os_clock_ret2, v367, v372, v417, v416);

                        if v376 then
                            v420 = v365:GetAttribute("HatId") == BonfireWearables.CROWN_ID;
                        else
                            v420 = v376;
                        end;

                        if v420 then
                            if rig.labels.Hat then
                                rig.labels.Hat.Visible = false;
                            end;

                            if not v366.crownHd then
                                v366.crownHd = BonfireWearables.CreateCrownLabel(rig.gui, "AshenCrownPixel");
                            end;

                            v421 = v366.crownHd;
                            v422 = rig.labels.Head;

                            if v422 and v422.Visible then
                                v423 = v422.Position.Y.Scale * BonfireWearables.CANVAS_PX;
                            else
                                v423 = 208 + rig.torsoY;
                            end;

                            v421.Position = UDim2.fromScale(0.5, v423 / BonfireWearables.CANVAS_PX);
                            v424 = BonfireWearables.CrownFrame(os_clock_ret2, v416 or v417 > 1.2, GuiService.ReducedMotionEnabled);
                            v425, v426 = BonfireWearables.CrownRect(v424, v372);
                            v421.ImageRectOffset = v425;
                            v421.ImageRectSize = v426;
                            v421.Visible = true;

                            if not (v374 or (GuiService.ReducedMotionEnabled or (v366.nextCrownEmberAt or 0) > os_clock_ret2)) then
                                v366.nextCrownEmberAt = os_clock_ret2 + ((v416 or v417 > 1.2) and 0.22 or 0.34);
                                v427 = spawnAvatarParticle;
                                v428 = math.random(-6, 6) * u1;
                                v427(v367, v372, "Ember", Vector3.new(v428, 21 * u1, 0.22), -v372 * (v417 > 1.2 and 0.55 or 0.1) + (math.random() - 0.5) * 0.4, 16, 6);
                            end;
                        elseif v366.crownHd then
                            v366.crownHd.Visible = false;
                        end;

                        if v376 then
                            v429 = v365:GetAttribute("BackId") == BonfireWearables.CAPE_ID;
                        else
                            v429 = v376;
                        end;

                        if v429 then
                            if rig.labels.Back then
                                rig.labels.Back.Visible = false;
                            end;

                            if rig.labels.BackRight then
                                rig.labels.BackRight.Visible = false;
                            end;

                            if rig.labels.BackFront then
                                rig.labels.BackFront.Visible = false;
                            end;

                            if not (v366.capeHd and v366.capeCollar) then
                                v430, v431 = BonfireWearables.CreateCapeLabels(rig.gui, "LanternCapePixel", "LanternCapeCollar");
                                v366.capeHd = v430;
                                v366.capeCollar = v431;
                            end;

                            if not v366.capeState then
                                v366.capeState = BonfireWearables.NewCapeState();
                            end;

                            if v416 and not (v366.wasAirborne or (v374 or GuiService.ReducedMotionEnabled)) then
                                if v366.player == LocalPlayer then
                                    v432 = nil;
                                else
                                    v432 = v367;
                                end;

                                GameAudio.Play("FlameGo", v432, 0.28, 1.22);

                                for i2 = 1, 3 do
                                    spawnAvatarParticle(v367, v372, "Ember", Vector3.new(-v372 * (12 + i2 * 6) * u1, (-4 - i2 * 2) * u1, 0.18), -v372 * (0.9 + i2 * 0.35), 16, 8);
                                    v433 = i2;
                                end;
                            end;

                            v366.wasAirborne = v416;
                            v434, v435, v436 = BonfireWearables.StepCape(v366.capeState, os_clock_ret2, v417, v416, GuiService.ReducedMotionEnabled);
                            v437 = v366.capeHd;
                            v438 = v366.capeCollar;
                            v437.Position = BonfireWearables.CapePosition(rig.torsoY, v372);
                            v439, v440 = BonfireWearables.CapeRect(v434, v372);
                            v437.ImageRectOffset = v439;
                            v437.ImageRectSize = v440;
                            v437.Visible = true;
                            v438.Position = BonfireWearables.CollarPosition(rig.torsoY);
                            v441, v442 = BonfireWearables.CollarRect(v435, v372);
                            v438.ImageRectOffset = v441;
                            v438.ImageRectSize = v442;
                            v438.Visible = true;

                            if not (v374 or (GuiService.ReducedMotionEnabled or (v436 ~= "walk" and v436 ~= "jump" and v436 ~= "open_idle" or (v366.nextCapeEmberAt or 0) > os_clock_ret2))) then
                                v366.nextCapeEmberAt = os_clock_ret2 + (v436 == "jump" and 0.14 or (v436 == "walk" and 0.24 or 0.48));
                                v443 = spawnAvatarParticle;
                                v444 = -v372 * (18 + math.random(0, 10)) * u1;
                                v445 = (-6 + math.random(-3, 4)) * u1;
                                v443(v367, v372, "Ember", Vector3.new(v444, v445, 0.18), -v372 * (v436 == "open_idle" and 0.25 or 0.75), 13, 7);
                            end;
                        else
                            if v366.capeHd then
                                v366.capeHd.Visible = false;
                            end;

                            if v366.capeCollar then
                                v366.capeCollar.Visible = false;
                            end;

                            if v366.capeState then
                                BonfireWearables.ResetCapeState(v366.capeState);
                            end;

                            v366.wasAirborne = false;
                        end;

                        v446 = not v420 and 0 or BonfireWearables.CROWN_LIFT_PX * u1;
                        v447 = 2.72 + v366.animator:GetUserNameOffset() * u1 + v446;
                        v448 = Vector3.new(0, v447, 0.2);

                        if v366.nameplate.StudsOffsetWorldSpace ~= v448 then
                            v366.nameplate.StudsOffsetWorldSpace = v448;
                        end;

                        if v366.visual:GetAttribute("TopianNameOffsetY") ~= v447 then
                            v366.visual:SetAttribute("TopianNameOffsetY", v447);
                        end;

                        v449 = v366.visual:FindFirstChild("TopianSpeech");

                        if v449 and v449:IsA("BillboardGui") then
                            v450 = Vector3.new(0, v447, 0.24);

                            if v449.StudsOffsetWorldSpace ~= v450 then
                                v449.StudsOffsetWorldSpace = v450;
                            end;
                        end;

                        v451 = rig.hoseNozzle;

                        if v451 and v376 then
                            v452 = v365:GetAttribute("TopianPunchAt");
                            v453 = v365:GetAttribute("TopianPunchTarget");
                            v454 = LocalActions.Own("Punch", v365, typeof(v452) ~= "number" and 0 or v452);

                            if v454 then
                                v452 = v454.at;
                                v453 = v454.target;
                            end;

                            if typeof(v452) == "number" and typeof(v453) == "Vector3" then
                                v455 = v367 + rig.gui.StudsOffsetWorldSpace + Vector3.new(v451.X * UDim2_fromScale_ret.X.Scale, -v451.Y * UDim2_fromScale_ret.Y.Scale, 0.08);
                                v456 = v366.hosePunchAt == v452 and (v366.hoseEmitted or 0) or 0;
                                v366.hosePunchAt = v452;
                                v457 = math.floor((ServerTimeNow - v452) / 0.02) + 1;
                                v458 = math.min(10, v457);

                                for i2 = v456 + 1, v458 do
                                    u3:Emit(v455, v453, v452 + (i2 - 1) * 0.02);
                                    v459 = i2;
                                end;

                                v366.hoseEmitted = v458;
                            end;
                        end;

                        v460 = rig.gui.StudsOffsetWorldSpace.Y;

                        if v376 and not (v374 or (v460 <= 0 or (v365:GetAttribute("FeetId") ~= 3074 or (v366.nextFloatingLeafAt or 0) > os_clock_ret2))) then
                            v366.nextFloatingLeafAt = os_clock_ret2 + 0.18;
                            spawnAvatarParticle(v367 + Vector3.new(0, v460, 0), v372, "FloatingLeaf");
                        end;

                        v461 = v366.wrench;
                        v461.Active = v362;
                        v461.Selectable = v362;

                        if v461.Interactable ~= v362 then
                            v461.Interactable = v362;
                        end;

                        v461.Visible = v361 or v366.player:GetAttribute("WrenchActive") == true;

                        if v461.Visible then
                            v461.Icon.ImageTransparency = v362 and 0 or 0.4 + math.sin(ServerTimeNow * 2 * 3.141592653589793 / 1.25) * 0.3;
                        end;
                    end;
                else
                    if v366.onScreen ~= false then
                        v366.onScreen = false;
                        v366.animator:SetEffectsVisible(false);
                        v366.lite = false;
                        GraphicsSettings.SetCrowdLite(v366.nameplate, false);
                    end;

                    v366.visual.Position = v367;
                end;
            end;
        else
            v.animator:Destroy();
            v.nameplate:Destroy();
            v.visual:Destroy();
            u2[i] = nil;
        end;
    end;

    u3:Step(ServerTimeNow);
    local v462, v463 = WorldSprites.Due(u6, os_clock_ret2, GraphicsSettings.ParticleInterval());

    if v462 then
        ItemEffects.StepParticles(v463);
    end;

    os_clock_ret = os_clock_ret2;

    if #u7 > 0 and WorldSprites.Due(u9, os_clock_ret2, GraphicsSettings.ParticleInterval()) then
        WorldSprites.Fit(u8);

        for i = #u7, 1, -1 do
            local v464 = u7[i];
            local v465 = os_clock_ret2 - v464.birth;
            local v466;

            if v464.duration <= v465 then
                WorldSprites.Release(v464.sprite);
                table.remove(u7, i);
                v466 = i;
            else
                local X = v464.basePosition.X;
                local Y = v464.basePosition.Y;
                local size = v464.size;
                local initialRotation = v464.initialRotation;
                local v467 = 0;

                if v464.kind == "Lava" then
                    size = 32 * u1 * (0.1 + 2 * v465);
                    initialRotation = v464.initialRotation - v465 * 720;
                    v467 = 1 - math.clamp((0.5 - v465) * 2, 0, 1);
                elseif v464.kind == "FloatingLeaf" then
                    X = X + (math.sin(v465 * 8) * 3 - v464.facing * v465 * 8) * u1;
                    Y = Y - v465 * 28 * u1;
                    initialRotation = v464.initialRotation + v465 * 160;
                    v467 = math.clamp((v465 - 0.45) / (v464.duration - 0.45), 0, 1);
                elseif v464.kind == "AutumnLeaf" then
                    local v468 = v464.rise or 24;
                    X = X + (math.sin(v465 * 9 + v464.initialRotation) * 5 + v464.facing * v465 * 14) * u1;
                    Y = Y + v465 * v468 * u1;
                    initialRotation = v464.initialRotation + v465 * 220;
                    local v469 = (v465 - 0.35) / math.max(0.1, v464.duration - 0.35);
                    v467 = math.clamp(v469, 0, 1);
                elseif v464.kind == "Ember" then
                    local v470 = v464.rise or 18;
                    X = X + (math.sin(v465 * 10 + v464.initialRotation) * 3.5 + v464.facing * v465 * 10) * u1;
                    Y = Y + v465 * v470 * u1;
                    size = v464.size * (1 - v465 / v464.duration * 0.45);
                    initialRotation = v464.initialRotation + v465 * 140;
                    local v471 = v465 / v464.duration;

                    if v471 < 0.15 then
                        v467 = 1 - v471 / 0.15;
                    else
                        v467 = math.clamp((v471 - 0.35) / 0.65, 0, 1);
                    end;
                elseif v464.kind == "Angel" then
                    Y = Y + v465 * 20 * u1;
                    local v472 = v465 % 0.5 > 0.25 and 12 or 11;
                    local v473 = v464.facing < 0;
                    local v474;

                    if v473 then
                        v474 = (v472 + 1) * 32;
                    else
                        v474 = v472 * 32;
                    end;

                    WorldSprites.Look(v464.sprite, u10, Vector2.new(v474, 0), Vector2.new(v473 and -32 or 32, 32));
                    v467 = 1 - math.clamp(0.75 - 0.1 * v465, 0, 0.75);
                end;

                WorldSprites.Place(v464.sprite, X, Y, size, size);
                WorldSprites.Style(v464.sprite, initialRotation, v467);
                v466 = i;
            end;
        end;
    end;
end);
script.Destroying:Connect(function() -- Line: 2167
    -- upvalues: RunService (copy), ItemEffects (copy), u2 (copy), u7 (copy), WorldSprites (copy), u8 (copy), u58 (ref), TopianEffects (ref)
    RunService:UnbindFromRenderStep("TopianPresentation");
    ItemEffects.ClearParticles();

    for _, v in pairs(u2) do
        v.animator:Destroy();
        v.nameplate:Destroy();
        v.visual:Destroy();
    end;

    for _, v in ipairs(u7) do
        WorldSprites.Release(v.sprite);
    end;

    table.clear(u7);
    WorldSprites.Clear(u8);

    if u58 then
        u58:Destroy();
    end;

    TopianEffects:Destroy();
end);