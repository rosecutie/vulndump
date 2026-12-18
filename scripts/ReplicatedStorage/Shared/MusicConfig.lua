-- Decompiled with Potassium's decompiler.

local u1 = {
    BAND_ROWS = 14,
    DEFAULT_BPM = 100,
    MIN_BPM = 1,
    MAX_BPM = 1000,
    RESCAN_SECONDS = 6,
    MAX_NOTE = 25,
    DRUM_NOTES = 7,
    DEFAULT_VOLUME = 100,
    MAX_NOTES_LENGTH = 19,
    VOLUME_DIVISOR = 100,
    SUPER_MUSIC_KIND = 99,
    EXTRA_TYPE = 56,
    REPEAT_BEGIN = 4640,
    REPEAT_END = 4642,
    TABLE14 = table.freeze({ 24, 22, 20, 18, 17, 15, 13, 12, 10, 8, 6, 5, 3, 1 })
};
local TABLE14 = u1.TABLE14;
local u2 = {
    [414] = {
        family = "bass",
        offset = 0
    },
    [416] = {
        family = "bass",
        offset = 1
    },
    [418] = {
        family = "bass",
        offset = -1
    },
    [420] = {
        family = "piano",
        offset = 0
    },
    [422] = {
        family = "piano",
        offset = 1
    },
    [424] = {
        family = "piano",
        offset = -1
    },
    [426] = {
        family = "drum",
        drum = true
    },
    [4192] = {
        family = "spooky",
        offset = 0
    },
    [4634] = {
        family = "sax",
        offset = 0
    },
    [4636] = {
        family = "sax",
        offset = 1
    },
    [4638] = {
        family = "sax",
        offset = -1
    },
    [5370] = {
        family = "festive",
        offset = 0
    },
    [5726] = {
        family = "flute",
        offset = 0
    },
    [5728] = {
        family = "flute",
        offset = 1
    },
    [5730] = {
        family = "flute",
        offset = -1
    },
    [6030] = {
        family = "spanish_guitar",
        offset = 0
    },
    [6032] = {
        family = "spanish_guitar",
        offset = 1
    },
    [6034] = {
        family = "spanish_guitar",
        offset = -1
    },
    [6808] = {
        family = "violin",
        offset = 0
    },
    [6810] = {
        family = "violin",
        offset = 1
    },
    [6812] = {
        family = "violin",
        offset = -1
    },
    [7218] = {
        family = "lyre",
        offset = 0
    },
    [7220] = {
        family = "lyre",
        offset = 1
    },
    [7222] = {
        family = "lyre",
        offset = -1
    },
    [10528] = {
        family = "electric_guitar",
        offset = 0
    },
    [10530] = {
        family = "electric_guitar",
        offset = 1
    },
    [10532] = {
        family = "electric_guitar",
        offset = -1
    },
    [10828] = {
        family = "mexican_trumpet",
        offset = 0
    },
    [10830] = {
        family = "mexican_trumpet",
        offset = 1
    },
    [10832] = {
        family = "mexican_trumpet",
        offset = -1
    }
};
local u3 = {
    [412] = true,
    [4640] = true,
    [4642] = true
};

for i in pairs(u2) do
    u3[i] = true;
end;

u1.SHEET_IDS = table.freeze(u3);
u1.INSTRUMENTS = table.freeze({
    B = "bass",
    D = "drum",
    E = "electric_guitar",
    F = "flute",
    G = "spanish_guitar",
    L = "lyre",
    P = "piano",
    S = "sax",
    T = "mexican_trumpet",
    V = "violin"
});
local INSTRUMENTS = u1.INSTRUMENTS;
u1.FAMILIES = table.freeze({ "piano", "bass", "sax", "drum", "spooky", "festive", "electric_guitar", "flute", "spanish_guitar", "lyre", "mexican_trumpet", "violin" });

local function clampNote(p4: number) -- Line: 90
    -- upvalues: u1 (copy)
    return math.clamp(p4, 0, u1.MAX_NOTE);
end;

function u1.ClampBpm(p5) -- Line: 94
    -- upvalues: u1 (copy)
    if typeof(p5) ~= "number" or (p5 ~= p5 or p5 == 0) then
        return u1.DEFAULT_BPM;
    end;

    local math_floor_ret = math.floor(p5);

    return math.clamp(math_floor_ret, u1.MIN_BPM, u1.MAX_BPM);
end;

function u1.StepSeconds(p6) -- Line: 100
    -- upvalues: u1 (copy)
    return 15 / u1.ClampBpm(p6);
end;

function u1.IsSheetMusic(p7: number?) -- Line: 106
    -- upvalues: u3 (copy)
    if typeof(p7) == "number" then
        return u3[p7] == true;
    end;

    return false;
end;

function u1.NoteForTileY(p8: number, p9: number) -- Line: 112
    -- upvalues: u2 (copy), u1 (copy), TABLE14 (copy)
    local v10 = u2[p8];

    if not v10 then
        return nil;
    end;

    local v11 = p9 % u1.BAND_ROWS;

    return v10.drum and {
        family = v10.family,
        note = v11 % u1.DRUM_NOTES
    } or {
        family = v10.family,
        note = math.clamp(TABLE14[v11] + (v10.offset or 0), 0, u1.MAX_NOTE)
    };
end;

local function letterValue(p12: number) -- Line: 122
    if p12 >= 97 and p12 <= 103 then
        local v13 = 112 - p12;

        if v13 > 13 then
            return 105 - p12;
        end;

        return v13;
    end;

    if p12 < 65 or p12 > 71 then
        return nil;
    end;

    local v14 = 73 - p12;

    if v14 > 6 then
        return 66 - p12;
    end;

    return v14;
end;

function u1.ParseNotesString(p15: string) -- Line: 137
    -- upvalues: INSTRUMENTS (copy), u1 (copy), TABLE14 (copy)
    local v16 = #p15;
    local v17 = 1;
    local v18 = {};

    while v17 <= v16 do
        local string_sub_ret = string.sub(p15, v17, v17);
        local v19 = INSTRUMENTS[string_sub_ret];

        if v19 then
            if v16 < v17 + 1 then
                break;
            end;

            local string_byte_ret = string.byte(p15, v17 + 1);
            local v20;

            if string_byte_ret >= 97 and string_byte_ret <= 103 then
                v20 = 112 - string_byte_ret;

                if v20 > 13 then
                    v20 = 105 - string_byte_ret;
                end;
            elseif string_byte_ret >= 65 and string_byte_ret <= 71 then
                v20 = 73 - string_byte_ret;

                if v20 > 6 then
                    v20 = 66 - string_byte_ret;
                end;
            else
                v20 = nil;
            end;

            if not v20 then
                break;
            end;

            local v21 = v17 + 2 > v16 and 0 or string.byte(p15, v17 + 2);
            local v22 = v21 == 35 and 1 or (v21 == 98 and -1 or 0);
            local v23 = v20 % u1.BAND_ROWS;
            local v24;

            if v19 == "drum" then
                v24 = (v23 + v22) % u1.DRUM_NOTES;
            else
                v24 = math.clamp(TABLE14[v23] + v22, 0, u1.MAX_NOTE);
            end;

            table.insert(v18, {
                family = v19,
                note = v24
            });
            v17 = v17 + 3;
        else
            if string_sub_ret ~= " " then
                break;
            end;

            v17 = v17 + 1;
        end;
    end;

    return v18;
end;

function u1.Volume(p25: number) -- Line: 163
    -- upvalues: u1 (copy)
    return math.clamp(p25 / u1.VOLUME_DIVISOR, 0, 1);
end;

function u1.SanitizeNotes(p26: string) -- Line: 168
    -- upvalues: u1 (copy)
    local string_gsub_ret = string.gsub(string.gsub(p26, "`.?", ""), "[%c\128-\255]", "");

    return string.sub(string_gsub_ret, 1, u1.MAX_NOTES_LENGTH);
end;

function u1.FileName(p27: table) -- Line: 173
    return `audio/notes/{p27.family}_{p27.note}`;
end;

function u1.selfTest() -- Line: 177
    -- upvalues: u1 (copy), TABLE14 (copy)
    local function same(p28: table, p29: table) -- Line: 178
        -- upvalues: u1 (ref)
        local v30 = `expected {#p29} notes, got {#p28}`;
        assert(#p28 == #p29, v30);

        for i, v in ipairs(p29) do
            local v31 = u1.FileName(p28[i]);
            local v32 = `note {i}: expected {v}, got {v31}`;
            assert(v31 == v, v32);
        end;
    end;

    local v33;

    if TABLE14[0] == 24 and TABLE14[7] == 12 then
        v33 = TABLE14[13] == 1;
    else
        v33 = false;
    end;

    assert(v33, "table14");
    local v34;

    if u1.StepSeconds(100) == 0.15 then
        v34 = u1.StepSeconds(nil) == 0.15;
    else
        v34 = false;
    end;

    assert(v34, "default step");
    local v35;

    if u1.StepSeconds(5000) == 0.015 then
        v35 = u1.StepSeconds(-3) == 15;
    else
        v35 = false;
    end;

    assert(v35, "bpm clamp");

    local function tileNote(p36: number, p37: number) -- Line: 188
        -- upvalues: u1 (ref)
        local v38 = u1.NoteForTileY(p36, p37);

        if v38 then
            return u1.FileName(v38);
        end;

        return nil;
    end;

    local v39 = u1.NoteForTileY(420, 0);
    local v40;

    if v39 then
        v40 = u1.FileName(v39);
    else
        v40 = nil;
    end;

    assert(v40 == "audio/notes/piano_24", "piano top row");
    local v41 = u1.NoteForTileY(422, 0);
    local v42;

    if v41 then
        v42 = u1.FileName(v41);
    else
        v42 = nil;
    end;

    assert(v42 == "audio/notes/piano_25", "sharp piano");
    local v43 = u1.NoteForTileY(424, 13);
    local v44;

    if v43 then
        v44 = u1.FileName(v43);
    else
        v44 = nil;
    end;

    assert(v44 == "audio/notes/piano_0", "flat piano bottom row");
    local v45 = u1.NoteForTileY(414, 22);
    local v46;

    if v45 then
        v46 = u1.FileName(v45);
    else
        v46 = nil;
    end;

    assert(v46 == "audio/notes/bass_10", "bass second band");
    local v47 = false;
    local v48 = u1.NoteForTileY(426, 10);
    local v49;

    if v48 then
        v49 = u1.FileName(v48);
    else
        v49 = nil;
    end;

    if v49 == "audio/notes/drum_3" then
        local v50 = u1.NoteForTileY(426, 13);
        local v51;

        if v50 then
            v51 = u1.FileName(v50);
        else
            v51 = nil;
        end;

        v47 = v51 == "audio/notes/drum_6";
    end;

    assert(v47, "drums wrap");
    local v52 = u1.NoteForTileY(4192, 5);
    local v53;

    if v52 then
        v53 = u1.FileName(v52);
    else
        v53 = nil;
    end;

    assert(v53 == "audio/notes/spooky_15", "spooky");
    local v54 = u1.NoteForTileY(4638, 0);
    local v55;

    if v54 then
        v55 = u1.FileName(v54);
    else
        v55 = nil;
    end;

    assert(v55 == "audio/notes/sax_23", "flat sax");
    local v56 = u1.NoteForTileY(5370, 5);
    local v57;

    if v56 then
        v57 = u1.FileName(v56);
    else
        v57 = nil;
    end;

    assert(v57 == "audio/notes/festive_15", "winterfest");
    local v58 = false;
    local v59 = u1.NoteForTileY(5726, 0);
    local v60;

    if v59 then
        v60 = u1.FileName(v59);
    else
        v60 = nil;
    end;

    if v60 == "audio/notes/flute_24" then
        v58 = false;
        local v61 = u1.NoteForTileY(5728, 0);
        local v62;

        if v61 then
            v62 = u1.FileName(v61);
        else
            v62 = nil;
        end;

        if v62 == "audio/notes/flute_25" then
            local v63 = u1.NoteForTileY(5730, 13);
            local v64;

            if v63 then
                v64 = u1.FileName(v63);
            else
                v64 = nil;
            end;

            v58 = v64 == "audio/notes/flute_0";
        end;
    end;

    assert(v58, "flute");
    local v65 = false;
    local v66 = u1.NoteForTileY(6030, 0);
    local v67;

    if v66 then
        v67 = u1.FileName(v66);
    else
        v67 = nil;
    end;

    if v67 == "audio/notes/spanish_guitar_24" then
        v65 = false;
        local v68 = u1.NoteForTileY(6032, 0);
        local v69;

        if v68 then
            v69 = u1.FileName(v68);
        else
            v69 = nil;
        end;

        if v69 == "audio/notes/spanish_guitar_25" then
            local v70 = u1.NoteForTileY(6034, 13);
            local v71;

            if v70 then
                v71 = u1.FileName(v70);
            else
                v71 = nil;
            end;

            v65 = v71 == "audio/notes/spanish_guitar_0";
        end;
    end;

    assert(v65, "spanish guitar");
    local v72 = false;
    local v73 = u1.NoteForTileY(6808, 7);
    local v74;

    if v73 then
        v74 = u1.FileName(v73);
    else
        v74 = nil;
    end;

    if v74 == "audio/notes/violin_12" then
        v72 = false;
        local v75 = u1.NoteForTileY(6810, 7);
        local v76;

        if v75 then
            v76 = u1.FileName(v75);
        else
            v76 = nil;
        end;

        if v76 == "audio/notes/violin_13" then
            local v77 = u1.NoteForTileY(6812, 7);
            local v78;

            if v77 then
                v78 = u1.FileName(v77);
            else
                v78 = nil;
            end;

            v72 = v78 == "audio/notes/violin_11";
        end;
    end;

    assert(v72, "violin");
    local v79 = false;
    local v80 = u1.NoteForTileY(7218, 0);
    local v81;

    if v80 then
        v81 = u1.FileName(v80);
    else
        v81 = nil;
    end;

    if v81 == "audio/notes/lyre_24" then
        v79 = false;
        local v82 = u1.NoteForTileY(7220, 0);
        local v83;

        if v82 then
            v83 = u1.FileName(v82);
        else
            v83 = nil;
        end;

        if v83 == "audio/notes/lyre_25" then
            local v84 = u1.NoteForTileY(7222, 0);
            local v85;

            if v84 then
                v85 = u1.FileName(v84);
            else
                v85 = nil;
            end;

            v79 = v85 == "audio/notes/lyre_23";
        end;
    end;

    assert(v79, "lyre");
    local v86 = false;
    local v87 = u1.NoteForTileY(10528, 0);
    local v88;

    if v87 then
        v88 = u1.FileName(v87);
    else
        v88 = nil;
    end;

    if v88 == "audio/notes/electric_guitar_24" then
        v86 = false;
        local v89 = u1.NoteForTileY(10530, 0);
        local v90;

        if v89 then
            v90 = u1.FileName(v89);
        else
            v90 = nil;
        end;

        if v90 == "audio/notes/electric_guitar_25" then
            local v91 = u1.NoteForTileY(10532, 13);
            local v92;

            if v91 then
                v92 = u1.FileName(v91);
            else
                v92 = nil;
            end;

            v86 = v92 == "audio/notes/electric_guitar_0";
        end;
    end;

    assert(v86, "electric guitar");
    local v93 = false;
    local v94 = u1.NoteForTileY(10828, 13);
    local v95;

    if v94 then
        v95 = u1.FileName(v94);
    else
        v95 = nil;
    end;

    if v95 == "audio/notes/mexican_trumpet_1" then
        v93 = false;
        local v96 = u1.NoteForTileY(10830, 13);
        local v97;

        if v96 then
            v97 = u1.FileName(v96);
        else
            v97 = nil;
        end;

        if v97 == "audio/notes/mexican_trumpet_2" then
            local v98 = u1.NoteForTileY(10832, 13);
            local v99;

            if v98 then
                v99 = u1.FileName(v98);
            else
                v99 = nil;
            end;

            v93 = v99 == "audio/notes/mexican_trumpet_0";
        end;
    end;

    assert(v93, "mexican trumpet");
    local v100 = false;
    local v101 = u1.NoteForTileY(412, 0);
    local v102;

    if v101 then
        v102 = u1.FileName(v101);
    else
        v102 = nil;
    end;

    if v102 == nil then
        v100 = false;
        local v103 = u1.NoteForTileY(4640, 0);
        local v104;

        if v103 then
            v104 = u1.FileName(v103);
        else
            v104 = nil;
        end;

        if v104 == nil then
            local v105 = u1.NoteForTileY(4642, 3);
            local v106;

            if v105 then
                v106 = u1.FileName(v105);
            else
                v106 = nil;
            end;

            v100 = v106 == nil;
        end;
    end;

    assert(v100, "silent sheets");
    local v107 = u1.IsSheetMusic(4636) and u1.IsSheetMusic(412) and (u1.IsSheetMusic(6030) and u1.IsSheetMusic(10528)) and u1.IsSheetMusic(5370);
    assert(v107, "bounds ids");
    local v108 = not (u1.IsSheetMusic(427) or (u1.IsSheetMusic(413) or u1.IsSheetMusic(6031))) and not u1.IsSheetMusic(10529);
    assert(v108, "seeds excluded");
    same(u1.ParseNotesString("SaB#Df"), { "audio/notes/sax_10" });
    same(u1.ParseNotesString("Pa-BB#Df-"), { "audio/notes/piano_10", "audio/notes/bass_25", "audio/notes/drum_3" });
    same(u1.ParseNotesString(" PC  Db Sgb"), { "audio/notes/piano_13", "audio/notes/drum_0", "audio/notes/sax_7" });
    same(u1.ParseNotesString("DBbDf#"), { "audio/notes/drum_6", "audio/notes/drum_4" });
    same(u1.ParseNotesString("Pa"), { "audio/notes/piano_10" });
    same(u1.ParseNotesString("PC-PE-PG"), { "audio/notes/piano_13", "audio/notes/piano_17", "audio/notes/piano_20" });
    same(u1.ParseNotesString("P"), {});
    same(u1.ParseNotesString("Va- Vf- "), { "audio/notes/violin_10", "audio/notes/violin_6" });
    same(u1.ParseNotesString("Gg- Ld- Fe- EC# TBb"), { "audio/notes/spanish_guitar_8", "audio/notes/lyre_3", "audio/notes/flute_5", "audio/notes/electric_guitar_14", "audio/notes/mexican_trumpet_23" });
    same(u1.ParseNotesString("Pa-x"), { "audio/notes/piano_10" });
    same(u1.ParseNotesString("PBb"), { "audio/notes/piano_23" });
    local v109;

    if u1.Volume(100) == 1 and u1.Volume(50) == 0.5 then
        v109 = u1.Volume(0) == 0;
    else
        v109 = false;
    end;

    assert(v109, "volume");
    local v110 = u1.SanitizeNotes("`4Pa-\nBB#Df-Pa-Pa-Pa-Pa-") == "Pa-BB#Df-Pa-Pa-Pa-P";
    assert(v110, "sanitize");

    return true;
end;

return table.freeze(u1);