-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local Workspace = game:GetService("Workspace");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local InventoryChrome = require(Shared:WaitForChild("InventoryChrome"));
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local LazySkeletonConfig = require(Shared:WaitForChild("LazySkeletonConfig"));
local SkeletonBattlePanel = require(Shared:WaitForChild("SkeletonBattlePanel"));
local StoryDialogue = require(Shared:WaitForChild("StoryDialogue"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local TileMath = require(Shared:WaitForChild("TileMath"));
local WorldNames = require(Shared:WaitForChild("WorldNames"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local u1 = ReplicatedStorage:WaitForChild("Events"):WaitForChild(LazySkeletonConfig.REMOTE);
local u2 = AssetImages.Get(LazySkeletonConfig.SHEET);
local Font_fromEnum_ret = Font.fromEnum(Enum.Font.Cartoon);
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = "idle1";
local u13 = 0;
local u14 = 0;
local u15 = 0;
local u16 = 0;
local u17 = 0;
local u18 = 0;
local u19 = Vector3.new(0, 0, 0);
local u20 = nil;

local function playBlip() -- Line: 52
    -- upvalues: RunService (copy), u20 (ref), LazySkeletonConfig (copy), SoundService (copy)
    if not RunService:IsRunning() then
        return;
    end;

    if not u20 then
        local Sound = Instance.new("Sound");
        Sound.Name = "LazySkeletonOverworldBlip";
        Sound.SoundId = LazySkeletonConfig.VOICE_ID;
        Sound.Volume = 0.36;
        Sound.Parent = SoundService;
        u20 = Sound;
    end;

    if u20 then
        u20.PlaybackSpeed = 0.96 + math.random() * 0.08;
        u20.TimePosition = 0;
        u20:Play();
    end;
end;

local function setNpcPose(p21: string) -- Line: 69
    -- upvalues: u6 (ref), LazySkeletonConfig (copy)
    if not u6 then
        return;
    end;

    u6.ImageRectOffset = LazySkeletonConfig.POSES[p21] or LazySkeletonConfig.POSES.idle1;
    u6.ImageRectSize = LazySkeletonConfig.CELL;
end;

local function showOverworldBubble(p22: string, p23: number, p24: boolean) -- Line: 76
    -- upvalues: u8 (ref), u9 (ref), u16 (ref), playBlip (copy)
    if not (u8 and u9) then
        return;
    end;

    u9.Text = p22;
    u8.Visible = true;
    u16 = os.clock() + p23;

    if p24 then
        playBlip();
    end;
end;

local function despawnNpc() -- Line: 86
    -- upvalues: u11 (ref), u4 (ref), u5 (ref), u3 (ref), u6 (ref), u7 (ref), u8 (ref), u9 (ref), u10 (ref)
    if u11 then
        u11:Disconnect();
        u11 = nil;
    end;

    if u4 then
        u4:Destroy();
        u4 = nil;
    end;

    if u5 then
        u5:Destroy();
        u5 = nil;
    end;

    if u3 then
        u3:Destroy();
        u3 = nil;
    end;

    u6 = nil;
    u7 = nil;
    u8 = nil;
    u9 = nil;
    u10 = nil;
end;

local function openInteractiveTalk() -- Line: 110
    -- upvalues: SkeletonBattlePanel (copy), StoryDialogue (copy), u1 (copy), LocalPlayer (copy), LazySkeletonConfig (copy)
    if SkeletonBattlePanel.IsOpen() or StoryDialogue.Playing() then
        return;
    end;

    u1:FireServer("Talk");
    local v25;

    if LocalPlayer:GetAttribute(LazySkeletonConfig.ATTR_WON) == true then
        v25 = LazySkeletonConfig.TALK_INTRO_WON;
    else
        v25 = LazySkeletonConfig.TALK_INTRO;
    end;

    local v26 = {};

    for _, v in ipairs(LazySkeletonConfig.TALK_TOPICS) do
        local v27 = v;
        local v28 = {};

        for _, v2 in ipairs(v.lines) do
            table.insert(v28, {
                "lazyskeleton",
                v2.text,
                pose = v2.pose
            });
        end;

        table.insert(v26, {
            v27.label,
            reply = v28,
            action = v27.triggersFight and "fight" or nil
        });
    end;

    table.insert(v26, {
        "leave him alone",
        reply = { {
                "lazyskeleton",
                "see ya around, kid.",
                pose = "idle2"
            } },
        action = "leave"
    });
    StoryDialogue.Play({
        npc = "lazyskeleton",
        lines = {
            {
                "lazyskeleton",
                v25,
                pose = "idle1",
                choices = v26,
                loop = true
            }
        }
    }, function(p29: string?) -- Line: 144
        -- upvalues: u1 (ref)
        if p29 == "fight" then
            u1:FireServer("StartFromTalk");
        end;
    end);
end;

local function spawnNpc() -- Line: 151
    -- upvalues: despawnNpc (copy), WorldNames (copy), LocalPlayer (copy), TileMath (copy), LazySkeletonConfig (copy), u19 (ref), TILE_SIZE_Y (copy), TILE_SIZE_X (copy), Workspace (copy), u3 (ref), PlayerGui (copy), u4 (ref), u2 (copy), u6 (ref), Font_fromEnum_ret (copy), u7 (ref), u5 (ref), u8 (ref), u9 (ref), InventoryChrome (copy), u10 (ref), openInteractiveTalk (copy), u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u17 (ref), u11 (ref), RunService (copy), SkeletonBattlePanel (copy), StoryDialogue (copy), u18 (ref)
    despawnNpc();
    local v30 = WorldNames.Folder(LocalPlayer);
    local v31 = (not v30 or typeof(v30:GetAttribute("WorldPlaneZ")) ~= "number") and 0 or v30:GetAttribute("WorldPlaneZ");
    local v32 = TileMath.GridToWorld(LazySkeletonConfig.TILE_X, LazySkeletonConfig.TILE_Y, nil, v31);
    u19 = Vector3.new(v32.X, v32.Y + TILE_SIZE_Y * 0.14, v31 + 0.14);
    local Part = Instance.new("Part");
    Part.Name = "STARLIGHT_LazySkeleton";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = true;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(TILE_SIZE_X * 1.4, TILE_SIZE_Y * 1.5, 0.5);
    Part.Position = u19;
    Part.Parent = Workspace;
    u3 = Part;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3.fromRGB(74, 210, 255);
    PointLight.Brightness = 0.85;
    PointLight.Range = 9;
    PointLight.Parent = Part;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "SkeletonSpriteGui";
    BillboardGui.Size = UDim2.fromScale(TILE_SIZE_X * 1.65, TILE_SIZE_Y * 1.65);
    BillboardGui.AlwaysOnTop = false;
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 110;
    BillboardGui.Active = true;
    BillboardGui.Adornee = Part;
    BillboardGui.Parent = PlayerGui;
    u4 = BillboardGui;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "SpriteClick";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = "";
    ImageButton.Size = UDim2.fromScale(1, 1);
    ImageButton.AutoButtonColor = false;
    ImageButton.ZIndex = 2;
    ImageButton.Parent = BillboardGui;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Body";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = u2;
    ImageLabel.ImageRectOffset = LazySkeletonConfig.POSES.idle1;
    ImageLabel.ImageRectSize = LazySkeletonConfig.CELL;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 1;
    ImageLabel.Parent = BillboardGui;
    u6 = ImageLabel;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "MissText";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.Position = UDim2.fromScale(0.5, 0.15);
    TextLabel.Size = UDim2.fromScale(1.4, 0.45);
    TextLabel.FontFace = Font_fromEnum_ret;
    TextLabel.TextScaled = true;
    TextLabel.TextColor3 = Color3.fromRGB(255, 58, 58);
    TextLabel.Text = "MISS";
    TextLabel.Visible = false;
    TextLabel.ZIndex = 5;
    TextLabel.Parent = BillboardGui;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3.new(0, 0, 0);
    UIStroke.Thickness = 2;
    UIStroke.Parent = TextLabel;
    u7 = TextLabel;
    local BillboardGui2 = Instance.new("BillboardGui");
    BillboardGui2.Name = "SkeletonChatGui";
    BillboardGui2.Size = UDim2.fromOffset(230, 86);
    BillboardGui2.StudsOffsetWorldSpace = Vector3.new(0, TILE_SIZE_Y * 1.15, 0.08);
    BillboardGui2.AlwaysOnTop = false;
    BillboardGui2.LightInfluence = 0;
    BillboardGui2.MaxDistance = 72;
    BillboardGui2.Active = true;
    BillboardGui2.Adornee = Part;
    BillboardGui2.Parent = PlayerGui;
    u5 = BillboardGui2;
    local Frame = Instance.new("Frame");
    Frame.Name = "Bubble";
    Frame.AnchorPoint = Vector2.new(0.5, 1);
    Frame.Position = UDim2.new(0.5, 0, 1, -26);
    Frame.Size = UDim2.fromOffset(224, 54);
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BorderSizePixel = 0;
    Frame.Visible = false;
    Frame.ZIndex = 2;
    Frame.Parent = BillboardGui2;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3.fromRGB(10, 14, 22);
    UIStroke2.Thickness = 2;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.LineJoinMode = Enum.LineJoinMode.Miter;
    UIStroke2.Parent = Frame;
    u8 = Frame;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Text";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Position = UDim2.fromOffset(8, 5);
    TextLabel2.Size = UDim2.new(1, -16, 1, -10);
    TextLabel2.FontFace = Font_fromEnum_ret;
    TextLabel2.TextSize = 14;
    TextLabel2.TextColor3 = Color3.fromRGB(12, 16, 24);
    TextLabel2.TextWrapped = true;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.Text = "";
    TextLabel2.ZIndex = 3;
    TextLabel2.Parent = Frame;
    u9 = TextLabel2;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "TalkChip";
    TextButton.AnchorPoint = Vector2.new(0.5, 1);
    TextButton.Position = UDim2.new(0.5, 0, 1, -2);
    TextButton.Size = UDim2.fromOffset(118, 22);
    TextButton.BackgroundColor3 = InventoryChrome.ButtonColors.Secondary;
    TextButton.BorderSizePixel = 0;
    TextButton.FontFace = InventoryChrome.FONT;
    TextButton.TextSize = 13;
    TextButton.TextColor3 = InventoryChrome.ButtonColors.Text;
    TextButton.Text = "click to chat";
    TextButton.AutoButtonColor = false;
    TextButton.Visible = false;
    TextButton.ZIndex = 3;
    TextButton.Parent = BillboardGui2;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.Color = Color3.new(1, 1, 1);
    UIStroke3.Thickness = 2;
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke3.LineJoinMode = Enum.LineJoinMode.Miter;
    UIStroke3.Parent = TextButton;
    u10 = TextButton;
    ImageButton.Activated:Connect(openInteractiveTalk);
    TextButton.Activated:Connect(openInteractiveTalk);
    u12 = "idle1";
    u13 = 0;
    u14 = 0;
    u15 = 0;
    u16 = 0;
    u17 = os.clock() + 1.5;
    u11 = RunService.RenderStepped:Connect(function(p33) -- Line: 320
        -- upvalues: u3 (ref), u14 (ref), u15 (ref), u19 (ref), u13 (ref), u12 (ref), u6 (ref), LazySkeletonConfig (ref), LocalPlayer (ref), TILE_SIZE_X (ref), SkeletonBattlePanel (ref), StoryDialogue (ref), u10 (ref), u8 (ref), u16 (ref), u17 (ref), u18 (ref), u9 (ref)
        if not (u3 and u3.Parent) then
            return;
        end;

        local os_clock_ret = os.clock();
        u14 = u14 + (u15 - u14) * math.min(1, p33 * 14);
        local v34 = math.sin(os_clock_ret * 2.8) * 0.08;
        u3.Position = u19 + Vector3.new(u14, v34, 0);

        if u13 <= os_clock_ret then
            local v35 = math.floor(os_clock_ret * 2.2) % 2 == 0 and "idle1" or "idle2";

            if v35 ~= u12 then
                u12 = v35;

                if u6 then
                    u6.ImageRectOffset = LazySkeletonConfig.POSES[v35] or LazySkeletonConfig.POSES.idle1;
                    u6.ImageRectSize = LazySkeletonConfig.CELL;
                end;
            end;
        end;

        local Character = LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        local v36;

        if Character then
            v36 = (Character.Position - u19).Magnitude <= TILE_SIZE_X * 7.5;
        else
            v36 = false;
        end;

        local v37 = SkeletonBattlePanel.IsOpen() or StoryDialogue.Playing();

        if u10 then
            local v38;

            if v36 then
                v38 = not v37;
            else
                v38 = v36;
            end;

            u10.Visible = v38;
        end;

        if u8 then
            if v37 then
                u8.Visible = false;

                return;
            end;

            if os_clock_ret < u16 then
                u8.Visible = true;

                return;
            end;

            if v36 then
                if u17 <= os_clock_ret then
                    local v39;

                    if LocalPlayer:GetAttribute(LazySkeletonConfig.ATTR_WON) == true then
                        v39 = LazySkeletonConfig.AMBIENT_CLEARED;
                    else
                        v39 = LazySkeletonConfig.AMBIENT_LINES;
                    end;

                    u18 = u18 % #v39 + 1;
                    local v40 = v39[u18];

                    if u8 and u9 then
                        u9.Text = v40;
                        u8.Visible = true;
                        u16 = os.clock() + 4.8;
                    end;

                    u17 = os_clock_ret + 7.5;
                end;
            else
                u8.Visible = false;
            end;
        end;
    end);
end;

local function refreshWorld() -- Line: 371
    -- upvalues: WorldNames (copy), LocalPlayer (copy), LazySkeletonConfig (copy), u3 (ref), spawnNpc (copy), despawnNpc (copy)
    if WorldNames.Current(LocalPlayer) == LazySkeletonConfig.WORLD then
        if not (u3 and u3.Parent) then
            spawnNpc();
        end;
    else
        despawnNpc();
    end;
end;

local u41 = nil;

local function bindCharacter(p42: userdata) -- Line: 382
    -- upvalues: u41 (ref), refreshWorld (copy), WorldNames (copy), LocalPlayer (copy), LazySkeletonConfig (copy), u3 (ref), spawnNpc (copy), despawnNpc (copy)
    if u41 then
        u41:Disconnect();
    end;

    u41 = p42:GetAttributeChangedSignal("WorldName"):Connect(refreshWorld);

    if WorldNames.Current(LocalPlayer) == LazySkeletonConfig.WORLD then
        if not (u3 and u3.Parent) then
            spawnNpc();
        end;
    else
        despawnNpc();
    end;
end;

if LocalPlayer.Character then
    local Character = LocalPlayer.Character;

    if u41 then
        u41:Disconnect();
    end;

    u41 = Character:GetAttributeChangedSignal("WorldName"):Connect(refreshWorld);

    if WorldNames.Current(LocalPlayer) == LazySkeletonConfig.WORLD then
        if not (u3 and u3.Parent) then
            spawnNpc();
        end;
    else
        despawnNpc();
    end;
end;

LocalPlayer.CharacterAdded:Connect(bindCharacter);
u1.OnClientEvent:Connect(function(p43, p44) -- Line: 393
    -- upvalues: GameAudio (copy), u12 (ref), u13 (ref), u6 (ref), LazySkeletonConfig (copy), u15 (ref), TILE_SIZE_X (copy), u7 (ref), u8 (ref), u9 (ref), u16 (ref), playBlip (copy), SkeletonBattlePanel (copy), u1 (copy)
    if typeof(p43) ~= "string" then
        return;
    end;

    if p43 == "Dodge" and typeof(p44) == "table" then
        GameAudio.Play("PunchMiss");
        local v45 = p44.dir == -1 and -1 or 1;
        local v46 = typeof(p44.pose) ~= "string" and "dodge" or p44.pose;
        u12 = v46;
        u13 = os.clock() + 1.35;

        if u6 then
            u6.ImageRectOffset = LazySkeletonConfig.POSES[v46] or LazySkeletonConfig.POSES.idle1;
            u6.ImageRectSize = LazySkeletonConfig.CELL;
        end;

        u15 = v45 * TILE_SIZE_X * 1.15;

        if u7 then
            u7.Visible = true;
            task.delay(0.65, function() -- Line: 406
                -- upvalues: u7 (ref)
                if u7 then
                    u7.Visible = false;
                end;
            end);
        end;

        task.delay(0.75, function() -- Line: 410
            -- upvalues: u15 (ref)
            u15 = 0;
        end);

        if typeof(p44.text) == "string" then
            local text = p44.text;

            if u8 then
                if not u9 then
                    return;
                end;

                u9.Text = text;
                u8.Visible = true;
                u16 = os.clock() + 3.6;
                playBlip();
            end;
        end;
    else
        if p43 == "Start" and (typeof(p44) == "table" and typeof(p44.token) == "string") then
            local token = p44.token;
            local OpenBattle = SkeletonBattlePanel.OpenBattle;
            local v47 = {
                token = token,
                rematch = p44.rematch == true,
                wonBefore = p44.wonBefore == true
            };
            local v48;

            if typeof(p44.intro) == "string" then
                v48 = p44.intro;
            else
                v48 = nil;
            end;

            v47.intro = v48;

            function v47.onFinish(p49: string) -- Line: 424
                -- upvalues: u1 (ref), token (copy)
                u1:FireServer("Finish", token, p49);
            end;

            OpenBattle(v47);

            return;
        end;

        if p43 == "Reward" and typeof(p44) == "table" then
            if p44.firstTime == true then
                GameAudio.Play("Achievement");
            end;

            local DeliverReward = SkeletonBattlePanel.DeliverReward;
            local v50 = {
                firstTime = p44.firstTime == true,
                gems = tonumber(p44.gems) or 0,
                lunarium = tonumber(p44.lunarium) or 0
            };
            local v51;

            if typeof(p44.title) == "string" then
                v51 = p44.title;
            else
                v51 = LazySkeletonConfig.TITLE_NAME;
            end;

            v50.title = v51;
            DeliverReward(v50);
        end;
    end;
end);