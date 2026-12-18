-- Decompiled with Potassium's decompiler.

return {
    ["royalridingrobot.xml"] = {
        sp = {
            s_strap = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 9
            },
            s_robot = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 10
            },
            s_robotPunch = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 11
            },
            s_line = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 21
            },
            s_jumpSmoke = {
                s = "mi_minbot.png",
                w = 64,
                h = 64,
                fx = 3,
                fy = 0
            },
            s_jumpFlame = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 21
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_robot_idle",
                sprite = "s_robot",
                time = 2600,
                loop = true,
                onState = "Movement.Idle",
                frames = { { 0, 10 }, { 1, 10 }, { 2, 10 }, { 3, 10 }, { 4, 10 }, { 5, 10 }, { 6, 10 }, { 7, 10 }, { 8, 10 }, { 9, 10 }, { 10, 10 }, { 11, 10 }, { 12, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robot_move",
                sprite = "s_robot",
                time = 400,
                loop = true,
                onState = "Movement.Move",
                frames = { { 0, 11 }, { 1, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robot_jump",
                sprite = "s_robot",
                time = 400,
                loop = true,
                onState = "Movement.Jump",
                frames = { { 2, 11 }, { 3, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robot_fall",
                sprite = "s_robot",
                time = 400,
                loop = true,
                onState = "Movement.Fall",
                frames = { { 4, 11 }, { 5, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robot_slowFall",
                sprite = "s_robot",
                time = 400,
                loop = true,
                onState = "Movement.SlowFall",
                frames = { { 6, 11 }, { 7, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robotPunch",
                sprite = "s_robotPunch",
                time = 400,
                loop = true,
                onState = "Punch.Yes",
                frames = { { 8, 11 }, { 9, 11 } }
            }
        },
        sm = {
            {
                name = "Movement",
                states = { "Idle", "Move", "Jump", "Fall", "SlowFall" },
                tr = {
                    {
                        from = "Fall|Move|SlowFall",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|SlowFall",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|SlowFall",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|SlowFall",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsHoldingJumpKey",
                                    v = false
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Fall",
                        to = "SlowFall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsHoldingJumpKey",
                                    v = true
                                } }
                        }
                    }
                }
            },
            {
                name = "Punch",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            },
            {
                name = "Facing",
                states = { "Left", "Right" },
                tr = { {
                        from = "Right",
                        to = "Left",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Left",
                        to = "Right",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            }
        },
        opt = {
            IgnorePunchTypeCheck = true,
            IgnorePunchTypeDamagedTileCheck = true,
            IgnoreDamagedTileForPunchPos = true
        },
        var = {
            FacingOffset = { 0, 0 }
        },
        ps = {
            ps_jumpSmokeL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -18, 16 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpSmoke"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.2, 0.1 }
                        }, {
                            k = "Increment",
                            n = "initialScale"
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.3, 0.2 }
                        }, {
                            k = "Increment",
                            n = "finalScale"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -30 }
                        }, {
                            k = "Increment",
                            n = "worldPos"
                        } }
                }
            },
            ps_jumpSmokeR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 16 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpSmoke"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.2, 0.1 }
                        }, {
                            k = "Increment",
                            n = "initialScale"
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.3, 0.2 }
                        }, {
                            k = "Increment",
                            n = "finalScale"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -30 }
                        }, {
                            k = "Increment",
                            n = "worldPos"
                        } }
                }
            },
            ps_jumpFlameR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -5.5 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.1,
                            max = 0.2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpFlame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.9 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.8, 0.9 },
                            max = { 0.9, 1.1 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "FacingOffset"
                        } }
                }
            },
            ps_jumpFlameL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -16.5, -5.5 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.1,
                            max = 0.2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpFlame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.9 }, { 0.5, 0.75 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.8, 0.9 },
                            max = { 0.9, 1.1 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "FacingOffset"
                        } }
                }
            },
            ps_fallFlameR = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -5.5 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.15
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpFlame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.5, 0.7 },
                            max = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "FacingOffset"
                        } }
                }
            },
            ps_fallFlameL = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -16.5, -5.5 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.15
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_jumpFlame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.5, 0.7 },
                            max = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "FacingOffset"
                        } }
                }
            }
        },
        rr = {
            RenderFrontpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "Translate",
                        v = { 1, -32, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.No",
                        name = "s_robot",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.Yes",
                        name = "s_robotPunch",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "Group",
                        onState = "Punch.Yes",
                        acts = { {
                                t = "Translate",
                                v = { -12, -5, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_line",
                                alignL = "LEFT_CENTER",
                                alignR = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                stretch = true,
                                flip = { 1, 0 }
                            } }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ArithmethicOperation",
                        onState = "Facing.Left",
                        lhs = "FacingOffset",
                        rhs = "-2,0",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        onState = "Facing.Right",
                        lhs = "FacingOffset",
                        rhs = "0,0",
                        op = "Set"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpSmokeL"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpSmokeR"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpFlameL"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "ps_jumpFlameR"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Movement.SlowFall",
                        name = "ps_fallFlameL"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Movement.SlowFall",
                        name = "ps_fallFlameR"
                    } }
            }
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            RenderDefaultCracks = true,
            EndFrame = { 27, 21 },
            Offset = { 0, -22 }
        }
    },
    ["royalriffstorm.xml"] = {
        sp = {
            s_guitarIdle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 2
            },
            s_guitarPunch = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 5,
                fy = 7
            },
            s_guitarPunchGlow = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 6,
                fy = 7
            },
            s_strap = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 1
            },
            s_shards = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 4
            },
            s_mist = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 3
            },
            s_mistFinish = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 3
            },
            s_ember = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 4
            },
            s_note = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 28
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "a_guitarPunchGlow",
                sprite = "s_guitarPunchGlow",
                time = 1000,
                onState = "Action.Punch|Action.Dance",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_strapIdle",
                sprite = "s_strap",
                time = 100,
                loop = true,
                onState = "Action.None",
                frames = { { 19, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_strapPunch",
                sprite = "s_strap",
                time = 100,
                loop = true,
                onState = "Action.Punch",
                frames = { { 20, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_strapDance",
                sprite = "s_strap",
                time = 100,
                loop = true,
                onState = "Action.Dance",
                frames = { { 21, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_mist",
                sprite = "s_mist",
                frames = { { 15, 3 }, { 16, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ember",
                sprite = "s_ember",
                frames = { { 11, 4 }, { 12, 4 } }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_footExtend",
                time = 500,
                loop = true,
                onState = "Action.Dance",
                curves = { {
                        name = "footOffset",
                        kf = { { 0, -2 }, { 0.5, 1 }, { 1, -2 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_note",
                sprite = "s_note",
                frames = { { 11, 28 }, { 12, 28 } }
            }
        },
        sm = { {
                name = "Action",
                states = { "None", "Punch", "Dance" },
                tr = { {
                        from = "Punch|Dance",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE_FLOSS",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None|Dance",
                        to = "Punch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                }, {
                                    t = "IsAction",
                                    v = "DANCE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE_FLOSS",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None|Punch",
                        to = "Dance",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                }, {
                                    t = "SubCondition",
                                    sub = {
                                        mode = "or",
                                        list = { {
                                                t = "IsAction",
                                                v = "DANCE"
                                            }, {
                                                t = "IsAction",
                                                v = "DANCE_FLOSS"
                                            } }
                                    }
                                } }
                        }
                    } }
            } },
        opt = {
            DefaultRenderMannequinHandItem = false,
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = true,
            PunchSoundOverride = "HAND",
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            RenderFrontArmInTheFront = true,
            IncludeAllActions = true,
            IsFacingChangeDisabled = false,
            PlayDefaultPunchAudio = false
        },
        var = {
            ["item.Rotation"] = 340,
            footOffset = 0,
            rotation = 340,
            facingVariable = { 1, 1, 1 }
        },
        ps = {
            ps_note = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Dance",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_note"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2.5
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, 0 },
                            max = { 16, 0 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -60 },
                            max = { 0, -30 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -60,
                            max = 60
                        } }
                }
            },
            ps_PunchFire = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Punch",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 15, -6 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.001,
                            max = 0.005
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_shards"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.8, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 0.3 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -12, -8 },
                            max = { 12, 8 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.7,
                            offset = "targetPosOffset"
                        } }
                }
            },
            ps_punchEmber = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Punch",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -6 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ember"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, -20 },
                            max = { 20, -30 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -5, -5 },
                            max = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
                        } }
                }
            },
            ps_onHitEmber = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ember"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 10,
                            rMax = 25,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
                        } }
                }
            },
            ps_onDestroyEmber = {
                updateStage = "OnDestroyedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 10
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ember"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 10,
                            rMax = 25,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "rotation",
                        rhs = "item.Rotation",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "rotation",
                        rhs = "facingVariable.x",
                        op = "Multiply"
                    }, {
                        t = "Group",
                        onState = "Action.Dance",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "FootPosition",
                                sets = {
                                    foot1y = "footOffset",
                                    foot2y = "footOffset"
                                }
                            }, {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    armAngle = -90
                                }
                            }, {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    pulseArmScale = 20,
                                    pulseArmRate = 100,
                                    armAngle = -40
                                }
                            }, {
                                t = "AvatarTransform",
                                cls = "Face",
                                sets = {
                                    face = "MAD"
                                }
                            }, {
                                t = "MusicSource",
                                MusicFile = "audio/mp3/death_metal_radio.mp3"
                            } }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 1500,
                            isAdditive = true
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 0
                        }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "Group",
                        onState = "Action.Dance",
                        acts = { {
                                t = "Rotate",
                                v = "rotation",
                                force = true
                            }, {
                                t = "SpriteRender",
                                name = "s_guitarPunchGlow",
                                blend = "ADDITIVE",
                                shadow = false,
                                off = { 6, 8 }
                            }, {
                                t = "SpriteRender",
                                name = "s_guitarPunch",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { 6, 8 }
                            } }
                    }, {
                        t = "Group",
                        onState = "Action.Punch",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_guitarPunchGlow",
                                blend = "ADDITIVE",
                                shadow = false,
                                useFixRot = true,
                                fixRot = 0,
                                off = { 4, 8 }
                            }, {
                                t = "SpriteRender",
                                name = "s_guitarPunch",
                                blend = "PREMULTIPLIED_ALPHA",
                                useFixRot = true,
                                fixRot = 0,
                                off = { 4, 8 }
                            } }
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
                        align = "DOWN_CENTER",
                        useFixRot = true,
                        fixRot = 0,
                        off = { 1, 0 }
                    } }
            },
            RenderBehind = {
                val = "playerCenter",
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_STAR_FIGHTER_REBEL_RAIDER",
                                    slot = "SHOES"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_STAR_FIGHTER_IMPERIAL_ENFORCER",
                                    slot = "SHOES"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Action.None",
                        name = "s_guitarIdle",
                        useFixRot = true,
                        fixRot = 0,
                        off = { 0, -16 }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsZombified",
                                            v = false
                                        } }
                                }
                            }, {
                                t = "SpriteRender",
                                onState = "Action.None",
                                name = "s_guitarIdle",
                                useFixRot = true,
                                fixRot = 0,
                                off = { 0, -16 },
                                tint = { 111, 217, 45, 255 }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsSitting",
                                            v = false,
                                            ItemID = "ITEM_ID_THEATER_SEAT"
                                        } }
                                }
                            }, {
                                t = "SpriteRender",
                                onState = "Action.None",
                                name = "s_guitarIdle",
                                useFixRot = true,
                                fixRot = 0,
                                off = { 0, -16 },
                                tint = { 0, 0, 0, 255 }
                            } }
                    }
                }
            }
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            RenderDefaultCracks = false,
            EndFrame = { 19, 4 }
        }
    },
    ["royalshiftcruiser.xml"] = {
        sp = {
            s_cartFront = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
            },
            s_cartBack = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 3
            },
            trailOnAir = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 0
            },
            trailinWater = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_cartFrontIdle",
                sprite = "s_cartFront",
                time = 100,
                loop = true,
                onState = "Motion.OnGroundIdle",
                frames = { { 0, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartNackIdle",
                sprite = "s_cartBack",
                time = 100,
                loop = true,
                onState = "Motion.OnGroundIdle",
                frames = { { 0, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartFrontMove",
                sprite = "s_cartFront",
                time = 100,
                loop = true,
                onState = "Motion.OnGroundMove",
                frames = { { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartBackMove",
                sprite = "s_cartBack",
                time = 100,
                loop = true,
                onState = "Motion.OnGroundMove",
                frames = { { 0, 3 }, { 1, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartFrontSwim",
                sprite = "s_cartFront",
                time = 100,
                loop = true,
                onState = "Motion.OnWater",
                frames = { { 4, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartBackSwim",
                sprite = "s_cartBack",
                time = 100,
                loop = true,
                onState = "Motion.OnWater",
                frames = { { 4, 3 }, { 5, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartFrontAir",
                sprite = "s_cartFront",
                time = 100,
                loop = true,
                onState = "Motion.OnAir",
                frames = { { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartBackAir",
                sprite = "s_cartBack",
                time = 100,
                loop = true,
                onState = "Motion.OnAir",
                frames = { { 2, 3 }, { 3, 3 } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "OnGroundIdle", "OnGroundMove", "OnAir", "OnWater" },
                tr = { {
                        from = "OnGroundMove|OnAir|OnWater",
                        to = "OnGroundIdle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "underWater"
                                } }
                        }
                    }, {
                        from = "OnGroundIdle|OnAir|OnWater",
                        to = "OnGroundMove",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "GreaterOrEqual",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "underWater"
                                } }
                        }
                    }, {
                        from = "OnGroundIdle|OnWater|OnGroundMove",
                        to = "OnAir",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "underWater"
                                } }
                        }
                    }, {
                        from = "OnGroundIdle|OnGroundMove|OnAir",
                        to = "OnWater",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "underWater"
                                } }
                        }
                    } }
            },
            {
                name = "MovementDir",
                states = { "None", "Horizontal" },
                tr = { {
                        from = "Horizontal",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "underWater"
                                } }
                        }
                    }, {
                        from = "None",
                        to = "Horizontal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "GreaterOrEqual",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "underWater"
                                } }
                        }
                    } }
            }
        },
        opt = {
            PlayDefaultPunchAudio = true,
            ClothingOffsetFromShoes = -3,
            UserNameOffset = 3,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsToRenderPants = false,
            IsRidingBird = true,
            IsRv = true,
            IsVehicle = true,
            IsCar = true,
            IsSurfboard = true
        },
        ps = {
            ps_trailFlash = {
                updateStage = "AddClothingParticles",
                updateState = "MovementDir.Horizontal",
                renderStage = "RenderShoes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -23, 2 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trailOnAir"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 0.75 }, { 1, 1.25, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                }
            },
            ps_trailBubbles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -29, -2 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trailinWater"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.25, 0.25 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -25, -25 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, -6 },
                            max = { 0, 6 }
                        } }
                }
            }
        },
        rr = {
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_trailBubbles"
                    }, {
                        t = "SpriteRender",
                        name = "s_cartBack",
                        align = "DOWN_CENTER",
                        off = { 2.75, 30 }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_cartFront",
                        align = "DOWN_CENTER",
                        shadow = false,
                        off = { 2.75, 6 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.OnWater",
                        name = "ps_trailBubbles"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            }
        }
    },
    ["royalstormcrown.xml"] = {
        sp = {
            dirtSprite1 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 19
            },
            dirtSprite2 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 19
            },
            dirtSprite3 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 19
            },
            s_crown = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 0
            },
            s_hatWind = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 13
            },
            s_lightning = {
                s = "particles6.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 7
            },
            s_lightning2 = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 2
            },
            s_frontWind = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 11
            },
            s_backWind = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 12
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "dirt1",
                sprite = "dirtSprite1",
                time = 100,
                frames = { { 0, 19 }, { 0, 20 }, { 0, 21 }, { 0, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "dirt2",
                sprite = "dirtSprite2",
                time = 125,
                frames = { { 1, 19 }, { 1, 20 }, { 1, 21 }, { 1, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "dirt3",
                sprite = "dirtSprite3",
                time = 150,
                frames = { { 2, 19 }, { 2, 20 }, { 2, 21 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_hatWind",
                sprite = "s_hatWind",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 0, 13 }, { 1, 13 }, { 2, 13 }, { 3, 13 }, { 4, 13 }, { 5, 13 }, { 6, 13 }, { 7, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_lightning",
                sprite = "s_lightning",
                time = 900,
                loop = true,
                auto = true,
                frames = { { 4, 7 }, { 5, 7 }, { 6, 7 }, { 7, 7 }, { 8, 7 }, { 9, 7 }, { 10, 7 }, { 11, 7 }, { 12, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_lightning2",
                sprite = "s_lightning2",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 12, 2 }, { 13, 2 }, { 14, 2 }, { 15, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontWind",
                sprite = "s_frontWind",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 0, 11 }, { 1, 11 }, { 2, 11 }, { 3, 11 }, { 4, 11 }, { 5, 11 }, { 6, 11 }, { 7, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_backWind",
                sprite = "s_backWind",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 7, 11 }, { 6, 11 }, { 5, 11 }, { 4, 11 }, { 3, 11 }, { 2, 11 }, { 1, 11 }, { 0, 11 } }
            }
        },
        opt = {
            UserNameOffset = 25
        },
        ps = {
            dirtOrbit1 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            maxScale = 1,
                            hasOrbit = true,
                            hOrbitPeriod = -1000,
                            hAmplitude = 20,
                            hTimeOffset = 0,
                            vAmplitude = 4,
                            vOrbitPeriod = 1000,
                            vTimeOffset = 0,
                            minScale = 0.3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "dirtSprite1"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        } }
                }
            },
            dirtOrbit2 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -23 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.0625
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            maxScale = 1,
                            hasOrbit = true,
                            hOrbitPeriod = -1250,
                            hAmplitude = 26,
                            hTimeOffset = -500,
                            vAmplitude = -3,
                            vOrbitPeriod = 1250,
                            vTimeOffset = -500,
                            minScale = 0.3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "dirtSprite2"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.125
                        } }
                }
            },
            dirtOrbit3 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -36 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.075
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            maxScale = 1,
                            hasOrbit = true,
                            hOrbitPeriod = -1500,
                            hAmplitude = 30,
                            hTimeOffset = -1000,
                            vAmplitude = 7,
                            vOrbitPeriod = 1500,
                            vTimeOffset = -1000,
                            minScale = 0.3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "dirtSprite3"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = {}
            },
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_PORTRAIT"
                                } }
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 1, 0 }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_backWind",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, 10 },
                        tint = { 255, 255, 255, 180 }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "dirtOrbit1"
                    }, {
                        t = "ParticleSystemRender",
                        name = "dirtOrbit2"
                    }, {
                        t = "ParticleSystemRender",
                        name = "dirtOrbit3"
                    }, {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_frontWind",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, 10 },
                        tint = { 255, 255, 255, 120 }
                    } }
            },
            RenderHat = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "ContextUpdate",
                                type = "SetFlip",
                                sets = {
                                    flip = { 1, 0 }
                                }
                            }, {
                                t = "SpriteRender",
                                name = "s_backWind",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -35 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                name = "s_lightning2",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -34 },
                                scale = { 0.8, 0.8 }
                            }, {
                                t = "ContextUpdate",
                                type = "SetFlip",
                                sets = {
                                    flip = { 0, 0 }
                                }
                            }, {
                                t = "SpriteRender",
                                name = "s_frontWind",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -35 },
                                scale = { 0.5, 0.5 },
                                tint = { 255, 255, 255, 255 }
                            }, {
                                t = "SpriteRender",
                                name = "s_lightning",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -32 }
                            } }
                    }, {
                        t = "SpriteRender",
                        name = "s_crown",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -16 }
                    } }
            }
        }
    },
    ["royalwingsofvirtue.xml"] = {
        sp = {
            s_wing = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 0
            },
            s_smoke = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 3
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_smoke",
                sprite = "s_smoke",
                time = 1400,
                loop = true,
                auto = true,
                frames = { { 10, 3 }, { 11, 3 }, { 12, 3 }, { 13, 3 }, { 14, 3 }, { 15, 3 }, { 10, 5 }, { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 }, { 10, 7 }, { 11, 7 } }
            } },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_smoke",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_smoke",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        flip = { 1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wing",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wing",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { 0, -16 },
                        flip = { 1, 0 }
                    } }
            }
        }
    },
    ["ruanmei.xml"] = {
        sp = {
            s_body = {
                s = "ruanmei_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_instrument = {
                s = "firefly_particle.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 2
            },
            s_flower = {
                s = "ruanmei_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_body",
                time = 800,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_body",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Punch",
                sprite = "s_body",
                time = 350,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "a_float",
                sprite = "s_body",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 3500,
                        scale = 2
                    } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Jump|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true
        },
        ps = {
            instrument_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_instrument"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.45
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.7, 0.7 }, { 0.5, 1.2, 1.2 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            },
            flower_ambient = {
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -25, -20 },
                            max = { 25, -35 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.3,
                            max = 0.5
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_flower"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.95, 1 }
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.8, 0.8 }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 2.5,
                            max = 3.5
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -8, -25 },
                            max = { 8, -35 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -90,
                            max = 90
                        } }
                }
            },
            flower_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.08,
                            max = 0.12
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -15, -10 },
                            max = { 15, -25 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_flower"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 1.2,
                            max = 1.8
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.9 }, { 0.6, 0.7 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.3, 0.3 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.9, 0.95 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -5, 8 },
                            max = { 5, 15 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        } }
                }
            },
            flower_burst = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 5
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_flower"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 1,
                            max = 1.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.7, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.6, 0.6 },
                            max = { 0.8, 0.8 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.3, 0.3 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.95, 1 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -40, -40 },
                            max = { 40, -60 }
                        }, {
                            k = "Set",
                            n = "acceleration",
                            v = { 0, 80 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -360,
                            max = 360
                        } }
                }
            },
            elegant_aura = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -28 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 2
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_flower"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.9, 0.85, 1 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 2, 2 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.2 }, { 0.5, 0.35 }, { 1, 0.1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 4
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 20
                        } }
                }
            }
        },
        rr = {
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_body",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "HAPPY"
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "instrument_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "flower_burst"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "flower_ambient"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "elegant_aura"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "WALK|JUMP|FALL|JUMPDOUBLE",
                        name = "flower_trail"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "instrument_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "flower_ambient"
                    }, {
                        t = "ParticleSystemOff",
                        name = "flower_trail"
                    }, {
                        t = "ParticleSystemOff",
                        name = "flower_burst"
                    }, {
                        t = "ParticleSystemOff",
                        name = "elegant_aura"
                    } }
            }
        },
        ts = {
            s = "firefly_particle.png",
            FrameCount = 3,
            StartFrame = { 4, 2 },
            EndFrame = { 6, 2 }
        }
    },
    ["saitama.xml"] = {
        sp = {
            saitama = {
                s = "saitama.png",
                w = 124,
                h = 124
            },
            p_effect = {
                s = "saitamap.png",
                w = 124,
                h = 124,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "saitama_idle",
                sprite = "saitama",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "saitama_walk",
                sprite = "saitama",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "saitama_jump",
                sprite = "saitama",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "saitama_fall",
                sprite = "saitama",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 3, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "saitama_punch",
                sprite = "saitama",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Jump|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            UserNameOffset = 40,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true
        },
        ps = {
            puncheffect = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -22 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "p_effect"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        } }
                }
            }
        },
        rr = {
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "puncheffect"
                    } }
            },
            OnDrawCustomOutline = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = { 0.42, 0.42 }
                        }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "saitama",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "puncheffect"
                    } }
            }
        }
    },
    ["sam2.xml"] = {
        sp = {
            p_effect = {
                s = "firefly_particles_large.png",
                w = 64,
                h = 64
            },
            sam = {
                s = "sam.png",
                w = 128,
                h = 64
            },
            punch_sam = {
                s = "sam.png",
                w = 128,
                h = 64,
                fx = 2,
                fy = 1
            },
            flameSprite = {
                s = "particles2.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 14
            },
            fireSprite1 = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            },
            fireSprite2 = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "fireAnimation1",
                sprite = "fireSprite1",
                time = 1600,
                loop = true,
                auto = false,
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 }, { 8, 5 }, { 9, 5 }, { 10, 5 }, { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "fireAnimation2",
                sprite = "fireSprite2",
                time = 1600,
                loop = true,
                auto = false,
                frames = { { 10, 5 }, { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 }, { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 }, { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "sam_idle",
                sprite = "sam",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "sam_walk",
                sprite = "sam",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 3, 3 }, { 4, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "sam_jump",
                sprite = "sam",
                onState = "Motion.Jump",
                frames = { { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "sam_jump2",
                sprite = "sam",
                onState = "Motion.Jump",
                frames = { { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "sam_fall",
                sprite = "sam",
                onState = "Motion.Fall",
                frames = { { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "sam_punch",
                sprite = "punch_sam",
                time = 600,
                loop = true,
                auto = true,
                onState = "Action1.Punch",
                frames = { { 2, 1 }, { 3, 1 }, { 4, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "punch_continue",
                sprite = "p_effect",
                time = 200,
                loop = true,
                onAction = "PUNCH",
                frames = { { 1, 0 }, { 2, 0 }, { 3, 0 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall" },
                tr = { {
                        from = "Fall|Move",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Jump|Fall|Idle",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle|Move",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    }, {
                        from = "Jump|Idle|Move",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                } }
                        }
                    } }
            },
            {
                name = "Action1",
                states = { "Idle", "Punch", "ZombiePunch" },
                tr = { {
                        from = "ZombiePunch|Punch",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "ZombiePunch|Idle",
                        to = "Punch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Idle|Punch",
                        to = "ZombiePunch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    } }
            }
        },
        opt = {
            UserNameOffset = 20,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            HasDeathParticles = true,
            IgnorePunchTypeCheck = true,
            HideAvatarOnDeath = true,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = false,
            PunchSoundOverride = "SHIRT"
        },
        ps = {
            punch_continue_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.24
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "p_effect"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        } }
                }
            },
            fireParticle1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 8, -20 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "fireSprite1"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = false
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 0.9 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.5
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -35 },
                            max = { 0, -45 }
                        } }
                }
            },
            fireParticle2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -8, -20 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "fireSprite2"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 0.9 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.5
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -35 },
                            max = { 0, -45 }
                        } }
                }
            },
            effect_sp = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 160, -320 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 24
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "flameSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -30, -20 },
                            max = { 30, 20 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 2, 2 }, { 1, 3, 3 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 25,
                            rMax = 50,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "fireParticle1"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "fireParticle2"
                    } }
            },
            RenderAura = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "fireParticle1"
                    }, {
                        t = "ParticleSystemRender",
                        name = "fireParticle2"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "PUNCH",
                        name = "punch_continue_particle"
                    } }
            },
            Update = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "PUNCH",
                        name = "punch_continue_particle"
                    } }
            },
            OnPunchBegin = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle"
                    } }
            },
            OnPunchStop = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        onAction = "PUNCH",
                        name = "punch_continue_particle"
                    }, {
                        t = "SpriteRender",
                        onState = "Action1.Punch",
                        name = "punch_sam",
                        align = "DOWN_CENTER",
                        off = { 32, 0 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "sam",
                        align = "DOWN_CENTER",
                        off = { 32, 0 }
                    } }
            },
            OnRespawned = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "effect_sp"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "punch_continue_particle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "punch_continue_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "effect_sp"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "fireParticle1"
                    }, {
                        t = "ParticleSystemOff",
                        name = "fireParticle2"
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 12, 15 }
        }
    },
    ["sans.xml"] = {
        sp = {
            s_sans_body = {
                s = "sans_undertale.png",
                w = 128,
                h = 128,
                fx = 0,
                fy = 0
            },
            s_blaster = {
                s = "gaster_blaster.png",
                w = 128,
                h = 80,
                fx = 0,
                fy = 0
            },
            s_blaster_fire = {
                s = "gaster_blaster.png",
                w = 128,
                h = 80,
                fx = 0,
                fy = 3
            },
            s_blaster_particle = {
                s = "gaster_blaster.png",
                w = 128,
                h = 80,
                fx = 3,
                fy = 2
            },
            s_tileHit = {
                s = "firefly_particle.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 2
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_sans_idle",
                sprite = "s_sans_body",
                time = 900,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sans_walk",
                sprite = "s_sans_body",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sans_jump",
                sprite = "s_sans_body",
                time = 200,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 0, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sans_fall",
                sprite = "s_sans_body",
                time = 200,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sans_attack",
                sprite = "s_sans_body",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_blaster_idle",
                sprite = "s_blaster",
                time = 700,
                loop = true,
                onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_blaster_attack",
                sprite = "s_blaster",
                time = 600,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Jump|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            NeedRenderPet = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = false,
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            IncludeAllActions = true,
            PetOffsetDuplication = { 0, 0 }
        },
        ps = {
            ps_blaster_charge = {
                updateStage = "RenderPet",
                updateState = "Motion.Punch",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.08
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -48, -10 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_blaster_particle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.15, 0.15 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, -20 },
                            max = { 20, -30 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        } }
                }
            },
            ps_blaster_fire = {
                updateStage = "RenderPet",
                updateState = "Motion.Punch",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.002,
                            max = 0.004
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -40, -10 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_blaster_fire"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 1 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.2, 0.15 }, { 1, 0.25, 0.18 } }
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -3, -13 },
                            max = { 3, 13 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        } }
                }
            },
            ps_tileHit = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tileHit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 360
                        } }
                }
            }
        },
        rr = {
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_sans_body",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 },
                        scale = { 0.35, 0.35 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_blaster",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -48, 0 },
                        scale = { 0.25, 0.25 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_blaster_charge"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_blaster_fire"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_tileHit"
                    } }
            }
        },
        ts = {
            s = "firefly_particle.png",
            FrameCount = 3,
            StartFrame = { 7, 2 },
            EndFrame = { 9, 2 }
        }
    },
    ["sargonbandolier.xml"] = {
        sp = {
            Equip = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 12
            },
            Trail = {
                s = "particles11.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "Trail_Frames",
                sprite = "Trail",
                time = 300,
                frames = { { 28, 4 }, { 29, 4 }, { 30, 4 } }
            } },
        sm = { {
                name = "state",
                states = { "Idle", "Move" },
                tr = { {
                        from = "Move",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Move",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            } },
        ps = {
            particle_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 4
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "Trail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.7
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 25 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.85, 0.85 }, { 1, 1, 1 } }
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "Equip",
                        align = "DOWN_CENTER"
                    } }
            },
            RenderBehind = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "particle_trail"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "state.Move",
                        name = "particle_trail"
                    }, {
                        t = "AvatarSilhouetteRender",
                        onState = "state.Move"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "particle_trail"
                    } }
            }
        }
    },
    ["scarecrowschains.xml"] = {
        sp = {
            s_FrontArm = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 19
            },
            s_BackArm = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 19
            },
            s_Sickle = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 2,
                fy = 5
            },
            s_PunchChain = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 25
            },
            s_HitSlash = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 25
            },
            s_DestroySparkles = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 24
            },
            s_DestroyImpact = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 24
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PunchChains",
                sprite = "s_PunchChain",
                time = 400,
                loop = true,
                onState = "Punch.True",
                frames = { { 1, 25 }, { 2, 25 }, { 3, 25 }, { 4, 25 } }
            }, {
                t = "SpriteAnimation",
                name = "a_DestroySparkles",
                sprite = "s_DestroySparkles",
                frames = { { 24, 24 }, { 25, 24 }, { 26, 24 } }
            }, {
                t = "SpriteAnimation",
                name = "a_DestroyImpact",
                sprite = "s_DestroyImpact",
                time = 300,
                frames = { { 23, 24 }, { 18, 24 }, { 19, 24 }, { 20, 24 }, { 21, 24 }, { 22, 24 } }
            } },
        sm = { {
                name = "Facing",
                states = { "Left", "Right" },
                tr = { {
                        from = "Right",
                        to = "Left",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Left",
                        to = "Right",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            }, {
                name = "Punch",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            RenderBackArmBuild = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            IncludeAllActions = true
        },
        ps = {
            ps_hitSlash = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_HitSlash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.2,
                            max = 0.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Select",
                            n = "initialScale",
                            vals = { { 1, 1 }, { 1, -1 } }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -45,
                            aMax = 45,
                            rMin = 1,
                            rMax = 1,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -4 },
                            max = { 8, 4 }
                        } }
                }
            },
            ps_hitSparkles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_DestroySparkles"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Random",
                            n = "offset",
                            min = 0,
                            max = 16
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 45,
                            aMax = 315,
                            rMin = 40,
                            rMax = 100,
                            useFacing = false
                        } }
                }
            },
            ps_destroySparkles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 16
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_DestroySparkles"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Random",
                            n = "offset",
                            min = 0,
                            max = 16
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 45,
                            aMax = 315,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
                        } }
                }
            },
            ps_destroyImpact = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_DestroyImpact"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 2, 2 } }
                        } }
                }
            }
        },
        rr = {
            RenderBackHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "Group",
                        onState = "Facing.Right",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_BackArm",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                off = { -3, 10.5 },
                                rotPt = { 1, 1 }
                            } }
                    }, {
                        t = "Group",
                        onState = "Facing.Left",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_BackArm",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                off = { -3, 10.5 },
                                rotPt = { -1, 1 }
                            } }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Punch.False",
                        name = "s_Sickle",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, 7 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "and",
                                    list = { {
                                            t = "IsZombified",
                                            v = true
                                        }, {
                                            t = "IsAction",
                                            v = "PUNCH"
                                        } }
                                }
                            }, {
                                t = "SpriteRender",
                                onState = "Punch.True",
                                name = "s_PunchChain",
                                alignL = "LEFT_CENTER",
                                alignR = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                stretch = true,
                                off = { 0, 2 },
                                tint = { 255, 255, 255, 255 }
                            } }
                    }, {
                        t = "SpriteRender",
                        name = "s_FrontArm",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, -1.5 },
                        rotPt = { 0, 1 }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            pointTowardsPunchTarget = true
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitSlash"
                    }, {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitSparkles"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_destroySparkles"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_destroyImpact"
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 30, 24 }
        }
    },
    ["scythedherohair.xml"] = {
        sp = {
            s_hair = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 31
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_hair",
                time = 100,
                loop = true,
                onState = "playerState.Idle",
                frames = { { 9, 31 } }
            }, {
                t = "SpriteAnimation",
                name = "a_move",
                sprite = "s_hair",
                time = 800,
                loop = true,
                onState = "playerState.Move",
                frames = { { 10, 31 }, { 11, 31 }, { 12, 31 }, { 13, 31 } }
            }, {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_hair",
                time = 600,
                loop = true,
                onState = "playerState.Jump",
                frames = { { 14, 31 }, { 15, 31 }, { 16, 31 } }
            }, {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_hair",
                time = 450,
                loop = true,
                onState = "playerState.Fall",
                frames = { { 17, 31 }, { 18, 31 }, { 19, 31 } }
            } },
        sm = { {
                name = "playerState",
                states = { "Idle", "Move", "Fall", "Jump" },
                tr = { {
                        from = "Jump|Fall|Move",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Jump|Fall|Idle",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Fall|Move|Idle",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Jump|Idle|Move",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            } },
        rr = {
            RenderHair = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_hair",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -15 }
                    } }
            }
        }
    },
    ["scythedheroscythes.xml"] = {
        sp = {
            s_glove1 = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 31
            },
            s_glove2 = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 31
            },
            s_sword = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 31
            },
            s_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 5
            },
            s_hit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_glove_idle_1",
                sprite = "s_glove1",
                onState = "Punch.No",
                frames = { { 20, 31 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glove_idle_2",
                sprite = "s_glove2",
                onState = "Punch.No",
                frames = { { 20, 31 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glove_fall_1",
                sprite = "s_glove1",
                onState = "Movement.Fall",
                frames = { { 24, 31 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glove_fall_2",
                sprite = "s_glove2",
                onState = "Movement.Fall",
                frames = { { 25, 31 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glove_jump_1",
                sprite = "s_glove1",
                onState = "Movement.Jump",
                frames = { { 22, 31 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glove_jump_2",
                sprite = "s_glove2",
                onState = "Movement.Jump",
                frames = { { 23, 31 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glove_punch_1",
                sprite = "s_glove1",
                onState = "Punch.Yes",
                frames = { { 26, 31 } }
            } },
        sm = { {
                name = "Punch",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            }, {
                name = "Movement",
                states = { "Other", "Jump", "Fall" },
                tr = { {
                        from = "Other|Fall",
                        to = "Jump",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    }, {
                        from = "Other|Jump",
                        to = "Fall",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    }, {
                        from = "Fall|Jump",
                        to = "Other",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "JUMP",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            IgnoreDefaultDamagedTileEffect = true,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            DefaultRenderMannequinHandItem = false,
            DefaultPunchSound = "audio/slash.wav"
        },
        ps = {
            ps_slash = {
                secondary = "ps_slash2",
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_slash"
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_slash2 = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.15
                        } }
                },
                pt = {
                    UseParentEmitterAngle = true,
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_slash"
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_hit = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_hit"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 20,
                            rMax = 40,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "Group",
                        onAction = "FALL|JUMP",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    animTime = 1000
                                },
                                curves = { {
                                        name = "Curve",
                                        kf = { { 0, 0 }, { 0.5, 120 }, { 1, 0 } }
                                    } }
                            }, {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    animTime = 1000
                                },
                                curves = { {
                                        name = "Curve",
                                        kf = { { 0, 0 }, { 0.5, -120 }, { 1, 0 } }
                                    } }
                            } }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Movement.Other",
                        name = "s_sword",
                        align = "UPPER_CENTER",
                        shadow = true
                    }, {
                        t = "Group",
                        onState = "Movement.Jump|Movement.Fall",
                        acts = { {
                                t = "Translate",
                                v = { 0, -2, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_sword",
                                align = "CENTER",
                                shadow = true,
                                flip = { 0, 1 }
                            } }
                    }, {
                        t = "SpriteRender",
                        name = "s_glove1",
                        align = "UPPER_CENTER",
                        shadow = true
                    } }
            },
            RenderBackHandItem = {
                acts = { {
                        t = "Translate",
                        v = { -3, 12, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Movement.Other",
                        name = "s_sword",
                        shadow = true
                    }, {
                        t = "Group",
                        onState = "Movement.Jump|Movement.Fall",
                        acts = { {
                                t = "Translate",
                                v = { 2, -18, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_sword",
                                align = "CENTER",
                                shadow = true,
                                flip = { 1, 1 }
                            } }
                    }, {
                        t = "SpriteRender",
                        name = "s_glove2",
                        shadow = true
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_slash"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 300
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 1, -360 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 300
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 180 }, { 1, -180 } }
                            } }
                    } }
            }
        }
    },
    ["seasidesunhat.xml"] = {
        sp = {
            hatForegroundSprite = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 11
            },
            hatBackgroundSprite = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 11
            }
        },
        rr = {
            RenderBackHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "hatBackgroundSprite",
                        align = "DOWN_CENTER"
                    } }
            },
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "hatForegroundSprite",
                        align = "DOWN_CENTER"
                    } }
            }
        }
    },
    ["selfbalancingscooter.xml"] = {
        sp = {
            s_shoe1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 16
            },
            s_shoe2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 17
            },
            s_shoe1Light = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 16
            },
            s_shoe2Light = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 17
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_shoe1Idle",
                sprite = "s_shoe1",
                onState = "Motion.Idle",
                frames = { { 28, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shoe2Idle",
                sprite = "s_shoe2",
                onState = "Motion.Idle",
                frames = { { 28, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shoe1LightIdle",
                sprite = "s_shoe1Light",
                onState = "Motion.Idle",
                frames = { { 30, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shoe2LightIdle",
                sprite = "s_shoe2Light",
                onState = "Motion.Idle",
                frames = { { 30, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shoe1Move",
                sprite = "s_shoe1",
                time = 200,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 28, 16 }, { 29, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shoe2Move",
                sprite = "s_shoe2",
                time = 200,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 28, 17 }, { 29, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shoe1LightMove",
                sprite = "s_shoe1Light",
                time = 200,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 30, 16 }, { 31, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shoe2LightMove",
                sprite = "s_shoe2Light",
                time = 200,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 30, 17 }, { 31, 17 } }
            }
        },
        sm = { {
                name = "Motion",
                states = { "Idle", "Moving" },
                tr = { {
                        from = "Moving",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Moving",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            }, {
                name = "Tile",
                states = { "Light", "Dark" },
                tr = { {
                        from = "Dark",
                        to = "Light",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsDarkTile",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Light",
                        to = "Dark",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsDarkTile",
                                    v = true
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            UserNameOffset = 2,
            ClothingOffsetFromShoes = -8
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Tile.Light",
                        name = "s_shoe1",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 1, 8 }
                    }, {
                        t = "SpriteRender",
                        onState = "Tile.Light",
                        name = "s_shoe2",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 1, 8 }
                    }, {
                        t = "SpriteRender",
                        onState = "Tile.Dark",
                        name = "s_shoe1Light",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 1, 8 }
                    }, {
                        t = "SpriteRender",
                        onState = "Tile.Dark",
                        name = "s_shoe2Light",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 1, 8 }
                    } }
            }
        }
    },
    ["selfiestick.xml"] = {
        sp = {
            item_Sprite = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 4,
                fy = 11
            },
            s_Sparkles = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 1
            },
            s_hitFlash = {
                s = "particles4.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 10
            }
        },
        an = { {
                t = "InterpolationFloatAnimation",
                name = "saturationValueTo",
                time = 0,
                onState = "SelfieTake.Max",
                var = "saturationValue",
                tVar = "saturationValueMax"
            }, {
                t = "InterpolationFloatAnimation",
                name = "saturationValueFrom",
                time = 100,
                onState = "SelfieTake.Default",
                var = "saturationValue",
                tVar = "saturationValueDefault"
            }, {
                t = "InterpolationFloatAnimation",
                name = "contrastValueTo",
                time = 0,
                onState = "SelfieTake.Max",
                var = "contrastValue",
                tVar = "contrastValueMax"
            }, {
                t = "InterpolationFloatAnimation",
                name = "contrastValueFrom",
                time = 100,
                onState = "SelfieTake.Default",
                var = "contrastValue",
                tVar = "contrastValueDefault"
            }, {
                t = "InterpolationFloatAnimation",
                name = "brightnessValueTo",
                time = 0,
                onState = "SelfieTake.Max",
                var = "brightnessValue",
                tVar = "brightnessValueMax"
            }, {
                t = "InterpolationFloatAnimation",
                name = "brightnessValueFrom",
                time = 100,
                onState = "SelfieTake.Default",
                var = "brightnessValue",
                tVar = "brightnessValueDefault"
            } },
        sm = {
            {
                name = "Moving",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            },
            {
                name = "SelfieTake",
                states = { "Default", "Max" },
                tr = { {
                        from = "Max",
                        to = "Default",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "flashTimer"
                                } }
                        }
                    }, {
                        from = "Default",
                        to = "Max",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsSitting",
                                    v = false,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = false
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "LessOrEqual",
                                    n = "flashTimer"
                                } }
                        }
                    } }
            },
            {
                name = "ResetCounter",
                states = { "Idle", "DecreaseCounter", "Reset" },
                tr = { {
                        from = "Reset|DecreaseCounter",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    }, {
                        from = "Idle",
                        to = "DecreaseCounter",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 1,
                                    op = "Greater",
                                    ForceFloats = false,
                                    n = "flashCount"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "flashTimer"
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Reset",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 1,
                                    op = "LessOrEqual",
                                    ForceFloats = false,
                                    n = "flashCount"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "flashTimer"
                                } }
                        }
                    } }
            }
        },
        opt = {
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            RenderFrontArmInTheFront = true,
            IgnorePunchTypeCheck = true
        },
        var = {
            saturationValue = 1,
            saturationValueMax = 0.5,
            brightnessValue = 1,
            brightnessValueMax = 4,
            contrastValue = 0,
            contrastValueMax = -0.75,
            saturationValueDefault = 1,
            contrastValueDefault = 0,
            brightnessValueDefault = 1,
            flashCount = 0,
            flashTimer = 0,
            DeltaTime = 0
        },
        ps = {
            pshitFlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 3, 0 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_hitFlash"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.1, 0.1 }
                        }, {
                            k = "Set",
                            n = "flipY",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 2, 2 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0, 0, 0 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        } }
                }
            },
            psSparkles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -6, 8 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -1, -3 },
                            max = { 13, 5 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_Sparkles"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 0 }, { 0.5, 1, 1 }, { 1, 0, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "pshitFlash"
                    }, {
                        t = "ParticleSystemRender",
                        name = "psSparkles"
                    }, {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 20, 9 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_PLAYER_SHADOW"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "Translate",
                        v = { 46, 0, 0 }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "SelfieTake.Max",
                        name = "pshitFlash"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "SelfieTake.Max",
                        name = "psSparkles"
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = "saturationValue",
                            brightness = "brightnessValue",
                            contrast = "contrastValue"
                        }
                    } }
            },
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -45
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_PLAYER_SHADOW"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "RandomValueOperation",
                        onState = "ResetCounter.DecreaseCounter",
                        var = "",
                        min = 0,
                        max = 1
                    }, {
                        t = "ArithmethicOperation",
                        onState = "ResetCounter.DecreaseCounter",
                        lhs = "flashCount",
                        rhs = "1",
                        op = "Substract"
                    }, {
                        t = "RandomValueOperation",
                        onState = "ResetCounter.Reset",
                        var = "",
                        min = 0,
                        max = 1
                    }, {
                        t = "RandomValueOperation",
                        onState = "ResetCounter.Reset",
                        var = "",
                        min = 0,
                        max = 1
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "flashTimer",
                        rhs = "DeltaTime",
                        op = "Substract"
                    } }
            }
        }
    },
    ["serpentail.xml"] = {
        sp = {
            s_body = {
                s = "player_feet16.png",
                w = 32,
                h = 32
            },
            s_tail = {
                s = "player_feet16.png",
                w = 32,
                h = 32
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_bodyIdle",
                sprite = "s_body",
                time = 100,
                loop = true,
                onState = "Action.Idle",
                frames = { { 31, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_bodyMove",
                sprite = "s_body",
                time = 1000,
                loop = true,
                onState = "Action.Walk|Action.Jump|Action.Fall",
                frames = { { 21, 19 }, { 22, 19 }, { 23, 19 }, { 24, 19 }, { 25, 19 }, { 26, 19 }, { 27, 19 }, { 28, 19 }, { 29, 19 }, { 30, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_tailIdle",
                sprite = "s_tail",
                time = 100,
                loop = true,
                onState = "Action.Idle",
                frames = { { 31, 18 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_tailMove",
                sprite = "s_tail",
                time = 1000,
                loop = true,
                onState = "Action.Walk|Action.Jump|Action.Fall",
                frames = { { 21, 18 }, { 22, 18 }, { 23, 18 }, { 24, 18 }, { 25, 18 }, { 26, 18 }, { 27, 18 }, { 28, 18 }, { 29, 18 }, { 30, 18 } }
            },
            {
                t = "InterpolationVec4Animation",
                name = "ia_idle",
                time = 600,
                onState = "Action.Idle",
                var = "tail_rotation",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "ia_walk",
                time = 400,
                onState = "Action.Walk",
                var = "tail_rotation",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "ia_fall",
                time = 1000,
                onState = "Action.Fall",
                var = "tail_rotation",
                tVal = { 30, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "ia_jump",
                time = 1000,
                onState = "Action.Jump",
                var = "tail_rotation",
                tVal = { -30, 0, 0, 1 }
            }
        },
        sm = { {
                name = "Action",
                states = { "Idle", "Walk", "Jump", "Fall" },
                tr = { {
                        from = "Walk|Fall|Jump",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Idle|Fall|Jump",
                        to = "Walk",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Idle|Walk|Fall",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Walk|Jump|Idle",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            } },
        opt = {
            PunchSoundOverride = "SHOES",
            PlayDefaultPunchAudio = false,
            IsToRenderPants = false,
            ShoesHidesBodyLegs = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            ClothingOffsetFromShoes = -8,
            UserNameOffset = 8
        },
        var = {
            tail_rotation = { 0, 0, 0, 1 },
            tail_position = { -7, 4, 0 }
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "tail_position"
                            }, {
                                t = "Rotate",
                                v = "tail_rotation"
                            }, {
                                t = "SpriteRender",
                                name = "s_tail",
                                alignL = "LEFT_CENTER",
                                alignR = "RIGHT_CENTER"
                            } }
                    }, {
                        t = "SpriteRender",
                        name = "s_body",
                        off = { 0, -8 }
                    } }
            }
        }
    },
    ["shadow.xml"] = {
        sp = {
            shadow = {
                s = "SHADOW.png",
                w = 144,
                h = 124
            },
            p_effect = {
                s = "pshadow.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "shadow_idle",
                sprite = "shadow",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "shadow_walk",
                sprite = "shadow",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "shadow_jump",
                sprite = "shadow",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "shadow_fall",
                sprite = "shadow",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 2, 2 }, { 3, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "shadow_punch",
                sprite = "shadow",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Jump|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            UserNameOffset = 40,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true
        },
        ps = {
            puncheffect = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -22 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "p_effect"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        } }
                }
            }
        },
        rr = {
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "puncheffect"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "shadow",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "puncheffect"
                    } }
            }
        }
    },
    ["shadowyou.xml"] = {
        opt = {
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            NeedRenderShadow = false,
            IsPetBehind = true,
            DisableDefaultAncestralParticleEffects = true,
            PetOffsetDuplication = { -32, 0 }
        },
        rr = {
            RenderPet = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTint",
                        sets = {
                            forceTint = true,
                            tint = { 0, 0, 0, 128 }
                        }
                    }, {
                        t = "RenderClone"
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 10
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                } }
                        }
                    } }
            }
        }
    },
    ["sharkzooka.xml"] = {
        sp = {
            s_Item = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 4,
                fy = 13
            },
            s_Punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 19
            },
            s_Smoke = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 9
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_IdleItem",
                sprite = "s_Item",
                onState = "Action.None",
                frames = { { 3, 13 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PunchItem",
                sprite = "s_Item",
                onState = "Action.PunchL|Action.PunchR",
                frames = { { 4, 13 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Smoke",
                sprite = "s_Smoke",
                time = 500,
                frames = { { 14, 9 }, { 5, 9 }, { 6, 9 }, { 7, 9 }, { 8, 9 }, { 9, 9 }, { 10, 9 }, { 11, 9 }, { 12, 9 }, { 13, 9 } }
            } },
        sm = { {
                name = "Action",
                states = { "None", "PrePunch", "PunchL", "PunchR" },
                tr = { {
                        from = "PunchL|PunchR|PrePunch",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None",
                        to = "PrePunch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "PrePunch",
                        to = "PunchL",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsFacingLeft",
                                    v = true
                                } }
                        }
                    }, {
                        from = "PrePunch",
                        to = "PunchR",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            } },
        opt = {
            PlayDefaultPunchAudio = true,
            RenderBackArmBuild = true,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInTheFront = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true
        },
        ps = {
            ps_PunchR = {
                updateStage = "RenderHandItem",
                updateState = "Action.PunchR",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -24, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        } }
                }
            },
            ps_PunchL = {
                updateStage = "RenderHandItem",
                updateState = "Action.PunchL",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -24, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "flipY",
                            v = true
                        } }
                }
            },
            ps_Explosion = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Smoke"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 360
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 2, 2 }
                        } }
                }
            }
        },
        rr = {
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.PunchL|Action.PunchR",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            angleOffset = -90,
                            pointTowardsPunchTarget = true,
                            pulseArmScale = 5,
                            pulseArmRate = 300
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.PrePunch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 160
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 1, 180 } }
                            } }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "Group",
                        onState = "Action.None|Action.PrePunch",
                        acts = { {
                                t = "Translate",
                                v = { 0, 10, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_Item",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    }, {
                        t = "SpriteRender",
                        onState = "Action.PunchL|Action.PunchR",
                        name = "s_Item",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        flip = { 1, 1 }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_Explosion"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_Explosion"
                    } }
            }
        }
    },
    ["sheepchariot.xml"] = {
        sp = {
            s_chariot = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 28
            },
            s_sheep = {
                s = "player_pet.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 24
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 17
            }
        },
        an = {
            {
                t = "InterpolationVec3Animation",
                name = "a_jump",
                time = 1000,
                loop = false,
                onState = "Motion.Jump",
                var = "FinalOffset",
                tVar = "JumpTargetOffset"
            },
            {
                t = "InterpolationVec3Animation",
                name = "a_fall",
                time = 1000,
                loop = false,
                onState = "Motion.Fall",
                var = "FinalOffset",
                tVar = "FallTargetOffset"
            },
            {
                t = "InterpolationVec3Animation",
                name = "a_idle",
                time = 10,
                loop = false,
                onState = "Motion.Idle|Motion.GroundMove",
                var = "FinalOffset",
                tVar = "IdleTargetOffset"
            },
            {
                t = "SpriteAnimation",
                name = "a_chariotIdle",
                sprite = "s_chariot",
                time = 1000,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 28 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_chariotMove",
                sprite = "s_chariot",
                time = 200,
                loop = true,
                onState = "Motion.Fall|Motion.GroundMove|Motion.Jump",
                frames = { { 1, 28 }, { 0, 28 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sheepFall",
                sprite = "s_sheep",
                time = 200,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 6, 24 }, { 7, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sheepIdle",
                sprite = "s_sheep",
                time = 1000,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sheepJump",
                sprite = "s_sheep",
                time = 200,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 4, 24 }, { 5, 24 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_sheepMove",
                sprite = "s_sheep",
                time = 300,
                loop = true,
                onState = "Motion.GroundMove",
                frames = { { 1, 24 }, { 2, 24 }, { 3, 24 } }
            }
        },
        sm = { {
                name = "Motion",
                states = { "Idle", "Jump", "Fall", "GroundMove" },
                tr = { {
                        from = "Fall|Jump|GroundMove",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Fall|Jump|Idle",
                        to = "GroundMove",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle|Fall|GroundMove",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    }, {
                        from = "Jump|Idle|GroundMove",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                } }
                        }
                    } }
            } },
        opt = {
            PlayDefaultPunchAudio = true,
            ClothingOffsetFromShoes = -3,
            UserNameOffset = 11,
            RenderShoesWithMermaidTail = true,
            IsCar = true,
            IsVehicle = false,
            IgnorePunchTypeCheck = true,
            ShoesHidesBodyLegs = false,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsToRenderPants = false,
            IsRidingBird = true
        },
        var = {
            FinalOffset = { 0, 0, 0 },
            JumpTargetOffset = { 0, -10, 0 },
            FallTargetOffset = { 0, 5, 0 },
            RopeStartFront = { 0, 0, 0 },
            IdleTargetOffset = { 0, 0, 0 },
            RopeEndFront = { 50, 0, 0 }
        },
        rr = {
            Update = {
                acts = {}
            },
            RenderShoes = {
                val = "playerCenter",
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "Translate",
                        v = { 0, -10, 0 }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_chariot",
                        blend = "PREMULTIPLIED_ALPHA"
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = { 30, 0, 0 }
                            }, {
                                t = "Translate",
                                v = "FinalOffset"
                            }, {
                                t = "SpriteRender",
                                name = "s_sheep",
                                blend = "PREMULTIPLIED_ALPHA"
                            }, {
                                t = "SpriteRender",
                                name = "s_sheep",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                tint = { 0, 0, 0, 128 }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Group",
                                acts = { {
                                        t = "Translate",
                                        v = { 20, 0, 0 }
                                    }, {
                                        t = "Translate",
                                        v = "FinalOffset"
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_sheep",
                                        blend = "PREMULTIPLIED_ALPHA"
                                    } }
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "ArithmethicOperation",
                                        lhs = "RopeEndFront",
                                        rhs = "17,4,0",
                                        op = "Set"
                                    }, {
                                        t = "ArithmethicOperation",
                                        lhs = "RopeEndFront",
                                        rhs = "FinalOffset",
                                        op = "Add"
                                    }, {
                                        t = "LineRender",
                                        StartPointVariableName = "RopeStartFront",
                                        EndPointVariableName = "RopeEndFront",
                                        LineWidth = 6,
                                        color = { 173, 63, 38, 255 }
                                    } }
                            } }
                    }
                }
            }
        }
    },
    ["shiftcruiser.xml"] = {
        sp = {
            s_cartFront = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_cartBack = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 1
            },
            trailOnAir = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 0
            },
            trailinWater = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_cartFrontIdle",
                sprite = "s_cartFront",
                time = 100,
                loop = true,
                onState = "Motion.OnGroundIdle",
                frames = { { 0, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartBackIdle",
                sprite = "s_cartBack",
                time = 100,
                loop = true,
                onState = "Motion.OnGroundIdle",
                frames = { { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartFrontMove",
                sprite = "s_cartFront",
                time = 100,
                loop = true,
                onState = "Motion.OnGroundMove",
                frames = { { 0, 0 }, { 1, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartBackMove",
                sprite = "s_cartBack",
                time = 100,
                loop = true,
                onState = "Motion.OnGroundMove",
                frames = { { 0, 1 }, { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartFrontSwim",
                sprite = "s_cartFront",
                time = 100,
                loop = true,
                onState = "Motion.OnWater",
                frames = { { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartBackSwim",
                sprite = "s_cartBack",
                time = 100,
                loop = true,
                onState = "Motion.OnWater",
                frames = { { 4, 1 }, { 5, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartFrontAir",
                sprite = "s_cartFront",
                time = 100,
                loop = true,
                onState = "Motion.OnAir",
                frames = { { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cartBackAir",
                sprite = "s_cartBack",
                time = 100,
                loop = true,
                onState = "Motion.OnAir",
                frames = { { 2, 1 }, { 3, 1 } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "OnGroundIdle", "OnGroundMove", "OnAir", "OnWater" },
                tr = { {
                        from = "OnGroundMove|OnAir|OnWater",
                        to = "OnGroundIdle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "underWater"
                                } }
                        }
                    }, {
                        from = "OnGroundIdle|OnAir|OnWater",
                        to = "OnGroundMove",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "GreaterOrEqual",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "underWater"
                                } }
                        }
                    }, {
                        from = "OnGroundIdle|OnWater|OnGroundMove",
                        to = "OnAir",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "underWater"
                                } }
                        }
                    }, {
                        from = "OnGroundIdle|OnGroundMove|OnAir",
                        to = "OnWater",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "underWater"
                                } }
                        }
                    } }
            },
            {
                name = "MovementDir",
                states = { "None", "Horizontal" },
                tr = { {
                        from = "Horizontal",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "underWater"
                                } }
                        }
                    }, {
                        from = "None",
                        to = "Horizontal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "GreaterOrEqual",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "underWater"
                                } }
                        }
                    } }
            }
        },
        opt = {
            PlayDefaultPunchAudio = true,
            ClothingOffsetFromShoes = -3,
            UserNameOffset = 3,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsToRenderPants = false,
            IsRidingBird = true,
            IsRv = true,
            IsVehicle = true,
            IsCar = true,
            IsSurfboard = true
        },
        ps = {
            ps_trailFlash = {
                updateStage = "AddClothingParticles",
                updateState = "MovementDir.Horizontal",
                renderStage = "RenderShoes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -25, 2 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trailOnAir"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 0.75 }, { 1, 1.25, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                }
            },
            ps_trailBubbles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -29, -2 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trailinWater"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.25, 0.25 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -25, -25 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, -6 },
                            max = { 0, 6 }
                        } }
                }
            }
        },
        rr = {
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_trailBubbles"
                    }, {
                        t = "SpriteRender",
                        name = "s_cartBack",
                        align = "DOWN_CENTER",
                        off = { 2.75, 30 }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_cartFront",
                        align = "DOWN_CENTER",
                        shadow = false,
                        off = { 2.75, 6 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.OnWater",
                        name = "ps_trailBubbles"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            }
        }
    },
    ["silverwolf.xml"] = {
        sp = {
            s_body = {
                s = "silverwolf_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_slash = {
                s = "silverwolf_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_body",
                time = 600,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_body",
                time = 500,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Punch",
                sprite = "s_body",
                time = 250,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Jump|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true
        },
        ps = {
            slash_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_slash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            }
        },
        rr = {
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_body",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "slash_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "slash_particle"
                    } }
            }
        }
    },
    ["smashinpot.xml"] = {
        sp = {
            s_pot = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 12
            },
            s_pot_particles = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 18
            },
            s_ghost_particles = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 18
            },
            s_crack_particles = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_smoke_particles = {
                s = "particles11.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_crack_particles",
                sprite = "s_crack_particles",
                time = 200,
                frames = { { 8, 18 }, { 9, 18 } }
            }, {
                t = "SpriteAnimation",
                name = "a_smoke_particles",
                sprite = "s_smoke_particles",
                time = 500,
                frames = { { 10, 18 }, { 11, 18 }, { 12, 18 }, { 13, 18 }, { 14, 18 }, { 15, 18 }, { 16, 18 }, { 17, 18 }, { 18, 18 }, { 19, 18 } }
            } },
        sm = { {
                name = "Action",
                states = { "None", "Punch", "ZombiePunch" },
                tr = { {
                        from = "Punch|ZombiePunch",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None|ZombiePunch",
                        to = "Punch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = false
                                } }
                        }
                    }, {
                        from = "None|Punch",
                        to = "ZombiePunch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    } }
            } },
        opt = {
            IncludeAllActions = true,
            IgnoreDefaultDamagedTileEffect = true,
            RenderBackArmInTheFront = true,
            RenderFrontArmInTheFront = true,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            DefaultRenderMannequinHandItem = false
        },
        ps = {
            HitCrackParticle = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_crack_particles"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.4,
                            max = 0.8
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 80,
                            rMax = 150,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        } }
                }
            },
            HitGhostParticle = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ghost_particles"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.1, 0 }, { 0.25, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.1, 0.1 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -180,
                            aMax = 180,
                            rMin = 50,
                            rMax = 100,
                            useFacing = false
                        } }
                }
            },
            HitSmokeParticle = {
                updateStage = "OnDamagedTile",
                renderStage = "RenderInFront",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_smoke_particles"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        } }
                }
            },
            PunchParticle = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_pot_particles"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = false
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            upSpeed = -600
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 2400 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 400,
                            max = 700
                        } }
                }
            }
        },
        rr = {
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -800,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -800,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Action.None",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 0
                        }
                    }, {
                        t = "ContextUpdate",
                        onState = "Action.None",
                        type = "PositionFootY"
                    } }
            },
            RenderBackArm = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Action.None",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 0
                        }
                    }, {
                        t = "ContextUpdate",
                        onState = "Action.None",
                        type = "PositionFootY"
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Action.None|Action.ZombiePunch",
                        name = "s_pot",
                        align = "CENTER",
                        rotOff = true,
                        off = { 8, -2 }
                    } }
            }
        }
    },
    ["soaringcropduster.xml"] = {
        sp = {
            foot1_sprite = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 20
            },
            foot2_sprite = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 21
            },
            trail_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 25
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "foot1_anim",
                sprite = "foot1_sprite",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 12, 20 }, { 13, 20 }, { 14, 20 }, { 15, 20 } }
            }, {
                t = "SpriteAnimation",
                name = "foot2_anim",
                sprite = "foot2_sprite",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 12, 21 }, { 13, 21 }, { 14, 21 }, { 15, 21 } }
            }, {
                t = "SpriteAnimation",
                name = "trail_Sprites",
                sprite = "trail_sprite",
                auto = false,
                frames = { { 15, 25 }, { 16, 25 } }
            } },
        sm = { {
                name = "trailParticleState",
                states = { "Idle", "Move" },
                tr = { {
                        from = "Idle",
                        to = "Move",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Move",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    } }
            } },
        opt = {
            ShoesShouldIgnoreRaptorLegsOffset = true,
            ClothingOffsetFromShoes = -18,
            UserNameOffset = 18,
            ShouldHover = true,
            IsToRenderPants = false,
            ShoesHidesBodyLegs = true
        },
        ps = {
            trail_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 10
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.035
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -20, -4 }
                        }, {
                            k = "Select",
                            n = "rgbTint",
                            vals = { "", { 1, 1, 1 }, { 0.65, 0.99, 0.98 } }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "trail_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 3, 3 } }
                        } }
                }
            },
            trail_particle_back = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 10
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.035
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 10, -10 }
                        }, {
                            k = "Select",
                            n = "rgbTint",
                            vals = { "", { 1, 1, 1 }, { 0.65, 0.99, 0.98 } }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "trail_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 3, 3 } }
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -45
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
                        }
                    } }
            },
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "trail_particle_back"
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "foot1_sprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { -3, -5 }
                    }, {
                        t = "SpriteRender",
                        name = "foot2_sprite",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { -3, -5 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "trail_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "trailParticleState.Move",
                        name = "trail_particle_back"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "trailParticleState.Move",
                        name = "trail_particle"
                    } }
            }
        }
    },
    ["solarsurfer.xml"] = {
        sp = {
            s_board1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 12
            },
            s_board2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 13
            },
            s_shoes1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 12
            },
            s_shoes2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 13
            },
            s_trail = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 31
            },
            s_sail = {
                s = "particles_large13.png",
                w = 64,
                h = 64
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_sailAnim",
                sprite = "s_sail",
                time = 500,
                loop = true,
                auto = true,
                frames = { { 8, 12 }, { 9, 12 }, { 10, 12 }, { 11, 12 }, { 12, 12 } }
            }, {
                t = "InterpolationVec4Animation",
                name = "ia_idle",
                time = 2000,
                onState = "Motion.Idle",
                var = "sail_rotation",
                tVal = { 0, 0, 0, 1 }
            }, {
                t = "InterpolationVec4Animation",
                name = "ia_move",
                time = 2000,
                onState = "Motion.Move",
                var = "sail_rotation",
                tVal = { -2.5, 0, 0, 1 }
            }, {
                t = "InterpolationVec4Animation",
                name = "ia_jump",
                time = 2000,
                onState = "Motion.Jump",
                var = "sail_rotation",
                tVal = { -5, 0, 0, 1 }
            }, {
                t = "InterpolationVec4Animation",
                name = "ia_fall",
                time = 2000,
                onState = "Motion.Fall",
                var = "sail_rotation",
                tVal = { -7.5, 0, 0, 1 }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall" },
                tr = { {
                        from = "Fall|Move",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Jump|Fall|Idle",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle|Move",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    }, {
                        from = "Jump|Idle|Move",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                } }
                        }
                    } }
            },
            {
                name = "TrailMotion",
                states = { "Idle", "Move" },
                tr = { {
                        from = "Move",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Move",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            }
        },
        opt = {
            ClothingOffsetFromShoes = -5,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            ShouldHover = true,
            UserNameOffset = 26,
            IncludeAllActions = true,
            IgnorePunchTypeCheck = true
        },
        var = {
            sail_position = { 32, 24, 0 },
            sail_rotation = { 0, 0, 0, 1 }
        },
        ps = {
            ps_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.035
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -30, -5 }
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 2, 1 }, { 1, 1, 0.5 } }
                        } }
                }
            }
        },
        rr = {
            RenderBehind = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "sail_position"
                            }, {
                                t = "Rotate",
                                v = "sail_rotation"
                            }, {
                                t = "SpriteRender",
                                name = "s_sail",
                                alignL = "DOWN_LEFT",
                                alignR = "DOWN_RIGHT"
                            } }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_trail"
                    } }
            },
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -125
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 0
                        }
                    } }
            },
            RenderShoes = {
                acts = {
                    {
                        t = "SpriteRender",
                        name = "s_shoes2",
                        align = "DOWN_CENTER"
                    },
                    {
                        t = "SpriteRender",
                        name = "s_shoes1",
                        align = "DOWN_CENTER"
                    },
                    {
                        t = "SpriteRender",
                        name = "s_board1",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 0, 5.5 }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_board2",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 0, 5.5 }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_MINI_YOU"
                                        } }
                                }
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "TrailMotion.Move",
                                name = "ps_trail"
                            } }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAction",
                                    v = "BUILD"
                                }, {
                                    t = "IsSitting",
                                    v = true
                                } }
                        }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Idle",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -125
                        }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Idle",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 0
                        }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Move",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -120
                        }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Move",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 75
                        }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Jump",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -115
                        }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Jump",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 75
                        }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Fall",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -110
                        }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Motion.Fall",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 75
                        }
                    },
                    {
                        t = "AvatarTransform",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    }
                }
            }
        }
    },
    ["spacecat.xml"] = {
        sp = {
            s_handFront = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 5
            },
            s_handBack = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 5
            },
            s_transform = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 13
            },
            s_flash = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 14
            },
            s_flashImg = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 14
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 14
            },
            s_hitShard = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 14
            },
            s_breakShard = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 14
            },
            s_break = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 14
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_transform",
                time = 800,
                loop = true,
                onState = "Main.Idle",
                frames = { { 0, 13 }, { 1, 13 }, { 2, 13 }, { 3, 13 }, { 4, 13 }, { 5, 13 }, { 6, 13 }, { 7, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_walk",
                sprite = "s_transform",
                time = 700,
                loop = true,
                onState = "Main.Walk",
                frames = { { 8, 13 }, { 9, 13 }, { 10, 13 }, { 11, 13 }, { 12, 13 }, { 13, 13 }, { 14, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_transform",
                time = 100,
                loop = true,
                onState = "Main.Jump",
                frames = { { 5, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_transform",
                time = 200,
                loop = true,
                onState = "Main.Fall",
                frames = { { 6, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_transform",
                time = 500,
                loop = true,
                onState = "Main.PunchOnGround|Main.PunchInAir",
                frames = { { 0, 14 }, { 1, 14 }, { 2, 14 }, { 3, 14 }, { 4, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_hitShards",
                sprite = "s_hitShard",
                frames = { { 28, 14 }, { 29, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_breakShards",
                sprite = "s_breakShard",
                frames = { { 30, 14 }, { 31, 14 } }
            }
        },
        sm = {
            {
                name = "Main",
                states = { "Idle", "Walk", "Jump", "Fall", "PunchOnGround", "PunchInAir" },
                tr = {
                    {
                        from = "Walk|Fall|PunchOnGround|Jump|PunchInAir",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Fall|PunchOnGround|PunchInAir|Jump",
                        to = "Walk",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|Fall|PunchInAir|PunchOnGround",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Walk|PunchInAir|PunchOnGround",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|PunchInAir|Jump|Fall",
                        to = "PunchOnGround",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|Jump|Fall|PunchOnGround",
                        to = "PunchInAir",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }
                }
            },
            {
                name = "IsTransformed",
                states = { "No", "Transition", "Yes" },
                tr = { {
                        from = "Transition",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Transition",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Transition",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Yes",
                        to = "Transition",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    } }
            }
        },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false
        },
        ps = {
            p_flash = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Transition",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_flash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            p_flashImg = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Transition",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_flashImg"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 3, 3 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            p_flashShards = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Transition",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 16
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_hitShard"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.8, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 120,
                            rMax = 170,
                            useFacing = false
                        } }
                }
            },
            ps_punch = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -16 },
                            max = { 16, 16 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.5, 0.75 },
                            max = { 0.5, 1 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_hitShard = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_hitShard"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -3 },
                            max = { 4, 3 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
                        } }
                }
            },
            ps_breakShard = {
                updateStage = "OnDestroyedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_breakShard"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -3 },
                            max = { 4, 3 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
                        } }
                }
            },
            ps_breakLogo = {
                updateStage = "OnDestroyedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_break"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Main.PunchOnGround|Main.PunchInAir",
                        name = "ps_punch"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 300
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 0 }, { 1, 360 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            animTime = 300
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 180 }, { 1, 540 } }
                            } }
                    } }
            },
            OnRespawned = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "p_flashImg"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "p_flash"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "p_flashShards"
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_handFront",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true,
                        rotOff = true,
                        off = { 0.3, 16.3 },
                        rotPt = { 0, 1 }
                    } }
            },
            RenderBackHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_handBack",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true,
                        rotOff = true,
                        off = { -4.5, 11.3 },
                        rotPt = { 1, 1 }
                    } }
            },
            RenderTransform = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_transform",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -8 }
                    } }
            }
        }
    },
    ["sparklingdress.xml"] = {
        sp = {
            s_capeFront = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 3
            },
            s_sparkle = {
                s = "particles12.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Sparkles",
                sprite = "s_sparkle",
                time = 300,
                auto = false,
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "a_cape",
                sprite = "s_capeFront",
                time = 1600,
                loop = true,
                auto = true,
                frames = { { 6, 3 }, { 7, 3 }, { 8, 3 }, { 9, 3 }, { 10, 3 }, { 11, 3 }, { 12, 3 }, { 13, 3 } }
            } },
        sm = { {
                name = "Motion",
                states = { "Idle", "Move" },
                tr = { {
                        from = "Move",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Move",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            } },
        ps = {
            ps_SparklesTrail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -5, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_sparkle"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -4 },
                            max = { 8, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 0.7
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { 90, -90 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 25 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Move",
                        name = "ps_SparklesTrail"
                    } }
            },
            RenderShirt = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_capeFront",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -2, -26 }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_SparklesTrail"
                    } }
            }
        }
    },
    ["sparklingmallet.xml"] = {
        sp = {
            s_snowflakes = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 1
            },
            s_snowflakesHit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 2
            },
            s_sword = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 6,
                fy = 6
            },
            s_punchCurve = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_HitStampParticle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_snowflakes",
                sprite = "s_snowflakes",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_snowflakesHit",
                sprite = "s_snowflakesHit",
                frames = { { 0, 2 }, { 1, 2 } }
            } },
        sm = { {
                name = "Punch",
                states = { "False", "True" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            DefaultRenderMannequinHandItem = false,
            RenderBackArmBuild = false,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            UserNameOffset = 15,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = false
        },
        ps = {
            ps_hitSparkles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 4
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_snowflakes"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.1,
                            max = 0.4
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialRotationRate",
                            kf = { { 0, 15 }, { 1, 5 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, -16 },
                            max = { 16, 16 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 30,
                            aMax = 330,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
                        } }
                }
            },
            ps_backHandSnow = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.False",
                renderStage = "RenderBackHandItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -22, -42 },
                            max = { 4, -25 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.6,
                            max = 1
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_snowflakesHit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.1 }, { 0.5, 0.4 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        } }
                }
            },
            ps_backHandSparkles = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.False",
                renderStage = "RenderBackHandItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -22, -42 },
                            max = { 4, -25 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.3,
                            max = 0.5
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_snowflakes"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.1 }, { 0.5, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 15,
                            max = 60
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.3,
                            max = 0.6
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.8, 0.8 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.85
                        } }
                }
            },
            ps_punchCurved = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 14, -16 }
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.25
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchCurve"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.3, 0.3 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 2, 2.5 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        } }
                }
            },
            hit_stamp_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_HitStampParticle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1.3, 1.3 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Punch.False",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 215
                        }
                    } }
            },
            RenderBackHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_sword",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 13.7, 3 },
                        rotPt = { 0, 1 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 500
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 215 }, { 0.3, 360 }, { 0.8, 360 }, { 0.81, 215 }, { 1, 215 } }
                            } }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitSparkles"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hit_stamp_particle"
                    } }
            }
        }
    },
    ["spiezelsgalacticscarf.xml"] = {
        sp = {
            s_scarf = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 9
            },
            s_scarfGlow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 9
            },
            s_cloak = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 21
            },
            s_sparkle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 21
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 21
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_scarfGlow",
                sprite = "s_scarfGlow",
                time = 3000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_cloak",
                sprite = "s_cloak",
                time = 500,
                loop = true,
                auto = true,
                frames = { { 2, 21 }, { 3, 21 }, { 4, 21 }, { 5, 21 }, { 6, 21 } }
            }, {
                t = "SpriteAnimation",
                name = "a_sparkle",
                sprite = "s_sparkle",
                time = 200,
                loop = true,
                auto = true,
                frames = { { 0, 21 }, { 1, 21 } }
            }, {
                t = "SpriteAnimation",
                name = "a_trail",
                sprite = "s_trail",
                time = 300,
                frames = { { 7, 21 }, { 8, 21 }, { 9, 21 } }
            } },
        sm = { {
                name = "TrailState",
                states = { "On", "Off" },
                tr = { {
                        from = "On",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "showTrail"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Off",
                        to = "On",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "showTrail"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            }, {
                name = "CloakState",
                states = { "On", "Off" },
                tr = { {
                        from = "On",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "showCloak"
                                } }
                        }
                    }, {
                        from = "Off",
                        to = "On",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "showCloak"
                                } }
                        }
                    } }
            } },
        var = {
            showCloak = true,
            showTrail = true
        },
        ps = {
            ps_sparkle = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderChestItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_sparkle"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -16 },
                            max = { 8, 16 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.85
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.3,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        } }
                }
            },
            ps_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 4
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.7
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 25 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.85, 0.85 }, { 1, 1, 1 } }
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_scarf",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -14 }
                    }, {
                        t = "SpriteRender",
                        name = "s_scarfGlow",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "TrailState.On",
                        name = "ps_trail"
                    }, {
                        t = "AvatarSilhouetteRender",
                        onState = "TrailState.On"
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "CloakState.On",
                        name = "s_cloak",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -14 },
                        scale = { 1.3, 1 }
                    } }
            }
        }
    },
    ["springloadedshoes.xml"] = {
        sp = {
            s_foot1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 26
            },
            s_foot2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 27
            },
            s_pogoStick = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 16
            }
        },
        an = {
            {
                t = "CurveAnimationFloat",
                name = "a_Offset",
                time = 700,
                loop = true,
                onState = "MotionY.No",
                curves = { {
                        name = "ClothingOffsetFromShoes",
                        kf = { { 0, 0 }, { 0.07, 0 }, { 0.25, -15 }, { 0.5, -18 }, { 0.75, -15 }, { 0.93, 0 }, { 1, 0 } }
                    } }
            },
            {
                t = "CurveAnimationVec3",
                name = "a_PoleScale",
                time = 700,
                loop = true,
                onState = "MotionY.No",
                curves = { {
                        name = "poleScale",
                        kf = { { 0, 1, 0.2, 1 }, { 0.07, 1, 0.2, 1 }, { 0.25, 1, 0.4, 1 }, { 0.5, 1, 0.4, 1 }, { 0.75, 1, 0.4, 1 }, { 0.93, 1, 0.2, 1 }, { 1, 1, 0.2, 1 } }
                    } }
            },
            {
                t = "CurveAnimationVec3",
                name = "a_PoleOffset",
                time = 700,
                loop = true,
                onState = "MotionY.No",
                curves = { {
                        name = "poleOffset",
                        kf = { { 0, 0, -1, 0 }, { 0.07, 0, -1, 0 }, { 0.25, 0, 0, 0 }, { 0.5, 0, 0, 0 }, { 0.75, 0, 0, 0 }, { 0.93, 0, -1, 0 }, { 1, 0, -1, 0 } }
                    } }
            },
            {
                t = "CurveAnimationVec3",
                name = "a_PoleScaleAir",
                time = 700,
                loop = true,
                onState = "MotionY.Yes",
                curves = { {
                        name = "poleScale",
                        kf = { { 0, 1, 0.4, 1 } }
                    } }
            },
            {
                t = "CurveAnimationVec3",
                name = "a_PoleScaleManne",
                time = 700,
                loop = true,
                onState = "MotionY.Mannequin",
                curves = { {
                        name = "poleScale",
                        kf = { { 0, 1, 0.15, 1 } }
                    } }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_OffsetAir",
                time = 700,
                loop = true,
                onState = "MotionY.Yes",
                curves = { {
                        name = "ClothingOffsetFromShoes",
                        kf = { { 0, 0 } }
                    } }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_LeftFoot",
                time = 700,
                loop = true,
                onState = "MotionY.No",
                curves = { {
                        name = "leftFoot",
                        kf = { { 0, -1 }, { 0.07, -1 }, { 0.25, 0 }, { 0.5, 0 }, { 0.75, 0 }, { 0.93, -1 }, { 1, -1 } }
                    } }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_RightFoot",
                time = 700,
                loop = true,
                onState = "MotionY.No",
                curves = { {
                        name = "rightFoot",
                        kf = { { 0, -1 }, { 0.07, -1 }, { 0.25, 0 }, { 0.5, 0 }, { 0.75, 0 }, { 0.93, -1 }, { 1, -1 } }
                    } }
            }
        },
        sm = { {
                name = "MotionY",
                states = { "No", "Yes", "Mannequin" },
                tr = { {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        from = "No|Yes",
                        to = "Mannequin",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    } }
            } },
        opt = {
            ClothingOffsetFromShoes = -5,
            UserNameOffset = 14,
            IgnorePunchTypeCheck = true
        },
        var = {
            ClothingOffsetFromShoes = 0,
            leftFoot = 0,
            rightFoot = 0,
            poleScale = { 1, 0.3, 1 },
            poleOffset = { 0, 0, 0 },
            leftFootYPos = { 0, 0, 0 },
            rightFootYPos = { 0, 0, 0 }
        },
        rr = {
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = "leftFoot",
                            foot2dy = "rightFoot",
                            foot1y = "leftFoot",
                            foot2y = "rightFoot"
                        }
                    }, {
                        t = "MusicSource",
                        onAction = "JUMP",
                        MusicFile = "audio/trampoline.wav"
                    } }
            },
            RenderShoes = {
                acts = {
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                onState = "MotionY.No",
                                v = "poleOffset"
                            }, {
                                t = "Scale",
                                v = "poleScale"
                            }, {
                                t = "SpriteRender",
                                name = "s_pogoStick",
                                align = "UPPER_CENTER",
                                off = { -4, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_pogoStick",
                                align = "UPPER_CENTER",
                                off = { 8, 0 }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "leftFootYPos"
                            }, {
                                t = "SpriteRender",
                                name = "s_foot1",
                                align = "DOWN_CENTER"
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "rightFootYPos"
                            }, {
                                t = "SpriteRender",
                                name = "s_foot2",
                                align = "DOWN_CENTER"
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsAction",
                                            v = "BUILD",
                                            op = "Equal"
                                        }, {
                                            t = "IsAction",
                                            v = "PUNCH",
                                            op = "Equal"
                                        }, {
                                            t = "IsVariableFloat",
                                            v = 0.1,
                                            n = "speed.y",
                                            op = "Greater",
                                            abs = true
                                        } }
                                }
                            }, {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    armAngle = 0
                                }
                            }, {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    armAngle = 0
                                }
                            } }
                    }
                }
            }
        }
    },
    ["ssparkspaintinbackpack.xml"] = {
        sp = {
            s_Canister = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 10
            },
            s_Grenade = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 23
            },
            s_HitParticles = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 23
            },
            s_InkDrop = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 23
            },
            s_PaintBall = {
                s = "particles2.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 11
            },
            s_PaintDrop = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 9
            },
            s_PaintSplat = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 23
            },
            s_Strap = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 18
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Canister",
                sprite = "s_Canister",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 0, 10 }, { 1, 10 }, { 2, 10 }, { 3, 10 }, { 4, 10 }, { 5, 10 } }
            }, {
                t = "SpriteAnimation",
                name = "a_HitParticles",
                sprite = "s_HitParticles",
                time = 300,
                frames = { { 19, 23 }, { 20, 23 }, { 21, 23 } }
            }, {
                t = "SpriteAnimation",
                name = "a_InkDrop",
                sprite = "s_InkDrop",
                time = 800,
                frames = { { 23, 23 }, { 24, 23 }, { 25, 23 }, { 26, 23 }, { 27, 23 }, { 28, 23 }, { 29, 23 }, { 30, 23 } }
            } },
        opt = {
            IncludeAllActions = true,
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
            Drops = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 10
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_InkDrop"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 20,
                            rMax = 40,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
                        } }
                }
            },
            DropsDestroy = {
                updateStage = "OnDestroyedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 20
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_InkDrop"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 20,
                            rMax = 40,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
                        } }
                }
            },
            Hit = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_HitParticles"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            HitDestroy = {
                updateStage = "OnDestroyedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_HitParticles"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            PaintBall = {
                updateStage = "OnPaintTile",
                secondary = "PaintSplat",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 22, -22 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_PaintBall"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            },
            PaintDrops = {
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -8, 8 },
                            max = { -8, 8.1 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 10
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_PaintDrop"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 20,
                            rMax = 40,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
                        } }
                }
            },
            PaintSplat = {
                secondary = "PaintDrops",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.4
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_PaintSplat"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            Punch = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 25, -22 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Grenade"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -180,
                            max = 180
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 200
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Canister",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            RenderFrontpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Strap",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "NORMAL"
                        }
                    } }
            }
        }
    },
    ["staffofthenorthstar.xml"] = {
        sp = {
            s_staff = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 11
            },
            s_punchSparkleMain = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 12
            },
            s_punchSparkleTrail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 12
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_staff",
                sprite = "s_staff",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 0, 11 }, { 1, 11 }, { 2, 11 }, { 3, 11 } }
            } },
        sm = { {
                name = "Action",
                states = { "OnGround", "InAir", "Punching" },
                tr = { {
                        from = "InAir|Punching",
                        to = "OnGround",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "OnGround|Punching",
                        to = "InAir",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "OnGround|InAir",
                        to = "Punching",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            } },
        opt = {
            DefaultRenderMannequinHandItem = false,
            HideParticlesOnTransform = false,
            RenderBackArmBuild = true,
            IncludeAllActions = true,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true
        },
        ps = {
            ps_mainPunchSparkleMain = {
                updateStage = "OnPunchStart",
                secondary = "ps_trail",
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -48 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchSparkleMain"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -60, -35 },
                            max = { 60, -25 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            },
            ps_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 80
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchSparkleTrail"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -120,
                            max = 120
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, -2 },
                            max = { 2, 2 }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.5, 0.5 },
                            max = { 1, 1 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.InAir",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -140
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.OnGround|Action.Punching",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -90
                        }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderBackHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "Translate",
                        onState = "Action.OnGround",
                        v = { -3, 3, 0 }
                    }, {
                        t = "Translate",
                        onState = "Action.InAir",
                        v = { -6, 2, 0 }
                    }, {
                        t = "Rotate",
                        onState = "Action.InAir",
                        v = { 50, 0, 0, 1 }
                    }, {
                        t = "Translate",
                        onState = "Action.Punching",
                        v = { -3, 3, 0 }
                    }, {
                        t = "Rotate",
                        onState = "Action.Punching",
                        v = { 20, 0, 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_staff",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            }
        }
    },
    ["starryaura.xml"] = {
        sp = {
            Sprite33 = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 8
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "Animation34",
                sprite = "Sprite33",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 0, 8 }, { 1, 8 }, { 2, 8 }, { 3, 8 }, { 4, 8 }, { 5, 8 } }
            } },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = false
                        }
                    }, {
                        t = "SpriteRender",
                        name = "Sprite33",
                        align = "DOWN_CENTER",
                        shadow = false
                    } }
            }
        }
    },
    ["stelle.xml"] = {
        sp = {
            stelle = {
                s = "stelle.png",
                w = 242,
                h = 200
            },
            p_effect = {
                s = "stelleeff.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "stelle_idle",
                sprite = "stelle",
                time = 7000,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 3, 0 }, { 1, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 3, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "stelle_walk",
                sprite = "stelle",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "stelle_jump",
                sprite = "stelle",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 3 }, { 1, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "stelle_fall",
                sprite = "stelle",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 2, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "stelle_punch",
                sprite = "stelle",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 3, 3 }, { 4, 3 }, { 0, 4 }, { 1, 4 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Jump|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            UserNameOffset = 40,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true
        },
        ps = {
            puncheffect = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -22 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "p_effect"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        } }
                }
            }
        },
        rr = {
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "puncheffect"
                    } }
            },
            OnDrawCustomOutline = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = { 0.42, 0.42 }
                        }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "stelle",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "puncheffect"
                    } }
            }
        }
    },
    ["stormcrown.xml"] = {
        sp = {
            dirtSprite1 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 19
            },
            dirtSprite2 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 19
            },
            dirtSprite3 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 19
            },
            s_backWind = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 9
            },
            s_crown = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 0
            },
            s_frontWind = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 9
            },
            s_hatWind = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 12
            },
            s_lightning = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 7
            },
            s_lightning2 = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 19
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_backWind",
                sprite = "s_backWind",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 0, 9 }, { 1, 9 }, { 3, 9 }, { 4, 9 }, { 5, 9 }, { 6, 9 }, { 7, 9 }, { 2, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontWind",
                sprite = "s_frontWind",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 2, 9 }, { 7, 9 }, { 6, 9 }, { 5, 9 }, { 4, 9 }, { 3, 9 }, { 1, 9 }, { 0, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_hatWind",
                sprite = "s_hatWind",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 0, 12 }, { 1, 12 }, { 2, 12 }, { 3, 12 }, { 4, 12 }, { 5, 12 }, { 6, 12 }, { 7, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_lightning",
                sprite = "s_lightning",
                time = 900,
                loop = true,
                auto = true,
                frames = { { 27, 31 }, { 26, 31 }, { 25, 31 }, { 24, 31 }, { 23, 31 }, { 22, 31 }, { 21, 31 }, { 20, 31 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_lightning2",
                sprite = "s_lightning2",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 19, 19 }, { 20, 19 }, { 21, 19 }, { 22, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "dirt1",
                sprite = "dirtSprite1",
                time = 100,
                frames = { { 0, 19 }, { 0, 20 }, { 0, 21 }, { 0, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "dirt2",
                sprite = "dirtSprite2",
                time = 124,
                frames = { { 1, 19 }, { 1, 20 }, { 1, 21 }, { 1, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "dirt3",
                sprite = "dirtSprite3",
                time = 150,
                frames = { { 2, 19 }, { 2, 20 }, { 2, 21 } }
            }
        },
        opt = {
            UserNameOffset = 25
        },
        ps = {
            dirtOrbit1 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            maxScale = 1,
                            hasOrbit = true,
                            hOrbitPeriod = -1000,
                            hAmplitude = 20,
                            hTimeOffset = 0,
                            vAmplitude = 4,
                            vOrbitPeriod = 1000,
                            vTimeOffset = 0,
                            minScale = 0.3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "dirtSprite1"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        } }
                }
            },
            dirtOrbit2 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -23 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.0625
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            maxScale = 1,
                            hasOrbit = true,
                            hOrbitPeriod = -1250,
                            hAmplitude = 26,
                            hTimeOffset = -500,
                            vAmplitude = -3,
                            vOrbitPeriod = 1250,
                            vTimeOffset = -500,
                            minScale = 0.3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "dirtSprite2"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.125
                        } }
                }
            },
            dirtOrbit3 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -36 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.075
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            maxScale = 1,
                            hasOrbit = true,
                            hOrbitPeriod = -1500,
                            hAmplitude = 30,
                            hTimeOffset = -1000,
                            vAmplitude = 7,
                            vOrbitPeriod = 1500,
                            vTimeOffset = -1000,
                            minScale = 0.3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "dirtSprite3"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = {}
            },
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_PORTRAIT"
                                } }
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 1, 0 }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_backWind",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, 6 },
                        tint = { 255, 255, 255, 255 }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "dirtOrbit1"
                    }, {
                        t = "ParticleSystemRender",
                        name = "dirtOrbit2"
                    }, {
                        t = "ParticleSystemRender",
                        name = "dirtOrbit3"
                    }, {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_frontWind",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, 6 },
                        tint = { 255, 255, 255, 120 }
                    } }
            },
            RenderHat = {
                acts = {
                    {
                        t = "Group",
                        acts = {
                            {
                                t = "ContextUpdate",
                                type = "SetFlip",
                                sets = {
                                    flip = { 0, 0 }
                                }
                            },
                            {
                                t = "SpriteRender",
                                name = "s_backWind",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -35 },
                                scale = { 0.5, 0.5 },
                                tint = { 255, 255, 255, 255 }
                            },
                            {
                                t = "SpriteRender",
                                name = "s_backWind",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -35 },
                                scale = { 0.5, 0.5 },
                                tint = { 255, 255, 255, 255 }
                            },
                            {
                                t = "ContextUpdate",
                                type = "SetFlip",
                                sets = {
                                    flip = { -1, 0 }
                                }
                            },
                            {
                                t = "SpriteRender",
                                name = "s_lightning2",
                                align = "DOWN_CENTER",
                                blend = "ADDITIVE",
                                shadow = false,
                                off = { 0, -32 },
                                scale = { 0.8, 0.8 },
                                tint = { 255, 255, 255, 120 }
                            },
                            {
                                t = "SpriteRender",
                                name = "s_lightning2",
                                align = "DOWN_CENTER",
                                blend = "ADDITIVE",
                                shadow = false,
                                off = { 0, -32 },
                                scale = { 0.8, 0.8 },
                                tint = { 120, 200, 255, 120 }
                            },
                            {
                                t = "SpriteRender",
                                name = "s_frontWind",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -35 },
                                scale = { 0.5, 0.5 },
                                tint = { 255, 255, 255, 120 }
                            },
                            {
                                t = "SpriteRender",
                                name = "s_lightning",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -32 },
                                scale = { 0.8, 0.8 },
                                tint = { 255, 255, 255, 180 }
                            }
                        }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_crown",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -16 }
                    }
                }
            }
        }
    },
    ["studentherogloves.xml"] = {
        sp = {
            Glove = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 11
            },
            Lightning = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 9
            },
            Trail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 16
            },
            Punch = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 16
            },
            PunchParticle = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 4
            },
            PunchParticleTrail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 16
            },
            Hit = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 4
            },
            HitParticle = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 16
            },
            Muzzle = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 16
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "Lightning_Anim",
                sprite = "Lightning",
                time = 910,
                loop = true,
                onAction = "IDLE",
                frames = { { 4, 9 }, { 5, 9 }, { 6, 9 }, { 7, 9 }, { 8, 9 }, { 9, 9 }, { 10, 9 }, { 11, 9 }, { 12, 9 }, { 13, 9 }, { 14, 9 }, { 15, 9 }, { 8, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "Trail_Anim",
                sprite = "Trail",
                time = 800,
                frames = { { 20, 16 }, { 21, 16 }, { 22, 16 }, { 23, 16 }, { 24, 16 }, { 25, 16 }, { 26, 16 }, { 27, 16 } }
            } },
        opt = {
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true
        },
        ps = {
            punch_particleTrail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -5, -15 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "PunchParticleTrail"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 5, 1 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        } }
                }
            },
            punch_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "PunchParticle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = false
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0
                        } }
                }
            },
            particle_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.15
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "Trail"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 1 }, { 1, 2, 1 } }
                        } }
                }
            },
            hitPieces_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "HitParticle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0.3, 0.3 } }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 80,
                            rMax = 150,
                            useFacing = false
                        } }
                }
            },
            hit_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "Hit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 1 } }
                        } }
                }
            },
            muzzle_particle = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -2, 8 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "Muzzle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 2, 2 } }
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "WALK|JUMP|FALL",
                        name = "particle_trail"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onAction = "IDLE",
                        name = "Lightning",
                        align = "DOWN_CENTER",
                        shadow = false
                    } }
            },
            RenderBehind = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "particle_trail"
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "Glove",
                        align = "UPPER_CENTER"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "PUNCH",
                        name = "muzzle_particle"
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "punch_particleTrail"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "punch_particle"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hitPieces_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hitPieces_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_particleTrail"
                    }, {
                        t = "ParticleSystemOff",
                        name = "particle_trail"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hitPieces_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "muzzle_particle"
                    } }
            }
        }
    },
    ["stuffinspet.xml"] = {
        sp = {
            s_Pet = {
                s = "bb_page1.png",
                w = 128,
                h = 128,
                fx = 0,
                fy = 0
            },
            s_Chest = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 21
            },
            s_Punch = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 6
            },
            s_tileFeather = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 26
            },
            s_curvedFeather = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 6
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PetIdle",
                sprite = "s_Pet",
                time = 400,
                loop = true,
                onState = "Action.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PetPunch",
                sprite = "s_Pet",
                time = 300,
                loop = true,
                onState = "Action.Punch",
                frames = { { 0, 2 }, { 6, 0 } }
            } },
        sm = { {
                name = "Action",
                states = { "None", "Punch" },
                tr = { {
                        from = "Punch",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            } },
        opt = {
            NeedRenderPet = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            HideParticlesOnTransform = false,
            PetOffsetDuplication = { -48, 0 }
        },
        var = {
            projectile_angle = 0,
            projectile_offset = { 0, 0 }
        },
        ps = {
            PunchParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -8.1, -8.3 },
                            max = { 8.2, 8.8 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "SetVar",
                            n = "projectile_offset"
                        } }
                }
            },
            ps_tileFeather = {
                secondary = "ps_destroyFeatherSingle",
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tileFeather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.55
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "projectile_offset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "projectile_angle"
                        } }
                }
            },
            ps_destroyFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 10
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.035
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -20, -21 },
                            max = { 20, 0 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_curvedFeather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 30 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAngle",
                            kf = { { 0, 0 }, { 0.2, -15 }, { 0.4, 15 }, { 0.6, -15 }, { 0.8, 15 }, { 1, 0, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0, 0 }, { 0.2, -20, 0 }, { 0.4, 50, 0 }, { 0.6, -50, 0 }, { 0.8, 50, 0 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        } }
                }
            },
            ps_destroyFeatherSingle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.035
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.55
                        } }
                },
                pt = {
                    UseParentEmitterAngle = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_curvedFeather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 30 }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "finalAngle",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0, 0 }, { 0.2, -20, 0 }, { 0.4, 50, 0 }, { 0.6, -50, 0 }, { 0.8, 50, 0 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        } }
                }
            }
        },
        rr = {
            OnDamagedTile = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_tileFeather"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_destroyFeathers"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Chest",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Pet",
                        align = "DOWN_CENTER",
                        scale = { 0.35, 0.35 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Action.Punch",
                        name = "PunchParticle"
                    } }
            }
        }
    },
    ["swattruck.xml"] = {
        sp = {
            s_blob = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 2
            },
            s_flash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 1
            },
            s_foot1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 22
            },
            s_foot2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 23
            },
            s_hit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 2
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 1
            },
            s_turret = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_blob",
                sprite = "s_blob",
                time = 200,
                frames = { { 16, 2 }, { 17, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_idle1",
                sprite = "s_foot1",
                time = 200,
                loop = true,
                onState = "Mobility.Stationary",
                frames = { { 0, 22 }, { 1, 22 } }
            }, {
                t = "SpriteAnimation",
                name = "a_idle2",
                sprite = "s_foot2",
                time = 200,
                loop = true,
                onState = "Mobility.Stationary",
                frames = { { 0, 23 }, { 1, 23 } }
            }, {
                t = "SpriteAnimation",
                name = "a_move1",
                sprite = "s_foot1",
                time = 400,
                loop = true,
                onState = "Mobility.Moving",
                frames = { { 2, 22 }, { 3, 22 }, { 4, 22 }, { 5, 22 } }
            }, {
                t = "SpriteAnimation",
                name = "a_move2",
                sprite = "s_foot2",
                time = 400,
                loop = true,
                onState = "Mobility.Moving",
                frames = { { 2, 23 }, { 3, 23 }, { 4, 23 }, { 5, 23 } }
            } },
        sm = { {
                name = "Mobility",
                states = { "Stationary", "Moving" },
                tr = { {
                        from = "Moving",
                        to = "Stationary",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Stationary",
                        to = "Moving",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            }, {
                name = "Action",
                states = { "None", "Punch" },
                tr = { {
                        from = "Punch",
                        to = "None",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "None",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            }, {
                name = "Facing",
                states = { "Left", "Right" },
                tr = { {
                        from = "Right",
                        to = "Left",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Left",
                        to = "Right",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            } },
        opt = {
            ClothingOffsetFromShoes = -5,
            IsCar = true,
            IsVehicle = true,
            IsToRenderPants = false,
            IgnoreDefaultDamagedTileEffect = true,
            RenderShoesWithMermaidTail = true,
            IsRidingBird = true
        },
        var = {
            ["target.angle"] = 0,
            ["target.origin.offset"] = { 0, 0, 0 },
            ["turret.Rotation"] = 0,
            ["transform.turret.offset"] = { 16, -8, 0 },
            ["turret.offset"] = { 16, -26, 0 }
        },
        ps = {
            p_flash = {
                em = {
                    att = "contextRotation",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_flash"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
                        } }
                }
            },
            p_hit = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_hit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.2, 1.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            p_hitBlob = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 10
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_blob"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 60,
                            rMax = 80,
                            useFacing = false
                        } }
                }
            },
            p_punch = {
                em = {
                    att = "contextRotation",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        } }
                }
            }
        },
        rr = {
            RenderShoes = {
                acts = {
                    {
                        t = "SpriteRender",
                        name = "s_foot1",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 12, 8 }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_foot2",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 12, 8 }
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "turret.Rotation",
                        rhs = "target.angle",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "target.origin.offset",
                        rhs = "turret.offset",
                        op = "Set"
                    },
                    {
                        t = "Translate",
                        v = { 16, -26, 0 }
                    },
                    {
                        t = "Rotate",
                        v = "turret.Rotation",
                        force = true
                    },
                    {
                        t = "Group",
                        onState = "Facing.Left",
                        acts = { {
                                t = "Rotate",
                                v = { 180, 0, 0, 1 }
                            }, {
                                t = "Translate",
                                v = { 6, 0, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_turret"
                            }, {
                                t = "Translate",
                                v = { 27, 1, 0 }
                            }, {
                                t = "Rotate",
                                v = { 180, 0, 0, 1 }
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "IsRenderMod",
                                                    v = "RENDER_MOD_MINI_YOU"
                                                } }
                                        }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        onState = "Action.Punch",
                                        name = "p_flash"
                                    }, {
                                        t = "Translate",
                                        v = { 15, 0, 0 }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        onState = "Action.Punch",
                                        name = "p_punch"
                                    } }
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Facing.Right",
                        acts = { {
                                t = "Translate",
                                v = { 6, 0, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_turret"
                            }, {
                                t = "Translate",
                                v = { 27, 1, 0 }
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "IsRenderMod",
                                                    v = "RENDER_MOD_MINI_YOU"
                                                } }
                                        }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        onState = "Action.Punch",
                                        name = "p_flash"
                                    }, {
                                        t = "Translate",
                                        v = { -15, 0, 0 }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        onState = "Action.Punch",
                                        name = "p_punch"
                                    } }
                            } }
                    }
                }
            },
            RenderTransform = {
                acts = {
                    {
                        t = "SpriteRender",
                        name = "s_foot1",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 12, 24 }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_foot2",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 12, 24 }
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "turret.Rotation",
                        rhs = "target.angle",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "target.origin.offset",
                        rhs = "transform.turret.offset",
                        op = "Set"
                    },
                    {
                        t = "Translate",
                        v = { 16, -8, 0 }
                    },
                    {
                        t = "Rotate",
                        v = "turret.Rotation",
                        force = true
                    },
                    {
                        t = "Group",
                        onState = "Facing.Left",
                        acts = { {
                                t = "Rotate",
                                v = { 180, 0, 0, 1 }
                            }, {
                                t = "Translate",
                                v = { 6, 0, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_turret"
                            }, {
                                t = "Translate",
                                v = { 27, 1, 0 }
                            }, {
                                t = "Rotate",
                                v = { 180, 0, 0, 1 }
                            }, {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_MINI_YOU"
                                        } }
                                }
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Action.Punch",
                                name = "p_flash"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Action.Punch",
                                name = "p_punch"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Facing.Right",
                        acts = { {
                                t = "Translate",
                                v = { 6, 0, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_turret"
                            }, {
                                t = "Translate",
                                v = { 27, 1, 0 }
                            }, {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_MINI_YOU"
                                        } }
                                }
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Action.Punch",
                                name = "p_flash"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Action.Punch",
                                name = "p_punch"
                            } }
                    }
                }
            },
            OnPunchStart = {
                acts = {}
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            OnDamagedTile = {
                acts = {}
            },
            OnDestroyedTile = {
                acts = {}
            }
        }
    },
    ["swiftpiesauramantle.xml"] = {
        sp = {
            s_CapeBack = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 14
            },
            s_CapeFront = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 13
            },
            s_Hood = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 21
            },
            s_HoodBack = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 21
            },
            s_Angelic = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 13
            },
            s_Sparks = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 21
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_Sparks",
                sprite = "s_Sparks",
                frames = { { 10, 21 }, { 11, 21 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_CapeBackIdle",
                sprite = "s_CapeBack",
                time = 800,
                loop = true,
                onState = "PlayerState.Grounded",
                frames = { { 0, 14 }, { 1, 14 }, { 2, 14 }, { 3, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_CapeFrontIdle",
                sprite = "s_CapeFront",
                time = 800,
                loop = true,
                onState = "PlayerState.Grounded",
                frames = { { 0, 13 }, { 1, 13 }, { 2, 13 }, { 3, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_CapeBackJump",
                sprite = "s_CapeBack",
                time = 800,
                loop = true,
                onState = "PlayerState.Jump",
                frames = { { 4, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_CapeFrontJump",
                sprite = "s_CapeFront",
                time = 800,
                loop = true,
                onState = "PlayerState.Jump",
                frames = { { 4, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_CapeBackFall",
                sprite = "s_CapeBack",
                time = 400,
                loop = true,
                onState = "PlayerState.Fall",
                frames = { { 5, 14 }, { 6, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_CapeFrontFall",
                sprite = "s_CapeFront",
                time = 800,
                loop = true,
                onState = "PlayerState.Fall",
                frames = { { 5, 13 } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_Angelic_float",
                sprite = "s_Angelic",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 1500,
                        scale = 2
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_Angelic_opacity",
                sprite = "s_Angelic",
                loop = true,
                auto = true,
                params = { {
                        name = "alpha",
                        period = 1000,
                        scale = 0.25,
                        offset = 0.75
                    } }
            }
        },
        sm = {
            {
                name = "PlayerState",
                states = { "Grounded", "Fall", "Jump" },
                tr = { {
                        from = "Jump|Fall",
                        to = "Grounded",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Fall|Grounded",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Jump|Grounded",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            },
            {
                name = "HoodState",
                states = { "On", "Off" },
                tr = { {
                        from = "On",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "showHood"
                                } }
                        }
                    }, {
                        from = "Off",
                        to = "On",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "showHood"
                                } }
                        }
                    } }
            },
            {
                name = "StardustState",
                states = { "On", "Off" },
                tr = { {
                        from = "On",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "showStardust"
                                } }
                        }
                    }, {
                        from = "Off",
                        to = "On",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "showStardust"
                                } }
                        }
                    } }
            },
            {
                name = "AngelicState",
                states = { "On", "Off" },
                tr = { {
                        from = "On",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "showAngelic"
                                } }
                        }
                    }, {
                        from = "Off",
                        to = "On",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "showAngelic"
                                } }
                        }
                    } }
            },
            {
                name = "Zombie",
                states = { "On", "Off" },
                tr = { {
                        from = "On",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Off",
                        to = "On",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    } }
            }
        },
        var = {
            showHood = true,
            showStardust = true,
            showAngelic = true
        },
        ps = {
            ps_sparks_left = {
                updateStage = "AddClothingParticles",
                updateState = "StardustState.On",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 4
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Sparks"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 225,
                            aMax = 270,
                            rMin = 25,
                            rMax = 25,
                            useFacing = false
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -25, 0 },
                            max = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        } }
                }
            },
            ps_sparks_right = {
                updateStage = "AddClothingParticles",
                updateState = "StardustState.On",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 4
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Sparks"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 270,
                            aMax = 315,
                            rMin = 25,
                            rMax = 25,
                            useFacing = false
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, 0 },
                            max = { 25, 0 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "ps_sparks_left"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_sparks_right"
                    }, {
                        t = "SpriteRender",
                        onState = "AngelicState.On",
                        name = "s_Angelic",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -30 }
                    }, {
                        t = "SpriteRender",
                        name = "s_CapeBack",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -31 }
                    }, {
                        t = "SpriteRender",
                        onState = "HoodState.On",
                        name = "s_HoodBack",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -30 }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_STAR_FIGHTER_REBEL_RAIDER",
                                    slot = "SHOES"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_STAR_FIGHTER_IMPERIAL_ENFORCER",
                                    slot = "SHOES"
                                } }
                        }
                    }, {
                        t = "ContextUpdate",
                        onState = "Zombie.On",
                        type = "SetTint",
                        sets = {
                            forceTint = true,
                            tint = { 111, 217, 45 }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "HoodState.On",
                        name = "s_Hood",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -30 }
                    }, {
                        t = "SpriteRender",
                        name = "s_CapeFront",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -31 }
                    } }
            }
        }
    },
    ["theherta.xml"] = {
        sp = {
            s_body = {
                s = "theherta_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_projectile = {
                s = "theherta_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_body",
                time = 600,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_body",
                time = 450,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Punch",
                sprite = "s_body",
                time = 250,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Fall|Move|Jump|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall|Idle|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Fall|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Move|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true
        },
        ps = {
            projectile_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_projectile"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.2, 1.2 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 1 } }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            }
        },
        rr = {
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_body",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "projectile_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "projectile_particle"
                    } }
            }
        }
    }
};