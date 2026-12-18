-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local ElementalReactions = require(script_Parent.ElementalReactions);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local PetUiKit = require(script_Parent.PetUiKit);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_fromRGB_ret = Color3.fromRGB(18, 54, 72);
local Color3_fromRGB_ret2 = Color3.fromRGB(11, 34, 48);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Primary = InventoryChrome.ButtonColors.Primary;
local Danger = InventoryChrome.ButtonColors.Danger;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret3 = Color3.fromRGB(190, 224, 236);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 216, 108);
local Color3_fromRGB_ret5 = Color3.fromRGB(130, 212, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(116, 255, 186);
local u2 = {
    {
        heading = "BIG DAMAGE (AMPLIFY)",
        accent = Color3.fromRGB(255, 174, 92),
        items = {
            {
                elA = "Fire",
                elB = "Ice",
                title = "MELT",
                outcome = "1.85x Fire on Ice / 1.50x Ice on Fire",
                color = Color3.fromRGB(255, 148, 82)
            },
            {
                elA = "Water",
                elB = "Fire",
                title = "VAPORIZE",
                outcome = "1.65x Water on Fire / 1.45x Fire on Water",
                color = Color3.fromRGB(255, 192, 106)
            }
        }
    },
    {
        heading = "BLOOM CHAIN",
        accent = Color3_fromRGB_ret6,
        items = {
            {
                elA = "Water",
                elB = "Nature",
                title = "BLOOM",
                outcome = "Spawns glowing Bloom Core (ruptures if left)",
                color = Color3.fromRGB(92, 232, 138)
            },
            {
                elA = "Nature",
                elB = "Lightning",
                title = "HYPERBLOOM",
                outcome = "Hit Bloom Core w/ Lightning: homing bolt",
                color = Color3_fromRGB_ret6
            },
            {
                elA = "Nature",
                elB = "Fire",
                title = "BURGEON",
                outcome = "Hit Bloom Core w/ Fire: huge AoE blast",
                color = Color3.fromRGB(255, 170, 74)
            }
        }
    },
    {
        heading = "CONTROL & AOE",
        accent = Color3_fromRGB_ret5,
        items = {
            {
                elA = "Water",
                elB = "Ice",
                title = "FREEZE",
                outcome = "Freezes enemy solid (prime for Shatter)",
                color = Color3.fromRGB(138, 238, 255)
            },
            {
                elA = "Fire",
                elB = "Lightning",
                title = "OVERLOAD",
                outcome = "Explosive AoE + heavy Toughness shred",
                color = Color3.fromRGB(255, 124, 166)
            },
            {
                elA = "Water",
                elB = "Lightning",
                title = "ELECTRO-CHARGED",
                outcome = "Chains shock across 2 nearby enemies",
                color = Color3.fromRGB(204, 140, 255)
            },
            {
                elA = "Ice",
                elB = "Lightning",
                title = "SUPERCONDUCT",
                outcome = "AoE chill + -30% DEF (+30% DMG taken)",
                color = Color3.fromRGB(154, 212, 255)
            },
            {
                elA = "Nature",
                elB = "Fire",
                title = "BURNING",
                outcome = "Continuous Fire DoT every turn / tick",
                color = Color3.fromRGB(255, 148, 82)
            },
            {
                elA = "Nature",
                elB = "Lightning",
                title = "QUICKEN",
                outcome = "+25% incoming DMG (+35% Nature / Lightning)",
                color = Color3.fromRGB(184, 255, 110)
            }
        }
    },
    {
        heading = "UNIVERSAL CATALYSTS",
        accent = Color3.fromRGB(174, 166, 255),
        items = {
            {
                elA = "Air",
                elB = "Fire",
                title = "SWIRL",
                outcome = "Air + Fire/Water/Ice/Lightning spreads aura",
                color = Color3.fromRGB(112, 245, 200)
            },
            {
                elA = "Earth",
                elB = "Ice",
                title = "SHATTER",
                outcome = "Earth + Frozen enemy: heavy Break burst",
                color = Color3_fromRGB_ret4
            },
            {
                elA = "Earth",
                elB = "Water",
                title = "CRYSTALLIZE",
                outcome = "Earth + any aura: grants Elemental Shield",
                color = Color3.fromRGB(255, 216, 118)
            },
            {
                elA = "Quantum",
                elB = "Water",
                title = "QUANTUM COLLAPSE",
                outcome = "Quantum + any aura: delay + DEF-ignoring burst",
                color = Color3.fromRGB(174, 166, 255)
            }
        }
    }
};
local u3 = {
    {
        icon = "energyRegen",
        title = "1. SKILL POINTS (SP)",
        body = "Basic Attack gives +1 SP. Skill spends -1 SP for stronger effects. Your whole team shares up to 5 blue SP sparks.",
        accent = Color3_fromRGB_ret5
    },
    {
        icon = "breakDmg",
        title = "2. WEAKNESS BREAK (WHITE BAR)",
        body = "Hit enemies with the element icons above their head to shatter their white Toughness bar, stunning them for huge Break damage.",
        accent = Color3_fromRGB_ret4
    },
    {
        icon = "elemDmg",
        title = "3. ELEMENTAL REACTIONS",
        body = "Your first hit sticks an Aura tag on the enemy. Hitting with a second element triggers combos like Melt, Hyperbloom, or Quantum Collapse!",
        accent = Color3.fromRGB(255, 148, 82)
    },
    {
        icon = "beacon",
        title = "4. ULTIMATES & DUNGEON PET ASSIST",
        body = "When a pet\'s portrait ring glows lime, press it ANYTIME (even mid-enemy turn). Your Leash Slot 1 pet also auto-fires elemental bolts in Dungeons!",
        accent = Color3_fromRGB_ret6
    }
};

local function makeText(p4: userdata, p5: string, p6: string, p7: number, p8, p9: boolean, p10: number) -- Line: 130
    -- upvalues: FONT (copy), FONT_MEDIUM (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p5;
    TextLabel.BackgroundTransparency = 1;
    local v11;

    if p9 then
        v11 = FONT;
    else
        v11 = FONT_MEDIUM;
    end;

    TextLabel.FontFace = v11;
    TextLabel.Text = p6;
    TextLabel.TextSize = p7;
    TextLabel.TextColor3 = p8;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = p10;
    TextLabel.Parent = p4;

    if p9 then
        InventoryChrome.Shadow(TextLabel);

        return TextLabel;
    end;

    TextLabel.TextStrokeTransparency = 1;

    return TextLabel;
end;

function v1.Create(u12: userdata) -- Line: 150
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), FONT (copy), InventoryChrome (copy), Danger (copy), Color3_new_ret (copy), Primary (copy), Secondary (copy), Color3_fromRGB_ret5 (copy), u2 (copy), Color3_fromRGB_ret2 (copy), PetUiKit (copy), Color3_fromRGB_ret3 (copy), FONT_MEDIUM (copy), u3 (copy), DialogMotion (copy), GameAudio (copy), ElementalReactions (copy)
    local u13 = false;
    local u14 = "reactions";
    local u15 = 0;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "BattleGuideOverlay";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.BackgroundColor3 = Color3.fromRGB(5, 12, 18);
    TextButton.BackgroundTransparency = 0.42;
    TextButton.BorderSizePixel = 0;
    TextButton.Visible = false;
    TextButton.ZIndex = 40;
    TextButton.Parent = u12;
    local u16 = GameConsole.Box("ImageLabel", TextButton, "GuidePanel", Color3_fromRGB_ret, 0.02);
    u16.AnchorPoint = Vector2.new(0.5, 0.5);
    u16.Position = UDim2.fromScale(0.5, 0.5);
    u16.Size = UDim2.fromOffset(680, 460);
    u16.ZIndex = 41;
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "PanelBlocker";
    TextButton2.Text = "";
    TextButton2.AutoButtonColor = false;
    TextButton2.BackgroundTransparency = 1;
    TextButton2.Size = UDim2.fromScale(1, 1);
    TextButton2.ZIndex = 41;
    TextButton2.Parent = u16;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "BATTLE & REACTIONS GUIDE";
    TextLabel.TextSize = 18;
    TextLabel.TextColor3 = Color3_fromRGB_ret4;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = 43;
    TextLabel.Parent = u16;
    InventoryChrome.Shadow(TextLabel);
    TextLabel.Position = UDim2.fromOffset(18, 12);
    TextLabel.Size = UDim2.new(1, -80, 0, 24);
    local u17, v18 = GameConsole.PixelButton(u16, "CloseBtn", Danger);
    u17.AnchorPoint = Vector2.new(1, 0);
    u17.Position = UDim2.new(1, -12, 0, 10);
    u17.Size = UDim2.fromOffset(44, 44);
    u17.Selectable = true;
    u17.SelectionOrder = 3;
    u17.ZIndex = 44;
    v18.Text = "X";
    v18.TextSize = 18;
    v18.TextColor3 = Color3_new_ret;
    v18.ZIndex = 45;
    local u19, v20 = GameConsole.PixelButton(u16, "TabReactions", Primary);
    u19.Position = UDim2.fromOffset(16, 44);
    u19.Size = UDim2.fromOffset(164, 44);
    u19.Selectable = true;
    u19.SelectionOrder = 1;
    u19.ZIndex = 44;
    v20.Text = "Reactions (15)";
    v20.TextSize = 14;
    v20.ZIndex = 45;
    local u21, v22 = GameConsole.PixelButton(u16, "TabHowTo", Secondary);
    u21.Position = UDim2.fromOffset(188, 44);
    u21.Size = UDim2.fromOffset(156, 44);
    u21.Selectable = true;
    u21.SelectionOrder = 2;
    u21.ZIndex = 44;
    v22.Text = "How to Play";
    v22.TextSize = 14;
    v22.ZIndex = 45;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "GuideScroll";
    ScrollingFrame.Position = UDim2.fromOffset(14, 96);
    ScrollingFrame.Size = UDim2.new(1, -28, 1, -110);
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret5;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.None;
    ScrollingFrame.ZIndex = 43;
    ScrollingFrame.Parent = u16;

    local function syncTabColors() -- Line: 232
        -- upvalues: u14 (ref), u19 (copy), Primary (ref), Secondary (ref), u21 (copy)
        local v23 = u14 == "reactions";
        local v24;

        if v23 then
            v24 = Primary;
        else
            v24 = Secondary;
        end;

        u19.ImageColor3 = v24;
        local v25;

        if v23 then
            v25 = Secondary;
        else
            v25 = Primary;
        end;

        u21.ImageColor3 = v25;
    end;

    local function rebuildContent() -- Line: 238
        -- upvalues: ScrollingFrame (copy), u15 (ref), u14 (ref), u2 (ref), FONT (ref), InventoryChrome (ref), GameConsole (ref), Color3_fromRGB_ret2 (ref), PetUiKit (ref), Color3_fromRGB_ret3 (ref), FONT_MEDIUM (ref), u3 (ref), Color3_new_ret (ref)
        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            child:Destroy();
        end;

        local v26;

        if u15 > 0 then
            v26 = u15;
        else
            v26 = ScrollingFrame.AbsoluteSize.X <= 100 and 656 or ScrollingFrame.AbsoluteSize.X;
        end;

        local math_max_ret = math.max(240, v26 - 10);
        local v27 = math_max_ret >= 500;
        local v28 = 2;

        if u14 == "reactions" then
            local v29;

            if v27 then
                v29 = math.floor((math_max_ret - 8) / 2);
            else
                v29 = math_max_ret;
            end;

            local v30 = v27 and 52 or 54;

            for _, v in ipairs(u2) do
                local v31 = "Head_" .. v.heading;
                local heading = v.heading;
                local accent = v.accent;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = v31;
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT;
                TextLabel2.Text = heading;
                TextLabel2.TextSize = 12;
                TextLabel2.TextColor3 = accent;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.ZIndex = 44;
                TextLabel2.Parent = ScrollingFrame;
                InventoryChrome.Shadow(TextLabel2);
                TextLabel2.Position = UDim2.fromOffset(4, v28);
                TextLabel2.Size = UDim2.fromOffset(math_max_ret - 8, 18);
                local v32 = v28 + 22;
                local v33 = v;

                for i, v2 in ipairs(v.items) do
                    local v34;

                    if v27 then
                        v34 = math.floor((i - 1) / 2);
                    else
                        v34 = i - 1;
                    end;

                    local v35 = GameConsole.Box("ImageLabel", ScrollingFrame, "Card_" .. v2.title, Color3_fromRGB_ret2, 0.04);
                    v35.Position = UDim2.fromOffset((not v27 and 0 or (i - 1) % 2) * (v29 + 8), v32 + v34 * (v30 + 6));
                    v35.Size = UDim2.fromOffset(v29, v30);
                    v35.ZIndex = 44;
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.Name = "ElA";
                    ImageLabel.BackgroundTransparency = 1;
                    ImageLabel.Position = UDim2.fromOffset(10, 10);
                    ImageLabel.Size = UDim2.fromOffset(18, 18);
                    ImageLabel.ZIndex = 46;
                    PetUiKit.ApplyIcon(ImageLabel, v2.elA);
                    ImageLabel.Parent = v35;
                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Plus";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT;
                    TextLabel3.Text = "+";
                    TextLabel3.TextSize = 12;
                    TextLabel3.TextColor3 = Color3_fromRGB_ret3;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel3.ZIndex = 46;
                    TextLabel3.Parent = v35;
                    InventoryChrome.Shadow(TextLabel3);
                    TextLabel3.Position = UDim2.fromOffset(30, 10);
                    TextLabel3.Size = UDim2.fromOffset(10, 18);
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
                    local ImageLabel2 = Instance.new("ImageLabel");
                    ImageLabel2.Name = "ElB";
                    ImageLabel2.BackgroundTransparency = 1;
                    ImageLabel2.Position = UDim2.fromOffset(42, 10);
                    ImageLabel2.Size = UDim2.fromOffset(18, 18);
                    ImageLabel2.ZIndex = 46;
                    PetUiKit.ApplyIcon(ImageLabel2, v2.elB);
                    ImageLabel2.Parent = v35;
                    local title = v2.title;
                    local color = v2.color;
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Name";
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.FontFace = FONT;
                    TextLabel4.Text = title;
                    TextLabel4.TextSize = 13;
                    TextLabel4.TextColor3 = color;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel4.ZIndex = 46;
                    TextLabel4.Parent = v35;
                    InventoryChrome.Shadow(TextLabel4);
                    TextLabel4.Position = UDim2.fromOffset(66, 8);
                    TextLabel4.Size = UDim2.new(1, -76, 0, 18);
                    local outcome = v2.outcome;
                    local TextLabel5 = Instance.new("TextLabel");
                    TextLabel5.Name = "Outcome";
                    TextLabel5.BackgroundTransparency = 1;
                    TextLabel5.FontFace = FONT_MEDIUM;
                    TextLabel5.Text = outcome;
                    TextLabel5.TextSize = 11;
                    TextLabel5.TextColor3 = Color3_fromRGB_ret3;
                    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                    TextLabel5.ZIndex = 46;
                    TextLabel5.Parent = v35;
                    TextLabel5.TextStrokeTransparency = 1;
                    TextLabel5.Position = UDim2.fromOffset(10, 29);
                    TextLabel5.Size = UDim2.new(1, -20, 0, 16);
                    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                end;

                local v36;

                if v27 then
                    v36 = math.ceil(#v33.items / 2);
                else
                    v36 = #v33.items;
                end;

                v28 = v32 + (v36 * (v30 + 6) + 8);
            end;
        else
            local v37 = v27 and 76 or 88;

            for i, v in ipairs(u3) do
                local v38 = GameConsole.Box("ImageLabel", ScrollingFrame, "How_" .. tostring(i), Color3_fromRGB_ret2, 0.04);
                v38.Position = UDim2.fromOffset(0, v28);
                v38.Size = UDim2.fromOffset(math_max_ret, v37);
                v38.ZIndex = 44;
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.Name = "Icon";
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.Position = UDim2.fromOffset(12, 12);
                ImageLabel.Size = UDim2.fromOffset(22, 22);
                ImageLabel.ZIndex = 46;
                PetUiKit.ApplyIcon(ImageLabel, v.icon);
                ImageLabel.Parent = v38;
                local title = v.title;
                local accent = v.accent;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Heading";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT;
                TextLabel2.Text = title;
                TextLabel2.TextSize = 14;
                TextLabel2.TextColor3 = accent;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel2.ZIndex = 46;
                TextLabel2.Parent = v38;
                InventoryChrome.Shadow(TextLabel2);
                TextLabel2.Position = UDim2.fromOffset(42, 12);
                TextLabel2.Size = UDim2.new(1, -54, 0, 20);
                local body = v.body;
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Body";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT_MEDIUM;
                TextLabel3.Text = body;
                TextLabel3.TextSize = 12;
                TextLabel3.TextColor3 = Color3_new_ret;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel3.ZIndex = 46;
                TextLabel3.Parent = v38;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.Position = UDim2.fromOffset(12, 36);
                TextLabel3.Size = UDim2.new(1, -24, 1, -42);
                TextLabel3.TextWrapped = true;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
                v28 = v28 + (v37 + 8);
            end;
        end;

        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v28 + 6);
        ScrollingFrame.CanvasPosition = Vector2.new(0, 0);
    end;

    local function layout() -- Line: 341
        -- upvalues: DialogMotion (ref), u16 (copy), layout (copy), u12 (copy), TextLabel (copy), u19 (copy), u21 (copy), u17 (copy), ScrollingFrame (copy), u15 (ref), u14 (ref), Primary (ref), Secondary (ref), u13 (ref), rebuildContent (copy)
        if DialogMotion.DeferLayout(u16, layout) then
            return;
        end;

        local AbsoluteSize = u12.AbsoluteSize;
        local X = AbsoluteSize.X;
        local Y = AbsoluteSize.Y;

        if X <= 0 or Y <= 0 then
            return;
        end;

        local v39 = Y < 420;
        local v40 = X < 520;
        local v41;

        if v40 then
            v41 = math.min(X - 20, 368);
        elseif v39 then
            v41 = math.min(X - 32, 720);
        elseif X < 960 then
            v41 = math.min(X - 40, 580);
        else
            v41 = math.min(X - 64, 680);
        end;

        local v42;

        if v39 then
            v42 = math.min(Y - 24, 326);
        elseif v40 then
            v42 = math.min(Y - 96, 620);
        else
            v42 = math.min(Y - 72, 470);
        end;

        u16.Size = UDim2.fromOffset(v41, v42);
        TextLabel.TextSize = (v39 or v40) and 15 or 18;
        TextLabel.Position = UDim2.fromOffset(14, v39 and 8 or 12);
        local v43 = v39 and 34 or 44;
        local v44 = not v40 and 160 or math.floor((v41 - 36) / 2);
        u19.Position = UDim2.fromOffset(14, v43);
        u19.Size = UDim2.fromOffset(v44, 44);
        u21.Position = UDim2.fromOffset(v44 + 14 + 8, v43);
        u21.Size = UDim2.fromOffset(v44, 44);
        u17.Position = UDim2.new(1, -10, 0, v39 and 6 or 10);
        u17.Size = UDim2.fromOffset(44, 44);
        local v45 = v43 + 50;
        ScrollingFrame.Position = UDim2.fromOffset(12, v45);
        ScrollingFrame.Size = UDim2.new(1, -24, 1, -(v45 + 12));
        u15 = math.max(240, v41 - 24);
        local v46 = u14 == "reactions";
        local v47;

        if v46 then
            v47 = Primary;
        else
            v47 = Secondary;
        end;

        u19.ImageColor3 = v47;
        local v48;

        if v46 then
            v48 = Secondary;
        else
            v48 = Primary;
        end;

        u21.ImageColor3 = v48;

        if u13 then
            rebuildContent();
        end;
    end;

    local function close() -- Line: 382
        -- upvalues: u13 (ref), GameAudio (ref), DialogMotion (ref), u16 (copy), TextButton (copy)
        if not u13 then
            return;
        end;

        u13 = false;
        GameAudio.Play("BattleSelect");
        DialogMotion.Close(u16, {
            hideOnDone = true,
            shade = TextButton
        }, function() -- Line: 386
            -- upvalues: u13 (ref), TextButton (ref)
            if not u13 then
                TextButton.Visible = false;
            end;
        end);
    end;

    local function open() -- Line: 393
        -- upvalues: u13 (ref), TextButton (copy), u16 (copy), layout (copy), u15 (ref), rebuildContent (copy), GameAudio (ref), DialogMotion (ref)
        if u13 then
            return;
        end;

        u13 = true;
        TextButton.Visible = true;
        u16.Visible = true;
        layout();

        if u15 == 0 then
            rebuildContent();
        end;

        GameAudio.Play("BattleSelect");
        DialogMotion.Open(u16, {
            shadeAlpha = 0.42,
            shade = TextButton
        });
    end;

    u17.Activated:Connect(close);
    TextButton.Activated:Connect(close);
    u19.Activated:Connect(function() -- Line: 408
        -- upvalues: u14 (ref), GameAudio (ref), u19 (copy), Primary (ref), Secondary (ref), u21 (copy), rebuildContent (copy)
        if u14 == "reactions" then
            return;
        end;

        u14 = "reactions";
        GameAudio.Play("BattleSelect");
        local v49 = u14 == "reactions";
        local v50;

        if v49 then
            v50 = Primary;
        else
            v50 = Secondary;
        end;

        u19.ImageColor3 = v50;
        local v51;

        if v49 then
            v51 = Secondary;
        else
            v51 = Primary;
        end;

        u21.ImageColor3 = v51;
        rebuildContent();
    end);
    u21.Activated:Connect(function() -- Line: 415
        -- upvalues: u14 (ref), GameAudio (ref), u19 (copy), Primary (ref), Secondary (ref), u21 (copy), rebuildContent (copy)
        if u14 == "howto" then
            return;
        end;

        u14 = "howto";
        GameAudio.Play("BattleSelect");
        local v52 = u14 == "reactions";
        local v53;

        if v52 then
            v53 = Primary;
        else
            v53 = Secondary;
        end;

        u19.ImageColor3 = v53;
        local v54;

        if v52 then
            v54 = Secondary;
        else
            v54 = Primary;
        end;

        u21.ImageColor3 = v54;
        rebuildContent();
    end);
    local _ = ElementalReactions.ORDER;

    return {
        Open = open,
        Close = close,

        Toggle = function() -- Line: 429, Name: Toggle
            -- upvalues: u13 (ref), close (copy), open (copy)
            if u13 then
                close();

                return;
            end;

            open();
        end,

        IsOpen = function() -- Line: 432, Name: IsOpen
            -- upvalues: u13 (ref)
            return u13;
        end,

        Layout = layout
    };
end;

return v1;