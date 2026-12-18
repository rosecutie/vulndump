-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local StarterGui = game:GetService("StarterGui");
local TextChatService = game:GetService("TextChatService");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local BubbleSkins = require(script.Parent.BubbleSkins);
local BroadcastBanner = require(script.Parent.BroadcastBanner);
local TitledName = require(script.Parent.TitledName);
local TopianNames = require(script.Parent.TopianNames);
local ZenithTitle = require(script.Parent.ZenithTitle);
local WorldNames = require(script.Parent.WorldNames);
require(script.Parent.GameAudio);
local GameConsole = require(script.Parent.GameConsole);
require(script.Parent.AssetImages);
require(script.Parent.InventoryChrome);
local GrowtopiaText = require(script.Parent.GrowtopiaText);
local Fade = require(script.Parent.Fade);
local ChatEmotions = require(script.Parent.ChatEmotions);
local StaffVisibility = require(script.Parent.StaffVisibility);
local TileConfig = require(script.Parent.TileConfig);
local TileMath = require(script.Parent.TileMath);
local v1 = {};

local function silenced(p2: userdata) -- Line: 33
    -- upvalues: WorldNames (copy)
    local v3 = WorldNames.Folder(p2);

    if not v3 or v3:GetAttribute("RoyalSilence") ~= true then
        return false;
    end;

    local Attribute = p2:GetAttribute("StaffRole");

    if typeof(Attribute) == "string" and Attribute ~= "Player" then
        return false;
    end;

    local v4;

    if v3:GetAttribute("OwnerUserId") == p2.UserId then
        v4 = false;
    else
        v4 = v3:GetAttribute("Access_" .. p2.UserId) ~= true;
    end;

    return v4;
end;

local u5 = setmetatable({}, {
    __mode = "k"
});
local u6 = setmetatable({}, {
    __mode = "k"
});
local u7 = setmetatable({}, {
    __mode = "k"
});
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);

local function computeBubbleScale() -- Line: 57
    -- upvalues: Players (copy), TileMath (copy), TileConfig (copy)
    local LocalPlayer = Players.LocalPlayer;
    local v8;

    if LocalPlayer then
        v8 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    else
        v8 = nil;
    end;

    local v9;

    if v8 then
        v9 = v8:GetAttribute("WorldPixelsPerTile");
    else
        v9 = nil;
    end;

    if typeof(v9) ~= "number" or v9 <= 1 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y > 0 then
            local v10 = workspace_CurrentCamera.CFrame.Position.Z - TileMath.PlaneZ();
            local math_abs_ret = math.abs(v10);
            local math_max_ret = math.max(8, math_abs_ret);
            local math_rad_ret = math.rad(workspace_CurrentCamera.FieldOfView * 0.5);
            local v11 = math_max_ret * math.tan(math_rad_ret);
            v9 = TileConfig.TILE_SIZE_Y * workspace_CurrentCamera.ViewportSize.Y / math.max(0.0001, v11 * 2);
        else
            v9 = 72;
        end;
    end;

    return math.clamp(v9 / 64 * 0.64 + 0.36, 0.54, 1.12);
end;

local function applyBubbleScale(p12: userdata, p13: number) -- Line: 80
    local Attribute = p12:GetAttribute("BaseW");
    local Attribute2 = p12:GetAttribute("BaseH");
    local Attribute3 = p12:GetAttribute("BaseNameTop");
    local Attribute4 = p12:GetAttribute("BaseExtraLift");
    local Attribute5 = p12:GetAttribute("BasePad");

    if typeof(Attribute) ~= "number" or (typeof(Attribute2) ~= "number" or (typeof(Attribute3) ~= "number" or (typeof(Attribute4) ~= "number" or typeof(Attribute5) ~= "number"))) then
        return;
    end;

    local ScaleRoot = p12:FindFirstChild("ScaleRoot");
    local v14;

    if ScaleRoot then
        v14 = ScaleRoot:FindFirstChild("ZoomScale");
    else
        v14 = nil;
    end;

    if v14 and v14:IsA("UIScale") then
        v14.Scale = p13;
    end;

    local math_round_ret = math.round(Attribute * p13);
    local math_max_ret = math.max(16, math_round_ret);
    local math_round_ret2 = math.round(Attribute2 * p13);
    local math_max_ret2 = math.max(14, math_round_ret2);
    p12.Size = UDim2.fromOffset(math_max_ret, math_max_ret2);
    p12.SizeOffset = Vector2.new(0, 0.5 + (Attribute3 + 2 + Attribute4 * p13 - Attribute5 * p13) / math_max_ret2);
end;

local function rescaleAllBubbles() -- Line: 103
    -- upvalues: computeBubbleScale (copy), u7 (copy), applyBubbleScale (copy)
    local v15 = computeBubbleScale();

    for i in pairs(u7) do
        if i.Parent then
            applyBubbleScale(i, v15);
        else
            u7[i] = nil;
        end;
    end;
end;

local function measure(p16: string) -- Line: 115
    -- upvalues: Font_new_ret (copy), TextService (copy)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p16;
    GetTextBoundsParams.Font = Font_new_ret;
    GetTextBoundsParams.Size = 24;
    GetTextBoundsParams.Width = 276;
    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

    if success then
        return result;
    end;

    local TextSize = TextService:GetTextSize(p16, 24, Enum.Font.Nunito, Vector2.new(252, 1000));

    return Vector2.new(TextSize.X + 24, TextSize.Y * 1.15);
end;

local function drawBubble(p17: userdata, p18: table, p19: boolean, p20: number, p21: string, p22: boolean) -- Line: 133
    -- upvalues: u6 (copy), measure (copy), Font_new_ret (copy), BubbleSkins (copy), applyBubbleScale (copy), computeBubbleScale (copy), Fade (copy), u7 (copy)
    local v23 = (u6[p17] or 0) + 1;
    u6[p17] = v23;

    if #p18 == 0 then
        local TopianSpeech = p17:FindFirstChild("TopianSpeech");

        if TopianSpeech then
            TopianSpeech:Destroy();
        end;

        return;
    end;

    local v24 = {};
    local v25 = {};

    for i, v in ipairs(p18) do
        v24[i] = v.plain;
        v25[i] = v.rich;
    end;

    local v26 = measure((table.concat(v24, "\n")));

    if u6[p17] ~= v23 then
        return;
    end;

    local TopianSpeech = p17:FindFirstChild("TopianSpeech");

    if TopianSpeech then
        TopianSpeech:Destroy();
    end;

    local v27 = BubbleSkins.Grow(p21);
    local v28 = math.ceil(v26.X) + 17 + 10;
    local v29 = math.max(32, v28) + v27;
    local v30 = math.ceil(v26.Y) + 18 + 6;
    local v31 = math.max(28, v30) + v27;
    local v32 = BubbleSkins.Pad(p21);
    local v33 = BubbleSkins.BottomHang(p21);
    local v34 = v31 + v32 * 2;
    local v35 = v29 + v32 * 2;
    local Attribute = p17:GetAttribute("TopianNameOffsetY");
    local v36 = typeof(Attribute) ~= "number" and 2.12 or Attribute;
    local Attribute2 = p17:GetAttribute("TopianNameTopLift");
    local v37 = typeof(Attribute2) ~= "number" and 9 or math.max(0, Attribute2 - 4);
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "TopianSpeech";
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, v36, 0.24);
    BillboardGui.MaxDistance = 110;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Adornee = p17;
    BillboardGui:SetAttribute("BubbleSkin", p21);
    BillboardGui:SetAttribute("BaseW", v35);
    BillboardGui:SetAttribute("BaseH", v34);
    BillboardGui:SetAttribute("BaseNameTop", v37);
    BillboardGui:SetAttribute("BaseExtraLift", p20 + v33);
    BillboardGui:SetAttribute("BasePad", v32);
    local Frame = Instance.new("Frame");
    Frame.Name = "ScaleRoot";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(v35, v34);
    Frame.Parent = BillboardGui;
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "ZoomScale";
    UIScale.Scale = 1;
    UIScale.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Box";
    Frame2.BackgroundTransparency = 1;
    Frame2.Position = UDim2.fromOffset(v32, v32);
    Frame2.Size = UDim2.new(1, -v32 * 2, 1, -v32 * 2);
    Frame2.Parent = Frame;
    local v38 = BubbleSkins.Build(p21, Frame2);

    if p22 then
        for i = 0, 1 do
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "FireflyWing";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = require(script.Parent.AssetImages).Get("battle_vfx_anim.png");
            local Vector2_new_ret = Vector2.new(128, 448);
            local Vector2_new_ret2 = Vector2.new(64, 64);
            ImageLabel.ImageRectOffset = Vector2_new_ret;
            ImageLabel.ImageRectSize = Vector2_new_ret2;
            local Vector2_new_ret3 = Vector2.new(0.5, 0.5);
            local UDim2_fromScale_ret = UDim2.fromScale(i, 0);
            ImageLabel.AnchorPoint = Vector2_new_ret3;
            ImageLabel.Position = UDim2_fromScale_ret;
            local UDim2_fromOffset_ret = UDim2.fromOffset(26, 26);
            ImageLabel.Size = UDim2_fromOffset_ret;
            ImageLabel.Rotation = (i * 2 - 1) * 24;
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.ZIndex = 12;
            ImageLabel.Parent = Frame2;
            local _ = i;
        end;
    end;

    local textHost = v38.textHost;
    local table_concat_ret = table.concat(v25, "\n");
    local v39;

    if 0.2126 * v38.text.color.R + 0.7152 * v38.text.color.G + 0.0722 * v38.text.color.B > 0.5 then
        v39 = math.max(v38.text.strokeTransparency, 0.78);
    else
        v39 = v38.text.strokeTransparency;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Message";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Position = UDim2.fromOffset(0, 0);
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 24;
    TextLabel.TextColor3 = v38.text.color;
    TextLabel.TextStrokeColor3 = v38.text.stroke;
    TextLabel.TextStrokeTransparency = v39;
    TextLabel.ZIndex = 6;
    TextLabel.TextWrapped = true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.RichText = true;
    TextLabel.Text = table_concat_ret;
    TextLabel.Parent = textHost;
    applyBubbleScale(BillboardGui, (computeBubbleScale()));

    if p19 then
        Fade.new(BillboardGui, nil, true):Show();
    end;

    BillboardGui.Parent = p17;
    u7[BillboardGui] = true;
    BillboardGui.Destroying:Once(function() -- Line: 250
        -- upvalues: u7 (ref), BillboardGui (copy)
        u7[BillboardGui] = nil;
    end);
end;

local function showBubble(u40: userdata, p41: string) -- Line: 255
    -- upvalues: StaffVisibility (copy), Players (copy), GrowtopiaText (copy), u5 (copy), GameConsole (copy), computeBubbleScale (copy), drawBubble (copy), ZenithTitle (copy), BubbleSkins (copy), Fade (copy)
    local Character = u40.Character;

    if not Character or StaffVisibility.HiddenFrom(u40, Players.LocalPlayer) then
        return;
    end;

    local v42 = Character:FindFirstChild("TopianVisualRoot") or Character:FindFirstChild("HumanoidRootPart");

    if not (v42 and v42:IsA("BasePart")) then
        return;
    end;

    local v43 = GrowtopiaText.Strip(p41);
    local v44 = utf8.len(v43) or #v43;
    local math_clamp_ret = math.clamp(4 + v44 * 0.05, 5, 9);
    Character:SetAttribute("TopianTalkingUntil", workspace:GetServerTimeNow() + math.min(math_clamp_ret, 0.75 + v44 * 0.035));
    local u45 = u5[u40];

    if not u45 or u45.root ~= v42 then
        if u45 and u45.timer then
            task.cancel(u45.timer);
        end;

        u45 = {
            root = v42,
            lines = {}
        };
        u5[u40] = u45;
    end;

    local v46 = #u45.lines == 0;
    local lines = u45.lines;
    local v47 = {
        rich = GameConsole.RichText(p41),
        plain = v43
    };
    table.insert(lines, v47);
    local v48;

    if computeBubbleScale() < 0.72 then
        v48 = 3;
    else
        v48 = 4;
    end;

    while v48 < #u45.lines do
        table.remove(u45.lines, 1);
    end;

    local Character2 = u40.Character;
    local v49;

    if Character2 == nil or Character2:GetAttribute("FireflyBubble") ~= true then
        v49 = false;
    else
        v49 = Character2:GetAttribute("FireflyForm") ~= nil;
    end;

    drawBubble(v42, u45.lines, v46, ZenithTitle.BubbleLift(u40), BubbleSkins.Of(u40), v49);

    if u45.timer then
        task.cancel(u45.timer);
    end;

    u45.timer = task.delay(math_clamp_ret, function() -- Line: 283
        -- upvalues: u45 (copy), u5 (ref), u40 (copy), Fade (ref)
        u45.timer = nil;
        table.clear(u45.lines);

        if u5[u40] == u45 then
            u5[u40] = nil;
        end;

        local TopianSpeech = u45.root:FindFirstChild("TopianSpeech");

        if TopianSpeech then
            Fade.new(TopianSpeech):Hide(function() -- Line: 290
                -- upvalues: TopianSpeech (copy)
                TopianSpeech:Destroy();
            end);
        end;
    end);
end;

function v1.mount(u50: userdata, u51: any, u52: userdata, u53: userdata) -- Line: 295
    -- upvalues: RunService (copy), rescaleAllBubbles (copy), TextChatService (copy), StarterGui (copy), WorldNames (copy), ChatEmotions (copy), showBubble (copy), silenced (copy), UserInputService (copy), TopianNames (copy), TitledName (copy), GrowtopiaText (copy), Players (copy), BroadcastBanner (copy)
    local PlayerGui = u50:WaitForChild("PlayerGui");
    local Input = u51.Input;
    local u54 = nil;
    local u55 = RunService:IsStudio();
    local u56 = false;
    local u57 = PlayerGui:GetAttributeChangedSignal("WorldPixelsPerTile"):Connect(rescaleAllBubbles);
    rescaleAllBubbles();
    TextChatService.ChatWindowConfiguration.Enabled = false;
    TextChatService.ChatInputBarConfiguration.Enabled = false;
    TextChatService.BubbleChatConfiguration.Enabled = false;
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false);

    local function submit() -- Line: 309
        -- upvalues: u54 (ref), Input (copy), u56 (ref), u55 (copy), u51 (copy), u50 (copy), WorldNames (ref), ChatEmotions (ref), showBubble (ref), silenced (ref)
        local u58 = u54;
        local Text = Input.Text;
        local v59 = Text:match("^%s*(.-)%s*$");

        if u56 or (not v59 or v59 == "") then
            return;
        end;

        local v60 = v59:lower():match("^(/%S+)");
        local u61 = v60 == "/me";

        if u61 then
            v59 = v59:sub(4):gsub("^%s+", "");
        elseif v60 and (u58 or u55) then
            u51.RecordSent(v59);

            if v60:sub(1, 8) == "/firefly" then
                local FireflyActions = script.Parent:FindFirstChild("FireflyActions");

                if FireflyActions and (FireflyActions:IsA("ModuleScript") and script.Parent:FindFirstChild("FireflyRelease")) then
                    local v62 = require(FireflyActions);
                    local v63 = v62.Command(v60);

                    if v63 then
                        Input.Text = "";
                        u51.SetComposerOpen(false);

                        if not v62.Send(v63) then
                            u51.Write("Equip Firefly\'s Sword to do that.", true);
                        end;

                        return;
                    end;
                end;
            end;

            if v60 == "/respawn" or v60 == "/kill" then
                u51.Write("`o" .. v59);
                Input.Text = "";
                u51.SetComposerOpen(false);
                local Character = u50.Character;
                local WarpWorld = game:GetService("ReplicatedStorage").Events:FindFirstChild("WarpWorld");

                if Character and (WarpWorld and WarpWorld:IsA("RemoteEvent")) then
                    WarpWorld:FireServer("Respawn", Character:GetAttribute("WorldEpoch"));
                end;

                return;
            end;

            u51.Write("`o" .. v59);
            Input.Text = "";
            u51.SetComposerOpen(false);
            local ChatCommand = game:GetService("ReplicatedStorage").Events:FindFirstChild("ChatCommand");

            if ChatCommand and ChatCommand:IsA("RemoteEvent") then
                ChatCommand:FireServer(v59);

                return;
            end;

            u51.Write("Commands aren\'t ready yet. Try again in a moment.", true);

            return;
        end;

        if WorldNames.Current(u50) == nil then
            Input.Text = "";
            u51.SetComposerOpen(false);
            u51.Write("Enter a world to chat.", true);

            return;
        end;

        local u64 = ChatEmotions.StripEmoji(v59);

        if u61 and (u64 == "" or u64:sub(1, 1) == "/") then
            u51.Write("Usage: /me <message>", true);

            return;
        end;

        local ChatEmotion = game:GetService("ReplicatedStorage").Events:FindFirstChild("ChatEmotion");

        if u50:GetAttribute("StaffMutedUntil") ~= nil then
            Input.Text = "";
            u51.SetComposerOpen(false);
            showBubble(u50, "`^(You\'re currently muted)``");

            return;
        end;

        if u50:GetAttribute("StaffCursedUntil") ~= nil or u50:GetAttribute("PlaymodMuted") == true then
            Input.Text = "";
            u51.SetComposerOpen(false);

            if ChatEmotion and ChatEmotion:IsA("RemoteEvent") then
                ChatEmotion:FireServer(v59);
            end;

            return;
        end;

        if silenced(u50) then
            Input.Text = "";
            u51.SetComposerOpen(false);
            showBubble(u50, "`1(Peasants must not speak)``");

            return;
        end;

        if ChatEmotion and ChatEmotion:IsA("RemoteEvent") then
            ChatEmotion:FireServer(v59);
        end;

        if u64 == "" then
            Input.Text = "";
            u51.SetComposerOpen(false);

            return;
        end;

        if not u58 then
            if u55 then
                u51.Write("Roblox chat is unavailable. Use /bubbletest to preview a bubble.", true);
            end;

            return;
        end;

        u56 = true;
        local v65;

        if u61 then
            v65 = "/me " .. u64;
        else
            v65 = u64;
        end;

        u51.RecordSent(v65);
        Input.Text = "";
        u51.SetComposerOpen(false);
        local u66 = {};
        local u67 = u66;
        task.delay(5, function() -- Line: 412
            -- upvalues: u67 (ref), u66 (copy), u56 (ref)
            if u67 == u66 then
                u56 = false;
            end;
        end);
        local success, result = pcall(function() -- Line: 413
            -- upvalues: u58 (copy), u64 (copy), u61 (copy)
            return u58:SendAsync(u64, u61 and "FireflyHighlight" or "");
        end);
        u67 = nil;
        u56 = false;

        if not Input.Parent then
            return;
        end;

        if not success or result and (result.Status ~= Enum.TextChatMessageStatus.Success and result.Status ~= Enum.TextChatMessageStatus.Sending) then
            if Input.Text == "" then
                Input.Text = Text;
            end;

            u51.Write("Message could not be sent. Try again in a moment.");
        end;
    end;

    local u71 = UserInputService.InputBegan:Connect(function(p68, p69) -- Line: 426
        -- upvalues: u54 (ref), u55 (copy), PlayerGui (copy), UserInputService (ref), u51 (copy), Input (copy)
        local KeyCode = p68.KeyCode;
        local v70 = KeyCode == Enum.KeyCode.Slash and true or KeyCode == Enum.KeyCode.KeypadDivide;

        if not ((u54 or u55) and ((KeyCode == Enum.KeyCode.Return and true or KeyCode == Enum.KeyCode.KeypadEnter or v70) and not (p69 or (PlayerGui:GetAttribute("DialogOpen") or (PlayerGui:GetAttribute("WorldMenuOpen") or UserInputService:GetFocusedTextBox()))))) then
            return;
        end;

        u51.SetComposerOpen(true);

        if v70 then
            task.defer(function() -- Line: 435
                -- upvalues: Input (ref)
                if Input.Text:sub(1, 1) ~= "/" then
                    Input.Text = "/" .. Input.Text;
                end;

                Input.CursorPosition = #Input.Text + 1;
            end);
        end;
    end);

    local function writeWorld(p72: userdata, p73: string, p74: boolean) -- Line: 442
        -- upvalues: TopianNames (ref), u51 (copy), TitledName (ref), u50 (copy)
        local v75 = TopianNames.StaffColor(p72) and "^" or (p74 and "9" or nil);
        u51.WriteChat(TitledName.Token(p72), p73, v75, p72 == u50, p74);
    end;

    local u88 = TextChatService.MessageReceived:Connect(function(p76) -- Line: 448
        -- upvalues: u51 (copy), TitledName (ref), GrowtopiaText (ref), u50 (copy), u54 (ref), WorldNames (ref), Players (ref), silenced (ref), ChatEmotions (ref), TopianNames (ref), showBubble (ref)
        if p76.Status ~= Enum.TextChatMessageStatus.Success or p76.Text == "" then
            return;
        end;

        local TextSource = p76.TextSource;

        if not TextSource then
            if p76.TextChannel and p76.TextChannel.Name == "RBXSystem" then
                u51.Write(p76.Text:gsub("<[^>]*>", ""), true);
            end;

            return;
        end;

        local v77 = p76.TextChannel and p76.TextChannel:GetAttribute("FireflyKind");

        if v77 ~= "msg" and (v77 ~= "guild" and v77 ~= "bc") then
            if p76.TextChannel ~= u54 then
                return;
            end;

            local v78 = WorldNames.Current(u50);
            local PlayerByUserId = Players:GetPlayerByUserId(TextSource.UserId);

            if not (PlayerByUserId and (v78 ~= nil and (WorldNames.Current(PlayerByUserId) == v78 and not silenced(PlayerByUserId)))) then
                return;
            end;

            local v79 = TitledName.Clean(ChatEmotions.StripEmoji(GrowtopiaText.Unescape(p76.Text)));

            if v79 == "" then
                return;
            end;

            local v80 = p76.Metadata == "FireflyHighlight";
            local v81 = TopianNames.StaffColor(PlayerByUserId) and "^" or (v80 and "9" or nil);
            u51.WriteChat(TitledName.Token(PlayerByUserId), v79, v81, PlayerByUserId == u50, v80);
            local v82 = ChatEmotions.StripEmoticons(v79);

            if v82 ~= "" then
                showBubble(PlayerByUserId, v82);
            end;

            return;
        end;

        local TextChannel = p76.TextChannel;
        local v83 = TitledName.Clean(GrowtopiaText.Unescape(p76.Text));

        if v83 == "" then
            return;
        end;

        local v84 = TextSource.UserId == u50.UserId;

        if v77 == "bc" then
            local Attribute = TextChannel:GetAttribute("Token_" .. TextSource.UserId);
            local Attribute2 = TextChannel:GetAttribute("World_" .. TextSource.UserId);
            local Attribute3 = TextChannel:GetAttribute("SenderColor_" .. TextSource.UserId);
            local v85 = TextChannel:GetAttribute("Staff_" .. TextSource.UserId) == true;

            if typeof(Attribute) ~= "string" then
                return;
            end;

            local v86 = typeof(Attribute3) ~= "string" and "`w" or Attribute3;
            local v87 = typeof(Attribute2) ~= "string" and "`$?" or Attribute2;
            u51.Write("`w** `5Broadcast`w from " .. v86 .. Attribute .. "`w (in " .. v87 .. "`w) ** :" .. (v85 and "`^" or "`#") .. " " .. v83);

            return;
        end;

        if v77 == "guild" then
            local Attribute = TextChannel:GetAttribute("Tag");
            local Attribute2 = TextChannel:GetAttribute("Label_" .. TextSource.UserId);

            if typeof(Attribute2) ~= "string" then
                return;
            end;

            u51.Write((typeof(Attribute) ~= "string" and "" or Attribute) .. "`w" .. Attribute2 .. "``: `o" .. v83);

            return;
        end;

        if not v84 then
            local Attribute = TextChannel:GetAttribute("Token_" .. TextSource.UserId);
            local Attribute2 = TextChannel:GetAttribute("World_" .. TextSource.UserId);

            if typeof(Attribute) ~= "string" then
                return;
            end;

            u51.Write("`c>> from (`w" .. Attribute .. "`c) in [`$" .. (typeof(Attribute2) ~= "string" and "?" or Attribute2) .. "`c] > `$" .. v83);

            return;
        end;

        local Attribute = TextChannel:GetAttribute("A");
        local Attribute2 = TextChannel:GetAttribute("B");

        if Attribute == u50.UserId then
            Attribute = Attribute2;
        end;

        local Attribute3 = TextChannel:GetAttribute("Token_" .. tostring(Attribute));

        if typeof(Attribute3) ~= "string" then
            return;
        end;

        if TextChannel:GetAttribute("Staff_" .. tostring(Attribute)) == true then
            u51.Write("`6>> (Sent to `2" .. Attribute3 .. "`6) `0(`4Note:`$Message mod `4ONLY ONCE`$ about an issue!`0)");

            return;
        end;

        u51.Write("`6>> (Sent to `0" .. Attribute3 .. "`6)");
    end);
    local Events = game:GetService("ReplicatedStorage"):WaitForChild("Events");
    local ConsoleMessage = Events:WaitForChild("ConsoleMessage", 10);
    local u89;

    if ConsoleMessage then
        u89 = ConsoleMessage.OnClientEvent:Connect(function(p90, p91, p92) -- Line: 521
            -- upvalues: u51 (copy), TitledName (ref), BroadcastBanner (ref)
            if typeof(p90) ~= "string" then
                return;
            end;

            local v93;

            if typeof(p92) == "table" and typeof(p92.sbStyle) == "string" then
                v93 = p92.sbStyle;
            else
                v93 = nil;
            end;

            local Write = u51.Write;
            local v94;

            if p90:find("`", 1, true) == nil then
                v94 = not TitledName.Has(p90);
            else
                v94 = false;
            end;

            Write(p90, v94, v93);

            if p91 == true then
                u51.Reveal();
            end;

            if v93 and (typeof(p92) == "table" and (typeof(p92.senderToken) == "string" and (typeof(p92.worldText) == "string" and typeof(p92.bodyText) == "string"))) then
                BroadcastBanner.Show({
                    styleId = v93,
                    senderToken = p92.senderToken,
                    worldText = p92.worldText,
                    bodyText = p92.bodyText,
                    staff = p92.staff == true
                });
            end;
        end);
    else
        u89 = nil;
    end;

    local TalkBubble = Events:WaitForChild("TalkBubble", 10);
    local u95;

    if TalkBubble then
        u95 = TalkBubble.OnClientEvent:Connect(function(p96, p97, p98) -- Line: 540
            -- upvalues: TopianNames (ref), u51 (copy), TitledName (ref), u50 (copy), showBubble (ref)
            if typeof(p96) == "Instance" and (p96:IsA("Player") and typeof(p97) == "string") then
                if p98 == true then
                    local v99 = TopianNames.StaffColor(p96) and "^" or nil;
                    u51.WriteChat(TitledName.Token(p96), p97, v99, p96 == u50, false);
                end;

                showBubble(p96, p97);
            end;
        end);
    else
        u95 = nil;
    end;

    local PrivateChat = Events:WaitForChild("PrivateChat", 10);
    local u100;

    if PrivateChat then
        u100 = PrivateChat.OnClientEvent:Connect(function(p101, u102, u103) -- Line: 549
            -- upvalues: u51 (copy)
            if p101 ~= "send" or (typeof(u102) ~= "Instance" or (not u102:IsA("TextChannel") or typeof(u103) ~= "string")) then
                return;
            end;

            task.spawn(function() -- Line: 553
                -- upvalues: u102 (copy), u103 (copy), u51 (ref)
                local success, result = pcall(function() -- Line: 554
                    -- upvalues: u102 (ref), u103 (ref)
                    return u102:SendAsync(u103);
                end);

                if not success or result and (result.Status ~= Enum.TextChatMessageStatus.Success and result.Status ~= Enum.TextChatMessageStatus.Sending) then
                    u51.Write("`4Message could not be sent. Try again in a moment.``");
                end;
            end);
        end);
    else
        u100 = nil;
    end;

    local function setTyping(p104: boolean) -- Line: 562
        -- upvalues: u50 (copy), u53 (copy)
        u50:SetAttribute("TopianTyping", p104 and true or nil);
        u53:FireServer(p104);
    end;

    Input.Focused:Connect(function() -- Line: 567
        -- upvalues: u50 (copy), u53 (copy)
        u50:SetAttribute("TopianTyping", true);
        u53:FireServer(true);
    end);
    Input.FocusLost:Connect(function(p105) -- Line: 570
        -- upvalues: u50 (copy), u53 (copy), submit (copy)
        u50:SetAttribute("TopianTyping", nil);
        u53:FireServer(false);

        if p105 then
            submit();
        end;
    end);
    local u106 = u50.CharacterAdded:Connect(function() -- Line: 574
        -- upvalues: Input (copy), u53 (copy)
        if Input:IsFocused() then
            u53:FireServer(true);
        end;
    end);
    Input.ReturnPressedFromOnScreenKeyboard:Connect(submit);
    local u107 = u51.SendRequested:Connect(submit);
    u51.BindChatButton(u52);
    u52.Visible = true;
    u52.Activated:Connect(function() -- Line: 582
        -- upvalues: u51 (copy)
        u51.ChatButton();
    end);
    u51.Dock.Destroying:Once(function() -- Line: 586
        -- upvalues: u57 (copy), u71 (copy), u107 (copy), u88 (copy), u106 (copy), u89 (copy), u95 (copy), u100 (copy), u50 (copy), u53 (copy)
        u57:Disconnect();
        u71:Disconnect();
        u107:Disconnect();
        u88:Disconnect();
        u106:Disconnect();

        if u89 then
            u89:Disconnect();
        end;

        if u95 then
            u95:Disconnect();
        end;

        if u100 then
            u100:Disconnect();
        end;

        if u50:GetAttribute("TopianTyping") then
            u50:SetAttribute("TopianTyping", nil);
            u53:FireServer(false);
        end;
    end);

    if u55 then
        u52.Visible = true;
        u51.SetChatEnabled(true);
        PlayerGui:SetAttribute("ChatAvailable", true);
    end;

    task.spawn(function() -- Line: 604
        -- upvalues: TextChatService (ref), u50 (copy), u52 (copy), u51 (copy), u54 (ref), PlayerGui (copy)
        local v108 = false;
        local v109 = nil;

        for i = 1, 6 do
            v108, v109 = pcall(function() -- Line: 609
                -- upvalues: TextChatService (ref), u50 (ref)
                return TextChatService:CanUserChatAsync(u50.UserId);
            end);

            if v108 or not u52.Parent then
                break;
            end;

            task.wait(2 ^ i);
            local _ = i;
        end;

        if not (v108 and u52.Parent) then
            return;
        end;

        if not v109 then
            u51.Write("`oYour Roblox account\'s chat settings don\'t allow chat, so chat is off.``");

            return;
        end;

        local TextChannels = TextChatService:WaitForChild("TextChannels", 10);

        if TextChannels then
            TextChannels = TextChannels:WaitForChild("RBXGeneral", 10);
        end;

        if not (TextChannels and (TextChannels:IsA("TextChannel") and u52.Parent)) then
            return;
        end;

        u54 = TextChannels;
        u52.Visible = true;
        u51.SetChatEnabled(true);
        PlayerGui:SetAttribute("ChatAvailable", true);
    end);
end;

return v1;