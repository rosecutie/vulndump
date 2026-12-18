-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local AssetAudio = require(ReplicatedStorage.Shared.AssetAudio);
local ClientSettings = require(ReplicatedStorage.Shared.ClientSettings);
local ItemAtlas = require(ReplicatedStorage.Shared.ItemAtlas);
local MusicConfig = require(ReplicatedStorage.Shared.MusicConfig);
local TileConfig = require(ReplicatedStorage.Shared.TileConfig);
local TileMath = require(ReplicatedStorage.Shared.TileMath);
local TileIndex = require(ReplicatedStorage.Shared.TileIndex);
local TileSprites = require(ReplicatedStorage.Shared.TileSprites);
local WorldNames = require(ReplicatedStorage.Shared.WorldNames);
local LocalActions = require(ReplicatedStorage.Shared.LocalActions);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local PunchEffect = ReplicatedStorage:WaitForChild("Events"):WaitForChild("PunchEffect");
local Width = TileConfig.World.Width;
local Height = TileConfig.World.Height;
local MinX = TileConfig.World.MinX;
local u1 = TileConfig.World.MinY + TileConfig.World.Height - 1;
local FOREGROUND = TileConfig.Layers.FOREGROUND;
local BACKGROUND = TileConfig.Layers.BACKGROUND;
local BAND_ROWS = MusicConfig.BAND_ROWS;
local Vector2_new_ret = Vector2.new(32, 0);
local u2 = MusicConfig.StepSeconds(nil);
local u3 = {};
local u4 = {};

local function clearRepeats() -- Line: 67
    -- upvalues: BAND_ROWS (copy), u3 (copy), u4 (copy)
    for i = 0, BAND_ROWS - 1 do
        u3[i] = 0;
        u4[i] = 0;
        local _ = i;
    end;
end;

local u5 = 0;
local u6 = nil;
local u7 = nil;
local u8 = -1;
local u9 = -1;
local u10 = -1;
local u11 = {};
local u12 = {};
local u13 = nil;
local u14 = {};
local u15 = {};
local u16 = {};
local u17 = nil;
local u18 = 0;
local u19 = 0;

for i = 0, BAND_ROWS - 1 do
    u3[i] = 0;
    u4[i] = 0;
    local _ = i;
end;

local u20 = {};

local function audible() -- Line: 79
    -- upvalues: PlayerGui (copy), ClientSettings (copy)
    if PlayerGui:GetAttribute("WorldMenuOpen") == true or (PlayerGui:GetAttribute("PetBattleCamera") == true or (PlayerGui:GetAttribute("PetBattleMusic") == true or ClientSettings.Get("a") ~= true)) then
        return false;
    end;

    local v21 = ClientSettings.Get("m");

    return typeof(v21) ~= "number" and true or v21 > 0;
end;

local u22 = {};

local function rackNotes(p23: string) -- Line: 92
    -- upvalues: u22 (copy), MusicConfig (copy)
    local v24 = u22[p23];

    if v24 then
        return v24;
    end;

    local v25 = MusicConfig.ParseNotesString(p23);
    u22[p23] = v25;

    return v25;
end;

local function poolFor(p26) -- Line: 103
    -- upvalues: MusicConfig (copy), u20 (copy), AssetAudio (copy), SoundService (copy)
    local v27 = MusicConfig.FileName(p26);
    local v28 = u20[v27];

    if v28 then
        return v28, false;
    end;

    local v29, v30 = AssetAudio.Note(p26.family, p26.note);

    if not v29 then
        return nil, false;
    end;

    local v31 = {
        nextVoice = 1,
        sounds = {}
    };

    for i = 1, 6 do
        local Sound = Instance.new("Sound");
        Sound.Name = v27;
        Sound.SoundId = v29;
        Sound.PlaybackSpeed = 2 ^ ((p26.note - v30) / 12);
        Sound:SetAttribute("Music", true);
        Sound.Parent = SoundService;
        v31.sounds[i] = Sound;
        local _ = i;
    end;

    u20[v27] = v31;

    return v31, true;
end;

local function warmNotes(p32: table) -- Line: 126
    -- upvalues: poolFor (copy), ContentProvider (copy)
    local u33 = {};

    for _, v in ipairs(p32) do
        local v34, v35 = poolFor(v);

        if v34 and v35 then
            table.insert(u33, v34.sounds[1]);
        end;
    end;

    if #u33 == 0 then
        return;
    end;

    task.spawn(function() -- Line: 133
        -- upvalues: ContentProvider (ref), u33 (copy)
        pcall(function() -- Line: 134
            -- upvalues: ContentProvider (ref), u33 (ref)
            ContentProvider:PreloadAsync(u33);
        end);
    end);
end;

local function warmRack(p36) -- Line: 138
    -- upvalues: warmNotes (copy), u22 (copy), MusicConfig (copy)
    local Attribute = p36:GetAttribute("audio_notes");

    if typeof(Attribute) == "string" and Attribute ~= "" then
        local v37 = u22[Attribute];

        if not v37 then
            v37 = MusicConfig.ParseNotesString(Attribute);
            u22[Attribute] = v37;
        end;

        warmNotes(v37);
    end;
end;

local function playNote(p38: any, p39: number) -- Line: 145
    -- upvalues: poolFor (copy)
    if p39 <= 0 then
        return;
    end;

    local v40 = poolFor(p38);

    if not v40 then
        return;
    end;

    local v41 = v40.sounds[v40.nextVoice];
    v40.nextVoice = v40.nextVoice % #v40.sounds + 1;

    if v41.IsPlaying then
        v41:Stop();
    end;

    v41.Volume = math.min(p39 * 0.6, 10);
    v41.TimePosition = 0;
    v41:Play();
end;

local u42 = {};
local u43 = {};

local function queueNote(p44: any, p45: number) -- Line: 165
    -- upvalues: MusicConfig (copy), u42 (copy), u43 (copy)
    if p45 <= 0 then
        return;
    end;

    local math_min_ret = math.min(p45, 1);
    local v46 = MusicConfig.FileName(p44);
    local v47 = u42[v46];

    if v47 then
        v47.volume = v47.volume + math_min_ret;

        return;
    end;

    u42[v46] = {
        note = p44,
        volume = math_min_ret
    };
    table.insert(u43, v46);
end;

local function playChord() -- Line: 177
    -- upvalues: u43 (copy), u42 (copy), playNote (copy)
    for _, v in ipairs(u43) do
        local v48 = u42[v];
        playNote(v48.note, v48.volume);
    end;

    table.clear(u42);
    table.clear(u43);
end;

local function playSuperMusic(p49: any, p50: function) -- Line: 186
    -- upvalues: u22 (copy), MusicConfig (copy)
    local Attribute = p49:GetAttribute("audio_volume");
    local Attribute2 = p49:GetAttribute("audio_notes");

    if typeof(Attribute) ~= "number" or typeof(Attribute2) ~= "string" then
        return;
    end;

    local l_ipairs = ipairs;
    local v51 = u22[Attribute2];

    if not v51 then
        v51 = MusicConfig.ParseNotesString(Attribute2);
        u22[Attribute2] = v51;
    end;

    for _, v in l_ipairs(v51) do
        p50(v, MusicConfig.Volume(Attribute));
    end;
end;

local function tileAt(p52: string, p53: number, p54: number) -- Line: 194
    -- upvalues: TileIndex (copy), MinX (copy), u1 (copy)
    return TileIndex.At(p52, MinX + p53, u1 - p54);
end;

local function light(p55: any, p56: number) -- Line: 199
    -- upvalues: TileSprites (copy), u16 (copy), Vector2_new_ret (copy)
    local v57 = TileSprites.Get(p55);

    if v57 then
        v57 = v57:FindFirstChild("ImageLabel");
    end;

    if not (v57 and v57:IsA("ImageLabel")) then
        return;
    end;

    local v58 = os.clock() + p56;
    local v59 = u16[v57];

    if v59 then
        v59.expires = math.max(v59.expires, v58);

        return;
    end;

    u16[v57] = {
        base = v57.ImageRectOffset,
        expires = v58
    };
    v57.ImageRectOffset = v57.ImageRectOffset + Vector2_new_ret;
end;

local function hidePlayhead() -- Line: 213
    -- upvalues: u17 (ref)
    if u17 then
        u17.Parent = nil;
    end;
end;

local function seesHiddenMusic(p60: userdata) -- Line: 219
    -- upvalues: LocalPlayer (copy)
    return p60:GetAttribute("OwnerUserId") == LocalPlayer.UserId and true or p60:GetAttribute("Access_" .. LocalPlayer.UserId) == true;
end;

local function makePlayhead() -- Line: 223
    -- upvalues: u17 (ref)
    local Part = Instance.new("Part");
    Part.Name = "MusicPlayhead";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.Parent = Part;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BackgroundTransparency = 0.87;
    Frame.Parent = SurfaceGui;
    u17 = Part;

    return Part;
end;

local function showPlayhead(p61: userdata, p62: number, p63: number) -- Line: 244
    -- upvalues: LocalPlayer (copy), u17 (ref), makePlayhead (copy), BAND_ROWS (copy), Height (copy), TileMath (copy), MinX (copy), u1 (copy), TileConfig (copy)
    if p61:GetAttribute("DisableMusicRender") == true and (p61:GetAttribute("OwnerUserId") ~= LocalPlayer.UserId and p61:GetAttribute("Access_" .. LocalPlayer.UserId) ~= true) then
        if u17 then
            u17.Parent = nil;
        end;

        return;
    end;

    local v64 = u17 or makePlayhead();
    local math_min_ret = math.min(BAND_ROWS, Height - p63);
    local Attribute = p61:GetAttribute("WorldPlaneZ");

    if typeof(Attribute) ~= "number" then
        Attribute = nil;
    end;

    local v65 = TileMath.GridToWorld(MinX + p62, u1 - p63, nil, Attribute);
    local v66 = TileMath.GridToWorld(MinX + p62, u1 - (p63 + math_min_ret - 1), nil, Attribute);
    v64.Size = Vector3.new(TileConfig.TILE_SIZE_X, TileConfig.TILE_SIZE_Y * math_min_ret, 0.01);
    v64.Position = (v65 + v66) / 2 + Vector3.new(0, 0, 0.06);
    v64.Parent = workspace;
end;

local function fadeLit(p67: number, p68: boolean) -- Line: 262
    -- upvalues: u16 (copy), Vector2_new_ret (copy)
    for i, v in pairs(u16) do
        if p68 or v.expires <= p67 then
            u16[i] = nil;

            if i.Parent and i.ImageRectOffset == v.base + Vector2_new_ret then
                i.ImageRectOffset = v.base;
            end;
        end;
    end;
end;

local function soundingRack(p69) -- Line: 274
    -- upvalues: ItemAtlas (copy), MusicConfig (copy)
    if not p69 then
        return false;
    end;

    local Attribute = p69:GetAttribute("ItemId");
    local Attribute2 = p69:GetAttribute("audio_volume");
    local v70;

    if typeof(Attribute) == "number" then
        v70 = ItemAtlas[Attribute];
    else
        v70 = nil;
    end;

    local v71;

    if v70 == nil or (v70.kind ~= MusicConfig.SUPER_MUSIC_KIND or typeof(Attribute2) ~= "number") then
        v71 = false;
    else
        v71 = Attribute2 >= 1;
    end;

    return v71;
end;

local function gridOf(p72) -- Line: 281
    -- upvalues: MinX (copy), u1 (copy), Width (copy), Height (copy)
    local v73 = p72.x - MinX;
    local v74 = u1 - p72.y;

    if v73 < 0 or (Width <= v73 or (v74 < 0 or Height <= v74)) then
        return nil, nil;
    end;

    return v73, v74;
end;

local function findSongEnds(p75: userdata) -- Line: 289
    -- upvalues: u13 (ref), MinX (copy), u1 (copy), Width (copy), Height (copy), BAND_ROWS (copy), u14 (copy), u15 (copy), soundingRack (copy)
    local v76 = u13;

    if not v76 or v76.Name ~= p75.Name then
        return -1, -1;
    end;

    local u77 = (1 / 0);
    local u78 = -1;

    local function consider(p79) -- Line: 294
        -- upvalues: MinX (ref), u1 (ref), Width (ref), Height (ref), BAND_ROWS (ref), u77 (ref), u78 (ref)
        local v80 = p79.x - MinX;
        local v81 = u1 - p79.y;

        if v80 < 0 or (Width <= v80 or (v81 < 0 or Height <= v81)) then
            v80 = nil;
            v81 = nil;
        end;

        if not (v80 and v81) then
            return;
        end;

        local v82 = v80 + (v81 - v81 % BAND_ROWS) * Width;
        local math_min_ret = math.min(u77, v82);
        local math_max_ret = math.max(u78, v82);
        u77 = math_min_ret;
        u78 = math_max_ret;
    end;

    for i in pairs(u14) do
        local v83 = i.x - MinX;
        local v84 = u1 - i.y;

        if v83 < 0 or (Width <= v83 or (v84 < 0 or Height <= v84)) then
            v83 = nil;
            v84 = nil;
        end;

        if v83 then
            if v84 then
                local v85 = v83 + (v84 - v84 % BAND_ROWS) * Width;
                u77 = math.min(u77, v85);
                u78 = math.max(u78, v85);
            end;
        end;
    end;

    for i in pairs(u15) do
        if soundingRack(i) then
            local v86 = i.x - MinX;
            local v87 = u1 - i.y;

            if v86 < 0 or (Width <= v86 or (v87 < 0 or Height <= v87)) then
                v86 = nil;
                v87 = nil;
            end;

            if v86 then
                if v87 then
                    local v88 = v86 + (v87 - v87 % BAND_ROWS) * Width;
                    u77 = math.min(u77, v88);
                    u78 = math.max(u78, v88);
                end;
            end;
        end;
    end;

    if u78 < 0 then
        return -1, -1;
    end;

    return u77, u78;
end;

local function calculateSongEnds(p89: userdata) -- Line: 309
    -- upvalues: u8 (ref), u9 (ref), findSongEnds (copy), u10 (ref), BAND_ROWS (copy), u3 (copy), u4 (copy), u2 (ref), MusicConfig (copy)
    local v90, v91 = findSongEnds(p89);
    u8 = v90;
    u9 = v91;

    if u8 == -1 then
        u10 = -1;

        for i = 0, BAND_ROWS - 1 do
            u3[i] = 0;
            u4[i] = 0;
            local _ = i;
        end;
    elseif u10 == -1 then
        u10 = u8;
    end;

    if p89:GetAttribute("MusicBPM") ~= nil then
        u2 = MusicConfig.StepSeconds(p89:GetAttribute("MusicBPM"));
    end;
end;

local function musicOff(p92: userdata) -- Line: 322
    return p92:GetAttribute("MusicBPM") == nil and true or p92:GetAttribute("DisableMusic") == true;
end;

local function advanceSong(p93: userdata) -- Line: 326
    -- upvalues: u8 (ref), u10 (ref), u17 (ref), audible (copy), Width (copy), BAND_ROWS (copy), Height (copy), FOREGROUND (copy), TileIndex (copy), MinX (copy), u1 (copy), soundingRack (copy), playSuperMusic (copy), queueNote (copy), light (copy), u2 (ref), BACKGROUND (copy), MusicConfig (copy), u3 (copy), u4 (copy), playChord (copy), showPlayhead (copy), u9 (ref)
    if u8 == -1 or u10 == -1 then
        if u17 then
            u17.Parent = nil;
        end;

        return;
    end;

    if p93:GetAttribute("MusicBPM") == nil and true or p93:GetAttribute("DisableMusic") == true then
        u8 = -1;
        u10 = -1;

        if u17 then
            u17.Parent = nil;
        end;

        return;
    end;

    local v94 = audible();
    local v95 = u10 % Width;
    local v96 = u10 // Width;
    local v97 = -1;

    for i = 0, BAND_ROWS - 1 do
        local v98 = v96 + i;

        if Height <= v98 then
            break;
        end;

        local v99 = TileIndex.At(FOREGROUND, MinX + v95, u1 - v98);

        if v99 and soundingRack(v99) then
            if v94 then
                playSuperMusic(v99, queueNote);
            end;

            light(v99, u2);
        end;

        local v100 = TileIndex.At(BACKGROUND, MinX + v95, u1 - v98);
        local v101;

        if v100 then
            v101 = v100:GetAttribute("ItemId");
        else
            v101 = nil;
        end;

        local v102;

        if typeof(v101) == "number" then
            if v101 == MusicConfig.REPEAT_BEGIN then
                u3[i] = u10;
            elseif v97 == -1 and (v101 == MusicConfig.REPEAT_END and u4[i] < v95) then
                v97 = u3[i];
                u4[i] = v95;
            end;

            local v103 = MusicConfig.NoteForTileY(v101, v98);

            if v100 and v103 then
                if v94 then
                    queueNote(v103, 1);
                end;

                light(v100, u2);
                v102 = i;
            else
                v102 = i;
            end;
        else
            v102 = i;
        end;
    end;

    playChord();
    showPlayhead(p93, v95, v96);

    if v97 == -1 then
        u10 = u10 + 1;

        if u10 % Width == 0 then
            u10 = (u10 // Width + BAND_ROWS - 1) * Width;
        end;

        if u9 < u10 then
            u10 = u8;

            for i = 0, BAND_ROWS - 1 do
                u3[i] = 0;
                u4[i] = 0;
                local _ = i;
            end;
        end;

        return;
    end;

    if v97 <= u8 then
        v97 = u8;
    end;

    u10 = v97;

    for i = 0, BAND_ROWS - 1 do
        local v104;

        if u10 < u3[i] then
            u3[i] = 0;
            u4[i] = 0;
            v104 = i;
        else
            v104 = i;
        end;
    end;
end;

local function unshade(p105) -- Line: 381
    -- upvalues: u11 (copy)
    local v106 = u11[p105];

    if not v106 then
        return;
    end;

    u11[p105] = nil;

    if v106.image.Parent then
        v106.image.ImageTransparency = v106.base;
    end;
end;

local function shade(p107: any, p108: string?) -- Line: 389
    -- upvalues: TileSprites (copy), u11 (copy)
    local v109 = TileSprites.Get(p107);

    if v109 then
        v109 = v109:FindFirstChild("ImageLabel");
    end;

    if not (v109 and v109:IsA("ImageLabel")) then
        v109 = nil;
    end;

    local v110 = u11[p107];

    if v110 and v110.image ~= v109 then
        local v111 = u11[p107];

        if v111 then
            u11[p107] = nil;

            if v111.image.Parent then
                v111.image.ImageTransparency = v111.base;
                v110 = nil;
            else
                v110 = nil;
            end;
        else
            v110 = nil;
        end;
    end;

    if p108 and v109 then
        if not v110 then
            v110 = {
                image = v109,
                base = v109.ImageTransparency
            };
            u11[p107] = v110;
        end;

        v109.ImageTransparency = 1 - (1 - v110.base) * (p108 == "fade" and 0.3764705882352941 or 0);

        return;
    end;

    local v112 = u11[p107];

    if not v112 then
        return;
    end;

    u11[p107] = nil;

    if v112.image.Parent then
        v112.image.ImageTransparency = v112.base;
    end;
end;

local function shadeMode(p113: userdata) -- Line: 413
    -- upvalues: LocalPlayer (copy)
    return p113:GetAttribute("DisableMusicRender") == true and ((p113:GetAttribute("OwnerUserId") == LocalPlayer.UserId and true or p113:GetAttribute("Access_" .. LocalPlayer.UserId) == true) and "fade" or "hide") or nil;
end;

local function refreshHidden(p114: userdata) -- Line: 418
    -- upvalues: LocalPlayer (copy), u14 (copy), shade (copy), u15 (copy)
    local v115 = p114:GetAttribute("DisableMusicRender") == true and ((p114:GetAttribute("OwnerUserId") == LocalPlayer.UserId and true or p114:GetAttribute("Access_" .. LocalPlayer.UserId) == true) and "fade" or "hide") or nil;

    for i in pairs(u14) do
        shade(i, v115);
    end;

    for i in pairs(u15) do
        shade(i, v115);
    end;
end;

local function addMusicTile(p116) -- Line: 426
    -- upvalues: BACKGROUND (copy), MusicConfig (copy), u14 (copy), FOREGROUND (copy), ItemAtlas (copy), u15 (copy), u6 (ref), u7 (ref), warmNotes (copy), u22 (copy), LocalPlayer (copy), shade (copy)
    local id = p116.id;

    if p116.layer == BACKGROUND then
        if not MusicConfig.IsSheetMusic(id) then
            return;
        end;

        u14[p116] = true;
    else
        if p116.layer ~= FOREGROUND then
            return;
        end;

        local v117;

        if id then
            v117 = ItemAtlas[id];
        else
            v117 = nil;
        end;

        if not v117 or v117.kind ~= MusicConfig.SUPER_MUSIC_KIND then
            return;
        end;

        u15[p116] = true;

        if u6 ~= nil and u6 == u7 then
            local Attribute = p116:GetAttribute("audio_notes");

            if typeof(Attribute) == "string" and Attribute ~= "" then
                local v118 = u22[Attribute];

                if not v118 then
                    v118 = MusicConfig.ParseNotesString(Attribute);
                    u22[Attribute] = v118;
                end;

                warmNotes(v118);
            end;
        end;
    end;

    local v119 = u7;
    local v120 = v119 and v119:GetAttribute("DisableMusicRender") == true and ((v119:GetAttribute("OwnerUserId") == LocalPlayer.UserId and true or v119:GetAttribute("Access_" .. LocalPlayer.UserId) == true) and "fade" or "hide") or nil;

    if v120 then
        shade(p116, v120);
    end;
end;

local function followTiles(p121) -- Line: 451
    -- upvalues: u11 (copy), u14 (copy), u15 (copy), u13 (ref), TileIndex (copy), addMusicTile (copy), u7 (ref), calculateSongEnds (copy), u18 (ref)
    for i in pairs(u11) do
        local v122 = u11[i];

        if v122 then
            u11[i] = nil;

            if v122.image.Parent then
                v122.image.ImageTransparency = v122.base;
            end;
        end;
    end;

    table.clear(u14);
    table.clear(u15);
    u13 = p121;

    if not p121 then
        return;
    end;

    TileIndex.ForEach(function(p123) -- Line: 457
        -- upvalues: addMusicTile (ref)
        if p123.id then
            addMusicTile(p123);
        end;
    end, p121);
    local v124 = u7;

    if v124 and v124.Name == p121.Name then
        calculateSongEnds(v124);
        u18 = 1;
    end;
end;

followTiles(TileIndex.Current());
TileIndex.WorldChanged(function(p125) -- Line: 469
    -- upvalues: followTiles (copy)
    followTiles(p125);
end);
TileIndex.Added(function(p126) -- Line: 472
    -- upvalues: u13 (ref), addMusicTile (copy)
    if p126.id and p126.world == u13 then
        addMusicTile(p126);
    end;
end);
TileIndex.Removed(function(p127) -- Line: 444, Name: dropMusicTile
    -- upvalues: u14 (copy), u15 (copy), u11 (copy)
    u14[p127] = nil;
    u15[p127] = nil;
    u11[p127] = nil;
end);
TileIndex.Changed(function(p128: any, p129: string) -- Line: 477
    -- upvalues: u13 (ref), u15 (copy), warmNotes (copy), u22 (copy), MusicConfig (copy), u11 (copy), u14 (copy), addMusicTile (copy)
    if p128.world ~= u13 then
        return;
    end;

    if p129 == "audio_notes" then
        if u15[p128] then
            local Attribute = p128:GetAttribute("audio_notes");

            if typeof(Attribute) == "string" and Attribute ~= "" then
                local v130 = u22[Attribute];

                if not v130 then
                    v130 = MusicConfig.ParseNotesString(Attribute);
                    u22[Attribute] = v130;
                end;

                warmNotes(v130);
            end;
        end;

        return;
    end;

    if p129 ~= "ItemId" then
        return;
    end;

    local v131 = u11[p128];

    if v131 then
        u11[p128] = nil;

        if v131.image.Parent then
            v131.image.ImageTransparency = v131.base;
        end;
    end;

    u14[p128] = nil;
    u15[p128] = nil;
    u11[p128] = nil;

    if p128.id then
        addMusicTile(p128);
    end;
end);

local function enter(u132: userdata?) -- Line: 490
    -- upvalues: fadeLit (copy), u17 (ref), u12 (copy), u11 (copy), u22 (copy), u7 (ref), u8 (ref), u9 (ref), u10 (ref), u19 (ref), u2 (ref), MusicConfig (copy), BAND_ROWS (copy), u3 (copy), u4 (copy), calculateSongEnds (copy), u18 (ref), refreshHidden (copy), LocalPlayer (copy)
    fadeLit(0, true);

    if u17 then
        u17.Parent = nil;
    end;

    for _, v in ipairs(u12) do
        v:Disconnect();
    end;

    table.clear(u12);

    for i in pairs(u11) do
        local v133 = u11[i];

        if v133 then
            u11[i] = nil;

            if v133.image.Parent then
                v133.image.ImageTransparency = v133.base;
            end;
        end;
    end;

    table.clear(u22);
    u7 = u132;
    u8 = -1;
    u9 = -1;
    u10 = -1;
    local v134 = MusicConfig.StepSeconds(nil);
    u19 = 0;
    u2 = v134;

    for i = 0, BAND_ROWS - 1 do
        u3[i] = 0;
        u4[i] = 0;
        local _ = i;
    end;

    if not u132 then
        return;
    end;

    calculateSongEnds(u132);
    u18 = 1;
    refreshHidden(u132);

    local function visibilityChanged() -- Line: 507
        -- upvalues: refreshHidden (ref), u132 (copy), LocalPlayer (ref), u17 (ref)
        refreshHidden(u132);
        local v135 = u132;

        if (v135:GetAttribute("DisableMusicRender") == true and ((v135:GetAttribute("OwnerUserId") == LocalPlayer.UserId and true or v135:GetAttribute("Access_" .. LocalPlayer.UserId) == true) and "fade" or "hide") or nil) == "hide" and u17 then
            u17.Parent = nil;
        end;
    end;

    for _, v in ipairs({ "DisableMusicRender", "OwnerUserId", "Access_" .. LocalPlayer.UserId }) do
        local AttributeChangedSignal = u132:GetAttributeChangedSignal(v);
        table.insert(u12, AttributeChangedSignal:Connect(visibilityChanged));
    end;
end;

local function preloadSong() -- Line: 521
    -- upvalues: u14 (copy), MinX (copy), u1 (copy), Width (copy), Height (copy), MusicConfig (copy), u15 (copy), u22 (copy), warmNotes (copy)
    local v136 = {};

    for i in pairs(u14) do
        local v137 = i.x - MinX;
        local v138 = u1 - i.y;

        if v137 < 0 or (Width <= v137 or (v138 < 0 or Height <= v138)) then
            v138 = nil;
        end;

        local Attribute = i:GetAttribute("ItemId");
        local v139;

        if v138 and typeof(Attribute) == "number" then
            v139 = MusicConfig.NoteForTileY(Attribute, v138);
        else
            v139 = nil;
        end;

        if v139 then
            table.insert(v136, v139);
        end;
    end;

    for i in pairs(u15) do
        local Attribute = i:GetAttribute("audio_notes");

        if typeof(Attribute) == "string" then
            local l_ipairs = ipairs;
            local v140 = u22[Attribute];

            if not v140 then
                v140 = MusicConfig.ParseNotesString(Attribute);
                u22[Attribute] = v140;
            end;

            for _, v in l_ipairs(v140) do
                table.insert(v136, v);
            end;
        end;
    end;

    warmNotes(v136);
end;

local u141 = 0;
local u142 = 0;

local function reportCost(p143: boolean) -- Line: 542
    -- upvalues: u142 (ref), u141 (ref), PlayerGui (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret < u142 then
        return;
    end;

    u142 = os_clock_ret + 0.5;
    local v144;

    if p143 then
        v144 = math.round(u141 * 10000) / 10;
    else
        v144 = nil;
    end;

    if PlayerGui:GetAttribute("MusicStepMs") ~= v144 then
        PlayerGui:SetAttribute("MusicStepMs", v144);
    end;

    u141 = 0;
end;

RunService.Heartbeat:Connect(function(p145: number) -- Line: 551
    -- upvalues: reportCost (copy), u7 (ref), u8 (ref), WorldNames (copy), LocalPlayer (copy), enter (copy), u17 (ref), u16 (copy), fadeLit (copy), u5 (ref), u11 (copy), refreshHidden (copy), u10 (ref), u6 (ref), preloadSong (copy), u19 (ref), u2 (ref), advanceSong (copy), u18 (ref), MusicConfig (copy), calculateSongEnds (copy), u141 (ref)
    local v146;

    if u7 == nil then
        v146 = false;
    else
        v146 = u8 ~= -1;
    end;

    reportCost(v146);
    local v147 = WorldNames.Folder(LocalPlayer);

    if v147 ~= u7 then
        enter(v147);
    end;

    if not v147 then
        if u17 then
            u17.Parent = nil;
        end;

        return;
    end;

    if next(u16) then
        fadeLit(os.clock(), false);
    end;

    u5 = u5 - p145;

    if u5 <= 0 then
        u5 = 1;

        if v147:GetAttribute("DisableMusicRender") == true and ((v147:GetAttribute("OwnerUserId") == LocalPlayer.UserId or v147:GetAttribute("Access_" .. LocalPlayer.UserId) == true) and "fade" or "hide") or nil or next(u11) then
            refreshHidden(v147);
        end;
    end;

    if v147:GetAttribute("MusicBPM") == nil and true or v147:GetAttribute("DisableMusic") == true then
        u8 = -1;
        u10 = -1;

        if u17 then
            u17.Parent = nil;
        end;

        return;
    end;

    if u8 ~= -1 and u6 ~= v147 then
        u6 = v147;
        preloadSong();
    end;

    u19 = math.min(u19 + p145, 2 * u2);

    if u19 < u2 then
        return;
    end;

    local os_clock_ret = os.clock();
    advanceSong(v147);
    u19 = u19 - u2;
    u18 = u18 - u2;

    if u18 <= 0 then
        u18 = u18 + MusicConfig.RESCAN_SECONDS;
        calculateSongEnds(v147);
    end;

    local v148 = os.clock() - os_clock_ret;
    u141 = math.max(u141, v148);
end);

local function punched(p149: vector) -- Line: 590
    -- upvalues: u7 (ref), audible (copy), TileMath (copy), MinX (copy), u1 (copy), FOREGROUND (copy), TileIndex (copy), soundingRack (copy), playSuperMusic (copy), playNote (copy), light (copy), BACKGROUND (copy), MusicConfig (copy), poolFor (copy)
    if not (u7 and audible()) then
        return;
    end;

    local v150, v151 = TileMath.WorldToGrid(p149);
    local v152 = v150 - MinX;
    local v153 = u1 - v151;
    local v154 = TileIndex.At(FOREGROUND, MinX + v152, u1 - v153);

    if v154 then
        if soundingRack(v154) then
            playSuperMusic(v154, playNote);
            light(v154, 0.2);
        end;

        return;
    end;

    local v155 = TileIndex.At(BACKGROUND, MinX + v152, u1 - v153);
    local v156;

    if v155 then
        v156 = v155:GetAttribute("ItemId");
    else
        v156 = nil;
    end;

    local v157;

    if typeof(v156) == "number" then
        v157 = MusicConfig.NoteForTileY(v156, v153);
    else
        v157 = nil;
    end;

    if v155 and v157 then
        local v158 = poolFor(v157);

        if v158 then
            local v159 = v158.sounds[v158.nextVoice];
            v158.nextVoice = v158.nextVoice % #v158.sounds + 1;

            if v159.IsPlaying then
                v159:Stop();
            end;

            v159.Volume = 0.6;
            v159.TimePosition = 0;
            v159:Play();
        end;

        light(v155, 0.2);
    end;
end;

PunchEffect.OnClientEvent:Connect(function(p160: string, p161: number, p162: number, p163: vector, p164: vector, p165: number?, p166: number?) -- Line: 612
    -- upvalues: WorldNames (copy), LocalPlayer (copy), LocalActions (copy), punched (copy)
    if p160 ~= WorldNames.Current(LocalPlayer) or typeof(p164) ~= "Vector3" then
        return;
    end;

    if p166 == LocalPlayer.UserId and LocalActions.Own("Punch", LocalPlayer.Character, p161) then
        return;
    end;

    local v167 = workspace:GetServerTimeNow() - p161;

    if v167 < -0.1 or v167 > 0.5 then
        return;
    end;

    punched(p164);
end);
LocalActions.Made:Connect(function(p168) -- Line: 621
    -- upvalues: punched (copy)
    if p168.kind == "Punch" then
        punched(p168.target);
    end;
end);