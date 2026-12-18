-- Decompiled with Potassium's decompiler.

return {
    ["abyssalmegalodon.xml"] = {
        crack = {
            s = "megalodon_attack_fx.png",
            w = 64,
            h = 64,
            stages = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 } }
        },
        opt = {
            HideAvatarOnState = "Whale.BreachReveal|Whale.Transformed|Whale.DiveOut",
            UserNameOffset = 14,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            PlayDefaultPunchAudio = true
        },
        sp = {
            s_pet_back = {
                s = "megalodon_pet_back_16f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_pet_front = {
                s = "megalodon_pet_front_16f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_breach_in = {
                s = "megalodon_breach_in_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_breach_rev = {
                s = "megalodon_breach_in_12f.png",
                w = 256,
                h = 256,
                fx = 2,
                fy = 1
            },
            s_whale_idle = {
                s = "megalodon_idle_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_hover = {
                s = "megalodon_hover_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_walk = {
                s = "megalodon_walk_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_swim = {
                s = "megalodon_swim_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_jump = {
                s = "megalodon_jump_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_fall = {
                s = "megalodon_fall_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_whale_punch = {
                s = "megalodon_punch_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_dive_out = {
                s = "megalodon_dive_out_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_dive_rev = {
                s = "megalodon_dive_out_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 1
            },
            s_walk_fx = {
                s = "megalodon_walk_fx_8f.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_whale_wake = {
                s = "megalodon_wake_8f.png",
                w = 96,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_fish = {
                s = "megalodon_particles.png",
                w = 48,
                h = 48,
                fx = 0,
                fy = 0
            },
            s_drop = {
                s = "megalodon_particles.png",
                w = 48,
                h = 48,
                fx = 3,
                fy = 0
            },
            s_bubble = {
                s = "megalodon_particles.png",
                w = 48,
                h = 48,
                fx = 5,
                fy = 0
            },
            s_star = {
                s = "megalodon_particles.png",
                w = 48,
                h = 48,
                fx = 7,
                fy = 0
            },
            s_baby_shot = {
                s = "megalodon_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_baby_hit = {
                s = "megalodon_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 1
            },
            s_whale_jet = {
                s = "megalodon_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
            },
            s_whale_hit = {
                s = "megalodon_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 3
            },
            s_block_break = {
                s = "megalodon_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_pet_back",
                sprite = "s_pet_back",
                time = 1920,
                loop = true,
                onState = "Whale.Normal",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_pet_front",
                sprite = "s_pet_front",
                time = 1920,
                loop = true,
                onState = "Whale.Normal",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_breach_in",
                sprite = "s_breach_in",
                time = 270,
                loop = false,
                onState = "Whale.BreachEngulf",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_breach_rev",
                sprite = "s_breach_rev",
                time = 330,
                loop = false,
                onState = "Whale.BreachReveal",
                frames = { { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_idle",
                sprite = "s_whale_idle",
                time = 960,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_hover",
                sprite = "s_whale_hover",
                time = 960,
                loop = true,
                onState = "Motion.Hover",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_walk",
                sprite = "s_whale_walk",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_swim",
                sprite = "s_whale_swim",
                time = 620,
                loop = true,
                onState = "Motion.Fly",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_jump",
                sprite = "s_whale_jump",
                time = 480,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_fall",
                sprite = "s_whale_fall",
                time = 560,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_punch",
                sprite = "s_whale_punch",
                time = 340,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_dive_out",
                sprite = "s_dive_out",
                time = 180,
                loop = false,
                onState = "Whale.DiveOut",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_dive_rev",
                sprite = "s_dive_rev",
                time = 220,
                loop = false,
                onState = "Whale.DiveReveal",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_walk_fx",
                sprite = "s_walk_fx",
                time = 520,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_wake",
                sprite = "s_whale_wake",
                time = 560,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fish",
                sprite = "s_fish",
                time = 300,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_drop",
                sprite = "s_drop",
                time = 250,
                loop = false,
                frames = { { 3, 0 }, { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_bubble",
                sprite = "s_bubble",
                time = 250,
                loop = false,
                frames = { { 5, 0 }, { 6, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_star",
                sprite = "s_star",
                time = 250,
                loop = false,
                frames = { { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_baby_shot",
                sprite = "s_baby_shot",
                auto = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_baby_hit",
                sprite = "s_baby_hit",
                auto = false,
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_jet",
                sprite = "s_whale_jet",
                auto = false,
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 6, 2 }, { 7, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_whale_hit",
                sprite = "s_whale_hit",
                auto = false,
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 }, { 7, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_block_break",
                sprite = "s_block_break",
                auto = false,
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 }, { 7, 4 } }
            }
        },
        sm = {
            {
                name = "Whale",
                states = { "Normal", "BreachEngulf", "BreachReveal", "Transformed", "DiveOut", "DiveReveal" },
                tr = { {
                        from = "Normal|DiveReveal",
                        to = "BreachEngulf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachEngulf",
                        to = "DiveReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachEngulf",
                        to = "BreachReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_breach_in"
                                } }
                        }
                    }, {
                        from = "BreachReveal|Transformed",
                        to = "DiveOut",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachReveal",
                        to = "Transformed",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_breach_rev"
                                } }
                        }
                    }, {
                        from = "DiveOut",
                        to = "DiveReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_dive_out"
                                } }
                        }
                    }, {
                        from = "DiveReveal",
                        to = "Normal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_dive_rev"
                                } }
                        }
                    } }
            },
            {
                name = "Motion",
                states = { "Idle", "Move", "Hover", "Fly", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Idle|Move|Hover|Fly|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    },
                    {
                        from = "Punch|Move|Hover|Fly|Jump|Fall",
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
                        from = "Punch|Idle|Hover|Fly|Jump|Fall",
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
                        from = "Punch|Idle|Move|Hover|Fly|Fall",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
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
                        from = "Punch|Idle|Move|Fly|Jump|Fall",
                        to = "Hover",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 12,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|Idle|Move|Hover|Jump|Fall",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 12,
                                    n = "speed.x",
                                    op = "GreaterOrEqual",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|Idle|Move|Hover|Fly|Jump",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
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
                        from = "Punch|Idle|Move|Hover|Fly|Jump",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }
                }
            }
        },
        ps = {
            ps_walkRipple = {
                em = {
                    p = { {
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
                            v = 0.16
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_walk_fx"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.52
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.65, 0.65 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -6, 6 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_walkFish = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.55,
                            max = 1.15
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -4 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_fish"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.65,
                            max = 0.92
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -48, -96 },
                            max = { 48, -66 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 220 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.52, 0.52 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_walkDrops = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.14,
                            max = 0.24
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -2 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_drop"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.35,
                            max = 0.55
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -34, -48 },
                            max = { 34, -16 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 150 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_walkBubbles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.28,
                            max = 0.52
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
                            v = "s_bubble"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.7,
                            max = 1.1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -16, -34 },
                            max = { 16, -16 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.42, 0.42 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.9 }, { 0.7, 0.9 }, { 1, 0 } }
                        } }
                }
            },
            ps_whaleWake = {
                em = {
                    p = { {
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
                            v = 0.14
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_whale_wake"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.56
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.85, 0.85 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -24, 6 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_whaleSurfDrops = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.1,
                            max = 0.18
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -6 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_drop"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.65
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -56, -68 },
                            max = { 56, -22 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 175 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_breachSplash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_drop"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.55,
                            max = 0.9
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -80, -75 },
                            max = { 80, 5 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 165 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_swimBubbles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.18,
                            max = 0.34
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_bubble"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.6,
                            max = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -28, -22 },
                            max = { 28, 12 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.46, 0.46 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.95 }, { 0.7, 0.85 }, { 1, 0 } }
                        } }
                }
            },
            ps_swimStars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.26,
                            max = 0.46
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.85
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -32, -20 },
                            max = { 32, 20 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.42, 0.42 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_babyShot = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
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
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_baby_shot"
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
                            v = 0.28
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
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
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
            ps_babyHit = {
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
                            v = "s_baby_hit"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.34
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.85, 0.85 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_whaleJet = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 18, -18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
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
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_whale_jet"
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
                            v = 0.3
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
                            k = "Set",
                            n = "initialScale",
                            v = { 0.95, 0.95 }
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
            ps_whaleHit = {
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
                            v = "s_whale_hit"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.38
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_hitDrops = {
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
                            v = 4
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 4
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_drop"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.32,
                            max = 0.52
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -55, -60 },
                            max = { 55, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 175 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.42, 0.42 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_blockBreak = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "s_block_break"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.46
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.05, 1.05 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_breakBubbles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 5
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_bubble"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.45,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -65, -65 },
                            max = { 65, 15 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.48, 0.48 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_breakStars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 3
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.7
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -70 },
                            max = { 70, 25 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.48, 0.48 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.55, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = {}
            },
            RenderBehind = {
                val = "playerCenter",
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
                        onState = "Whale.Normal",
                        name = "s_pet_back",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    } }
            },
            RenderInFront = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Whale.Normal",
                        name = "s_pet_front",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Whale.BreachEngulf",
                        name = "s_breach_in",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Whale.BreachReveal",
                        name = "s_breach_rev",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "Group",
                        onState = "Whale.Transformed",
                        acts = {
                            {
                                t = "SpriteRender",
                                onState = "Motion.Idle",
                                name = "s_whale_idle",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Hover",
                                name = "s_whale_hover",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Move",
                                name = "s_whale_walk",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Fly",
                                name = "s_whale_swim",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Jump",
                                name = "s_whale_jump",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Fall",
                                name = "s_whale_fall",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Punch",
                                name = "s_whale_punch",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Whale.DiveOut",
                        name = "s_dive_out",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Whale.DiveReveal",
                        name = "s_dive_rev",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_babyShot"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_babyHit"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_whaleJet"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_whaleHit"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_hitDrops"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_blockBreak"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_breakBubbles"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_breakStars"
                    }
                }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Normal",
                        name = "ps_babyShot"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Transformed",
                        name = "ps_whaleJet"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Normal",
                        name = "ps_babyHit"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Transformed",
                        name = "ps_whaleHit"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Transformed",
                        name = "ps_hitDrops"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_blockBreak"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_breakBubbles"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Whale.Transformed",
                        name = "ps_breakStars"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_babyShot"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_babyHit"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_whaleJet"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_whaleHit"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_hitDrops"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_blockBreak"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_breakBubbles"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_breakStars"
                    } }
            },
            AddClothingParticles = {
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
                        t = "Group",
                        onState = "Whale.Normal",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_walkRipple"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_walkFish"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_walkDrops"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_walkBubbles"
                            } }
                    }, {
                        t = "Group",
                        onState = "Whale.Transformed",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_whaleWake"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_whaleSurfDrops"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_swimBubbles"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_swimStars"
                            } }
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE|JUMPTRIPLE",
                        name = "ps_breachSplash"
                    } }
            }
        }
    },
    ["azurephoenix.xml"] = {
        crack = {
            s = "azure_phoenix_attack_fx.png",
            w = 64,
            h = 64,
            stages = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 } }
        },
        opt = {
            HideAvatarOnState = "Phoenix.BreachReveal|Phoenix.Transformed|Phoenix.DiveOut",
            UserNameOffset = 14,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            PlayDefaultPunchAudio = true
        },
        sp = {
            s_w_idle = {
                s = "azure_phoenix_wings_idle_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_w_glide = {
                s = "azure_phoenix_wings_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_w_burst = {
                s = "azure_phoenix_wings_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_w_triple = {
                s = "azure_phoenix_wings_triple_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_w_fly = {
                s = "azure_phoenix_wings_triple_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_w_flyfx = {
                s = "azure_phoenix_wings_fly_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_w_jfx1 = {
                s = "azure_phoenix_wings_jump_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_w_jfx2 = {
                s = "azure_phoenix_wings_jump_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_w_tfx = {
                s = "azure_phoenix_wings_triple_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_feather = {
                s = "azure_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_gold = {
                s = "azure_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 3,
                fy = 0
            },
            s_star = {
                s = "azure_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 5,
                fy = 0
            },
            s_breach_in = {
                s = "azure_phoenix_morph_in_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_breach_rev = {
                s = "azure_phoenix_morph_in_12f.png",
                w = 256,
                h = 256,
                fx = 1,
                fy = 1
            },
            s_phx_idle = {
                s = "azure_phoenix_idle_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_hover = {
                s = "azure_phoenix_hover_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_walk = {
                s = "azure_phoenix_walk_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_fly = {
                s = "azure_phoenix_fly_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_jump = {
                s = "azure_phoenix_jump_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_fall = {
                s = "azure_phoenix_fall_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_punch = {
                s = "azure_phoenix_punch_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_dive_out = {
                s = "azure_phoenix_morph_out_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_dive_rev = {
                s = "azure_phoenix_morph_out_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 1
            },
            s_phx_wake = {
                s = "azure_phoenix_wake_8f.png",
                w = 96,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_wing_shot = {
                s = "azure_phoenix_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_wing_hit = {
                s = "azure_phoenix_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 1
            },
            s_phx_bolt = {
                s = "azure_phoenix_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
            },
            s_phx_hit = {
                s = "azure_phoenix_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 3
            },
            s_block_break = {
                s = "azure_phoenix_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_w_idle",
                sprite = "s_w_idle",
                time = 730,
                loop = true,
                onState = "Wing.Ground",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_glide",
                sprite = "s_w_glide",
                time = 360,
                loop = true,
                onState = "Wing.Glide",
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_burst",
                sprite = "s_w_burst",
                time = 240,
                loop = false,
                onState = "Wing.Burst",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_triple",
                sprite = "s_w_triple",
                time = 240,
                loop = false,
                onState = "Wing.Super",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_fly",
                sprite = "s_w_fly",
                time = 300,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_flyfx",
                sprite = "s_w_flyfx",
                time = 530,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_jfx1",
                sprite = "s_w_jfx1",
                time = 400,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_jfx2",
                sprite = "s_w_jfx2",
                time = 450,
                loop = false,
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_tfx",
                sprite = "s_w_tfx",
                time = 470,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_feather",
                sprite = "s_feather",
                time = 300,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_gold",
                sprite = "s_gold",
                time = 200,
                loop = false,
                frames = { { 3, 0 }, { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_star",
                sprite = "s_star",
                time = 300,
                loop = false,
                frames = { { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_breach_in",
                sprite = "s_breach_in",
                time = 260,
                loop = false,
                onState = "Phoenix.BreachEngulf",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_breach_rev",
                sprite = "s_breach_rev",
                time = 400,
                loop = false,
                onState = "Phoenix.BreachReveal",
                frames = { { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_idle",
                sprite = "s_phx_idle",
                time = 800,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_hover",
                sprite = "s_phx_hover",
                time = 800,
                loop = true,
                onState = "Motion.Hover",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_walk",
                sprite = "s_phx_walk",
                time = 640,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_fly",
                sprite = "s_phx_fly",
                time = 600,
                loop = true,
                onState = "Motion.Fly",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_jump",
                sprite = "s_phx_jump",
                time = 460,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_fall",
                sprite = "s_phx_fall",
                time = 500,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_punch",
                sprite = "s_phx_punch",
                time = 340,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_dive_out",
                sprite = "s_dive_out",
                time = 200,
                loop = false,
                onState = "Phoenix.DiveOut",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_dive_rev",
                sprite = "s_dive_rev",
                time = 240,
                loop = false,
                onState = "Phoenix.DiveReveal",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_wake",
                sprite = "s_phx_wake",
                time = 520,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_wing_shot",
                sprite = "s_wing_shot",
                auto = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_wing_hit",
                sprite = "s_wing_hit",
                auto = false,
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_bolt",
                sprite = "s_phx_bolt",
                auto = false,
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 6, 2 }, { 7, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_hit",
                sprite = "s_phx_hit",
                auto = false,
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 }, { 7, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_block_break",
                sprite = "s_block_break",
                auto = false,
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 }, { 7, 4 } }
            }
        },
        sm = {
            {
                name = "Phoenix",
                states = { "Normal", "BreachEngulf", "BreachReveal", "Transformed", "DiveOut", "DiveReveal" },
                tr = { {
                        from = "Normal|DiveReveal",
                        to = "BreachEngulf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachEngulf",
                        to = "DiveReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachEngulf",
                        to = "BreachReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_breach_in"
                                } }
                        }
                    }, {
                        from = "BreachReveal|Transformed",
                        to = "DiveOut",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachReveal",
                        to = "Transformed",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_breach_rev"
                                } }
                        }
                    }, {
                        from = "DiveOut",
                        to = "DiveReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_dive_out"
                                } }
                        }
                    }, {
                        from = "DiveReveal",
                        to = "Normal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_dive_rev"
                                } }
                        }
                    } }
            },
            {
                name = "Wing",
                states = { "Ground", "Glide", "Burst", "Super", "Fly" },
                tr = {
                    {
                        from = "Glide|Burst|Super|Fly",
                        to = "Ground",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Burst|Fly",
                        to = "Super",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPTRIPLE"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Fly|Super",
                        to = "Burst",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_w_triple"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_w_triple"
                                } }
                        }
                    },
                    {
                        from = "Burst",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_w_burst"
                                } }
                        }
                    },
                    {
                        from = "Glide",
                        to = "Fly",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Fly",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Ground",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }
                }
            },
            {
                name = "Motion",
                states = { "Idle", "Move", "Hover", "Fly", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Idle|Move|Hover|Fly|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    },
                    {
                        from = "Punch|Move|Hover|Fly|Jump|Fall",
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
                        from = "Punch|Idle|Hover|Fly|Jump|Fall",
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
                        from = "Punch|Idle|Move|Hover|Fly|Fall",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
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
                        from = "Punch|Idle|Move|Fly|Jump|Fall",
                        to = "Hover",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 12,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|Idle|Move|Hover|Fly|Jump",
                        to = "Hover",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|Idle|Move|Hover|Fly|Jump|Fall",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 12,
                                    n = "speed.x",
                                    op = "GreaterOrEqual",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|Idle|Move|Hover|Fly|Jump",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }
                }
            }
        },
        ps = {
            ps_jump1 = {
                em = {
                    p = { {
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
                            v = "s_w_jfx1"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                }
            },
            ps_jump2 = {
                em = {
                    p = { {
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
                            v = "s_w_jfx2"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                }
            },
            ps_triple = {
                em = {
                    p = { {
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
                            v = "s_w_tfx"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.47
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_feathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 6
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.7,
                            max = 1.1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -50 },
                            max = { 70, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -200,
                            max = 200
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_goldFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 7
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_gold"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1.2
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -95, -70 },
                            max = { 95, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -240,
                            max = 240
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_stars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -20 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.9
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -80, -80 },
                            max = { 80, 20 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_flySparks = {
                em = {
                    p = { {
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
                            v = 0.14
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 8 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -25, 30 },
                            max = { 25, 70 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_phxWake = {
                em = {
                    p = { {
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
                            v = 0.14
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_phx_wake"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.52
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.85, 0.85 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -22, 6 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_phxFlyFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.16,
                            max = 0.3
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -8, -14 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.6,
                            max = 0.95
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -38, -18 },
                            max = { 24, 38 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 75 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.45, 0.45 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_wingShot = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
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
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_wing_shot"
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
                            v = 0.28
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
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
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
            ps_wingHit = {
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
                            v = "s_wing_hit"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.34
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.85, 0.85 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_phxBolt = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 18, -18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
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
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_phx_bolt"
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
                            v = 0.3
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
                            k = "Set",
                            n = "initialScale",
                            v = { 0.95, 0.95 }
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
            ps_phxHit = {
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
                            v = "s_phx_hit"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.38
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_hitFeathers = {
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
                            v = 4
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 4
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.35,
                            max = 0.58
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -55, -60 },
                            max = { 55, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 145 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.42, 0.42 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_blockBreak = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "s_block_break"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.46
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.05, 1.05 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_breakFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 5
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.45,
                            max = 0.82
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -65, -65 },
                            max = { 65, 15 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 145 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -200,
                            max = 200
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.48, 0.48 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_breakStars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 4
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 4
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.72
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -70 },
                            max = { 70, 25 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.48, 0.48 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.55, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = {}
            },
            RenderBehind = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "Group",
                        onState = "Phoenix.Normal",
                        acts = { {
                                t = "SpriteRender",
                                onState = "Wing.Fly",
                                name = "s_w_flyfx",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                onState = "Wing.Ground",
                                name = "s_w_idle",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                onState = "Wing.Glide",
                                name = "s_w_glide",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                onState = "Wing.Burst",
                                name = "s_w_burst",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                onState = "Wing.Super",
                                name = "s_w_triple",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                onState = "Wing.Fly",
                                name = "s_w_fly",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            } }
                    }
                }
            },
            RenderInFront = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Phoenix.BreachEngulf",
                        name = "s_breach_in",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Phoenix.BreachReveal",
                        name = "s_breach_rev",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "Group",
                        onState = "Phoenix.Transformed",
                        acts = {
                            {
                                t = "SpriteRender",
                                onState = "Motion.Idle",
                                name = "s_phx_idle",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Hover",
                                name = "s_phx_hover",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Move",
                                name = "s_phx_walk",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Fly",
                                name = "s_phx_fly",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Jump",
                                name = "s_phx_jump",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Fall",
                                name = "s_phx_fall",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Punch",
                                name = "s_phx_punch",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Phoenix.DiveOut",
                        name = "s_dive_out",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Phoenix.DiveReveal",
                        name = "s_dive_rev",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_wingShot"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_wingHit"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_phxBolt"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_phxHit"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_hitFeathers"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_blockBreak"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_breakFeathers"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_breakStars"
                    }
                }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Normal",
                        name = "ps_wingShot"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Transformed",
                        name = "ps_phxBolt"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Normal",
                        name = "ps_wingHit"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Transformed",
                        name = "ps_phxHit"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Transformed",
                        name = "ps_hitFeathers"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_blockBreak"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_breakFeathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Transformed",
                        name = "ps_breakStars"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_wingShot"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_wingHit"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_phxBolt"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_phxHit"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_hitFeathers"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_blockBreak"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_breakFeathers"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_breakStars"
                    } }
            },
            AddClothingParticles = {
                acts = {
                    {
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
                    },
                    {
                        t = "Group",
                        onState = "Phoenix.Normal",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPSTART",
                                name = "ps_jump1"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPDOUBLE",
                                name = "ps_jump2"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPDOUBLE",
                                name = "ps_feathers"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPTRIPLE",
                                name = "ps_triple"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPTRIPLE",
                                name = "ps_goldFeathers"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPTRIPLE",
                                name = "ps_stars"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Wing.Fly",
                                name = "ps_flySparks"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Phoenix.Transformed",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_phxWake"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_phxFlyFeathers"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_flySparks"
                            } }
                    },
                    {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE|JUMPTRIPLE",
                        name = "ps_goldFeathers"
                    }
                }
            }
        }
    },
    ["solarphoenix.xml"] = {
        crack = {
            s = "solar_phoenix_attack_fx.png",
            w = 64,
            h = 64,
            stages = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 } }
        },
        opt = {
            HideAvatarOnState = "Phoenix.BreachReveal|Phoenix.Transformed|Phoenix.DiveOut",
            UserNameOffset = 14,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            PlayDefaultPunchAudio = true
        },
        sp = {
            s_w_idle = {
                s = "solar_phoenix_wings_idle_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_w_glide = {
                s = "solar_phoenix_wings_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_w_burst = {
                s = "solar_phoenix_wings_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_w_triple = {
                s = "solar_phoenix_wings_triple_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_w_fly = {
                s = "solar_phoenix_wings_triple_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_w_flyfx = {
                s = "solar_phoenix_wings_fly_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_w_jfx1 = {
                s = "solar_phoenix_wings_jump_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_w_jfx2 = {
                s = "solar_phoenix_wings_jump_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_w_tfx = {
                s = "solar_phoenix_wings_triple_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_feather = {
                s = "solar_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_gold = {
                s = "solar_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 3,
                fy = 0
            },
            s_star = {
                s = "solar_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 5,
                fy = 0
            },
            s_breach_in = {
                s = "solar_phoenix_morph_in_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_breach_rev = {
                s = "solar_phoenix_morph_in_12f.png",
                w = 256,
                h = 256,
                fx = 1,
                fy = 1
            },
            s_phx_idle = {
                s = "solar_phoenix_idle_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_hover = {
                s = "solar_phoenix_hover_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_walk = {
                s = "solar_phoenix_walk_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_fly = {
                s = "solar_phoenix_fly_12f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_jump = {
                s = "solar_phoenix_jump_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_fall = {
                s = "solar_phoenix_fall_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_phx_punch = {
                s = "solar_phoenix_punch_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_dive_out = {
                s = "solar_phoenix_morph_out_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 0
            },
            s_dive_rev = {
                s = "solar_phoenix_morph_out_8f.png",
                w = 256,
                h = 256,
                fx = 0,
                fy = 1
            },
            s_phx_wake = {
                s = "solar_phoenix_wake_8f.png",
                w = 96,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_wing_shot = {
                s = "solar_phoenix_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_wing_hit = {
                s = "solar_phoenix_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 1
            },
            s_phx_bolt = {
                s = "solar_phoenix_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
            },
            s_phx_hit = {
                s = "solar_phoenix_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 3
            },
            s_block_break = {
                s = "solar_phoenix_attack_fx.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_w_idle",
                sprite = "s_w_idle",
                time = 730,
                loop = true,
                onState = "Wing.Ground",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_glide",
                sprite = "s_w_glide",
                time = 360,
                loop = true,
                onState = "Wing.Glide",
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_burst",
                sprite = "s_w_burst",
                time = 240,
                loop = false,
                onState = "Wing.Burst",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_triple",
                sprite = "s_w_triple",
                time = 240,
                loop = false,
                onState = "Wing.Super",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_fly",
                sprite = "s_w_fly",
                time = 300,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_flyfx",
                sprite = "s_w_flyfx",
                time = 530,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_jfx1",
                sprite = "s_w_jfx1",
                time = 400,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_jfx2",
                sprite = "s_w_jfx2",
                time = 450,
                loop = false,
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_w_tfx",
                sprite = "s_w_tfx",
                time = 470,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_feather",
                sprite = "s_feather",
                time = 300,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_gold",
                sprite = "s_gold",
                time = 200,
                loop = false,
                frames = { { 3, 0 }, { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_star",
                sprite = "s_star",
                time = 300,
                loop = false,
                frames = { { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_breach_in",
                sprite = "s_breach_in",
                time = 260,
                loop = false,
                onState = "Phoenix.BreachEngulf",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_breach_rev",
                sprite = "s_breach_rev",
                time = 400,
                loop = false,
                onState = "Phoenix.BreachReveal",
                frames = { { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_idle",
                sprite = "s_phx_idle",
                time = 800,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_hover",
                sprite = "s_phx_hover",
                time = 800,
                loop = true,
                onState = "Motion.Hover",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_walk",
                sprite = "s_phx_walk",
                time = 640,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_fly",
                sprite = "s_phx_fly",
                time = 600,
                loop = true,
                onState = "Motion.Fly",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_jump",
                sprite = "s_phx_jump",
                time = 460,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_fall",
                sprite = "s_phx_fall",
                time = 500,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_punch",
                sprite = "s_phx_punch",
                time = 340,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_dive_out",
                sprite = "s_dive_out",
                time = 200,
                loop = false,
                onState = "Phoenix.DiveOut",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_dive_rev",
                sprite = "s_dive_rev",
                time = 240,
                loop = false,
                onState = "Phoenix.DiveReveal",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_wake",
                sprite = "s_phx_wake",
                time = 520,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_wing_shot",
                sprite = "s_wing_shot",
                auto = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_wing_hit",
                sprite = "s_wing_hit",
                auto = false,
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_bolt",
                sprite = "s_phx_bolt",
                auto = false,
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 6, 2 }, { 7, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_phx_hit",
                sprite = "s_phx_hit",
                auto = false,
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 }, { 7, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_block_break",
                sprite = "s_block_break",
                auto = false,
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 }, { 7, 4 } }
            }
        },
        sm = {
            {
                name = "Phoenix",
                states = { "Normal", "BreachEngulf", "BreachReveal", "Transformed", "DiveOut", "DiveReveal" },
                tr = { {
                        from = "Normal|DiveReveal",
                        to = "BreachEngulf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachEngulf",
                        to = "DiveReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachEngulf",
                        to = "BreachReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_breach_in"
                                } }
                        }
                    }, {
                        from = "BreachReveal|Transformed",
                        to = "DiveOut",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isTransformed"
                                } }
                        }
                    }, {
                        from = "BreachReveal",
                        to = "Transformed",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_breach_rev"
                                } }
                        }
                    }, {
                        from = "DiveOut",
                        to = "DiveReveal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_dive_out"
                                } }
                        }
                    }, {
                        from = "DiveReveal",
                        to = "Normal",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_dive_rev"
                                } }
                        }
                    } }
            },
            {
                name = "Wing",
                states = { "Ground", "Glide", "Burst", "Super", "Fly" },
                tr = {
                    {
                        from = "Glide|Burst|Super|Fly",
                        to = "Ground",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Burst|Fly",
                        to = "Super",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPTRIPLE"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Fly|Super",
                        to = "Burst",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_w_triple"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_w_triple"
                                } }
                        }
                    },
                    {
                        from = "Burst",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_w_burst"
                                } }
                        }
                    },
                    {
                        from = "Glide",
                        to = "Fly",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Fly",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Ground",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }
                }
            },
            {
                name = "Motion",
                states = { "Idle", "Move", "Hover", "Fly", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Idle|Move|Hover|Fly|Jump|Fall",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    },
                    {
                        from = "Punch|Move|Hover|Fly|Jump|Fall",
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
                        from = "Punch|Idle|Hover|Fly|Jump|Fall",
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
                        from = "Punch|Idle|Move|Hover|Fly|Fall",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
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
                        from = "Punch|Idle|Move|Fly|Jump|Fall",
                        to = "Hover",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 12,
                                    n = "speed.x",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|Idle|Move|Hover|Fly|Jump",
                        to = "Hover",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|Idle|Move|Hover|Fly|Jump|Fall",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 12,
                                    n = "speed.x",
                                    op = "GreaterOrEqual",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "LessOrEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -15,
                                    n = "speed.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|Idle|Move|Hover|Fly|Jump",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 15,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }
                }
            }
        },
        ps = {
            ps_jump1 = {
                em = {
                    p = { {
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
                            v = "s_w_jfx1"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                }
            },
            ps_jump2 = {
                em = {
                    p = { {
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
                            v = "s_w_jfx2"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                }
            },
            ps_triple = {
                em = {
                    p = { {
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
                            v = "s_w_tfx"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.47
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_feathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 6
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.7,
                            max = 1.1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -50 },
                            max = { 70, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -200,
                            max = 200
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_goldFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 7
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_gold"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1.2
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -95, -70 },
                            max = { 95, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -240,
                            max = 240
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_stars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -20 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.9
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -80, -80 },
                            max = { 80, 20 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_flySparks = {
                em = {
                    p = { {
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
                            v = 0.14
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 8 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -25, 30 },
                            max = { 25, 70 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_phxWake = {
                em = {
                    p = { {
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
                            v = 0.14
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_phx_wake"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.52
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.85, 0.85 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -22, 6 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_phxFlyFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.16,
                            max = 0.3
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -8, -14 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.6,
                            max = 0.95
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -38, -18 },
                            max = { 24, 38 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 75 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.45, 0.45 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_wingShot = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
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
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_wing_shot"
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
                            v = 0.28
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
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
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
            ps_wingHit = {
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
                            v = "s_wing_hit"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.34
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.85, 0.85 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_phxBolt = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 18, -18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        }, {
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
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_phx_bolt"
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
                            v = 0.3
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
                            k = "Set",
                            n = "initialScale",
                            v = { 0.95, 0.95 }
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
            ps_phxHit = {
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
                            v = "s_phx_hit"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.38
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_hitFeathers = {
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
                            v = 4
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 4
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.35,
                            max = 0.58
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -55, -60 },
                            max = { 55, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 145 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -180,
                            max = 180
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.42, 0.42 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_blockBreak = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "s_block_break"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.46
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.05, 1.05 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        } }
                }
            },
            ps_breakFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 5
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.45,
                            max = 0.82
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -65, -65 },
                            max = { 65, 15 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 145 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -200,
                            max = 200
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.48, 0.48 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_breakStars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 4
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 4
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.4,
                            max = 0.72
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -70 },
                            max = { 70, 25 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.48, 0.48 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.55, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = {}
            },
            RenderBehind = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "Group",
                        onState = "Phoenix.Normal",
                        acts = { {
                                t = "SpriteRender",
                                onState = "Wing.Fly",
                                name = "s_w_flyfx",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                onState = "Wing.Ground",
                                name = "s_w_idle",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                onState = "Wing.Glide",
                                name = "s_w_glide",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                onState = "Wing.Burst",
                                name = "s_w_burst",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                onState = "Wing.Super",
                                name = "s_w_triple",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "SpriteRender",
                                onState = "Wing.Fly",
                                name = "s_w_fly",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -16 },
                                scale = { 0.5, 0.5 }
                            } }
                    }
                }
            },
            RenderInFront = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Phoenix.BreachEngulf",
                        name = "s_breach_in",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Phoenix.BreachReveal",
                        name = "s_breach_rev",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "Group",
                        onState = "Phoenix.Transformed",
                        acts = {
                            {
                                t = "SpriteRender",
                                onState = "Motion.Idle",
                                name = "s_phx_idle",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Hover",
                                name = "s_phx_hover",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Move",
                                name = "s_phx_walk",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Fly",
                                name = "s_phx_fly",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Jump",
                                name = "s_phx_jump",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Fall",
                                name = "s_phx_fall",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            },
                            {
                                t = "SpriteRender",
                                onState = "Motion.Punch",
                                name = "s_phx_punch",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, -14 },
                                scale = { 0.5, 0.5 }
                            }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Phoenix.DiveOut",
                        name = "s_dive_out",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Phoenix.DiveReveal",
                        name = "s_dive_rev",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -14 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_wingShot"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_wingHit"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_phxBolt"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_phxHit"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_hitFeathers"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_blockBreak"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_breakFeathers"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_breakStars"
                    }
                }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Normal",
                        name = "ps_wingShot"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Transformed",
                        name = "ps_phxBolt"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Normal",
                        name = "ps_wingHit"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Transformed",
                        name = "ps_phxHit"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Transformed",
                        name = "ps_hitFeathers"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_blockBreak"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_breakFeathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Phoenix.Transformed",
                        name = "ps_breakStars"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_wingShot"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_wingHit"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_phxBolt"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_phxHit"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_hitFeathers"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_blockBreak"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_breakFeathers"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_breakStars"
                    } }
            },
            AddClothingParticles = {
                acts = {
                    {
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
                    },
                    {
                        t = "Group",
                        onState = "Phoenix.Normal",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPSTART",
                                name = "ps_jump1"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPDOUBLE",
                                name = "ps_jump2"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPDOUBLE",
                                name = "ps_feathers"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPTRIPLE",
                                name = "ps_triple"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPTRIPLE",
                                name = "ps_goldFeathers"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPTRIPLE",
                                name = "ps_stars"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Wing.Fly",
                                name = "ps_flySparks"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Phoenix.Transformed",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Move",
                                name = "ps_phxWake"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_phxFlyFeathers"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_flySparks"
                            } }
                    },
                    {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE|JUMPTRIPLE",
                        name = "ps_goldFeathers"
                    }
                }
            }
        }
    },
    ["azurephoenixwings.xml"] = {
        sp = {
            s_idle = {
                s = "azure_phoenix_wings_idle_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_glide = {
                s = "azure_phoenix_wings_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_burst = {
                s = "azure_phoenix_wings_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_triple = {
                s = "azure_phoenix_wings_triple_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_fly = {
                s = "azure_phoenix_wings_triple_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_flyfx = {
                s = "azure_phoenix_wings_fly_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_jfx1 = {
                s = "azure_phoenix_wings_jump_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_jfx2 = {
                s = "azure_phoenix_wings_jump_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_tfx = {
                s = "azure_phoenix_wings_triple_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_feather = {
                s = "azure_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_gold = {
                s = "azure_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 3,
                fy = 0
            },
            s_star = {
                s = "azure_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 5,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_idle",
                time = 730,
                loop = true,
                onState = "Wing.Ground",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_glide",
                sprite = "s_glide",
                time = 360,
                loop = true,
                onState = "Wing.Glide",
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_burst",
                sprite = "s_burst",
                time = 240,
                loop = false,
                onState = "Wing.Burst",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_triple",
                sprite = "s_triple",
                time = 240,
                loop = false,
                onState = "Wing.Super",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fly",
                sprite = "s_fly",
                time = 300,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flyfx",
                sprite = "s_flyfx",
                time = 530,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jfx1",
                sprite = "s_jfx1",
                time = 400,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jfx2",
                sprite = "s_jfx2",
                time = 450,
                loop = false,
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_tfx",
                sprite = "s_tfx",
                time = 470,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_feather",
                sprite = "s_feather",
                time = 300,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_gold",
                sprite = "s_gold",
                time = 200,
                loop = false,
                frames = { { 3, 0 }, { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_star",
                sprite = "s_star",
                time = 300,
                loop = false,
                frames = { { 5, 0 }, { 6, 0 }, { 7, 0 } }
            }
        },
        sm = {
            {
                name = "Wing",
                states = { "Ground", "Glide", "Burst", "Super", "Fly" },
                tr = {
                    {
                        from = "Glide|Burst|Super|Fly",
                        to = "Ground",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Burst|Fly",
                        to = "Super",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPTRIPLE"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Fly|Super",
                        to = "Burst",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_triple"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_triple"
                                } }
                        }
                    },
                    {
                        from = "Burst",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_burst"
                                } }
                        }
                    },
                    {
                        from = "Glide",
                        to = "Fly",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Fly",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Ground",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }
                }
            }
        },
        ps = {
            ps_jump1 = {
                em = {
                    p = { {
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
                            v = "s_jfx1"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                }
            },
            ps_jump2 = {
                em = {
                    p = { {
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
                            v = "s_jfx2"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                }
            },
            ps_triple = {
                em = {
                    p = { {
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
                            v = "s_tfx"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.47
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_feathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 6
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.7,
                            max = 1.1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -50 },
                            max = { 70, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -200,
                            max = 200
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_goldFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 7
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_gold"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1.2
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -95, -70 },
                            max = { 95, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -240,
                            max = 240
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_stars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -20 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.9
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -80, -80 },
                            max = { 80, 20 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_flySparks = {
                em = {
                    p = { {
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
                            v = 0.14
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 8 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -25, 30 },
                            max = { 25, 70 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = {}
            },
            RenderBehind = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Fly",
                        name = "s_flyfx",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Ground",
                        name = "s_idle",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Glide",
                        name = "s_glide",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Burst",
                        name = "s_burst",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Super",
                        name = "s_triple",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Fly",
                        name = "s_fly",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    }
                }
            },
            AddClothingParticles = {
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
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART",
                        name = "ps_jump1"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_jump2"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_feathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_triple"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_goldFeathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_stars"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Wing.Fly",
                        name = "ps_flySparks"
                    } }
            }
        }
    },
    ["solarphoenixwings.xml"] = {
        sp = {
            s_idle = {
                s = "solar_phoenix_wings_idle_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_glide = {
                s = "solar_phoenix_wings_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_burst = {
                s = "solar_phoenix_wings_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_triple = {
                s = "solar_phoenix_wings_triple_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_fly = {
                s = "solar_phoenix_wings_triple_flap_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_flyfx = {
                s = "solar_phoenix_wings_fly_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_jfx1 = {
                s = "solar_phoenix_wings_jump_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_jfx2 = {
                s = "solar_phoenix_wings_jump_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 1,
                fy = 1
            },
            s_tfx = {
                s = "solar_phoenix_wings_triple_fx_3x3.png",
                w = 280,
                h = 280,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_feather = {
                s = "solar_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 0,
                fy = 0
            },
            s_gold = {
                s = "solar_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 3,
                fy = 0
            },
            s_star = {
                s = "solar_phoenix_wings_particles.png",
                w = 48,
                h = 48,
                smooth = true,
                fx = 5,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_idle",
                time = 730,
                loop = true,
                onState = "Wing.Ground",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_glide",
                sprite = "s_glide",
                time = 360,
                loop = true,
                onState = "Wing.Glide",
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_burst",
                sprite = "s_burst",
                time = 240,
                loop = false,
                onState = "Wing.Burst",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_triple",
                sprite = "s_triple",
                time = 240,
                loop = false,
                onState = "Wing.Super",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fly",
                sprite = "s_fly",
                time = 300,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flyfx",
                sprite = "s_flyfx",
                time = 530,
                loop = true,
                onState = "Wing.Fly",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jfx1",
                sprite = "s_jfx1",
                time = 400,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jfx2",
                sprite = "s_jfx2",
                time = 450,
                loop = false,
                frames = { { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_tfx",
                sprite = "s_tfx",
                time = 470,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_feather",
                sprite = "s_feather",
                time = 300,
                loop = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_gold",
                sprite = "s_gold",
                time = 200,
                loop = false,
                frames = { { 3, 0 }, { 4, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_star",
                sprite = "s_star",
                time = 300,
                loop = false,
                frames = { { 5, 0 }, { 6, 0 }, { 7, 0 } }
            }
        },
        sm = {
            {
                name = "Wing",
                states = { "Ground", "Glide", "Burst", "Super", "Fly" },
                tr = {
                    {
                        from = "Glide|Burst|Super|Fly",
                        to = "Ground",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Burst|Fly",
                        to = "Super",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPTRIPLE"
                                } }
                        }
                    },
                    {
                        from = "Ground|Glide|Fly|Super",
                        to = "Burst",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_triple"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Super",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_triple"
                                } }
                        }
                    },
                    {
                        from = "Burst",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "a_burst"
                                } }
                        }
                    },
                    {
                        from = "Glide",
                        to = "Fly",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Fly",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isFlying"
                                } }
                        }
                    },
                    {
                        from = "Ground",
                        to = "Glide",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }
                }
            }
        },
        ps = {
            ps_jump1 = {
                em = {
                    p = { {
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
                            v = "s_jfx1"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                }
            },
            ps_jump2 = {
                em = {
                    p = { {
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
                            v = "s_jfx2"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                }
            },
            ps_triple = {
                em = {
                    p = { {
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
                            v = "s_tfx"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.47
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        } }
                }
            },
            ps_feathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 6
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.7,
                            max = 1.1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -70, -50 },
                            max = { 70, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -200,
                            max = 200
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_goldFeathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 7
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -14 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_gold"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1.2
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -95, -70 },
                            max = { 95, 10 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 90 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -240,
                            max = 240
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_stars = {
                em = {
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -20 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.9
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -80, -80 },
                            max = { 80, 20 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_flySparks = {
                em = {
                    p = { {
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
                            v = 0.14
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 8 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_star"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -25, 30 },
                            max = { 25, 70 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = {}
            },
            RenderBehind = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Fly",
                        name = "s_flyfx",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Ground",
                        name = "s_idle",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Glide",
                        name = "s_glide",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Burst",
                        name = "s_burst",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Super",
                        name = "s_triple",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Wing.Fly",
                        name = "s_fly",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 },
                        scale = { 0.5, 0.5 }
                    }
                }
            },
            AddClothingParticles = {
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
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART",
                        name = "ps_jump1"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_jump2"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_feathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_triple"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_goldFeathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPTRIPLE",
                        name = "ps_stars"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Wing.Fly",
                        name = "ps_flySparks"
                    } }
            }
        }
    },
    ["monkeydinoror.xml"] = {
        sp = {
            TEXAS_B1_IDLE = {
                s = "b1_monkey_idle.png",
                w = 340,
                h = 252,
                smooth = true,
                fx = 0,
                fy = 0
            },
            TEXAS_B1_WALK = {
                s = "b1_monkey_walk.png",
                w = 340,
                h = 252,
                smooth = true,
                fx = 0,
                fy = 0
            },
            TEXAS_B1_WALK_2 = {
                s = "b1_monkey_walk2.png",
                w = 340,
                h = 252,
                smooth = true,
                fx = 0,
                fy = 0
            },
            TEXAS_B1_JUMP_FALL = {
                s = "b1_monkey_jump.png",
                w = 340,
                h = 252,
                smooth = true,
                fx = 0,
                fy = 0
            },
            TEXAS_B1_PUNCH = {
                s = "b1_monkey_punch.png",
                w = 340,
                h = 252,
                smooth = true,
                fx = 0,
                fy = 0
            },
            TEXAS_B1_DANCE = {
                s = "b1_monkey_dance.png",
                w = 340,
                h = 252,
                smooth = true,
                fx = 0,
                fy = 0
            },
            TEXAS_B1_PARTICLES_1 = {
                s = "b1_monkey_32.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 0
            },
            TEXAS_B1_PARTICLES_2 = {
                s = "b1_monkey_32.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "TEXAS_B1_IDLE",
                sprite = "TEXAS_B1_IDLE",
                time = 800,
                loop = true,
                onState = "motion.idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "TEXAS_B1_WALK",
                sprite = "TEXAS_B1_WALK",
                time = 800,
                loop = false,
                onState = "motion.walk",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "TEXAS_B1_WALK_2",
                sprite = "TEXAS_B1_WALK_2",
                time = 700,
                loop = true,
                onState = "motion.walk2",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "TEXAS_B1_JUMP",
                sprite = "TEXAS_B1_JUMP_FALL",
                time = 400,
                loop = false,
                onState = "motion.jump",
                frames = { { 0, 0 }, { 1, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "TEXAS_B1_FALL",
                sprite = "TEXAS_B1_JUMP_FALL",
                time = 400,
                loop = true,
                onState = "motion.fall",
                frames = { { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "TEXAS_B1_PUNCH",
                sprite = "TEXAS_B1_PUNCH",
                time = 600,
                loop = true,
                onState = "motion.punch",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "TEXAS_B1_DANCE",
                sprite = "TEXAS_B1_DANCE",
                time = 2000,
                loop = true,
                onState = "motion.dance",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 } }
            }
        },
        sm = {
            {
                name = "motion",
                states = { "idle", "walk", "walk2", "jump", "fall", "punch", "dance" },
                tr = {
                    {
                        from = "walk2|fall|walk|jump|punch|dance",
                        to = "idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "pet.onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 8,
                                    n = "pet.velocity.x",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "jump|fall|idle|punch|dance",
                        to = "walk",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "pet.onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 8,
                                    n = "pet.velocity.x",
                                    op = "GreaterOrEqual",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DANCE",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "walk",
                        to = "walk2",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAnimationFinished",
                                    v = "TEXAS_B1_WALK"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "pet.onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 8,
                                    n = "pet.velocity.x",
                                    op = "GreaterOrEqual",
                                    abs = true
                                } }
                        }
                    },
                    {
                        from = "idle|walk|walk2|fall|punch|dance",
                        to = "jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "pet.onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -5,
                                    n = "pet.velocity.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "jump|idle|walk|walk2|punch|dance",
                        to = "fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "pet.onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -5,
                                    n = "pet.velocity.y",
                                    op = "GreaterOrEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "idle|walk|walk2|jump|fall|dance",
                        to = "punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    },
                    {
                        from = "idle|walk|walk2|jump|fall|punch",
                        to = "dance",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "DANCE"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "pet.onGround"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 8,
                                    n = "pet.velocity.x",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            NeedRenderPet = true,
            UsePetForceFaceTime = true,
            PunchSoundOverride = "HAND",
            DefaultRenderMannequinHandItem = false,
            HideParticlesOnTransform = false,
            RenderFrontArmInTheFront = true,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            IgnoreDefaultDamagedTileEffect = true,
            PetOffsetDuplication = { 0, 0 }
        },
        ps = {
            TEXAS_B1_PARTICLES = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -6, -14 },
                            max = { -5, -10 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 2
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "TEXAS_B1_PARTICLES_1"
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
                            n = "initialScale",
                            v = { 0.6, 0.6 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.3, 1 }, { 1, 0.75 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.8,
                            angle = 0
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.8,
                            angle = 20
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -360, -180, 180, 360 }
                        } }
                }
            },
            TEXAS_B1_PARTICLES_DUA = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                            v = "TEXAS_B1_PARTICLES_2"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.4, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.7, 0.7 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "TEXAS_B1_PARTICLES_1",
                        rotOff = true,
                        off = { 0, 3 },
                        scale = { 0.6, 0.6 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        onState = "motion.idle",
                        name = "TEXAS_B1_IDLE",
                        align = "DOWN_CENTER",
                        shadow = true,
                        off = { 0, 2 },
                        scale = { 0.266, 0.266 }
                    }, {
                        t = "SpriteRender",
                        onState = "motion.walk",
                        name = "TEXAS_B1_WALK",
                        align = "DOWN_CENTER",
                        shadow = true,
                        off = { 0, 2 },
                        scale = { 0.266, 0.266 }
                    }, {
                        t = "SpriteRender",
                        onState = "motion.walk2",
                        name = "TEXAS_B1_WALK_2",
                        align = "DOWN_CENTER",
                        shadow = true,
                        off = { 0, 2 },
                        scale = { 0.266, 0.266 }
                    }, {
                        t = "SpriteRender",
                        onState = "motion.jump|motion.fall",
                        name = "TEXAS_B1_JUMP_FALL",
                        align = "DOWN_CENTER",
                        shadow = true,
                        off = { 0, 2 },
                        scale = { 0.266, 0.266 }
                    }, {
                        t = "SpriteRender",
                        onState = "motion.punch",
                        name = "TEXAS_B1_PUNCH",
                        align = "DOWN_CENTER",
                        shadow = true,
                        off = { 0, 2 },
                        scale = { 0.266, 0.266 }
                    }, {
                        t = "SpriteRender",
                        onState = "motion.dance",
                        name = "TEXAS_B1_DANCE",
                        align = "DOWN_CENTER",
                        shadow = true,
                        off = { 0, 2 },
                        scale = { 0.266, 0.266 }
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 10,
                            ["PetWalkRunJump.followDist"] = 38
                        }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "ANGRY"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 1200,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
                        }
                    } }
            }
        }
    },
    ["astakatana.xml"] = {
        sp = {
            Blade = {
                s = "asta_katana.png",
                w = 48,
                h = 16,
                fx = 0,
                fy = 4
            },
            BlackFlash = {
                s = "asta_katana.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 0
            },
            DevilArm = {
                s = "asta_katana.png",
                w = 8,
                h = 10,
                fx = 6,
                fy = 8
            },
            SlashSprite = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 0
            },
            Spark = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "black_flash",
                sprite = "BlackFlash",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "devil_arm",
                sprite = "DevilArm",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 6, 8 }, { 7, 8 }, { 8, 8 }, { 9, 8 } }
            } },
        opt = {
            PunchSoundOverride = "HAND"
        },
        ps = {
            SlashShadow = {
                updateStage = "OnPunchStart",
                renderStage = "RenderHandItem",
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "SlashSprite"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.098, 0.086, 0.125 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = 1.25
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.9
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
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
            SlashParticle = {
                updateStage = "OnPunchStart",
                renderStage = "RenderInFront",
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "SlashSprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.925, 0.133, 0.149 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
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
            DevilBurst = {
                updateStage = "OnDamagedTile",
                renderStage = "RenderInFront",
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 6,
                            max = 9
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "Spark"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.306, 0.243 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.45,
                            max = 0.8
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 40,
                            rMax = 90,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            DevilBurstDark = {
                updateStage = "OnDamagedTile",
                renderStage = "RenderInFront",
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 3,
                            max = 5
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "Spark"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.098, 0.086, 0.125 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.45
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.4,
                            max = 0.65
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 30,
                            rMax = 70,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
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
                            animTime = 800,
                            armName = "arm2Angle"
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 60 }, { 0.3, 350 }, { 0.6, 350 }, { 0.99, 720 } }
                            } }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "SlashShadow"
                    }, {
                        t = "ParticleSystemOff",
                        name = "SlashParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "DevilBurst"
                    }, {
                        t = "ParticleSystemOff",
                        name = "DevilBurstDark"
                    } }
            },
            RenderHand = {
                acts = { {
                        t = "SpriteRender",
                        name = "DevilArm"
                    } }
            },
            RenderHandItem = {
                val = "17,3",
                acts = { {
                        t = "SpriteRender",
                        name = "Blade"
                    }, {
                        t = "SpriteRender",
                        name = "BlackFlash",
                        shadow = false
                    } }
            }
        }
    },
    ["celestialscarf.xml"] = {
        sp = {
            Tail = {
                s = "celestial_scarf.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 0
            },
            Collar = {
                s = "celestial_scarf.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 1
            },
            Aura = {
                s = "celestial_scarf.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 1
            },
            MoonFront = {
                s = "celestial_scarf.png",
                w = 16,
                h = 16,
                fx = 6,
                fy = 2
            },
            MoonBack = {
                s = "celestial_scarf.png",
                w = 16,
                h = 16,
                fx = 6,
                fy = 2
            },
            Sparkle = {
                s = "celestial_scarf.png",
                w = 16,
                h = 16,
                fx = 6,
                fy = 3
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "tail_flow",
                sprite = "Tail",
                time = 660,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "aura_flicker",
                sprite = "Aura",
                time = 640,
                loop = true,
                auto = true,
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "aura_breathe",
                sprite = "Aura",
                auto = true,
                params = { {
                        name = "scale.x",
                        period = 1800,
                        scale = 0.04
                    }, {
                        name = "scale.y",
                        period = 1800,
                        scale = 0.04
                    }, {
                        name = "alpha",
                        period = 1800,
                        scale = 0.3,
                        offset = 0.7
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "sparkle_twinkle",
                sprite = "Sparkle",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 6, 3 }, { 7, 3 }, { 8, 3 }, { 9, 3 } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "moon_orbit_front",
                sprite = "MoonFront",
                time = 2400,
                loop = true,
                auto = true,
                curves = { {
                        name = "pos",
                        kf = { { 0, 17, -6 }, { 0.0625, 15.71, -4.09 }, { 0.125, 12.02, -2.46 }, { 0.1875, 6.51, -1.38 }, { 0.25, 0, -1 }, { 0.3125, -6.51, -1.38 }, { 0.375, -12.02, -2.46 }, { 0.4375, -15.71, -4.09 }, { 0.5, -17, -6 }, { 0.5625, -15.71, -7.91 }, { 0.625, -12.02, -9.54 }, { 0.6875, -6.51, -10.62 }, { 0.75, 0, -11 }, { 0.8125, 6.51, -10.62 }, { 0.875, 12.02, -9.54 }, { 0.9375, 15.71, -7.91 }, { 1, 17, -6 } }
                    }, {
                        name = "alpha",
                        kf = { { 0, 1 }, { 0.5, 1 }, { 0.501, 0 }, { 0.999, 0 }, { 1, 1 } }
                    }, {
                        name = "scale",
                        kf = { { 0, 1, 1 }, { 0.25, 1.05, 1.05 }, { 0.5, 1, 1 }, { 1, 1, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "moon_orbit_back",
                sprite = "MoonBack",
                time = 2400,
                loop = true,
                auto = true,
                curves = { {
                        name = "pos",
                        kf = { { 0, 17, -6 }, { 0.0625, 15.71, -4.09 }, { 0.125, 12.02, -2.46 }, { 0.1875, 6.51, -1.38 }, { 0.25, 0, -1 }, { 0.3125, -6.51, -1.38 }, { 0.375, -12.02, -2.46 }, { 0.4375, -15.71, -4.09 }, { 0.5, -17, -6 }, { 0.5625, -15.71, -7.91 }, { 0.625, -12.02, -9.54 }, { 0.6875, -6.51, -10.62 }, { 0.75, 0, -11 }, { 0.8125, 6.51, -10.62 }, { 0.875, 12.02, -9.54 }, { 0.9375, 15.71, -7.91 }, { 1, 17, -6 } }
                    }, {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 0 }, { 0.501, 0.85 }, { 0.999, 0.85 }, { 1, 0 } }
                    }, {
                        name = "scale",
                        kf = { { 0, 1, 1 }, { 0.5, 1, 1 }, { 0.75, 0.85, 0.85 }, { 1, 1, 1 } }
                    } }
            }
        },
        ps = {
            StarTrail = {
                renderStage = "RenderInFront",
                em = {
                    p = { {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.07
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
                            v = "Sparkle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -26 },
                            max = { 6, -2 }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.6,
                            max = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 200,
                            aMax = 340,
                            rMin = 4,
                            rMax = 14,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 1,
                            max = 1.4
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = 0.45
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "WALK",
                        name = "StarTrail"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "StarTrail"
                    } }
            },
            RenderAura = {
                acts = { {
                        t = "SpriteRender",
                        name = "Aura",
                        shadow = false,
                        off = { 0, -1 }
                    } }
            },
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "SpriteRender",
                        name = "MoonBack",
                        shadow = false
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "Tail",
                        off = { 0, -16 }
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "Collar",
                        off = { 0, -16 }
                    } }
            },
            RenderInFront = {
                val = "playerCenter",
                acts = { {
                        t = "SpriteRender",
                        name = "MoonFront",
                        shadow = false
                    } }
            }
        }
    },
    ["godzillaclaw.xml"] = {
        sp = {
            ClawFront = {
                s = "godzilla_claw.png",
                w = 16,
                h = 16,
                fx = 0,
                fy = 12
            },
            ClawBack = {
                s = "godzilla_claw.png",
                w = 16,
                h = 16,
                fx = 4,
                fy = 12
            },
            Pet = {
                s = "godzilla_claw.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            Spark = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 2
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "claw_front_pulse",
                sprite = "ClawFront",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 0, 12 }, { 1, 12 }, { 2, 12 }, { 3, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "claw_back_pulse",
                sprite = "ClawBack",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 4, 12 }, { 5, 12 }, { 6, 12 }, { 7, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "pet_idle",
                sprite = "Pet",
                time = 600,
                loop = true,
                onState = "Pet.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "pet_walk",
                sprite = "Pet",
                time = 660,
                loop = true,
                onState = "Pet.Horizontal",
                frames = { { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 0, 1 }, { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "pet_jump",
                sprite = "Pet",
                time = 400,
                onState = "Pet.Up",
                frames = { { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "pet_fall",
                sprite = "Pet",
                time = 345,
                onState = "Pet.Down",
                frames = { { 6, 1 }, { 7, 1 }, { 0, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "pet_attack",
                sprite = "Pet",
                time = 360,
                loop = true,
                onState = "Pet.Punch",
                frames = { { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 6, 2 } }
            }
        },
        sm = {
            {
                name = "Pet",
                states = { "None", "Up", "Down", "Horizontal", "Punch" },
                tr = {
                    {
                        from = "Punch|Up|Down|Horizontal",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.length",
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
                        from = "Punch|None|Down|Horizontal",
                        to = "Up",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "pet.velocity.y",
                                    op = "Less"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|None|Up|Horizontal",
                        to = "Down",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.y",
                                    op = "Greater"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Punch|None|Down|Up",
                        to = "Horizontal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.x",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "pet.velocity.y",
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
                        from = "None|Up|Down|Horizontal",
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
            PetUpdatesFacing = true,
            PunchSoundOverride = "HAND"
        },
        ps = {
            AtomicBurst = {
                updateStage = "OnDamagedTile",
                renderStage = "RenderInFront",
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 5,
                            max = 8
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "Spark"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.35, 0.85, 1 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.45
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.4,
                            max = 0.75
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 40,
                            rMax = 85,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 60 }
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
                        name = "AtomicBurst"
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 20,
                            ["PetWalkRunJump.followDist"] = 40
                        }
                    } }
            },
            RenderBackHandItem = {
                val = "-2,4",
                acts = { {
                        t = "SpriteRender",
                        name = "ClawBack"
                    } }
            },
            RenderHandItem = {
                val = "-1,9",
                acts = { {
                        t = "SpriteRender",
                        name = "ClawFront"
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "Translate",
                        v = { 0, 4, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "Pet",
                        align = "DOWN_CENTER"
                    } }
            }
        }
    }
};