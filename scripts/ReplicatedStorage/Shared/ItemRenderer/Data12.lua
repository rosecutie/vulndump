-- Decompiled with Potassium's decompiler.

return {
    ["albedo.xml"] = {
        sp = {
            body = {
                s = "zz_albedo.png",
                w = 96,
                h = 96
            }
        },
        an = { {
                t = "SequenceAnimation",
                name = "idle",
                sprite = "body",
                loop = true,
                onAction = "IDLE|BUILD|DANCE",
                seq = { {
                        time = 900,
                        frames = { { 0, 0 } }
                    }, {
                        time = 320,
                        frames = { { 1, 0 } }
                    }, {
                        time = 180,
                        frames = { { 2, 0 } }
                    }, {
                        time = 100,
                        frames = { { 3, 0 } }
                    }, {
                        time = 300,
                        frames = { { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "walk",
                sprite = "body",
                time = 440,
                loop = true,
                onAction = "WALK",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "jump",
                sprite = "body",
                onAction = "JUMPSTART|JUMP|JUMPDOUBLE|JUMPTRIPLE",
                frames = { { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "fall",
                sprite = "body",
                time = 400,
                loop = true,
                onAction = "FALL",
                frames = { { 1, 2 }, { 2, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "punch",
                sprite = "body",
                time = 250,
                loop = true,
                onAction = "PUNCH",
                frames = { { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            } },
        sm = { {
                name = "Form",
                states = { "Active", "Normal" },
                tr = { {
                        from = "Active",
                        to = "Normal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "SLEEP"
                                }, {
                                    t = "IsAction",
                                    v = "DIE"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    slot = "FaceItem",
                                    v = 4260
                                }, {
                                    t = "IsWearing",
                                    slot = "FaceItem",
                                    v = 4288
                                } }
                        }
                    }, {
                        from = "Normal",
                        to = "Active",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "SLEEP",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DIE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                }, {
                                    t = "IsWearing",
                                    slot = "FaceItem",
                                    v = 4260,
                                    op = "NotEqual"
                                }, {
                                    t = "IsWearing",
                                    slot = "FaceItem",
                                    v = 4288,
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            HideAvatarOnState = "Form.Active",
            UserNameOffset = 29
        },
        rr = {
            RenderShirt = {
                acts = { {
                        t = "SpriteRender",
                        name = "body",
                        onState = "Form.Active",
                        align = "DOWN_CENTER",
                        scale = { 0.6666666666666666, 0.6666666666666666 },
                        off = { 0, 0.6666666666666666 }
                    } }
            }
        }
    }
};