-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local CrimeRules = require(Shared:WaitForChild("CrimeRules"));
local InventoryChrome = require(Shared:WaitForChild("InventoryChrome"));
local GameConsole = require(Shared:WaitForChild("GameConsole"));
local DialogMotion = require(Shared:WaitForChild("DialogMotion"));
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local ItemAtlas = require(Shared:WaitForChild("ItemAtlas"));
local ItemIcon = require(Shared:WaitForChild("ItemIcon"));
local CrimeBattle = ReplicatedStorage:WaitForChild("Events"):WaitForChild("CrimeBattle");
local Text = InventoryChrome.ButtonColors.Text;
local Color3_fromRGB_ret = Color3.fromRGB(255, 226, 146);
local Color3_fromRGB_ret2 = Color3.fromRGB(18, 67, 89);
local Color3_fromRGB_ret3 = Color3.fromRGB(30, 94, 124);
local Disabled = InventoryChrome.ButtonColors.Disabled;
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 149, 124);
local u1 = {
    Fire = Color3.fromRGB(139, 59, 47),
    Ice = Color3.fromRGB(35, 93, 144),
    Muscle = Color3.fromRGB(35, 103, 74),
    Lightning = Color3.fromRGB(114, 78, 23)
};
local u2 = {};

for i in pairs(CrimeRules.Cards) do
    if type(i) == "number" then
        table.insert(u2, i);
    end;
end;

table.sort(u2);
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "CrimeBattle";
ScreenGui.DisplayOrder = 85;
ScreenGui.ResetOnSpawn = false;
ScreenGui.Enabled = false;
ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets;
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
ScreenGui.Parent = PlayerGui;

local function frame(p3: userdata, p4: string, p5: number, p6: number, p7: number, p8: number) -- Line: 54
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Position = UDim2.fromOffset(p5, p6);
    Frame.Size = UDim2.fromOffset(p7, p8);
    Frame.Parent = p3;

    return Frame;
end;

local Frame = Instance.new("Frame");
Frame.Name = "Shade";
Frame.BackgroundTransparency = 1;
Frame.BorderSizePixel = 0;
Frame.Position = UDim2.fromOffset(0, 0);
Frame.Size = UDim2.fromOffset(0, 0);
Frame.Parent = ScreenGui;
Frame.Size = UDim2.fromScale(1, 1);
Frame.BackgroundColor3 = Color3.fromRGB(4, 21, 32);
Frame.BackgroundTransparency = 0.44;
Frame.Active = true;
Frame.SelectionGroup = true;
local u9 = GameConsole.Box("ImageLabel", Frame, "Encounter", Color3_fromRGB_ret2, 0.04);
local Vector2_new_ret = Vector2.new(0.5, 0.5);
local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
u9.AnchorPoint = Vector2_new_ret;
u9.Position = UDim2_fromScale_ret;
u9.Visible = false;
local Frame2 = Instance.new("Frame");
Frame2.Name = "Contents";
Frame2.BackgroundTransparency = 1;
Frame2.BorderSizePixel = 0;
Frame2.Position = UDim2.fromOffset(0, 0);
Frame2.Size = UDim2.fromOffset(0, 0);
Frame2.Parent = u9;
local u10 = nil;

local function icon(p11: userdata, p12: number, p13: number, p14: number, p15: number) -- Line: 79
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local v16 = ItemAtlas[p12];

    if v16 then
        local Draw = ItemIcon.Draw;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Art";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Position = UDim2.fromOffset(p13, p14);
        Frame3.Size = UDim2.fromOffset(p15, p15);
        Frame3.Parent = p11;
        Draw(Frame3, v16, UDim2.fromScale(1, 1));
    end;
end;

local function label(p17: userdata, p18: string, p19: number, p20: number, p21: number, p22: number, p23: number, p24, p25: boolean?) -- Line: 86
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = p18;
    TextLabel.TextColor3 = p24;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    local v26;

    if p25 then
        v26 = InventoryChrome.FONT;
    else
        v26 = InventoryChrome.FONT_BODY;
    end;

    TextLabel.FontFace = v26;
    TextLabel.Position = UDim2.fromOffset(p19, p20);
    TextLabel.Size = UDim2.fromOffset(p21, p22);
    TextLabel.TextSize = p23;
    TextLabel.TextWrapped = true;

    if p22 == 0 then
        TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    else
        TextLabel.TextScaled = true;
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint.MaxTextSize = p23;
        UITextSizeConstraint.Parent = TextLabel;
    end;

    TextLabel.Parent = p17;

    return TextLabel;
end;

local function meter(p27: userdata, p28: number, p29: number, p30: number, p31: string, p32: number, p33: number, p34) -- Line: 109
    -- upvalues: label (copy), Text (copy)
    label(p27, string.format("%s   %d/%d", p31, math.max(0, p32), p33), p28, p29, p30, 20, 15, Text, true);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Life";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Position = UDim2.fromOffset(p28, p29 + 21);
    Frame3.Size = UDim2.fromOffset(p30, 6);
    Frame3.Parent = p27;
    Frame3.BackgroundColor3 = Color3.fromRGB(7, 34, 47);
    Frame3.BackgroundTransparency = 0;
    local v35 = p30 * math.clamp(p32 / p33, 0, 1);
    local math_round_ret = math.round(v35);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Remaining";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Position = UDim2.fromOffset(0, 0);
    Frame4.Size = UDim2.fromOffset(math_round_ret, 6);
    Frame4.Parent = Frame3;
    Frame4.BackgroundColor3 = p34;
    Frame4.BackgroundTransparency = 0;
end;

local u36 = nil;
local u37 = {};
local u38 = "main";
local u39 = false;
local u40 = nil;
local u41 = nil;
local u42 = nil;

local function close(p43: boolean) -- Line: 126
    -- upvalues: u36 (ref), CrimeBattle (copy), u10 (ref), u9 (copy), DialogMotion (copy), Frame (copy), ScreenGui (copy), Frame2 (copy), PlayerGui (copy), u40 (ref), u41 (ref), GuiService (copy), GameAudio (copy)
    local v44 = u36;

    if not v44 then
        return;
    end;

    if p43 and (v44.phase == "select" or v44.phase == "active") then
        CrimeBattle:FireServer("close", v44.token, v44.turn);
    end;

    u36 = nil;
    u10 = nil;
    u9.Interactable = false;
    DialogMotion.Close(u9, {
        shade = Frame
    }, function() -- Line: 135
        -- upvalues: ScreenGui (ref), Frame2 (ref)
        ScreenGui.Enabled = false;
        Frame2:ClearAllChildren();
    end);
    PlayerGui:SetAttribute("DialogOpen", u40);

    if u41 and u41.Parent then
        GuiService.SelectedObject = u41;
    end;

    u41 = nil;
    GameAudio.Play("DialogClose");
end;

local function back() -- Line: 145
    -- upvalues: u36 (ref), u39 (ref), u38 (ref), close (copy), u42 (ref)
    if not u36 or u39 then
        return;
    end;

    if u38 == "main" then
        if u36.phase ~= "active" then
            close(true);

            return;
        end;

        u38 = "retreat";
    else
        u38 = "main";
    end;

    u42();
end;

local function request(p45: string, p46: any) -- Line: 158
    -- upvalues: u36 (ref), u39 (ref), CrimeBattle (copy), u42 (ref)
    local u47 = u36;

    if u39 or not u47 then
        return;
    end;

    u39 = true;
    CrimeBattle:FireServer(p45, u47.token, u47.turn, p46);
    u42();
    task.delay(5, function() -- Line: 165
        -- upvalues: u39 (ref), u36 (ref), u47 (copy), u42 (ref)
        if u39 and u36 == u47 then
            u39 = false;
            u47.message = "No reply yet. Try again.";
            u42();
        end;
    end);
end;

u42 = function() -- Line: 174
    -- upvalues: u36 (ref), CrimeRules (copy), Frame (copy), u38 (ref), u2 (copy), GuiService (copy), u10 (ref), DialogMotion (copy), u9 (copy), Frame2 (copy), GameConsole (copy), u39 (ref), Disabled (copy), ItemAtlas (copy), ItemIcon (copy), label (copy), Text (copy), Color3_fromRGB_ret (copy), meter (copy), ACCENT (copy), Color3_fromRGB_ret4 (copy), u42 (ref), back (copy), InventoryChrome (copy), close (copy), Color3_fromRGB_ret3 (copy), u37 (ref), GameAudio (copy), u1 (copy), request (copy), UserInputService (copy)
    local u48 = u36;

    if not u48 then
        return;
    end;

    local v49 = CrimeRules.Villains[u48.villain];
    local v50 = u48.phase == "select";
    local v51 = u48.phase == "active";
    local view = u48.view;
    local AbsoluteSize = Frame.AbsoluteSize;

    if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
        return;
    end;

    local v52 = math.floor(AbsoluteSize.X) - 12;
    local math_min_ret = math.min(740, v52);
    local v53 = math_min_ret < 560 and 730 or 590;

    if u38 == "retreat" then
        v53 = 224;
    elseif u38 == "main" then
        if v50 then
            local v54 = 0;

            for _, v in ipairs(u2) do
                if (u48.owned[tostring(v)] or 0) > 0 then
                    v54 = v54 + 1;
                end;
            end;

            local v55 = math.ceil(v54 / (math_min_ret >= 599 and 2 or 1)) * 86 + 210;
            v53 = math.min(v53, v55 + (v54 < 5 and 72 or 0));
        elseif v51 then
            if math_min_ret >= 545 then
                v53 = 486;
            end;
        else
            v53 = math.min(v53, #u48.log * 34 + 248);
        end;
    end;

    local v56 = math.floor(AbsoluteSize.Y) - 12;
    local math_min_ret2 = math.min(v53, v56);
    local u57 = math_min_ret2 < 410;
    local u58 = math_min_ret - 30;
    local u59 = math_min_ret2 - 58;
    local SelectedObject = GuiService.SelectedObject;
    local v60;

    if SelectedObject and SelectedObject:IsDescendantOf(Frame) then
        v60 = SelectedObject.Name;
    else
        v60 = nil;
    end;

    local v61 = u48.token .. "/" .. u48.phase .. "/" .. u38;
    local v62 = u10 ~= v61;
    local v63 = u10 == nil;

    if v62 and not v63 then
        DialogMotion.Stop(u9);
    end;

    u10 = v61;
    Frame2:ClearAllChildren();
    Frame2.Size = UDim2.fromOffset(math_min_ret, math_min_ret2);

    if not DialogMotion.IsAnimating(u9) then
        u9.Size = Frame2.Size;
    end;

    local u64 = {};

    local function key(p65: userdata, p66: string, p67: string, p68: number, p69: number, p70: number, p71: number, p72, p73: boolean, u74: function) -- Line: 217
        -- upvalues: GameConsole (ref), u57 (copy), u39 (ref), Disabled (ref), u64 (copy), u36 (ref), u48 (copy)
        local u75, v76 = GameConsole.PixelButton(p65, p66, p72);
        local UDim2_fromOffset_ret = UDim2.fromOffset(p68, p69);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(p70, p71);
        u75.Position = UDim2_fromOffset_ret;
        u75.Size = UDim2_fromOffset_ret2;
        v76.Text = p67;
        v76.TextSize = (u57 or p70 < 140) and 15 or 17;

        if p73 then
            p73 = not u39;
        end;

        u75.Interactable = p73;
        u75.Selectable = u75.Interactable;

        if not u75.Interactable then
            u75.ImageColor3 = Disabled;
        end;

        if u75.Interactable then
            table.insert(u64, u75);
            u75.SelectionOrder = #u64;
            u75.Activated:Connect(function() -- Line: 229
                -- upvalues: u36 (ref), u48 (ref), u39 (ref), u74 (copy)
                if u36 == u48 and not u39 then
                    u74();
                end;
            end);
            u75.MouseEnter:Connect(function() -- Line: 232
                -- upvalues: u75 (copy)
                u75.ImageTransparency = 0.12;
            end);
            u75.MouseLeave:Connect(function() -- Line: 233
                -- upvalues: u75 (copy)
                u75.ImageTransparency = 0;
            end);
        end;

        return u75;
    end;

    local v77;

    if u38 == "rules" then
        v77 = "Crimefighting rules";
    elseif u38 == "retreat" then
        v77 = "Leave the fight?";
    elseif v50 or v51 then
        v77 = v49.name;
    else
        v77 = u48.phase == "win" and "Victory!" or "Defeat";
    end;

    local v78;

    if v50 then
        v78 = v49.threat;
    elseif v51 then
        v78 = "Turn " .. u48.turn;
    else
        v78 = v49.name;
    end;

    local v79 = Frame2;
    local v80 = ItemAtlas[v49.portrait];

    if v80 then
        local Draw = ItemIcon.Draw;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Art";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Position = UDim2.fromOffset(15, 12);
        Frame3.Size = UDim2.fromOffset(44, 44);
        Frame3.Parent = v79;
        Draw(Frame3, v80, UDim2.fromScale(1, 1));
    end;

    label(Frame2, v77, 66, 10, u58 - 102, 25, 21, Text, true);
    label(Frame2, v78, 66, 34, u58 - 102, 20, 14, Color3_fromRGB_ret);
    local v81 = 60;

    if view and (v51 and u38 == "main") then
        local math_floor_ret = math.floor((u58 - 14) / 2);
        meter(Frame2, 15, v81, math_floor_ret, "You", view.life, view.maxLife, ACCENT);
        meter(Frame2, math_floor_ret + 15 + 14, v81, math_floor_ret, v49.name, view.enemyLife, view.enemyMaxLife, Color3_fromRGB_ret4);
        v81 = v81 + 33;
    end;

    local v82 = u59 - 6;
    local v83;

    if u58 >= 515 then
        v83 = math_min_ret2 >= 277;
    else
        v83 = false;
    end;

    local v84 = not v83 and math_min_ret2 >= 550;
    local v85 = u57 and 70 or 146;

    if v51 and u38 == "main" then
        if v83 then
            v82 = v82 - (v85 + 6);
        elseif v84 then
            v82 = v82 - 320;
        end;
    elseif v50 and u38 == "main" then
        v82 = v82 - 36;
        label(Frame2, "Starting spends all 5 cards, even if you lose or leave.", 15, v82, u58, 34, 14, Color3_fromRGB_ret);
    end;

    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Report";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    local UDim2_fromOffset_ret = UDim2.fromOffset(15, v81);
    local UDim2_fromOffset_ret2 = UDim2.fromOffset(u58, (math.max(44, v82 - v81)));
    ScrollingFrame.Position = UDim2_fromOffset_ret;
    ScrollingFrame.Size = UDim2_fromOffset_ret2;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.Parent = Frame2;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = ScrollingFrame;
    local u86 = u58 - 9;

    local function paragraph(p87: string?, p88, p89: boolean?) -- Line: 277
        -- upvalues: label (ref), ScrollingFrame (copy), u86 (copy), u57 (copy), Text (ref)
        if not p87 or p87 == "" then
            return;
        end;

        label(ScrollingFrame, p87, 0, 0, u86, 0, u57 and 14 or 16, p88 or Text, p89).LayoutOrder = #ScrollingFrame:GetChildren();
    end;

    local function single(p90: string, p91: function) -- Line: 282
        -- upvalues: key (copy), Frame2 (ref), u59 (copy), u58 (copy), ACCENT (ref)
        key(Frame2, "Done", p90, 15, u59, u58, 44, ACCENT, true, p91);
    end;

    local math_floor_ret = math.floor((u58 - 6) / 2);

    local function rules() -- Line: 286
        -- upvalues: u38 (ref), u42 (ref)
        u38 = "rules";
        u42();
    end;

    if u38 == "rules" then
        label(ScrollingFrame, "Choose five different powers. Each fight costs one copy of each card, paid when you start.", 0, 0, u86, 0, u57 and 14 or 16, Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
        label(ScrollingFrame, "Fire beats Muscle. Muscle beats Lightning. Lightning beats Ice. Ice beats Fire.", 0, 0, u86, 0, u57 and 14 or 16, Color3_fromRGB_ret or Text, true).LayoutOrder = #ScrollingFrame:GetChildren();
        label(ScrollingFrame, "A winning element cancels the opposing power. Otherwise both cards take effect. Bring the villain’s life to zero to win.", 0, 0, u86, 0, u57 and 14 or 16, Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
        label(ScrollingFrame, "Used powers recharge for one or two turns. A melted card stays locked until another card melts in its place. Pass to wait a turn while the villain still acts.", 0, 0, u86, 0, u57 and 14 or 16, Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
        label(ScrollingFrame, "Leaving or staying idle for three minutes ends the fight. Spent cards are lost.", 0, 0, u86, 0, u57 and 14 or 16, Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();

        if view then
            for _, v in ipairs(view.hand) do
                local v92 = CrimeRules.Cards[v];
                local v93 = v92.name .. " (" .. v92.element .. ")  " .. v92.description;

                if v93 then
                    if v93 ~= "" then
                        label(ScrollingFrame, v93, 0, 0, u86, 0, u57 and 14 or 16, Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
                    end;
                end;
            end;
        end;

        key(Frame2, "Done", "Back", 15, u59, u58, 44, ACCENT, true, back);
    elseif u38 == "retreat" then
        label(ScrollingFrame, "Your five cards have already been spent. Leaving ends this fight without a reward.", 0, 0, u86, 0, u57 and 14 or 16, Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
        key(Frame2, "Continue", "Keep fighting", 15, u59, math_floor_ret, 44, ACCENT, true, back);
        key(Frame2, "Leave", "Leave", math_floor_ret + 15 + 6, u59, math_floor_ret, 44, InventoryChrome.ButtonColors.Danger, true, function() -- Line: 307
            -- upvalues: close (ref)
            close(true);
        end);
    elseif v50 then
        local message = u48.message;
        local v94 = Color3_fromRGB_ret;

        if message and message ~= "" then
            label(ScrollingFrame, message, 0, 0, u86, 0, u57 and 14 or 16, v94 or Text, true).LayoutOrder = #ScrollingFrame:GetChildren();
        end;

        local v95 = v49.name .. " " .. u48.crime;

        if v95 and v95 ~= "" then
            label(ScrollingFrame, v95, 0, 0, u86, 0, u57 and 14 or 16, Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
        end;

        local v96 = {};

        for _, v in ipairs(u2) do
            if (u48.owned[tostring(v)] or 0) > 0 then
                table.insert(v96, v);
            end;
        end;

        if #v96 < 5 then
            label(ScrollingFrame, "You need five different Superpowers. Find Crime Wave for 5,000 Gems under Item Packs in the Gem Store.", 0, 0, u86, 0, u57 and 14 or 16, Color3_fromRGB_ret or Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
        end;

        local v97 = u86 >= 560 and 2 or 1;
        local v98 = math.floor((u86 + 6) / v97) - 6;
        local u99 = {};
        local v100 = nil;

        for i, v in ipairs(v96) do
            local v101 = (i - 1) % v97;

            if v101 == 0 or not v100 then
                v100 = Instance.new("Frame");
                v100.Name = "Powers" .. i;
                v100.BackgroundTransparency = 1;
                v100.BorderSizePixel = 0;
                v100.Position = UDim2.fromOffset(0, 0);
                v100.Size = UDim2.fromOffset(u86, 80);
                v100.Parent = ScrollingFrame;
                v100.LayoutOrder = #ScrollingFrame:GetChildren();
            end;

            local u102 = CrimeRules.Cards[v];
            local u103 = key(v100, "Pick" .. v, "", v101 * (v98 + 6), 0, v98, 80, Color3_fromRGB_ret3, true, function() -- Line: 329
                -- upvalues: u37 (ref), v (copy), u99 (copy), GameAudio (ref)
                local table_find_ret = table.find(u37, v);

                if table_find_ret then
                    table.remove(u37, table_find_ret);
                else
                    if #u37 >= 5 then
                        return;
                    end;

                    table.insert(u37, v);
                end;

                for _, v2 in ipairs(u99) do
                    v2();
                end;

                GameAudio.Play("InventorySelect");
            end);
            local v104 = ItemAtlas[v];

            if v104 then
                local Draw = ItemIcon.Draw;
                local Frame3 = Instance.new("Frame");
                Frame3.Name = "Art";
                Frame3.BackgroundTransparency = 1;
                Frame3.BorderSizePixel = 0;
                Frame3.Position = UDim2.fromOffset(9, 9);
                Frame3.Size = UDim2.fromOffset(32, 32);
                Frame3.Parent = u103;
                Draw(Frame3, v104, UDim2.fromScale(1, 1));
            end;

            label(u103, "x" .. u48.owned[tostring(v)], 5, 43, 40, 22, 14, Text).TextXAlignment = Enum.TextXAlignment.Center;
            local u105 = label(u103, "", 48, 6, v98 - 61, 21, 16, Text, true);
            label(u103, u102.element .. "   " .. u102.description, 48, 27, v98 - 61, 43, 14, Text);
            table.insert(u99, function() -- Line: 340
                -- upvalues: u37 (ref), v (copy), u105 (copy), u102 (copy), u103 (copy), u39 (ref), Disabled (ref), InventoryChrome (ref), u1 (ref)
                local v106 = table.find(u37, v) ~= nil;
                u105.Text = (v106 and "✓ " or "") .. u102.name;
                local v107;

                if u39 then
                    v107 = Disabled;
                elseif v106 then
                    v107 = InventoryChrome.ButtonColors.Primary;
                elseif #u37 == 5 then
                    v107 = Disabled;
                else
                    v107 = u1[u102.element];
                end;

                u103.ImageColor3 = v107;
                u103.Interactable = not u39 and (v106 or #u37 < 5);
                u103.Selectable = u103.Interactable;
            end);
        end;

        key(Frame2, "Rules", "Rules", 15, u59, math_floor_ret, 44, Color3_fromRGB_ret3, true, rules);
        local u108 = key(Frame2, "Fight", "", math_floor_ret + 15 + 6, u59, math_floor_ret, 44, Disabled, true, function() -- Line: 350
            -- upvalues: u37 (ref), request (ref)
            if #u37 == 5 then
                request("start", u37);
            end;
        end);
        local Caption = u108:FindFirstChild("Caption");
        table.insert(u99, function() -- Line: 354
            -- upvalues: u37 (ref), Caption (copy), u39 (ref), u108 (copy), InventoryChrome (ref), Disabled (ref)
            local v109 = #u37 == 5;
            Caption.Text = u39 and "Starting..." or string.format("Fight (%d/5)", #u37);
            local v110;

            if v109 and not u39 then
                v110 = InventoryChrome.ButtonColors.Primary;
            else
                v110 = Disabled;
            end;

            u108.ImageColor3 = v110;

            if v109 then
                v109 = not u39;
            end;

            u108.Interactable = v109;
            u108.Selectable = u108.Interactable;
        end);

        for _, v in ipairs(u99) do
            v();
        end;
    elseif v51 and view then
        local message = u48.message;
        local v111 = Color3_fromRGB_ret;

        if message and message ~= "" then
            label(ScrollingFrame, message, 0, 0, u86, 0, u57 and 14 or 16, v111 or Text, true).LayoutOrder = #ScrollingFrame:GetChildren();
        end;

        if view.reveal and CrimeRules.Cards[view.reveal] then
            local v112 = "Next power: " .. CrimeRules.Cards[view.reveal].name;
            local v113 = Color3_fromRGB_ret;

            if v112 and v112 ~= "" then
                label(ScrollingFrame, v112, 0, 0, u86, 0, u57 and 14 or 16, v113 or Text, true).LayoutOrder = #ScrollingFrame:GetChildren();
            end;
        end;

        if view.status ~= "" then
            local v114 = "You: " .. view.status;
            local v115 = ACCENT;

            if v114 and v114 ~= "" then
                label(ScrollingFrame, v114, 0, 0, u86, 0, u57 and 14 or 16, v115 or Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
            end;
        end;

        if view.enemyStatus ~= "" then
            local v116 = v49.name .. ": " .. view.enemyStatus;
            local v117 = Color3_fromRGB_ret4;

            if v116 and v116 ~= "" then
                label(ScrollingFrame, v116, 0, 0, u86, 0, u57 and 14 or 16, v117 or Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
            end;
        end;

        if view.played then
            local v118;

            if u57 then
                v118 = u86 >= 500;
            else
                v118 = u57;
            end;

            local Frame3 = Instance.new("Frame");
            Frame3.Name = "LastTurn";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Position = UDim2.fromOffset(0, 0);
            Frame3.Size = UDim2.fromOffset(u86, v118 and 26 or 42);
            Frame3.Parent = ScrollingFrame;
            Frame3.LayoutOrder = #ScrollingFrame:GetChildren();
            local math_floor_ret2 = math.floor(u86 / 2);

            for i, v in ipairs(view.played) do
                local v119 = i == 1 and 0 or math_floor_ret2 + 6;
                local v120 = CrimeRules.Cards[v.id];

                if v120 then
                    local v121 = v118 and 1 or 4;
                    local v122 = v118 and 24 or 32;
                    local v123 = ItemAtlas[v.id];

                    if v123 then
                        local Draw = ItemIcon.Draw;
                        local Frame4 = Instance.new("Frame");
                        Frame4.Name = "Art";
                        Frame4.BackgroundTransparency = 1;
                        Frame4.BorderSizePixel = 0;
                        Frame4.Position = UDim2.fromOffset(v119, v121);
                        Frame4.Size = UDim2.fromOffset(v122, v122);
                        Frame4.Parent = Frame3;
                        Draw(Frame4, v123, UDim2.fromScale(1, 1));
                    end;
                end;

                local v124 = v120 and (v118 and 30 or 40) or 0;
                local v125;

                if v.effect == "Stopped" or v.effect == "Reflected" then
                    v125 = Color3_fromRGB_ret4;
                else
                    v125 = Color3_fromRGB_ret;
                end;

                if v118 then
                    label(Frame3, not v120 and "Passed" or v120.name .. "   " .. v.effect, v119 + v124, 0, math_floor_ret2 - v124 - 6, 26, 15, v125, true);
                else
                    label(Frame3, not v120 and "Passed" or v120.name, v119 + v124, 0, math_floor_ret2 - v124 - 6, 22, 16, Text, true);

                    if v120 then
                        label(Frame3, v.effect, v119 + v124, 22, math_floor_ret2 - v124 - 6, 17, 14, v125);
                    end;
                end;
            end;
        else
            local intro = v49.intro;
            local v126 = Color3_fromRGB_ret;

            if intro and intro ~= "" then
                label(ScrollingFrame, intro, 0, 0, u86, 0, u57 and 14 or 16, v126 or Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
            end;

            label(ScrollingFrame, "Fire beats Muscle. Muscle beats Lightning. Lightning beats Ice. Ice beats Fire.", 0, 0, u86, 0, u57 and 14 or 16, Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
        end;

        for i, v in ipairs(u48.log or {}) do
            if (i > 1 or not view.played) and v then
                if v ~= "" then
                    label(ScrollingFrame, v, 0, 0, u86, 0, u57 and 14 or 16, Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
                end;
            end;
        end;

        for i, v in ipairs(view.hand) do
            local v127 = CrimeRules.Cards[v];
            local v128 = view.cooldowns[i];
            local v129;

            if v128 == 0 then
                v129 = u1[v127.element];
            else
                v129 = Disabled;
            end;

            local v130;

            if v128 < 0 then
                v130 = "Melted";
            elseif v128 > 0 then
                v130 = "Wait " .. v128;
            else
                v130 = v127.element;
            end;

            local function play() -- Line: 400
                -- upvalues: request (ref), i (copy)
                request("play", i);
            end;

            if v83 then
                local v131 = math.floor((u58 + 6) / 5) - 6;
                local v132 = key(Frame2, "Play" .. i, "", 15 + (i - 1) * (v131 + 6), v82 + 6, v131, v85, v129, v128 == 0, play);

                if v132.Interactable then
                    v132.ImageColor3 = v129;
                end;

                local v133 = u57 and 24 or 32;
                local math_floor_ret2 = math.floor((v131 - v133) / 2);
                local v134 = ItemAtlas[v];

                if v134 then
                    local Draw = ItemIcon.Draw;
                    local Frame3 = Instance.new("Frame");
                    Frame3.Name = "Art";
                    Frame3.BackgroundTransparency = 1;
                    Frame3.BorderSizePixel = 0;
                    Frame3.Position = UDim2.fromOffset(math_floor_ret2, 5);
                    Frame3.Size = UDim2.fromOffset(v133, v133);
                    Frame3.Parent = v132;
                    Draw(Frame3, v134, UDim2.fromScale(1, 1));
                end;

                label(v132, v127.name, 5, v133 + 5, v131 - 10, u57 and 18 or 30, 15, Text, true).TextXAlignment = Enum.TextXAlignment.Center;

                if not u57 then
                    label(v132, v127.description, 6, 68, v131 - 12, 50, 14, Text).TextXAlignment = Enum.TextXAlignment.Center;
                end;

                label(v132, v130, 5, v85 - 25, v131 - 10, 17, 13, Text).TextXAlignment = Enum.TextXAlignment.Center;
            else
                local v135;

                if v84 then
                    v135 = Frame2;
                else
                    v135 = ScrollingFrame;
                end;

                local v136 = key(v135, "Play" .. i, "", v84 and 15 or 0, v82 + 6 + (i - 1) * 64, u86, 58, v129, v128 == 0, play);

                if v136.Interactable then
                    v136.ImageColor3 = v129;
                end;

                v136.LayoutOrder = #ScrollingFrame:GetChildren() + i;
                local v137 = ItemAtlas[v];

                if v137 then
                    local Draw = ItemIcon.Draw;
                    local Frame3 = Instance.new("Frame");
                    Frame3.Name = "Art";
                    Frame3.BackgroundTransparency = 1;
                    Frame3.BorderSizePixel = 0;
                    Frame3.Position = UDim2.fromOffset(9, 10);
                    Frame3.Size = UDim2.fromOffset(32, 32);
                    Frame3.Parent = v136;
                    Draw(Frame3, v137, UDim2.fromScale(1, 1));
                end;

                label(v136, v127.name .. "   " .. v130, 48, 4, u86 - 62, 21, 15, Text, true);
                label(v136, v127.description, 48, 25, u86 - 62, 24, 14, Text);
            end;
        end;

        key(Frame2, "Rules", "Rules", 15, u59, math_floor_ret, 44, Color3_fromRGB_ret3, true, rules);
        key(Frame2, "Pass", u39 and "Playing..." or "Pass", math_floor_ret + 15 + 6, u59, math_floor_ret, 44, Color3_fromRGB_ret3, true, function() -- Line: 425
            -- upvalues: request (ref)
            request("play", 0);
        end);
    else
        local message = u48.message;
        local v138;

        if u48.phase == "win" then
            v138 = ACCENT;
        else
            v138 = Color3_fromRGB_ret;
        end;

        if message and message ~= "" then
            label(ScrollingFrame, message, 0, 0, u86, 0, u57 and 14 or 16, v138 or Text, true).LayoutOrder = #ScrollingFrame:GetChildren();
        end;

        local v139;

        if u48.phase == "win" then
            v139 = v49.defeat;
        else
            v139 = v49.gloat;
        end;

        local v140 = Color3_fromRGB_ret;

        if v139 and v139 ~= "" then
            label(ScrollingFrame, v139, 0, 0, u86, 0, u57 and 14 or 16, v140 or Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
        end;

        for _, v in ipairs(u48.log or {}) do
            if v then
                if v ~= "" then
                    label(ScrollingFrame, v, 0, 0, u86, 0, u57 and 14 or 16, Text, nil).LayoutOrder = #ScrollingFrame:GetChildren();
                end;
            end;
        end;

        key(Frame2, "Done", "Done", 15, u59, u58, 44, ACCENT, true, back);
    end;

    key(Frame2, "Close", "X", math_min_ret - 15 - 44, 12, 44, 44, Color3_fromRGB_ret3, true, back);

    if v62 then
        u9.Interactable = true;
        local Open = DialogMotion.Open;
        local v141 = {
            shadeAlpha = 0.44
        };
        local v142;

        if v63 then
            v142 = Frame;
        else
            v142 = nil;
        end;

        v141.shade = v142;

        function v141.onDone() -- Line: 438
            -- upvalues: u9 (ref), Frame2 (ref)
            u9.Size = Frame2.Size;
        end;

        Open(u9, v141);
    end;

    if v60 or UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        local v143 = nil;

        for _, v in ipairs(u64) do
            if v.Selectable then
                if v60 == v.Name then
                    v143 = v;
                    break;
                end;

                v143 = v143 or v;
            end;
        end;

        GuiService.SelectedObject = v143;
    end;
end;

Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(u42);
UserInputService.InputBegan:Connect(function(p144, p145) -- Line: 457
    -- upvalues: u36 (ref), UserInputService (copy), u39 (ref), u38 (ref), close (copy), u42 (ref)
    if not u36 or UserInputService:GetFocusedTextBox() then
        return;
    end;

    if (p144.KeyCode == Enum.KeyCode.Escape or p144.KeyCode == Enum.KeyCode.ButtonB and not p145) and u36 then
        if u39 then
            return;
        end;

        if u38 == "main" then
            if u36.phase ~= "active" then
                close(true);

                return;
            end;

            u38 = "retreat";
        else
            u38 = "main";
        end;

        u42();
    end;
end);
LocalPlayer.CharacterRemoving:Connect(function() -- Line: 461
    -- upvalues: close (copy)
    close(true);
end);
PlayerGui:GetAttributeChangedSignal("WorldMenuOpen"):Connect(function() -- Line: 462
    -- upvalues: PlayerGui (copy), close (copy)
    if PlayerGui:GetAttribute("WorldMenuOpen") then
        close(true);
    end;
end);
CrimeBattle.OnClientEvent:Connect(function(p146: table) -- Line: 465
    -- upvalues: u36 (ref), close (copy), GameConsole (copy), u40 (ref), PlayerGui (copy), u41 (ref), GuiService (copy), ScreenGui (copy), GameAudio (copy), u37 (ref), u39 (ref), u38 (ref), u42 (ref)
    if p146.phase == "close" then
        if u36 and u36.token == p146.token then
            close(false);

            if p146.message and p146.message ~= "" then
                GameConsole.WaitForMount().Write(p146.message, true);
            end;
        end;

        return;
    end;

    if p146.phase ~= "select" and (not u36 or p146.token ~= u36.token) then
        return;
    end;

    if not u36 then
        u40 = PlayerGui:GetAttribute("DialogOpen");
        u41 = GuiService.SelectedObject;
        PlayerGui:SetAttribute("DialogOpen", true);
        ScreenGui.Enabled = true;
        GameAudio.Play("DialogOpen");
    end;

    if p146.phase == "select" then
        u37 = table.clone(p146.selected or {});
    end;

    u36 = p146;
    u39 = false;
    u38 = "main";
    u42();
end);