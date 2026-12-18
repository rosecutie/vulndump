-- Decompiled with Potassium's decompiler.

return {
    ["ridingsoapbar.xml"] = {
        sp = {
            s_LeftL = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 22
            },
            s_LeftR = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 22
            },
            s_RightL = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 23
            },
            s_RightR = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 23
            },
            s_bubble = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 6
            },
            s_bubblePop = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 6
            },
            s_legs = {
                s = "player_sit.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 0
            },
            s_liquid = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_bubble",
                sprite = "s_bubblePop",
                time = 400,
                frames = { { 28, 6 }, { 25, 6 }, { 26, 6 }, { 27, 6 } }
            }, {
                t = "SpriteAnimation",
                name = "a_liquid",
                sprite = "s_liquid",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 9, 2 }, { 10, 2 }, { 11, 2 }, { 12, 2 } }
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
                name = "Motion",
                states = { "Idle", "Moving", "Other" },
                tr = { {
                        from = "Moving|Other",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsSitting",
                                    v = false
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Idle|Other",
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
                    }, {
                        from = "Idle|Moving",
                        to = "Other",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    } }
            } },
        opt = {
            ClothingOffsetFromShoes = -13,
            UserNameOffset = 12,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false,
            IgnorePunchTypeCheck = true,
            ShoesShouldIgnoreRaptorLegsOffset = true
        },
        ps = {
            ps_bubbleIdle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 10 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.5,
                            max = 2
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
                            v = "s_bubble"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -20, 0 },
                            max = { 20, 0 }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.3,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 1.75,
                            max = 2.5
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -15, -20 },
                            max = { 15, -5 }
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_bubbleMove = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 10 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.25,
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
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 2,
                            max = 5
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_bubble"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -20, 0 },
                            max = { 20, 0 }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.3,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 1.5,
                            max = 2.5
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -30, -35 },
                            max = { 30, -5 }
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_bubblePop = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    UseParentScale = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_bubblePop"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 30 }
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
                                    v = "PUNCH"
                                } }
                        }
                    }, {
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
                            armAngle = 0
                        }
                    } }
            },
            RenderShoes = {
                acts = {
                    {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_MINI_YOU"
                                        }, {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_MANNEQUIN"
                                        } }
                                }
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Idle",
                                name = "ps_bubbleIdle"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Motion.Moving",
                                name = "ps_bubbleMove"
                            } }
                    },
                    {
                        t = "Translate",
                        v = { 0, 13, 0 }
                    },
                    {
                        t = "Group",
                        onState = "Facing.Right",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_LeftR",
                                alignL = "DOWN_LEFT",
                                alignR = "DOWN_RIGHT",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                name = "s_RightR",
                                alignL = "DOWN_RIGHT",
                                alignR = "DOWN_LEFT",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Facing.Left",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_LeftL",
                                alignL = "DOWN_LEFT",
                                alignR = "DOWN_RIGHT",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                name = "s_RightL",
                                alignL = "DOWN_RIGHT",
                                alignR = "DOWN_LEFT",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            } }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_legs",
                        tint = "SKINORPANTS",
                        off = { 1, -20 }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_liquid",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    }
                }
            }
        }
    },
    ["ridinsgtstuffins.xml"] = {
        sp = {
            s_Front = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 11
            },
            s_Back = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 12
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_front",
                sprite = "s_Front",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 9, 11 }, { 10, 11 }, { 11, 11 }, { 12, 11 } }
            }, {
                t = "SpriteAnimation",
                name = "a_back",
                sprite = "s_Back",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 9, 12 }, { 10, 12 }, { 11, 12 }, { 12, 12 } }
            } },
        opt = {
            PlayDefaultPunchAudio = true,
            ClothingOffsetFromShoes = -16,
            UserNameOffset = 16,
            RenderShoesWithMermaidTail = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsRidingBird = true,
            IgnorePunchTypeCheck = true,
            ShouldHover = true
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
            RenderBehind = {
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
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "Translate",
                        v = { 10, 15, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Back",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true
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
                        t = "Translate",
                        v = { 9, -11, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Front",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true
                    } }
            },
            Update = {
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
                                }, {
                                    t = "IsAction",
                                    v = "JUMP"
                                }, {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                }, {
                                    t = "IsAction",
                                    v = "JUMPSTART"
                                }, {
                                    t = "IsAction",
                                    v = "FALL"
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
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
                        }
                    } }
            }
        }
    },
    ["ridintruck.xml"] = {
        sp = {
            s_Trail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 26
            },
            s_Truck = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 5
            },
            s_TruckLights = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 6
            },
            s_shoe1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 14
            },
            s_shoe2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 15
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_Truck",
                onState = "Motion.Idle",
                frames = { { 12, 5 } }
            }, {
                t = "SpriteAnimation",
                name = "a_IdleLights",
                sprite = "s_TruckLights",
                onState = "Motion.Idle",
                frames = { { 12, 6 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_Truck",
                time = 400,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 } }
            }, {
                t = "SpriteAnimation",
                name = "a_MoveLights",
                sprite = "s_TruckLights",
                time = 400,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 12, 6 }, { 13, 6 }, { 14, 6 }, { 15, 6 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Trail",
                sprite = "s_Trail",
                time = 400,
                frames = { { 12, 26 }, { 13, 26 }, { 14, 26 }, { 15, 26 } }
            } },
        sm = {
            {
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
            },
            {
                name = "HMotion",
                states = { "Idle", "Moving" },
                tr = { {
                        from = "Moving",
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
                        to = "Moving",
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
            },
            {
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
            },
            {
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
            }
        },
        opt = {
            ClothingOffsetFromShoes = -14,
            IsRv = true,
            IgnorePunchTypeCheck = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            UserNameOffset = 10
        },
        ps = {
            ps_TrailB = {
                updateStage = "RenderShoes",
                updateState = "HMotion.Moving",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 38, -1 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.01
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
                            v = 5
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Trail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, 0 },
                            max = { 2, 0 }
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
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.8775, 0.8524, 0.0258 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 0.8578, 0.5379, 0.021 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.25, 0.25 }, { 1, 1, 1 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.15,
                            max = 0.25
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_TrailF = {
                updateStage = "RenderShoes",
                updateState = "HMotion.Moving",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 15, 1 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.01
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
                            v = 10
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Trail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, 0 },
                            max = { 2, 0 }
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
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.9713, 0.0245 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 0.9657, 0.6019, 0.0142 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.25, 0.25 }, { 1, 0.85, 0.85 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.15,
                            max = 0.25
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
                        t = "Group",
                        onState = "Motion.Moving",
                        acts = { {
                                t = "AvatarTransform",
                                onState = "Action.None",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    armAngle = -100
                                }
                            }, {
                                t = "AvatarTransform",
                                onState = "Action.None",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    armAngle = 0
                                }
                            } }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Moving|Action.Punch",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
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
                        name = "s_shoe2",
                        align = "DOWN_CENTER",
                        off = { 1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_shoe1",
                        align = "DOWN_CENTER",
                        off = { 1, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Tile.Light",
                        name = "s_Truck",
                        align = "DOWN_CENTER",
                        off = { 14, 14 }
                    }, {
                        t = "SpriteRender",
                        onState = "Tile.Dark",
                        name = "s_TruckLights",
                        align = "DOWN_CENTER",
                        off = { 14, 14 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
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
                        name = "ps_TrailB"
                    } }
            },
            RenderInFront = {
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
                        name = "ps_TrailF"
                    } }
            }
        }
    },
    ["riffstorm.xml"] = {
        sp = {
            s_guitarIdle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 1
            },
            s_guitarPunch = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 3,
                fy = 7
            },
            s_guitarPunchGlow = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 4,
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
                fy = 3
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
                fx = 10,
                fy = 3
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
                name = "a_shards",
                sprite = "s_shards",
                frames = { { 13, 3 }, { 14, 3 } }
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
                frames = { { 10, 3 }, { 11, 3 }, { 12, 3 } }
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
            ps_punchMist = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Punch",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 18, -6 }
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
                        } }
                },
                pt = {
                    autoLifeTimeToTarget = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_mist"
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
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 0.75 }, { 1, 0.5 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -5,
                            aMax = 5,
                            rMin = 100,
                            rMax = 150,
                            useFacing = false
                        } }
                }
            },
            ps_punchShards = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Punch",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 18, -6 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.15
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
                    autoLifeTimeToTarget = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_shards"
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
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.5 }, { 1, 1.5, 1 } }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -5,
                            aMax = 5,
                            rMin = 100,
                            rMax = 150,
                            useFacing = false
                        }, {
                            k = "OnFinish",
                            spawn = ""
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
            ps_onFinishSmoke = {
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
                            v = "s_mistFinish"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = true,
                            max = false
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 10,
                            rMax = 20,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 10 }
                        } }
                }
            },
            ps_onFinishEmber = {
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
            FrameCount = 3,
            RenderDefaultCracks = false,
            EndFrame = { 19, 3 }
        }
    },
    ["ringlordsmace.xml"] = {
        sp = {
            s_staff = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 4,
                fy = 10
            },
            s_chain = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 7
            },
            s_mist = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 7
            },
            s_punchCurve = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 0
            },
            s_hit = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 3
            }
        },
        an = {
            {
                t = "InterpolationVec4Animation",
                name = "a_idle",
                time = 600,
                onState = "Action.Idle",
                var = "chain_rotation",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_walk",
                time = 400,
                onState = "Action.Walk",
                var = "chain_rotation",
                tVal = { 90, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_fallFallStraight",
                time = 1000,
                onState = "Action.FallStraight",
                var = "chain_rotation",
                tVal = { 180, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_fallFallDiagonal",
                time = 400,
                onState = "Action.FallDiagonal",
                var = "chain_rotation",
                tVal = { 135, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_jumpJumpStraight",
                time = 1000,
                onState = "Action.JumpStraight",
                var = "chain_rotation",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_jumpJumpDiagonal",
                time = 400,
                onState = "Action.JumpDiagonal",
                var = "chain_rotation",
                tVal = { 45, 0, 0, 1 }
            },
            {
                t = "CurveAnimationVec4",
                name = "a_punch",
                time = 500,
                loop = true,
                onState = "Action.Punch",
                curves = { {
                        name = "chain_rotation",
                        kf = { { 0, -90, 0, 0, 1 }, { 1, -90, 0, 0, 1 } }
                    } }
            }
        },
        sm = {
            {
                name = "Action",
                states = { "Idle", "Walk", "JumpStraight", "JumpDiagonal", "FallStraight", "FallDiagonal", "Punch" },
                tr = {
                    {
                        from = "Walk|FallStraight|FallDiagonal|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|FallDiagonal|FallStraight|Punch",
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
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "JUMP",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|FallStraight|JumpDiagonal|FallDiagonal|Punch",
                        to = "JumpStraight",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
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
                        from = "Idle|Walk|FallStraight|JumpStraight|FallDiagonal|Punch",
                        to = "JumpDiagonal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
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
                        from = "Walk|FallDiagonal|JumpStraight|JumpDiagonal|Idle|Punch",
                        to = "FallStraight",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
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
                        from = "Walk|FallStraight|JumpStraight|JumpDiagonal|Idle|Punch",
                        to = "FallDiagonal",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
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
                        from = "Walk|FallStraight|JumpStraight|JumpDiagonal|Idle|FallDiagonal",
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
            },
            {
                name = "Particle",
                states = { "On", "Off" },
                tr = { {
                        from = "Off",
                        to = "On",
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
                                } }
                        }
                    }, {
                        from = "On",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    } }
            }
        },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            IgnoreDefaultDamagedTileEffect = true,
            IncludeAllActions = true
        },
        var = {
            chain_rotation = { 0, 0, 0, 1 },
            final_rotation = { 0, 0, 0, 1 },
            ["Player.GetFacing"] = 1,
            ["Player.BackArm.GetRotation"] = { 0, 0, 0, 1 }
        },
        ps = {
            ps_maceMist = {
                updateStage = "RenderBackHandItem",
                updateState = "Particle.On",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -8, -4 },
                            max = { 8, 8 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.1,
                            max = 0.3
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
                            v = "s_mist"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -20 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.2,
                            max = 0.4
                        } }
                }
            },
            ps_punchCurved = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 16, -18 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            v = { 2, 2 }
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
            ps_hitFlash = {
                updateStage = "OnDamagedTile",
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
                            v = "s_hit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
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
            RenderBackHandItem = {
                acts = {
                    {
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
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
                        }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = { 5, 3, 0 }
                            }, {
                                t = "Rotate",
                                v = { 180, 0, 0, 1 }
                            }, {
                                t = "SpriteRender",
                                name = "s_staff",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    },
                    {
                        t = "Translate",
                        v = { 32, 5, 0 }
                    },
                    {
                        t = "Group",
                        onState = "Action.Walk|Action.FallStraight|Action.JumpStraight|Action.JumpDiagonal|Action.Idle|Action.FallDiagonal",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "final_rotation",
                                rhs = "chain_rotation",
                                op = "Set"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Action.Punch",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "final_rotation",
                                rhs = "Player.BackArm.GetRotation",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "final_rotation",
                                rhs = "chain_rotation",
                                op = "Add"
                            } }
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "final_rotation.x",
                        rhs = "Player.GetFacing",
                        op = "Multiply"
                    },
                    {
                        t = "Rotate",
                        v = "final_rotation",
                        force = true
                    },
                    {
                        t = "SpriteRender",
                        name = "s_chain",
                        align = "UPPER_CENTER",
                        blend = "NORMAL",
                        shadow = true
                    },
                    {
                        t = "Translate",
                        v = { 0, 24, 0 }
                    }
                }
            },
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
                        onState = "Action.Walk|Action.FallStraight|Action.JumpStraight|Action.JumpDiagonal|Action.Idle|Action.FallDiagonal",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 205
                        }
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
                                kf = { { 0, 205 }, { 0.3, 360 }, { 0.8, 360 }, { 0.81, 205 }, { 1, 205 } }
                            } }
                    } }
            }
        }
    },
    ["rosecape.xml"] = {
        sp = {
            s_capeBack = {
                s = "particles_large14.png",
                w = 64,
                h = 64
            },
            s_capeFront = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 23
            },
            s_sparkle = {
                s = "particles10.png",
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
                frames = { { 0, 29 }, { 5, 29 }, { 6, 29 }, { 4, 28 } }
            }, {
                t = "SpriteAnimation",
                name = "a_cape",
                sprite = "s_capeBack",
                time = 1600,
                loop = true,
                auto = true,
                frames = { { 12, 7 }, { 13, 7 }, { 14, 7 }, { 15, 7 }, { 12, 8 }, { 13, 8 }, { 14, 8 }, { 15, 8 } }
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
                            min = 0.3,
                            max = 0.4
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { 90, -90 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0, -30 }, { 0.2, -20, -30 }, { 0.4, 50, -30 }, { 0.6, -50, -30 }, { 0.8, 50, -30 }, { 1, 0, 0 } }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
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
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_capeBack",
                        align = "CENTER",
                        off = { -16, -1 }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_SparklesTrail"
                    } }
            },
            RenderFrontpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_capeFront",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            }
        }
    },
    ["royalarcanearmor.xml"] = {
        sp = {
            hit_Sprite_circle = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 5,
                fy = 9
            },
            hit_Sprite_spark = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 20
            },
            left_arm = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 3,
                fy = 8
            },
            left_arm_glow = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 3,
                fy = 9
            },
            magic_symbol = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 5,
                fy = 8
            },
            punch_continue_sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 6
            },
            punch_end_sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 5,
                fy = 6
            },
            punch_start_sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 2,
                fy = 6
            },
            right_arm = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 8
            },
            right_arm_glow = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 9
            },
            s_armor = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 17
            },
            s_armor_glow = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 17
            },
            punch_continue_trail_sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 6
            }
        },
        an = {
            {
                t = "CurveAnimationVec3",
                name = "proxy_position_left_hover",
                time = 2500,
                loop = true,
                auto = true,
                curves = { {
                        name = "proxy_position_left",
                        kf = { { 0, -31.6, -29.15, 0 }, { 0.5, -31.6, -39.15, 0 }, { 1, -31.6, -29.15, 0 } }
                    } }
            },
            {
                t = "CurveAnimationVec3",
                name = "proxy_position_right_hover",
                time = 2500,
                loop = true,
                auto = true,
                curves = { {
                        name = "proxy_position_right",
                        kf = { { 0, 31.6, -29.15, 0 }, { 0.5, 31.6, -39.15, 0 }, { 1, 31.6, -29.15, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "s_armor_glowing",
                sprite = "s_armor_glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "left_arm_glow_anim",
                sprite = "left_arm_glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "right_arm_glow_anim",
                sprite = "right_arm_glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "magic_symbol_rotation_anim",
                sprite = "magic_symbol",
                time = 5000,
                loop = true,
                auto = true,
                facing = "RIGHT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 0 }, { 1, 360 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "hit_Sprite_spark",
                frames = { { 28, 20 }, { 29, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "punch_continue",
                sprite = "punch_continue_sprite",
                time = 200,
                loop = true,
                onAction = "PUNCH",
                frames = { { 6, 6 }, { 7, 6 }, { 6, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "punch_end",
                sprite = "punch_end_sprite",
                time = 272,
                onAction = "IDLE",
                frames = { { 5, 6 }, { 4, 6 }, { 3, 6 }, { 2, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "punch_start",
                sprite = "punch_start_sprite",
                time = 200,
                onAction = "PUNCH",
                frames = { { 2, 6 }, { 3, 6 }, { 4, 6 }, { 5, 6 } }
            }
        },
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
            IgnoreDefaultDamagedTileEffect = false
        },
        var = {
            armor_position = { 0, -14.85, 0 },
            magic_position_left = { -9.6, -4.15, 0 },
            magic_position_right = { -9.95, -4.15, 0 },
            proxy_position_left = { -31.6, -29.15, 0 },
            proxy_position_right = { 31.6, -29.15, 0 },
            arm_magic_left = { -8.75, -12.45, 0 },
            arm_magic_right = { 8, -12.45, 0 }
        },
        ps = {
            hit_particle_circle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 10
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "hit_Sprite_circle"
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
                            n = "initialAlpha",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.7, 0.7 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            hit_particle_spark = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.6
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
                            v = "hit_Sprite_spark"
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 45,
                            aMax = 315,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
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
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.25, 0.25 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "posOffset",
                            min = { 0, 0.1 },
                            max = { 16, 16.1 }
                        } }
                }
            },
            punch_continue_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -4, 12 }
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
                            v = "punch_continue_sprite"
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
            punch_continue_particle_trial = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -4, 12 }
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
                            v = 16
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "punch_continue_trail_sprite"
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
                            v = 0.6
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
                        } }
                }
            },
            punch_end_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -4, 12 }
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
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "punch_end_sprite"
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
                            v = 0.15
                        } }
                }
            },
            punch_start_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -4, 12 }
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
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "punch_start_sprite"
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
                            v = 0.2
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
                        t = "ParticleSystemUpdate",
                        onAction = "PUNCH",
                        name = "punch_continue_particle_trial"
                    } }
            },
            RenderSittingInTheater = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "arm_magic_right"
                            }, {
                                t = "Scale",
                                v = { 0.15, 0.15, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "magic_symbol",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                flip = { -1, 0 }
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = { 0, 5, 0 }
                            }, {
                                t = "Translate",
                                v = "proxy_position_right"
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "Translate",
                                        v = "magic_position_right"
                                    }, {
                                        t = "SpriteRender",
                                        onState = "Action.None",
                                        name = "magic_symbol",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        shadow = false,
                                        flip = { -1, 0 }
                                    } }
                            }, {
                                t = "SpriteRender",
                                onState = "Action.None",
                                name = "right_arm",
                                blend = "PREMULTIPLIED_ALPHA",
                                flip = { -1, 0 }
                            }, {
                                t = "SpriteRender",
                                onState = "Action.None",
                                name = "right_arm_glow",
                                blend = "PREMULTIPLIED_ALPHA",
                                flip = { -1, 0 }
                            } }
                    } }
            },
            Update = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "PUNCH",
                        name = "punch_continue_particle"
                    } }
            },
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "arm_magic_right"
                            }, {
                                t = "Scale",
                                v = { 0.15, 0.15, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "magic_symbol",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                flip = { -1, 0 }
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "proxy_position_right"
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "Translate",
                                        v = "magic_position_right"
                                    }, {
                                        t = "SpriteRender",
                                        onState = "Action.None",
                                        name = "magic_symbol",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        shadow = false,
                                        flip = { -1, 0 }
                                    } }
                            }, {
                                t = "SpriteRender",
                                onState = "Action.None",
                                name = "right_arm",
                                blend = "PREMULTIPLIED_ALPHA",
                                flip = { -1, 0 }
                            }, {
                                t = "SpriteRender",
                                onState = "Action.None",
                                name = "right_arm_glow",
                                blend = "PREMULTIPLIED_ALPHA",
                                flip = { -1, 0 }
                            } }
                    } }
            },
            OnPunchBegin = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle_trial"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_end_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "punch_start_particle"
                    } }
            },
            OnPunchStop = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle_trial"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_start_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "punch_end_particle"
                    } }
            },
            RenderInFront = {
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "arm_magic_left"
                            }, {
                                t = "Scale",
                                v = { 0.15, 0.15, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "magic_symbol",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                flip = { -1, 0 }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "proxy_position_left"
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "Translate",
                                        v = "magic_position_left"
                                    }, {
                                        t = "SpriteRender",
                                        name = "magic_symbol",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        shadow = false,
                                        flip = { -1, 0 }
                                    } }
                            }, {
                                t = "SpriteRender",
                                name = "left_arm",
                                blend = "PREMULTIPLIED_ALPHA",
                                flip = { -1, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "left_arm_glow",
                                blend = "PREMULTIPLIED_ALPHA",
                                flip = { -1, 0 }
                            } }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "punch_start_particle"
                    },
                    {
                        t = "ParticleSystemRender",
                        onAction = "PUNCH",
                        name = "punch_continue_particle_trial"
                    },
                    {
                        t = "ParticleSystemRender",
                        onAction = "PUNCH",
                        name = "punch_continue_particle"
                    },
                    {
                        t = "ParticleSystemRender",
                        onState = "Action.None",
                        name = "punch_end_particle"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "hit_particle_circle"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "hit_particle_spark"
                    }
                }
            },
            RenderShirt = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "armor_position"
                            }, {
                                t = "SpriteRender",
                                name = "s_armor",
                                blend = "PREMULTIPLIED_ALPHA"
                            }, {
                                t = "SpriteRender",
                                name = "s_armor_glow",
                                blend = "PREMULTIPLIED_ALPHA"
                            } }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle_spark"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle_circle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_start_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle_trial"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_end_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle_circle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle_spark"
                    } }
            }
        }
    },
    ["royalarchitectsgate.xml"] = {
        sp = {
            s_clouds = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 15
            },
            s_clouds2 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 15
            },
            s_pants = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 8
            },
            s_door = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 14
            },
            s_door_glow = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 14
            },
            particle_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 21
            },
            particle_punch_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 21
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_particle_punch_trail",
                sprite = "particle_punch_trail",
                frames = { { 29, 21 }, { 30, 21 }, { 31, 21 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_clouds",
                sprite = "s_clouds",
                time = 200,
                frames = { { 30, 15 }, { 31, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_clouds2",
                sprite = "s_clouds2",
                time = 200,
                frames = { { 30, 15 }, { 31, 15 } }
            },
            {
                t = "InterpolationFloatAnimation",
                name = "door_glow_punch_inter",
                time = 50,
                onState = "Punch.Start|Punch.Punching|Punch.PunchStop",
                var = "door_alpha_var",
                tVar = "door_alpha_max"
            },
            {
                t = "SpriteAnimation",
                name = "s_door_on_punch_start",
                sprite = "s_door",
                time = 200,
                onState = "Punch.Start",
                frames = { { 12, 14 }, { 13, 14 }, { 14, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_door_on_punch_continue",
                sprite = "s_door",
                time = 50,
                onState = "Punch.Punching",
                frames = { { 15, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_door_on_punch_end",
                sprite = "s_door",
                time = 200,
                onState = "Punch.PunchStop",
                frames = { { 14, 14 }, { 13, 14 }, { 12, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_door_on_punch_idle",
                sprite = "s_door",
                time = 600,
                onState = "Punch.No",
                frames = { { 7, 14 }, { 8, 14 }, { 9, 14 }, { 10, 14 } }
            },
            {
                t = "CurveAnimationVec3",
                name = "door_hover",
                time = 1250,
                loop = true,
                auto = true,
                curves = { {
                        name = "door_hover_position",
                        kf = { { 0, -13, -3.5, 0 }, { 0.5, -13, 1, 0 }, { 1, -13, -3.5, 0 } }
                    } }
            }
        },
        sm = { {
                name = "Punch",
                states = { "No", "Start", "Punching", "PunchStop" },
                tr = { {
                        from = "PunchStop",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    }, {
                        from = "No",
                        to = "Start",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Start",
                        to = "Punching",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    }, {
                        from = "Punching",
                        to = "PunchStop",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            }, {
                name = "Glow",
                states = { "Increase", "Decrease" },
                tr = { {
                        from = "Decrease",
                        to = "Increase",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 0.001,
                                    op = "Less",
                                    n = "door_alpha_var",
                                    RightHSVariableNameToCompare = "door_alpha_delta"
                                } }
                        }
                    }, {
                        from = "Increase",
                        to = "Decrease",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 1.05,
                                    op = "Greater",
                                    n = "door_alpha_var"
                                } }
                        }
                    } }
            } },
        var = {
            DeltaTime = 0,
            door_alpha_var = 1,
            door_alpha_min = 0,
            door_alpha_max = 1,
            door_alpha_speed = 0.333,
            door_alpha_delta = 0,
            door_hover_position = { -13, -16, 0 }
        },
        ps = {
            trail_particle = {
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
                            v = 16
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.035
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -4, -2 },
                            max = { 4, 2 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "particle_punch_trail"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                }
            },
            slash_particle = {
                secondary = "trail_particle",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -13, -18 }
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
                            n = "offsetFacing",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "particle_slash"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Select",
                            n = "initialAngle",
                            vals = { 30, 0, -30 }
                        }, {
                            k = "Select",
                            n = "finalAngle",
                            vals = { -30, 0, 30 }
                        }, {
                            k = "Select",
                            n = "finalAlpha",
                            vals = { 1.05, 1, 1.05 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = "finalAlpha",
                            angle = "initialAngle"
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = "finalAlpha",
                            angle = "finalAngle"
                        } }
                }
            },
            ps_left_cloud = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
                        }, {
                            k = "Set",
                            n = "enable",
                            v = true
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 2,
                            max = 5
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = false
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
                            k = "Random",
                            n = "offset",
                            min = { -14, -20 },
                            max = { -7, 20 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_clouds"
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
                            v = true
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 2,
                            max = 4
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.75,
                            max = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -7, 0 },
                            max = { -5, 0 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 0.9 }, { 0.7, 0.9 }, { 1, 0 } }
                        } }
                }
            },
            ps_right_cloud = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
                        }, {
                            k = "Set",
                            n = "enable",
                            v = true
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 3,
                            max = 4
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = false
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
                            k = "Random",
                            n = "offset",
                            min = { 7, -8 },
                            max = { 14, 16 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_clouds2"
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
                            v = true
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 2,
                            max = 4
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.75,
                            max = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 5, 0 },
                            max = { 8, 0 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 0.9 }, { 0.7, 0.9 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            OnPunchStart = {
                acts = { {
                        t = "Translate",
                        v = "door_hover_position"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "slash_particle"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            RenderPants = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pants",
                        align = "DOWN_CENTER"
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
                                    t = "IsSitting",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    },
                    {
                        t = "Translate",
                        v = "door_hover_position"
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Alpha"
                            }, {
                                t = "SpriteRender",
                                name = "s_door_glow",
                                align = "DOWN_CENTER",
                                shadow = false
                            } }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_door",
                        align = "DOWN_CENTER"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "slash_particle"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_left_cloud"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_right_cloud"
                    },
                    {
                        t = "Group",
                        onState = "Punch.No",
                        acts = { {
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
                                        }, {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_MANNEQUIN"
                                        } }
                                }
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "door_alpha_delta",
                                rhs = "door_alpha_speed",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                lhs = "door_alpha_delta",
                                rhs = "DeltaTime",
                                op = "Multiply"
                            }, {
                                t = "ArithmethicOperation",
                                onState = "Glow.Increase",
                                lhs = "door_alpha_var",
                                rhs = "door_alpha_delta",
                                op = "Add"
                            }, {
                                t = "ArithmethicOperation",
                                onState = "Glow.Decrease",
                                lhs = "door_alpha_var",
                                rhs = "door_alpha_delta",
                                op = "Substract"
                            } }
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
                        t = "Translate",
                        v = "door_hover_position"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_left_cloud"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_right_cloud"
                    } }
            }
        }
    },
    ["royalaugmentedwings.xml"] = {
        sp = {
            s_WingFront = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 11
            },
            s_WingFrontGlow = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 11
            },
            s_WingBack = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 12
            },
            s_WingBackGlow = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 12
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_FrontWalk",
                sprite = "s_WingFront",
                time = 500,
                loop = true,
                onState = "Movement.Walk",
                frames = { { 2, 11 }, { 3, 11 }, { 4, 11 }, { 5, 11 }, { 6, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BackFall",
                sprite = "s_WingBack",
                time = 100,
                loop = true,
                onState = "Movement.Fall",
                frames = { { 10, 11 } }
            },
            {
                t = "SequenceAnimation",
                name = "a_BackJump",
                onState = "Movement.Jump",
                seq = { {
                        t = "SpriteAnimation",
                        name = "a_BackJump1",
                        sprite = "s_WingBack",
                        time = 200,
                        frames = { { 7, 11 }, { 9, 11 }, { 7, 11 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_BackJump2",
                        sprite = "s_WingBack",
                        time = 200,
                        frames = { { 7, 11 }, { 8, 11 }, { 9, 11 }, { 10, 11 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BackFallToGround",
                sprite = "s_WingBack",
                time = 150,
                onState = "Movement.FallToGround",
                frames = { { 9, 11 }, { 8, 11 }, { 7, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BackGroundToFall",
                sprite = "s_WingBack",
                time = 150,
                onState = "Movement.GroundToFall",
                frames = { { 7, 11 }, { 8, 11 }, { 9, 11 }, { 10, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BackWalk",
                sprite = "s_WingBack",
                time = 500,
                loop = true,
                onState = "Movement.Walk",
                frames = { { 2, 12 }, { 3, 12 }, { 4, 12 }, { 5, 12 }, { 6, 12 } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_wingBackGlow",
                sprite = "s_WingBackGlow",
                time = 5000,
                loop = true,
                onState = "Movement.Idle",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 0.2, 0 }, { 0.8, 0 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_wingFrontGlow",
                sprite = "s_WingFrontGlow",
                time = 5000,
                loop = true,
                onState = "Movement.Idle",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 0.2, 0 }, { 0.8, 0 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_backIdle",
                sprite = "s_WingBack",
                time = 100,
                onState = "Movement.Idle",
                frames = { { 0, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontIdle",
                sprite = "s_WingFront",
                time = 100,
                onState = "Movement.Idle",
                frames = { { 0, 11 } }
            }
        },
        sm = {
            {
                name = "Movement",
                states = { "Idle", "Walk", "Jump", "Fall", "FallToGround", "GroundToFall" },
                tr = {
                    {
                        from = "Idle|Jump",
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
                    },
                    {
                        from = "Walk|Jump",
                        to = "Idle",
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
                                } }
                        }
                    },
                    {
                        from = "Walk|Idle|Fall|FallToGround",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    },
                    {
                        from = "Jump|FallToGround",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    },
                    {
                        from = "Walk|Idle",
                        to = "GroundToFall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    },
                    {
                        from = "GroundToFall",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "FALL"
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_BackGroundToFall"
                                } }
                        }
                    },
                    {
                        from = "Fall",
                        to = "FallToGround",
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
                        from = "FallToGround",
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
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_BackFallToGround"
                                } }
                        }
                    },
                    {
                        from = "FallToGround",
                        to = "Idle",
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
                                    t = "IsAnimationFinished",
                                    v = "a_BackFallToGround"
                                } }
                        }
                    },
                    {
                        from = "GroundToFall",
                        to = "FallToGround",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_BackGroundToFall"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            EnableBobbingOffset = true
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
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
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
                        t = "AvatarTransform",
                        onState = "Movement.Walk|Movement.Idle",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    } }
            },
            RenderBackpack = {
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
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
                        onState = "Movement.Walk|Movement.Idle",
                        name = "s_WingBack",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 23, -17 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Movement.Jump|Movement.Fall|Movement.GroundToFall",
                        name = "s_WingBack",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { 0, -17 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Movement.Jump|Movement.Fall|Movement.FallToGround|Movement.GroundToFall",
                        name = "s_WingBack",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { 0, -17 },
                        flip = { 1, 0 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Movement.Idle",
                        name = "s_WingBackGlow",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 23, -17 }
                    }
                }
            },
            RenderInFront = {
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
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
                        onState = "Movement.Walk|Movement.Idle",
                        name = "s_WingFront",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -21, -16 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Movement.Idle",
                        name = "s_WingFrontGlow",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { -21, -16 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Movement.FallToGround",
                        name = "s_WingBack",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { 0, -17 }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = false
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Movement.Walk|Movement.Idle",
                        name = "s_WingFront",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -21, -16 },
                        tint = { 111, 217, 45, 255 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Movement.Idle",
                        name = "s_WingFrontGlow",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { -21, -16 },
                        tint = { 111, 217, 45, 255 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Movement.FallToGround",
                        name = "s_WingBack",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { 0, -17 },
                        tint = { 111, 217, 45, 255 }
                    }
                }
            }
        }
    },
    ["royalbatallionchestplate.xml"] = {
        sp = {
            s_front = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 1
            },
            s_back = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 1
            },
            s_exhaust = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 6
            }
        },
        sm = { {
                name = "Idle",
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
                                    op = "Greater",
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
                                    op = "Less",
                                    abs = true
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
        var = {
            ["exhaust.vel"] = { 0, 0 }
        },
        ps = {
            ps_exhaust1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.01
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -14, -4 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.08
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.02, 0.008 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        }, {
                            k = "Set",
                            n = "flipY",
                            v = false
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.3,
                            max = 0.4
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 1.5, 0.9 },
                            max = { 4, 1.1 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_exhaust"
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            src = "exhaust.vel"
                        } }
                }
            },
            ps_exhaust2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.01
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -6, -4 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.08
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 0.02, 0.008 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        }, {
                            k = "Set",
                            n = "flipY",
                            v = false
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.3,
                            max = 0.4
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 1.5, 0.9 },
                            max = { 4, 1.1 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_exhaust"
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            src = "exhaust.vel"
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "Translate",
                        v = { 0, -1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_front",
                        align = "DOWN_CENTER",
                        shadow = true
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "Translate",
                        v = { 2, -1, 0 }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_exhaust1"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_exhaust2"
                    }, {
                        t = "SpriteRender",
                        name = "s_back",
                        align = "DOWN_CENTER",
                        shadow = true
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "Group",
                        onState = "Idle.No",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "exhaust.vel",
                                rhs = "-50,60",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                onState = "Facing.Left",
                                lhs = "exhaust.vel.x",
                                rhs = "-1",
                                op = "Multiply"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_exhaust1"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_exhaust2"
                            } }
                    } }
            }
        }
    },
    ["royalberserkerclaws.xml"] = {
        sp = {
            s_backClaw = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 11
            },
            s_frontClaw = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 11
            },
            s_lightning = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 15
            },
            s_aura = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 15
            },
            s_speed_lines = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 23
            },
            s_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 23
            },
            s_chunks = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 23
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_lightning",
                sprite = "s_lightning",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 0, 15 }, { 1, 15 }, { 2, 15 }, { 3, 15 }, { 4, 15 }, { 5, 15 }, { 6, 15 }, { 7, 15 }, { 8, 15 }, { 9, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "a_speed_lines",
                sprite = "s_speed_lines",
                auto = false,
                frames = { { 8, 23 }, { 9, 23 } }
            }, {
                t = "SpriteAnimation",
                name = "a_slash",
                sprite = "s_slash",
                auto = false,
                frames = { { 2, 23 }, { 3, 23 }, { 4, 23 } }
            }, {
                t = "SpriteAnimation",
                name = "a_chunks",
                sprite = "s_chunks",
                auto = false,
                frames = { { 5, 23 }, { 6, 23 }, { 7, 23 } }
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
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false
        },
        ps = {
            ps_Aura = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -12 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.15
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
                            v = "s_aura"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -3, 3 },
                            max = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.4, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 1, 1, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -100 }
                        } }
                }
            },
            ps_SpeedLines = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.15,
                            max = 0.25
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
                            v = "s_speed_lines"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, 0 },
                            max = { 8, 0 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -50 },
                            max = { 0, -80 }
                        } }
                }
            },
            ps_slash = {
                updateStage = "OnPunchUpdate",
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.1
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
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
            ps_tile_fx = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "s_chunks"
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 30,
                            aMax = 330,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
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
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.1,
                            max = 0.4
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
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
                            min = { 0, 0 },
                            max = { 16, 16 }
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
                        cls = "Emotion",
                        sets = {
                            emotion = "ANGRY"
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 45
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                } }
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
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_frontClaw",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true,
                        rotOff = true,
                        off = { 0, 1 },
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
                        name = "s_backClaw",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true,
                        rotOff = true,
                        off = { -4, 6 },
                        rotPt = { 1, 1 }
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
                        name = "s_lightning",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_tile_fx"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_tile_fx"
                    } }
            }
        }
    },
    ["royalcaptainbark.xml"] = {
        sp = {
            s_cape = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 14
            },
            s_doubleJumpDownCloud = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 8
            },
            s_doubleJumpLines = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 8
            },
            s_doubleJumpSideCloud = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 8
            },
            s_medal = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 29
            },
            s_medalFlipped = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 29
            },
            s_pet = {
                s = "p_cb_royal.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_punch_laser = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 0
            },
            s_punch_plasma = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 0
            },
            s_tileHit = {
                s = "particles4.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "plasma_anim",
                sprite = "s_punch_plasma",
                time = 500,
                loop = true,
                onState = "Pet.IdleShoot|Pet.FlyingShoot",
                curves = { {
                        name = "scale",
                        kf = { { 0, 0.1, 0.75 }, { 0.5, 0.75, 0.5 }, { 1, 1.25, 0.75 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetFly",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.Fly",
                frames = { { 1, 1 }, { 2, 1 }, { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetFlyingShoot",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.FlyingShoot",
                frames = { { 4, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetIdle",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetIdleShoot",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.IdleShoot",
                frames = { { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetLand",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.Land",
                frames = { { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetTakeoff",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.TakeOff",
                frames = { { 6, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetWalk",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.Walk",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_capeFall",
                sprite = "s_cape",
                time = 200,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 6, 15 }, { 7, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_capeIdle",
                sprite = "s_cape",
                time = 700,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 14 }, { 1, 14 }, { 2, 14 }, { 3, 14 }, { 4, 14 }, { 5, 14 }, { 6, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_capeJump",
                sprite = "s_cape",
                time = 200,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 4, 15 }, { 5, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_capeMove",
                sprite = "s_cape",
                time = 800,
                loop = true,
                onState = "Motion.Move",
                frames = { { 7, 14 }, { 8, 14 }, { 9, 14 }, { 10, 14 }, { 11, 14 }, { 12, 14 }, { 13, 14 }, { 14, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "punch_laser_Sprites",
                sprite = "s_punch_laser",
                time = 200,
                loop = true,
                onState = "Pet.FlyingShoot|Pet.IdleShoot",
                frames = { { 20, 0 }, { 21, 0 } }
            }
        },
        sm = {
            {
                name = "Pet",
                states = { "Idle", "Walk", "IdleShoot", "TakeOff", "Fly", "FlyingShoot", "Land" },
                tr = {
                    {
                        from = "Walk|Land|FlyingShoot|IdleShoot",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "PunchDelay"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsWalking"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsFlying"
                                } }
                        }
                    },
                    {
                        from = "Idle|Land",
                        to = "Walk",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsWalking"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsFlying"
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|FlyingShoot",
                        to = "IdleShoot",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsFlying"
                                } }
                        }
                    },
                    {
                        from = "Fly|Land|IdleShoot|TakeOff",
                        to = "FlyingShoot",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsFlying"
                                } }
                        }
                    },
                    {
                        from = "Walk|Idle|Land",
                        to = "TakeOff",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsLanding"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsFlying"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsTakeoff"
                                } }
                        }
                    },
                    {
                        from = "TakeOff|FlyingShoot|IdleShoot",
                        to = "Fly",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "PunchDelay"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsLanding"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsFlying"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsTakeoff"
                                } }
                        }
                    },
                    {
                        from = "Fly|Walk|Idle",
                        to = "Land",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsFlying"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsLanding"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                } }
                        }
                    }
                }
            },
            {
                name = "PetPunch",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "PetFlyWalk.IsPunching"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "PetFlyWalk.IsPunching"
                                } }
                        }
                    } }
            },
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall" },
                tr = { {
                        from = "Fall|Move|Jump",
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
                        from = "Idle|Move|Fall",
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
            }
        },
        opt = {
            PlayDefaultPunchAudio = true,
            DefaultPunchSound = "audio/laser.wav",
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            HideParticlesOnTransform = false,
            ShouldHover = true,
            IgnoreDefaultDamagedTileEffect = true,
            PetOffsetDuplication = { -36, 0 }
        },
        var = {
            ["PetFlyWalk.IsWalking"] = false,
            ["PetFlyWalk.IsFlying"] = false,
            ["PetFlyWalk.IsLanding"] = true,
            ["PetFlyWalk.IsPunching"] = false,
            ["PetFlyWalk.IsTakeoff"] = false,
            PunchDelay = 1,
            DeltaTime = 0
        },
        ps = {
            ps_doubleJumpCoulds = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.1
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
                            v = 3
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_doubleJumpSideCloud\"", "\"s_doubleJumpSideCloud\"", "\"s_doubleJumpDownCloud\"" }
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { 0, 0 }, { 0, 0 }, { 0, -10 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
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
                            kf = { { 0, 1, 1 }, { 1, 2, 2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { -40, 0 }, { 40, 0 }, { 0, 40 } }
                        }, {
                            k = "Set",
                            n = "finalVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Select",
                            n = "flipX",
                            vals = { false, true, false }
                        } }
                }
            },
            ps_doubleJumpLines = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.1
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
                            v = "s_doubleJumpLines"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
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
                            kf = { { 0, 1, 1.6 }, { 1, 1, 2.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 60 }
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
            Update = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "PunchDelay",
                        rhs = "DeltaTime",
                        op = "Substract"
                    }, {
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
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isBattleLeash"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "PetPunch.True",
                        cls = "Face",
                        sets = {
                            face = "NORMAL"
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Idle|Motion.Move",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Move",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 225
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Move",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 225
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "PunchDelay",
                        rhs = "1.0",
                        op = "Set"
                    } }
            },
            RenderFrontpack = {
                acts = { {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsFacingLeft",
                                            v = false
                                        } }
                                }
                            }, {
                                t = "SpriteRender",
                                name = "s_medalFlipped",
                                align = "DOWN_CENTER",
                                off = { 0, 0 }
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsFacingLeft",
                                            v = true
                                        } }
                                }
                            }, {
                                t = "SpriteRender",
                                name = "s_medal",
                                align = "DOWN_CENTER",
                                off = { 0, 0 }
                            } }
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_cape",
                        off = { 0, -16 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pet",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "PetPunch.True",
                        name = "s_punch_plasma",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        stretch = true,
                        off = { 13, -15 },
                        flip = { 1, 0 },
                        scale = { 1, 0.5 }
                    }, {
                        t = "SpriteRender",
                        onState = "PetPunch.True",
                        name = "s_punch_laser",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        stretch = true,
                        off = { 13, -15 },
                        flip = { 1, 0 },
                        scale = { 1, 0.5 }
                    } }
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetFlyWalk",
                        sets = {
                            ["PetFlyWalk.LandingSpeed"] = 100,
                            ["PetFlyWalk.WalkSpeed"] = 400,
                            ["PetFlyWalk.FlySpeed"] = 3000,
                            ["PetFlyWalk.WarpDistance"] = 800,
                            ["PetFlyWalk.FlightDuration"] = 2,
                            ["PetFlyWalk.LandingTimeStart"] = 0.2,
                            ["PetFlyWalk.FlightTimeStart"] = 1.9,
                            ["PetFlyWalk.FlyingOffset"] = { 35, 0 },
                            ["PetFlyWalk.WalkOffset"] = { 35, 0 }
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_doubleJumpCoulds"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_doubleJumpLines"
                    } }
            }
        }
    },
    ["royalcloakofchaos.xml"] = {
        sp = {
            s_backPiece = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 3
            },
            s_backPiece_ground = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 4
            },
            s_strap = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 9
            },
            s_mist = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 17
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_wing_closed",
                sprite = "s_backPiece_ground",
                time = 1200,
                loop = true,
                onState = "ClothingType.NoneOnGround",
                frames = { { 7, 4 }, { 8, 4 }, { 9, 4 }, { 10, 4 }, { 11, 4 }, { 12, 4 }, { 13, 4 }, { 14, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_wing_open",
                sprite = "s_backPiece",
                time = 1200,
                loop = true,
                onState = "ClothingType.NoneOnHover",
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_MistParticle",
                sprite = "s_mist",
                frames = { { 9, 17 }, { 9, 17 }, { 9, 17 }, { 9, 17 }, { 10, 17 } }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_Offset",
                time = 1000,
                loop = true,
                onState = "HoveringType.NoneOnHover",
                curves = { {
                        name = "AdditionalClothingOffset",
                        kf = { { 0, 0 }, { 0.5, -6.8 }, { 1, 0 } }
                    } }
            },
            {
                t = "CurveAnimationFloat",
                name = "a_ground_Offset",
                time = 700,
                loop = true,
                onState = "HoveringType.NoneOnGround",
                curves = { {
                        name = "AdditionalClothingOffset",
                        kf = { { 0, 0 }, { 1, 0 } }
                    } }
            }
        },
        sm = { {
                name = "ClothingType",
                states = { "NoneOnGround", "NoneOnHover" },
                tr = { {
                        from = "NoneOnHover",
                        to = "NoneOnGround",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "Hovering_Cloak_Royal",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "NoneOnGround",
                        to = "NoneOnHover",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "Hovering_Cloak_Royal"
                                } }
                        }
                    } }
            }, {
                name = "HoveringType",
                states = { "NoneOnGround", "NoneOnHover" },
                tr = { {
                        from = "NoneOnHover",
                        to = "NoneOnGround",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "Hovering_Cloak_Royal",
                                    op = "NotEqual"
                                }, {
                                    t = "IsRenderObjectFlag",
                                    v = "RENDER_OBJECT_FLAG_HOVER"
                                } }
                        }
                    }, {
                        from = "NoneOnGround",
                        to = "NoneOnHover",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "Hovering_Cloak_Royal"
                                }, {
                                    t = "IsRenderObjectFlag",
                                    v = "RENDER_OBJECT_FLAG_HOVER",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            OnEquipTag = "Hovering_Cloak_Royal",
            ShouldHover = false,
            IncludeAllActions = true,
            IgnorePunchTypeCheck = true,
            AdditionalClothingOffset = 0
        },
        var = {
            AdditionalClothingOffset = 0,
            ShouldHover = false
        },
        ps = {
            MistParticle = {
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
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_mist"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitStart",
                            v = 0
                        }, {
                            k = "Set",
                            n = "orbitPeriod",
                            v = 3
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 200
                        }, {
                            k = "Set",
                            n = "applyOrbit",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitScaleVariation",
                            v = 0.08
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "orbit",
                            kf = { { 0, -24, 24 }, { 0.25, -24, -24 }, { 0.5, -24, 8 }, { 1, -24, -24 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 5.8,
                            max = 6
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.15, 0.15 },
                            max = { 0.4, 0.5 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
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
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "ClothingType.NoneOnHover",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "ClothingType.NoneOnHover",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 45
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "ClothingType.NoneOnHover",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
                        }
                    } }
            },
            RenderInFront = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemRender",
                        name = "MistParticle"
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
            AddClothingParticles = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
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
                        name = "MistParticle"
                    } }
            },
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        onState = "ClothingType.NoneOnHover",
                        name = "s_backPiece",
                        align = "DOWN_CENTER",
                        off = { 0, 16 },
                        flip = { 0, 0 },
                        scale = { 1, 1 }
                    }, {
                        t = "SpriteRender",
                        onState = "ClothingType.NoneOnGround",
                        name = "s_backPiece_ground",
                        align = "DOWN_CENTER",
                        off = { 0, 0 },
                        flip = { 0, 0 },
                        scale = { 1, 1 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    } }
            },
            RenderFrontpack = {
                val = "playerCenter",
                acts = { {
                        t = "SpriteRender",
                        name = "s_strap",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            }
        }
    },
    ["royalcumulus.xml"] = {
        sp = {
            s_Left = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 24
            },
            s_Right = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 25
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 15
            },
            s_jumpCloudsHorizontal = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 15
            },
            s_jumpCloudsVertical = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 15
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_LeftIdle",
                sprite = "s_Left",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 19, 24 }, { 20, 24 }, { 21, 24 }, { 22, 24 }, { 23, 24 }, { 24, 24 } }
            }, {
                t = "SpriteAnimation",
                name = "a_RightIdle",
                sprite = "s_Right",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 19, 25 }, { 20, 25 }, { 21, 25 }, { 22, 25 }, { 23, 25 }, { 24, 25 } }
            }, {
                t = "SpriteAnimation",
                name = "a_LeftMove",
                sprite = "s_Left",
                time = 600,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 25, 24 }, { 26, 24 }, { 27, 24 }, { 28, 24 }, { 29, 24 }, { 30, 24 } }
            }, {
                t = "SpriteAnimation",
                name = "a_RightMove",
                sprite = "s_Right",
                time = 600,
                loop = true,
                onState = "Motion.Moving",
                frames = { { 25, 25 }, { 26, 25 }, { 27, 25 }, { 28, 25 }, { 29, 25 }, { 30, 25 } }
            } },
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
            } },
        opt = {
            PlayDefaultPunchAudio = true,
            ClothingOffsetFromShoes = -14,
            UserNameOffset = 12,
            RenderShoesWithMermaidTail = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IgnorePunchTypeCheck = true,
            ShouldHover = true,
            IsToRenderPants = false,
            IsRidingBird = true
        },
        ps = {
            ps_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -16, 0 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.01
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
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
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
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.5 }, { 1, 0.75, 0.1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_jumpClouds = {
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
                            v = { 0, 0 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_jumpCloudsHorizontal\"", "\"s_jumpCloudsHorizontal\"", "\"s_jumpCloudsVertical\"" }
                        }, {
                            k = "Select",
                            n = "flipX",
                            vals = { false, true, false }
                        }, {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { -40, 0 }, { 40, 0 }, { 0, 40 } }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderShoes = {
                acts = { {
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
                                t = "ParticleSystemRender",
                                name = "ps_trail"
                            } }
                    }, {
                        t = "SpriteRender",
                        name = "s_Left",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true,
                        off = { 0, 10 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Right",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true,
                        off = { 0, 10 }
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
                                onState = "Motion.Moving",
                                name = "ps_trail"
                            }, {
                                t = "ParticleSystemUpdate",
                                onAction = "JUMPSTART|JUMPDOUBLE",
                                name = "ps_jumpClouds"
                            } }
                    } }
            }
        }
    },
    ["royalcyberwings.xml"] = {
        sp = {
            s_Blaster1 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 24
            },
            s_Blaster2 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 24
            },
            s_Hit = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 0
            },
            s_Muzzle = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 24
            },
            s_Projectile = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 24
            },
            s_Wings = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_WingsIdle",
                sprite = "s_Wings",
                time = 400,
                loop = true,
                onState = "Motion.Idle|Motion.Move",
                frames = { { 10, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_WingsInAir",
                sprite = "s_Wings",
                time = 400,
                loop = true,
                onState = "Motion.Fall|Motion.Jump",
                frames = { { 10, 0 }, { 11, 0 }, { 12, 0 }, { 13, 0 } }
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
            }
        },
        opt = {
            IncludeAllActions = true,
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
            ps_Hit = {
                updateStage = "OnDamagedTile",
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
                            v = "s_Hit"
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
                            kf = { { 0, 0.25, 0.25 }, { 1, 0.75, 0.75 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        } }
                }
            },
            ps_MuzzleFlash = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 5, -18 }
                        }, {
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
                            v = "s_Muzzle"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -8, 0 }, { 8, 0 } }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        } }
                }
            },
            ps_Projectile = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 5, -18 }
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
                            v = "s_Projectile"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -8, 0 }, { 8, 0 } }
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
                            kf = { { 0, 1 }, { 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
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
            RenderBackpack = {
                acts = { {
                        t = "Translate",
                        v = { 0, -1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Wings",
                        align = "DOWN_CENTER"
                    }, {
                        t = "SpriteRender",
                        name = "s_Blaster2",
                        align = "DOWN_CENTER"
                    } }
            },
            RenderFrontpack = {
                acts = { {
                        t = "Translate",
                        v = { 0, -1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Blaster1",
                        align = "DOWN_CENTER"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_Hit"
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
    ["royaldeckofcards.xml"] = {
        sp = {
            s_Pants = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 30
            },
            s_Pants_deck = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 30
            },
            s_card_orbit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 7
            },
            s_card_particle_front = {
                s = "particles12.png",
                w = 32,
                h = 32
            },
            s_card_particle_back = {
                s = "particles12.png",
                w = 32,
                h = 32
            },
            s_card_particle_front_burn = {
                s = "particles12.png",
                w = 32,
                h = 32
            },
            s_card_particle_back_burn = {
                s = "particles12.png",
                w = 32,
                h = 32
            },
            s_ember = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 21
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_sadasdsadasdcard_2222sdas",
                sprite = "s_card_orbit",
                time = 6000,
                loop = true,
                frames = { { 12, 7 }, { 11, 7 }, { 10, 7 }, { 9, 7 }, { 4, 7 }, { 5, 7 }, { 6, 7 }, { 5, 7 }, { 6, 7 }, { 7, 7 }, { 8, 7 }, { 13, 7 }, { 12, 7 }, { 11, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_card_particle_front",
                sprite = "s_card_particle_front",
                time = 200,
                loop = true,
                frames = { { 4, 5 }, { 5, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_card_particle_back",
                sprite = "s_card_particle_back",
                time = 200,
                loop = true,
                frames = { { 4, 3 }, { 5, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_card_particle_front_burn",
                sprite = "s_card_particle_front_burn",
                time = 1100,
                loop = false,
                frames = { { 1, 8 }, { 2, 8 }, { 3, 8 }, { 4, 8 }, { 5, 8 }, { 6, 8 }, { 7, 8 }, { 8, 8 }, { 9, 8 }, { 10, 8 }, { 11, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_card_particle_back_burn",
                sprite = "s_card_particle_back_burn",
                time = 800,
                loop = false,
                frames = { { 1, 9 }, { 2, 9 }, { 3, 9 }, { 4, 9 }, { 5, 9 }, { 6, 9 }, { 7, 9 }, { 8, 9 }, { 9, 9 }, { 10, 9 }, { 11, 9 } }
            }
        },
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
            IncludeAllActions = true,
            IgnorePunchTypeCheck = false,
            IgnorePunchTypeDamagedTileCheck = false,
            IgnoreDefaultDamagedTileEffect = true,
            IsToRenderParticlesWhenShrunken = true
        },
        var = {
            projectile_angle = 0,
            variantIdVar = 0,
            projectile_offset = { 0, 0 }
        },
        ps = {
            Arc1 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.75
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
                            v = "s_card_orbit"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitStart",
                            v = -0.2
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 6.1
                        }, {
                            k = "Set",
                            n = "orbitPeriod",
                            v = 5.8
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 0
                        }, {
                            k = "Set",
                            n = "applyOrbit",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbit",
                            v = { -24, 3 }
                        }, {
                            k = "Set",
                            n = "orbitScaleVariation",
                            v = 0.08
                        }, {
                            k = "Set",
                            n = "orbitSkew",
                            v = 0
                        } }
                }
            },
            ps_punchProjectile = {
                updateState = "Action.Punch",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 4
                        }, {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_card_particle_front\"", "\"s_card_particle_back\"" }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -12, -11 },
                            max = { 12, 11 }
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
                        }, {
                            k = "SetVar",
                            n = "variantIdVar"
                        } }
                }
            },
            ps_tileCard = {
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
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.25
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "variantId",
                            src = "variantIdVar"
                        }, {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_card_particle_front_burn\"", "\"s_card_particle_back_burn\"" }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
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
            ps_hitEmbers = {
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
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.3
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
                            k = "Set",
                            n = "offset",
                            src = "projectile_offset"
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
            ps_hitEmbers_destroy = {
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
                            v = "s_ember"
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
                            k = "Set",
                            n = "offset",
                            src = "projectile_offset"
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
            }
        },
        rr = {
            RenderPants = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Pants",
                        align = "DOWN_CENTER"
                    }, {
                        t = "SpriteRender",
                        name = "s_Pants_deck",
                        align = "DOWN_CENTER"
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
                                } }
                        }
                    } }
            },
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
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_tileCard"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitEmbers"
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
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitEmbers_destroy"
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
                        onState = "Action.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 1200,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 0
                        }
                    }, {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_punchProjectile"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "Arc1"
                    } }
            }
        }
    },
    ["royaldominationarmor.xml"] = {
        sp = {
            s_shirt = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 11
            },
            s_orbit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 23
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 23
            },
            s_aura = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 14
            },
            s_Hit = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 12
            },
            s_Sparkle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 23
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_shirt",
                sprite = "s_shirt",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 23, 11 }, { 24, 11 }, { 25, 11 }, { 26, 11 }, { 27, 11 }, { 28, 11 } }
            }, {
                t = "SpriteAnimation",
                name = "a_orbit",
                sprite = "s_orbit",
                frames = { { 10, 23 }, { 11, 23 } }
            }, {
                t = "SpriteAnimation",
                name = "a_aura",
                sprite = "s_aura",
                frames = { { 12, 14 }, { 13, 14 }, { 14, 14 }, { 15, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Sparkle",
                sprite = "s_Sparkle",
                frames = { { 14, 23 }, { 15, 23 }, { 16, 23 } }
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
            PlayDefaultPunchAudio = true,
            ShouldHover = "true>",
            DisableWalkAnimation = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true
        },
        var = {
            posOrb = 0,
            incOrb = 0,
            DeltaTime = 0
        },
        ps = {
            ps_orb1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 5, -35 }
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_orbit"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitStart",
                            src = "posOrb"
                        }, {
                            k = "Set",
                            n = "orbitPeriod",
                            v = 2.4
                        }, {
                            k = "Set",
                            n = "orbitScaleVariation",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "applyOrbit",
                            v = true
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
                            n = "orbit",
                            v = { -30, 10 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.7,
                            max = 0.9
                        } }
                }
            },
            ps_orb2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 5, -20 }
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_orbit"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitStart",
                            src = "posOrb"
                        }, {
                            k = "Set",
                            n = "orbitPeriod",
                            v = 2.2
                        }, {
                            k = "Set",
                            n = "orbitScaleVariation",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "applyOrbit",
                            v = true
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
                            n = "orbit",
                            v = { 30, 10 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.7,
                            max = 0.9
                        } }
                }
            },
            ps_orb3 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 5, -15 }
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_orbit"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "orbitStart",
                            src = "posOrb"
                        }, {
                            k = "Set",
                            n = "orbitPeriod",
                            v = 2
                        }, {
                            k = "Set",
                            n = "orbitSkew",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "orbitScaleVariation",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "applyOrbit",
                            v = true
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
                            n = "orbit",
                            v = { 20, -18 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.7,
                            max = 0.9
                        } }
                }
            },
            ps_Punch = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 14, -20 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = false
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punch"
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
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_Aura = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 8 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = false
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_aura"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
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
                            kf = { { 0, 0.3, 0.3 }, { 1, 2, 2 } }
                        } }
                }
            },
            ps_Hit = {
                updateStage = "OnDamagedTile",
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
                            v = "s_Hit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.4, 0.4 }, { 1, 1.3, 1.3 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_HitSparkle = {
                updateStage = "OnDamagedTile",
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
                            v = 6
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
                            v = "s_Sparkle"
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 60,
                            rMax = 120,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            RenderShirt = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_shirt",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "ps_orb1"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_orb2"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_orb3"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_orb1"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_orb2"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_orb3"
                    } }
            },
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                } }
                        }
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "incOrb",
                        rhs = "0.4",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "incOrb",
                        rhs = "DeltaTime",
                        op = "Multiply"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "posOrb",
                        rhs = "incOrb",
                        op = "Add"
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "JUMP_UP"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -40
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 40
                        }
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_Hit"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_HitSparkle"
                    } }
            }
        }
    },
    ["royaldragonflywings.xml"] = {
        sp = {
            s_Wing = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
            },
            s_spark = {
                s = "particles12.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "s_spark_frames",
                sprite = "s_spark",
                frames = { { 0, 11 }, { 1, 11 }, { 2, 11 }, { 3, 11 }, { 4, 11 }, { 5, 11 }, { 6, 11 }, { 7, 11 }, { 8, 11 }, { 9, 11 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_idle",
                sprite = "s_Wing",
                time = 50,
                loop = true,
                onState = "Action.Idle",
                frames = { { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_walk",
                sprite = "s_Wing",
                time = 200,
                loop = true,
                onState = "Action.Move",
                frames = { { 1, 2 }, { 2, 2 }, { 1, 2 }, { 4, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_jump",
                sprite = "s_Wing",
                time = 100,
                loop = true,
                onState = "Action.JumpStraight",
                frames = { { 5, 2 }, { 6, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_fall",
                sprite = "s_Wing",
                time = 100,
                loop = true,
                onState = "Action.FallStraight",
                frames = { { 7, 2 }, { 8, 2 } }
            } },
        sm = { {
                name = "Action",
                states = { "Idle", "Move", "JumpStraight", "FallStraight" },
                tr = { {
                        from = "FallStraight|Move",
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
                        from = "Idle|FallStraight",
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
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Less",
                                    abs = true
                                } }
                        }
                    }, {
                        from = "Idle|FallStraight|Move",
                        to = "JumpStraight",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    }, {
                        from = "JumpStraight|Idle|Move",
                        to = "FallStraight",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                } }
                        }
                    } }
            } },
        opt = {
            HideParticlesOnTransform = true
        },
        ps = {
            trail_spark_left = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Idle",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -32, -20 },
                            max = { -11.5, -10 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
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
                            n = "emissionInterval",
                            v = 0.4
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_spark"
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
                            kf = { { 0, 0.3, 0.3 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        } }
                }
            },
            trail_spark_right = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Idle",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 11.5, -20 },
                            max = { 32, -10 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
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
                            n = "emissionInterval",
                            v = 0.4
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_spark"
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
                            kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.3, 0.3 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        } }
                }
            },
            trail_spark_left_jump = {
                updateStage = "AddClothingParticles",
                updateState = "Action.JumpStraight",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -32, -20 },
                            max = { -11.5, -10 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_spark"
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
                            kf = { { 0, 0.3, 0.3 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        } }
                }
            },
            trail_spark_right_jump = {
                updateStage = "AddClothingParticles",
                updateState = "Action.JumpStraight",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 11.5, -20 },
                            max = { 32, -10 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 2
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_spark"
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
                            kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.3, 0.3 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        } }
                }
            },
            trail_spark_left_walk = {
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -32, -28 },
                            max = { -11.5, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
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
                            n = "emissionInterval",
                            v = 0.1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_spark"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.3, 0.3 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        } }
                }
            },
            trail_spark_right_walk = {
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 11.5, -28 },
                            max = { 32, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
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
                            n = "emissionInterval",
                            v = 0.1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_spark"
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
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.3, 0.3 }, { 1, 0.25, 0.25 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 5,
                            max = 15
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 50 }
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Action.Move|Action.FallStraight",
                        name = "trail_spark_left_walk"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Action.Move|Action.FallStraight",
                        name = "trail_spark_right_walk"
                    } }
            },
            RenderFrontpack = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "trail_spark_left_walk"
                    }, {
                        t = "ParticleSystemRender",
                        name = "trail_spark_right_walk"
                    } }
            },
            RenderBackpack = {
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
                        t = "SpriteRender",
                        name = "s_Wing",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -16 }
                    } }
            }
        }
    },
    ["royaleclipsewings.xml"] = {
        sp = {
            s_wings = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 7
            },
            s_flare = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 7
            },
            s_bokeh = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 6
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_wings",
                sprite = "s_wings",
                frames = { { 4, 7 }, { 5, 7 }, { 6, 7 }, { 7, 7 } }
            },
            {
                t = "SequenceAnimation",
                name = "flash_sequence",
                onState = "SelfieTake.Max",
                seq = { {
                        t = "InterpolationFloatAnimation",
                        name = "saturationValueTo",
                        time = 0,
                        var = "saturationValue",
                        tVar = "saturationValueMax"
                    }, {
                        t = "InterpolationFloatAnimation",
                        name = "contrastValueTo",
                        time = 0,
                        var = "contrastValue",
                        tVar = "contrastValueMax"
                    }, {
                        t = "InterpolationFloatAnimation",
                        name = "brightnessValueTo",
                        time = 0,
                        var = "brightnessValue",
                        tVar = "brightnessValueWhite"
                    }, {
                        t = "DelayAnimation"
                    }, {
                        t = "InterpolationFloatAnimation",
                        name = "brightnessValueTo",
                        time = 0,
                        var = "brightnessValue",
                        tVar = "brightnessValueBlack"
                    }, {
                        t = "DelayAnimation"
                    }, {
                        t = "InterpolationFloatAnimation",
                        name = "brightnessValueTo",
                        time = 0,
                        var = "brightnessValue",
                        tVar = "brightnessValueWhite"
                    } }
            },
            {
                t = "InterpolationFloatAnimation",
                name = "saturationValueFrom",
                time = 600,
                onState = "SelfieTake.Default",
                var = "saturationValue",
                tVar = "saturationValueDefault"
            },
            {
                t = "InterpolationFloatAnimation",
                name = "contrastValueFrom",
                time = 600,
                onState = "SelfieTake.Default",
                var = "contrastValue",
                tVar = "contrastValueDefault"
            },
            {
                t = "InterpolationFloatAnimation",
                name = "brightnessValueFrom",
                time = 600,
                onState = "SelfieTake.Default",
                var = "brightnessValue",
                tVar = "brightnessValueDefault"
            }
        },
        sm = { {
                name = "SelfieTake",
                states = { "Default", "Max" },
                tr = { {
                        from = "Max",
                        to = "Default",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    }, {
                        from = "Default",
                        to = "Max",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    } }
            } },
        var = {
            saturationValue = 1,
            saturationValueMax = 0,
            brightnessValue = 1,
            brightnessValueWhite = 100,
            brightnessValueBlack = 0,
            contrastValue = 0,
            contrastValueMax = 0,
            saturationValueDefault = 1,
            contrastValueDefault = 0,
            brightnessValueDefault = 1,
            flashTimer = 0
        },
        ps = {
            ps_wingsLeft = {
                updateStage = "AddClothingParticles",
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
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_wings"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.3, 0.3 }, { 1, 1.2, 1.2 } }
                        } }
                }
            },
            ps_wingsRight = {
                updateStage = "AddClothingParticles",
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
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_wings"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.3, 0.3 }, { 1, 1.2, 1.2 } }
                        } }
                }
            },
            ps_flare = {
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_flare"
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
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, -10 },
                            max = { 10, 10 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 2.6, 2.6 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_bokeh = {
                renderStage = "RenderInFront",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_bokeh"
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
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, -10 },
                            max = { 10, 10 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.5,
                            max = 2
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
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
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_flare"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_bokeh"
                    } }
            },
            OnDrawCustomOutline = {
                acts = { {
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
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = "getCurrent",
                            brightness = "getCurrent",
                            contrast = "getCurrent"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = "getCurrent"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = 1.5,
                            brightness = 0.8,
                            contrast = 0.15
                        }
                    }, {
                        t = "AvatarOutline"
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = "reset",
                            brightness = "reset",
                            contrast = "reset"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = "reset"
                        }
                    } }
            },
            RenderBackpack = {
                acts = { {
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
                        t = "ParticleSystemRender",
                        name = "ps_wingsLeft"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_wingsRight"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_flare"
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = "saturationValue",
                            brightness = "brightnessValue",
                            contrast = "contrastValue"
                        }
                    }, {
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
                        t = "SpriteRender",
                        name = "s_wings",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "ADDITIVE",
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wings",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "ADDITIVE",
                        off = { 0, -16 },
                        flip = { 1, 0 }
                    } }
            }
        }
    },
    ["royaleldritchspawn.xml"] = {
        sp = {
            s_tentacle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 17
            },
            s_mist = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 13
            },
            s_tileHit = {
                s = "particles4.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 2
            },
            s_eyes = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 11
            },
            s_cthulu = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 13
            },
            s_chest = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 7
            },
            s_pet = {
                s = "p_espawn_r.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_Attack",
                sprite = "s_tentacle",
                time = 500,
                loop = true,
                onState = "PunchAnim.Continue",
                frames = { { 26, 17 }, { 27, 17 }, { 28, 17 }, { 29, 17 }, { 30, 17 }, { 31, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cthuluAttack",
                sprite = "s_cthulu",
                time = 600,
                loop = true,
                onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                frames = { { 0, 13 }, { 1, 13 }, { 2, 13 }, { 3, 13 }, { 4, 13 }, { 5, 13 } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_cthuluStart",
                sprite = "s_cthulu",
                time = 200,
                loop = false,
                onState = "PunchAnim.Start",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_eyesStart",
                sprite = "s_eyes",
                time = 200,
                loop = false,
                onState = "PunchAnim.Start",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_cthuluEnd",
                sprite = "s_cthulu",
                time = 200,
                loop = false,
                onState = "PunchAnim.End",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_eyesEnd",
                sprite = "s_eyes",
                time = 200,
                loop = false,
                onState = "PunchAnim.End",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_cthuluContinue",
                sprite = "s_cthulu",
                time = 500,
                loop = true,
                onState = "PunchAnim.Continue",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_eyesContinue",
                sprite = "s_eyes",
                time = 500,
                loop = true,
                onState = "PunchAnim.Continue",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetIdle",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Action.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PetPunch",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Action.Punch",
                frames = { { 3, 0 }, { 4, 0 }, { 5, 0 } }
            }
        },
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
            }, {
                name = "PunchAnim",
                states = { "Off", "Start", "Continue", "End" },
                tr = { {
                        from = "Off|End",
                        to = "Start",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Start",
                        to = "Continue",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Continue|Start",
                        to = "End",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "End",
                        to = "Off",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            HideParticlesOnTransform = false,
            IgnorePunchTypeCheck = false,
            UserNameOffset = 16,
            PetOffsetDuplication = { -36, 0 }
        },
        ps = {
            punch_start_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -96 }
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
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tentacle"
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
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 0 }, { 1, 1, 3 } }
                        } }
                }
            },
            punch_continue_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -96 }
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
                            v = 0.23
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tentacle"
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
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 3 }
                        } }
                }
            },
            punch_end_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -96 }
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
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tentacle"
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
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 3 }, { 1, 1, 0 } }
                        } }
                }
            },
            ps_mistBack = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -96 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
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
                            n = "rgbTint",
                            v = { 0, 0, 0, 1 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_mist"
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
                            kf = { { 0, 0.25 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 20, 0 },
                            max = { -20, 0 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_mistFront = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -96 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.3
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_mist"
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
                            kf = { { 0, 0.25 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, 0 },
                            max = { 16, 0 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_tileHit = {
                em = {
                    att = "targetPos",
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
            ps_cthuluMist = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -28, -36 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.5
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
                            v = "s_mist"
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
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 3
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
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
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
            Update = {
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
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                        name = "ps_mistBack"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                        name = "ps_mistFront"
                    } }
            },
            AddClothingParticles = {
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
                        onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                        name = "ps_cthuluMist"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                        name = "ps_tileHit"
                    } }
            },
            OnPunchBegin = {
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
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_end_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "punch_start_particle"
                    } }
            },
            OnPunchStop = {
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
                        t = "ParticleSystemOff",
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_start_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "punch_end_particle"
                    } }
            },
            RenderInFront = {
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
                        name = "ps_mistBack"
                    }, {
                        t = "ParticleSystemRender",
                        onState = "PunchAnim.Start",
                        name = "punch_start_particle"
                    }, {
                        t = "ParticleSystemRender",
                        onState = "PunchAnim.Continue",
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemRender",
                        onState = "PunchAnim.End",
                        name = "punch_end_particle"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_mistFront"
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
                        t = "SpriteRender",
                        onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                        name = "s_cthulu",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -16, -16 }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_cthuluMist"
                    }, {
                        t = "SpriteRender",
                        onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                        name = "s_eyes",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -16, -16 }
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_chest",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pet",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            }
        }
    },
    ["royalfuriouseye.xml"] = {
        sp = {
            s_eye = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 5
            },
            s_mist = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 4
            },
            s_projectile = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 13
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_eye",
                sprite = "s_eye",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 19, 5 }, { 20, 5 }, { 21, 5 }, { 22, 5 } }
            } },
        var = {
            ["context.pos"] = { 0, 0 }
        },
        ps = {
            ps_mist = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.5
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
                            v = "s_mist"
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
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 3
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
            ps_punchProjectile = {
                updateStage = "OnPunchUpdate",
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.03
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
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "targetPos",
                            src = "context.pos"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -3, -3 },
                            max = { 3, 3 }
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -4, -30 },
                            max = { 4, -2 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.8 }, { 0.8, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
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
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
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
            RenderFaceItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_eye",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0.5, -16 }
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
                    } }
            }
        }
    },
    ["royalfusionblades.xml"] = {
        sp = {
            s_swordBack = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 13
            },
            s_swordFront = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 1,
                fy = 13
            },
            s_separateSlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 19
            },
            s_combinedSlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 19
            },
            s_flash = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 7
            },
            s_hitSparks = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 19
            },
            s_hitFlash = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 7
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_swordBackNormalSeparate",
                sprite = "s_swordBack",
                onState = "PunchType.NoneSeparate|PunchType.Separate|PunchType.TransitionFromSeparate",
                frames = { { 0, 13 } }
            }, {
                t = "SpriteAnimation",
                name = "a_swordBackNormalCombined",
                sprite = "s_swordBack",
                onState = "PunchType.NoneCombined|PunchType.Combined|PunchType.TransitionFromCombine",
                frames = { { 2, 13 } }
            }, {
                t = "SpriteAnimation",
                name = "a_separateSlash",
                sprite = "s_separateSlash",
                auto = false,
                frames = { { 27, 19 }, { 28, 19 } }
            }, {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "s_hitSparks",
                auto = false,
                frames = { { 29, 19 }, { 30, 19 }, { 31, 19 } }
            } },
        sm = {
            {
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
            },
            {
                name = "PunchType",
                states = { "NoneSeparate", "NoneCombined", "Separate", "Combined", "TransitionFromSeparate", "TransitionFromCombined" },
                tr = {
                    {
                        from = "NoneCombined|Separate|Combined|TransitionFromSeparate|TransitionFromCombined",
                        to = "NoneSeparate",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "ItemHasTag",
                                    v = "COMBINED_BLADE",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "NoneSeparate|Separate|Combined|TransitionFromSeparate|TransitionFromCombined",
                        to = "NoneCombined",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "ItemHasTag",
                                    v = "COMBINED_BLADE"
                                } }
                        }
                    },
                    {
                        from = "NoneSeparate|NoneCombined",
                        to = "Separate",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "punchDuration"
                                }, {
                                    t = "CheckRandomRangeNumber",
                                    v = 0,
                                    EndNumber = 2
                                } }
                        }
                    },
                    {
                        from = "NoneSeparate|NoneCombined",
                        to = "Combined",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "punchDuration"
                                }, {
                                    t = "CheckRandomRangeNumber",
                                    v = 1,
                                    EndNumber = 2
                                } }
                        }
                    },
                    {
                        from = "Combined",
                        to = "TransitionFromCombined",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "punchDuration"
                                } }
                        }
                    },
                    {
                        from = "Separate",
                        to = "TransitionFromSeparate",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "punchDuration"
                                } }
                        }
                    },
                    {
                        from = "TransitionFromSeparate",
                        to = "Combined",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "punchDuration"
                                } }
                        }
                    },
                    {
                        from = "TransitionFromCombined",
                        to = "Separate",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "punchDuration"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            DefaultRenderMannequinHandItem = false,
            RenderBackArmBuild = false,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true,
            UserNameOffset = 15,
            IgnoreDefaultDamagedTileEffect = true,
            OnEquipTag = "COMBINED_BLADE",
            RenderFrontArmInTheFront = true
        },
        var = {
            punchDuration = 0,
            DeltaTime = 0
        },
        vr = {
            punchDuration = { 2, 4 }
        },
        ps = {
            ps_hitSparks = {
                updateStage = "OnDamagedTile",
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
                            v = 10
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
                            v = "s_hitSparks"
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 200,
                            rMax = 250,
                            useFacing = false
                        } }
                }
            },
            ps_hitFlash = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Random",
                            n = "initialAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_hitFlash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.4, 0.4 }, { 1, 1.3, 1.3 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        } }
                }
            },
            ps_flash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 6, -14 }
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
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.25, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1.75, 1.75 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_separateSlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 9, -18 }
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
                            v = "s_separateSlash"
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
                            n = "initialScale",
                            v = { 2, 2 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.8,
                            angle = 0
                        } }
                }
            },
            ps_combinedSlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 24, -14 }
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
                            v = "s_combinedSlash"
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
                            n = "initialScale",
                            v = { 2, 2 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.8,
                            angle = 0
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
            AddClothingParticles = {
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
                        t = "ParticleSystemUpdate",
                        onState = "PunchType.Separate|PunchType.Combined",
                        name = "ps_flash"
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
                        t = "Group",
                        onState = "PunchType.NoneSeparate|PunchType.NoneCombined|PunchType.Separate|PunchType.TransitionFromSeparate",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_swordBack",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                off = { 18, 2 },
                                flip = { 0, 0 },
                                rotPt = { 0, 1 }
                            } }
                    }, {
                        t = "Group",
                        onState = "PunchType.Combined|PunchType.TransitionFromCombine",
                        acts = { {
                                t = "Rotate",
                                force = true,
                                v = { 0, 0, 0, 1 }
                            }, {
                                t = "Translate",
                                v = { -6, 2, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_swordBack",
                                alignL = "RIGHT_CENTER",
                                alignR = "LEFT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                useFixRot = true,
                                fixRot = 0
                            } }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "Group",
                        onState = "PunchType.NoneSeparate|PunchType.Separate|PunchType.TransitionFromSeparate",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_swordFront",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                off = { 25, 8 },
                                flip = { 0, 0 },
                                rotPt = { 0, 1 }
                            } }
                    } }
            },
            OnPunchUpdate = {
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "PunchType.NoneSeparate|PunchType.NoneCombined|PunchType.TransitionFromCombined|PunchType.TransitionFromSeparate",
                        lhs = "punchDuration",
                        rhs = "punchDuration",
                        op = "Randomize"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "punchDuration",
                        rhs = "DeltaTime",
                        op = "Substract"
                    },
                    {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    },
                    {
                        t = "Group",
                        onState = "PunchType.Separate",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    animTime = 1000
                                },
                                curves = { {
                                        name = "Curve",
                                        kf = { { 0, 0 }, { 0.3, 0 }, { 0.6, 360 }, { 0.99, 720 } }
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
                                        kf = { { 0, 60 }, { 0.3, 360 }, { 0.6, 360 }, { 0.99, 720 } }
                                    } }
                            } }
                    },
                    {
                        t = "Group",
                        onState = "PunchType.Combined",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    armAngle = 1200,
                                    isAdditive = true
                                }
                            }, {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    armAngle = 0
                                }
                            } }
                    }
                }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "PunchType.Separate",
                        name = "ps_separateSlash"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "PunchType.Combined",
                        name = "ps_combinedSlash"
                    } }
            }
        }
    },
    ["royalgrowtronicglider.xml"] = {
        sp = {
            s_glider_left = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 18
            },
            s_glider_right = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 19
            },
            s_trail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 13
            },
            s_missile = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 13
            },
            s_muzzle = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 3
            },
            s_hit = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 2
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_glider_left",
                sprite = "s_glider_left",
                time = 300,
                loop = true,
                onState = "Action.None",
                frames = { { 5, 20 }, { 6, 20 }, { 7, 20 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glider_right",
                sprite = "s_glider_right",
                time = 300,
                loop = true,
                onState = "Action.None",
                frames = { { 5, 21 }, { 6, 21 }, { 7, 21 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glider_left_punch",
                sprite = "s_glider_left",
                time = 300,
                loop = true,
                onState = "Action.Punch",
                frames = { { 8, 20 }, { 9, 20 }, { 10, 20 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glider_right_punch",
                sprite = "s_glider_right",
                time = 300,
                loop = true,
                onState = "Action.Punch",
                frames = { { 8, 21 }, { 9, 21 }, { 10, 21 } }
            }, {
                t = "SpriteAnimation",
                name = "a_hit",
                sprite = "s_hit",
                time = 800,
                frames = { { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 }, { 7, 3 }, { 8, 3 } }
            } },
        sm = { {
                name = "Action",
                states = { "None", "Punch", "Sleep" },
                tr = { {
                        from = "Punch|Sleep",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "SLEEP",
                                    op = "NotEqual"
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "None|Sleep",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "None|Punch",
                        to = "Sleep",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "SLEEP"
                                } }
                        }
                    } }
            }, {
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
            } },
        opt = {
            ClothingOffsetFromShoes = -18,
            IgnoreDefaultDamagedTileEffect = true,
            UserNameOffset = 22,
            ShouldHover = true,
            NeedRenderBareFeetWithShoesItem = true,
            AllowChangePunchType = true,
            IncludeAllActions = true
        },
        ps = {
            ps_hit = {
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
                            v = "s_hit"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        } }
                }
            },
            ps_missile = {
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
                            n = "useCharacterPos",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_missile"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -12, 0 }, { 24, 0 } }
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            },
            ps_muzzle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 6, -16 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offsetFacing",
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_muzzle"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -15, 0 }, { 15, 0 } }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
                        } }
                }
            },
            ps_trail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -30, 4 }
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
                            v = 2
                        } }
                },
                pt = {
                    velocityRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 0, -4 },
                            max = { 0, 4 }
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
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -30, 0 },
                            max = { -40, 0 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -45,
                            max = 45
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 90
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
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Mobility.Moving",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 45
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Mobility.Moving",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
                        }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_glider_left",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 0, 14 }
                    }, {
                        t = "SpriteRender",
                        name = "s_glider_right",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 0, 14 }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_muzzle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_missile"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_hit"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_hit"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Mobility.Moving",
                        name = "ps_trail"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_missile"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_muzzle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_hit"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_trail"
                    } }
            }
        }
    },
    ["royalhornedcrown.xml"] = {
        sp = {
            hatForegroundSprite = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 8
            },
            hatBackgroundSprite = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 8
            },
            lineSprite = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 27
            },
            sparkSprite = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 28
            }
        },
        ps = {
            LineAura = {
                updateStage = "AddClothingParticles",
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "lineSprite"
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
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.1, 0.5 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = { 5, 0.5 },
                            max = { 3, 0.5 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            LineMoveAura = {
                updateStage = "AddClothingParticles",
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
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "lineSprite"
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
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.5, 0.5 },
                            max = { 1.5, 0.5 }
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
                            rMax = 60,
                            useFacing = false
                        } }
                }
            },
            SparksAura = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.5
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
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sparkSprite"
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
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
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
                            rMin = 35,
                            rMax = 35,
                            useFacing = false
                        } }
                }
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
    ["royalmaverickarmor.xml"] = {
        sp = {
            s_Shirt = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 5
            },
            s_ShirtGlow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 5
            },
            s_ShirtPunch = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 5
            },
            s_Transform = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 11
            },
            s_Projectile = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 13
            },
            s_ProjectileHit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 13
            },
            s_flash = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 11
            },
            s_shard = {
                s = "particles7.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 15
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_Projectile",
                sprite = "s_Projectile",
                time = 400,
                frames = { { 19, 13 }, { 18, 13 } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_ShirtGlow",
                sprite = "s_ShirtGlow",
                time = 2000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shards",
                sprite = "s_shard",
                time = 200,
                frames = { { 10, 15 }, { 11, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_LandIdle",
                sprite = "s_Transform",
                time = 1600,
                loop = true,
                onState = "Main.LandIdle",
                frames = { { 0, 11 }, { 1, 11 }, { 2, 11 }, { 3, 11 }, { 4, 11 }, { 5, 11 }, { 6, 11 }, { 7, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_LandMove",
                sprite = "s_Transform",
                time = 600,
                loop = true,
                onState = "Main.LandMove",
                frames = { { 8, 11 }, { 9, 11 }, { 10, 11 }, { 11, 11 }, { 12, 11 }, { 13, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_LandPunch",
                sprite = "s_Transform",
                time = 100,
                loop = true,
                onState = "Main.LandPunch",
                frames = { { 14, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_ToAir",
                sprite = "s_Transform",
                time = 600,
                loop = false,
                onState = "Main.TransformToAir",
                frames = { { 10, 12 }, { 9, 12 }, { 8, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_Air",
                sprite = "s_Transform",
                time = 400,
                loop = true,
                onState = "Main.Air|Main.AirUp",
                frames = { { 0, 12 }, { 1, 12 }, { 2, 12 }, { 3, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_ToGround",
                sprite = "s_Transform",
                time = 600,
                loop = false,
                onState = "Main.TransformToLand",
                frames = { { 8, 12 }, { 9, 12 }, { 11, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Transform_AirPunch",
                sprite = "s_Transform",
                time = 400,
                loop = true,
                onState = "Main.AirPunch",
                frames = { { 4, 12 }, { 5, 12 }, { 6, 12 }, { 7, 12 } }
            }
        },
        sm = {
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
                name = "IsTransformed",
                states = { "No", "Yes", "Changing" },
                tr = { {
                        from = "Changing",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Changing",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Yes",
                        to = "Changing",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    }, {
                        from = "No",
                        to = "Changing",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    } }
            },
            {
                name = "Main",
                states = { "LandIdle", "LandMove", "TransformToAir", "Air", "AirUp", "TransformToLand", "LandPunch", "AirPunch" },
                tr = {
                    {
                        from = "LandIdle|LandPunch|TransformToLand",
                        to = "LandMove",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "LandMove|LandPunch|TransformToLand",
                        to = "LandIdle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "LandIdle|LandMove|AirPunch|TransformToLand",
                        to = "LandPunch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "AirTimer"
                                } }
                        }
                    },
                    {
                        from = "LandIdle|LandMove",
                        to = "TransformToAir",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    },
                    {
                        from = "TransformToAir|AirPunch|AirUp",
                        to = "Air",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "AirTimer"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Greater"
                                } }
                        }
                    },
                    {
                        from = "Air",
                        to = "AirUp",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = -0.1,
                                    n = "speed.y",
                                    op = "Less"
                                } }
                        }
                    },
                    {
                        from = "Air|AirUp",
                        to = "TransformToLand",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "AirTimer"
                                } }
                        }
                    },
                    {
                        from = "Air|AirUp|LandPunch",
                        to = "AirPunch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "AirTimer"
                                } }
                        }
                    }
                }
            }
        },
        var = {
            DeltaTime = 0,
            AirTimer = 0,
            projectileOffset = { 0, -16 }
        },
        ps = {
            ps_Projectile1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "projectileOffset"
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Select",
                            n = "initialAngle",
                            vals = { 45, 0, -45 }
                        }, {
                            k = "Select",
                            n = "finalAngle",
                            vals = { -45, 0, 45 }
                        }, {
                            k = "Select",
                            n = "finalAlpha",
                            vals = { 1.4, 1, 1.4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = "finalAlpha",
                            angle = "initialAngle",
                            offset = "targetPosOffset"
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = "finalAlpha",
                            angle = "finalAngle",
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 8, 0 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_Projectile"
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_Projectile2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "delayTimer",
                            v = 0
                        }, {
                            k = "Set",
                            n = "infLifeTime",
                            v = false
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "projectileOffset"
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 0
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Select",
                            n = "initialAngle",
                            vals = { 0, -45, 45 }
                        }, {
                            k = "Select",
                            n = "finalAngle",
                            vals = { 0, 45, -45 }
                        }, {
                            k = "Select",
                            n = "finalAlpha",
                            vals = { 1, 1.4, 1.4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = "finalAlpha",
                            angle = "initialAngle",
                            offset = "targetPosOffset"
                        }, {
                            k = "VectorTo",
                            n = "finalVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = "finalAlpha",
                            angle = "finalAngle",
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -8, 0 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_Projectile"
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_ProjectileHit = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "s_ProjectileHit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 0, 0 } }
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
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -720, 720 }
                        } }
                }
            },
            ps_flash = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Changing",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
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
                            v = "PREMULTIPLIED_ALPHA"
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
                            v = 0.5
                        } }
                }
            },
            ps_flashShards = {
                updateStage = "AddClothingParticles",
                updateState = "IsTransformed.Changing",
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
                            v = "s_shard"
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
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "Group",
                        onState = "IsTransformed.Yes",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsRenderMod",
                                            v = "RENDER_MOD_PLAYER_SHADOW"
                                        } }
                                }
                            }, {
                                t = "ArithmethicOperation",
                                onState = "Main.TransformToAir|Main.AirUp",
                                lhs = "AirTimer",
                                rhs = "5",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                onState = "Main.Air",
                                lhs = "AirTimer",
                                rhs = "DeltaTime",
                                op = "Substract"
                            } }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "Group",
                        onState = "IsTransformed.Yes",
                        acts = { {
                                t = "ArithmethicOperation",
                                onState = "Main.LandPunch",
                                lhs = "projectileOffset",
                                rhs = "8,-26",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                onState = "Main.AirPunch",
                                lhs = "projectileOffset",
                                rhs = "8,-24",
                                op = "Set"
                            } }
                    }, {
                        t = "Group",
                        onState = "IsTransformed.No",
                        acts = { {
                                t = "ArithmethicOperation",
                                lhs = "projectileOffset",
                                rhs = "8,-18",
                                op = "Set"
                            } }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_Projectile2"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_Projectile1"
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
                            armAngle = 60
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -60
                        }
                    } }
            },
            RenderTransform = {
                acts = { {
                        t = "Translate",
                        v = { 0, -8, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Transform",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true
                    } }
            },
            RenderShirt = {
                acts = { {
                        t = "Group",
                        onState = "Punch.No",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_Shirt",
                                align = "DOWN_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                name = "s_ShirtGlow",
                                align = "DOWN_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    }, {
                        t = "Group",
                        onState = "Punch.Yes",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_ShirtPunch",
                                align = "DOWN_CENTER",
                                blend = "NORMAL",
                                shadow = true
                            } }
                    } }
            }
        }
    },
    ["royalmuscleminigun.xml"] = {
        sp = {
            s_FrontArm = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 20
            },
            s_Minigun = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 21
            },
            s_MuzzleFlash = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 10
            },
            s_Projectile = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 25
            },
            s_ProjectileHit = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 25
            },
            s_ProjectileHitSparks = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 25
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PunchGun",
                sprite = "s_Minigun",
                time = 250,
                loop = true,
                onState = "Punch.True",
                frames = { { 4, 21 }, { 5, 21 }, { 6, 21 }, { 7, 21 }, { 8, 21 } }
            }, {
                t = "SpriteAnimation",
                name = "a_NonPunchGun",
                sprite = "s_Minigun",
                time = 100,
                loop = true,
                onState = "Punch.False",
                frames = { { 4, 21 } }
            }, {
                t = "SpriteAnimation",
                name = "a_ProjectileBlast",
                sprite = "s_ProjectileHit",
                time = 400,
                frames = { { 21, 25 }, { 18, 25 }, { 19, 25 }, { 20, 25 } }
            }, {
                t = "SpriteAnimation",
                name = "a_ProjectilehitSparks",
                sprite = "s_ProjectileHitSparks",
                frames = { { 22, 25 }, { 23, 25 } }
            } },
        sm = { {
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
            RenderFrontArmInfected = true
        },
        ps = {
            MuzzleFlash = {
                updateStage = "RenderHandItem",
                updateState = "Punch.True",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 18, 12 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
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
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_MuzzleFlash"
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        } }
                }
            },
            Punch = {
                updateStage = "RenderHandItem",
                updateState = "Punch.True",
                secondary = "BulletHit",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 10, 8 },
                            max = { 18, 16 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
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
                            v = "s_Projectile"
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
                            v = 0.2
                        }, {
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -15, -16 },
                            max = { 15, 16 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        } }
                }
            },
            BulletHit = {
                secondary = "BulletHitSparks",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ProjectileHit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        } }
                }
            },
            BulletHitSparks = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = 4
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.01
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_ProjectileHitSparks"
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
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -225,
                            aMax = 45,
                            rMin = 50,
                            rMax = 50,
                            useFacing = false
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.9, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_FrontArm",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        tint = "SKIN",
                        off = { 0, -1 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Minigun",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, 0 },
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
                        cls = "Emotion",
                        sets = {
                            emotion = "ANGRY"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            angleOffset = 90,
                            pointTowardsPunchTarget = true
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
            RenderFrontArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Punch.True",
                        type = "PositionSinPulse",
                        sets = {
                            period = 100,
                            scale = -0.5,
                            clamp = true
                        }
                    } }
            }
        }
    },
    ["royalmusicalmaestro.xml"] = {
        sp = {
            s_Punch = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 26
            },
            s_Turntable = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 15
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_TurntablePos1",
                sprite = "s_Turntable",
                time = 8000,
                loop = true,
                auto = true,
                curves = { {
                        name = "pos",
                        kf = { { 0, 0, 0 }, { 0.2856, 0, 1 }, { 0.7854, 0, -2 }, { 1, 0, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_Turntable",
                sprite = "s_Turntable",
                loop = true,
                onState = "Motion.Idle",
                frames = { { 10, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "a_TurntablePulse",
                sprite = "s_Turntable",
                time = 400,
                loop = true,
                onState = "Motion.Dance|Motion.Punch",
                frames = { { 10, 15 }, { 11, 15 }, { 12, 15 }, { 13, 15 } }
            } },
        sm = { {
                name = "Motion",
                states = { "Idle", "Punch", "Dance", "Sleep" },
                tr = { {
                        from = "Punch|Dance|Sleep",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsDancing",
                                    v = false
                                }, {
                                    t = "IsAction",
                                    v = "SLEEP",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Idle|Dance|Sleep",
                        to = "Punch",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Idle|Punch|Sleep",
                        to = "Dance",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsDancing",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Idle|Punch|Dance",
                        to = "Sleep",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "SLEEP"
                                } }
                        }
                    } }
            } },
        opt = {
            IncludeAllActions = true,
            PlayDefaultPunchAudio = false
        },
        ps = {
            ps_Dance = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 4, -6 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.15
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
                            v = "s_Punch"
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
                            kf = { { 0, 0 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 30,
                            rMax = 100,
                            useFacing = false
                        } }
                }
            },
            ps_Punch = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 4, -6 }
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
                            v = "s_Punch"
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
                            kf = { { 0, 0 }, { 0.25, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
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
            Update = {
                acts = { {
                        t = "MusicSource",
                        onState = "Motion.Dance|Motion.Punch",
                        ItemID = "ITEM_ID_ROYAL_MUSICAL_MAESTRO",
                        FadeOutTimeMs = 500
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Sleep|Motion.Idle|Motion.Punch",
                        cls = "ActionUpdate",
                        sets = {
                            action = "CLEAR"
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Dance",
                        cls = "ActionUpdate",
                        sets = {
                            action = "NOD"
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Dance|Motion.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -80,
                            pulseArmScale = 10,
                            pulseArmRate = 500
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Dance|Motion.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 180,
                            pulseArmScale = 10,
                            pulseArmRate = 500
                        }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "ActionUpdate",
                        sets = {
                            action = "CLEAR"
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Dance",
                        name = "ps_Dance"
                    } }
            },
            RenderInFront = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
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
                        t = "SpriteRender",
                        name = "s_Turntable",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    } }
            },
            OnPunchUpdate = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Emotion",
                        sets = {
                            emotion = "ECSTATIC"
                        }
                    } }
            }
        }
    },
    ["royalnatureswrath.xml"] = {
        sp = {
            s_equip = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 28
            },
            s_flower = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 28
            },
            s_punchBranch = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 28
            },
            HitSpark_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 18
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "HitSpark_Anim",
                sprite = "HitSpark_Sprite",
                time = 200,
                loop = false,
                auto = false,
                frames = { { 30, 18 }, { 30, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flowerIdle",
                sprite = "s_flower",
                time = 100,
                loop = true,
                onState = "FlowerPunchAnim.Off",
                frames = { { 5, 28 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flowerPunchStart",
                sprite = "s_flower",
                time = 400,
                onState = "FlowerPunchAnim.Start",
                frames = { { 6, 28 }, { 7, 28 }, { 8, 28 }, { 9, 28 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flowerPunchContinue",
                sprite = "s_flower",
                time = 100,
                loop = true,
                onState = "FlowerPunchAnim.Continue",
                frames = { { 9, 28 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_flowerPunchEnd",
                sprite = "s_flower",
                time = 400,
                onState = "FlowerPunchAnim.End",
                frames = { { 9, 28 }, { 8, 28 }, { 7, 28 }, { 6, 28 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_branchPunchStart",
                sprite = "s_punchBranch",
                time = 400,
                onState = "BranchPunchAnim.Start",
                frames = { { 1, 28 }, { 2, 28 }, { 3, 28 }, { 4, 28 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_branchPunchContinue",
                sprite = "s_punchBranch",
                time = 100,
                loop = true,
                onState = "BranchPunchAnim.Continue",
                frames = { { 4, 28 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_branchPunchEnd",
                sprite = "s_punchBranch",
                time = 400,
                onState = "BranchPunchAnim.End",
                frames = { { 4, 28 }, { 3, 28 }, { 2, 28 }, { 1, 28 } }
            }
        },
        sm = {
            {
                name = "FlowerPunchAnim",
                states = { "Off", "Start", "Continue", "End" },
                tr = { {
                        from = "Off|End",
                        to = "Start",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Start",
                        to = "Continue",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_flowerPunchStart"
                                } }
                        }
                    }, {
                        from = "Continue|Start",
                        to = "End",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "End",
                        to = "Off",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_flowerPunchEnd"
                                } }
                        }
                    } }
            },
            {
                name = "BranchPunchAnim",
                states = { "Off", "Start", "Continue", "End" },
                tr = { {
                        from = "Off|End",
                        to = "Start",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
                        from = "Start",
                        to = "Continue",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_branchPunchStart"
                                } }
                        }
                    }, {
                        from = "Continue|Start",
                        to = "End",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "End",
                        to = "Off",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_branchPunchEnd"
                                } }
                        }
                    } }
            }
        },
        opt = {
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
            hitSpark_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.3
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
                            v = 3
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "rgbTint",
                            v = { 0.22, 0.62, 0.32, 1 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "HitSpark_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.1,
                            max = 0.4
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
                            rMax = 100,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -300,
                            max = 300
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
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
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
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_equip",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        name = "s_flower",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -3 }
                    }, {
                        t = "SpriteRender",
                        onState = "BranchPunchAnim.Start|BranchPunchAnim.Continue|BranchPunchAnim.End",
                        name = "s_punchBranch",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "PUNCH",
                        name = "hitSpark_particle"
                    } }
            }
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            EndFrame = { 13, 2 }
        }
    },
    ["royalprimalspirit.xml"] = {
        sp = {
            s_animal = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
            },
            s_animal_punch = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
            },
            s_back_cloud = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 8
            },
            s_front_cloud = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 1
            },
            s_front_cloud_punch = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_god_rays = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 10
            },
            s_necklace = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 16
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "a_back_cloud_spin",
                sprite = "s_back_cloud",
                time = 10000,
                loop = true,
                auto = true,
                curves = { {
                        name = "rotation",
                        kf = { { 0, 0 }, { 1, 360 } }
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_animal_Stretch",
                sprite = "s_animal",
                loop = true,
                auto = true,
                params = { {
                        name = "scale.x",
                        offset = 1,
                        period = 3000,
                        scale = 0.1
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_animal_Stretchy",
                sprite = "s_animal",
                loop = true,
                auto = true,
                params = { {
                        name = "scale.y",
                        offset = 1,
                        period = 4500,
                        scale = 0.1
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_animal",
                sprite = "s_animal",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 }, { 7, 3 }, { 8, 3 }, { 9, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_back_cloud",
                sprite = "s_back_cloud",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 0, 8 }, { 1, 8 }, { 2, 8 }, { 3, 8 }, { 4, 8 }, { 5, 8 }, { 6, 8 }, { 7, 8 }, { 8, 8 }, { 9, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front_cloud",
                sprite = "s_front_cloud",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 6, 1 }, { 7, 1 }, { 8, 1 }, { 9, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_front_cloud_punch",
                sprite = "s_front_cloud_punch",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 8, 0 }, { 9, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_god_rays",
                sprite = "s_god_rays",
                time = 200,
                loop = true,
                auto = true,
                frames = { { 0, 10 }, { 1, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_animal_punch",
                sprite = "s_animal_punch",
                time = 500,
                loop = true,
                onState = "Action1.Punch",
                frames = { { 3, 2 }, { 4, 2 }, { 5, 2 }, { 6, 2 }, { 7, 2 } }
            }
        },
        sm = { {
                name = "Action1",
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
            IncludeAllActions = true,
            IgnorePunchTypeCheck = true,
            UserNameOffset = 30
        },
        ps = {
            ps_front_cloud = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -54 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 3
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
                            v = "s_front_cloud"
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
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.1, 0.6 }, { 0.9, 0.6 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.8, 0.8 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 10
                        }, {
                            k = "Curve",
                            n = "initialRotationRate",
                            kf = { { 0, 6 }, { 1, 12 } }
                        } }
                }
            },
            ps_front_cloud_punch = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -54 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 3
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
                            v = "s_front_cloud_punch"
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
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.1, 0.6 }, { 0.9, 0.6 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 0.9, 0.8, 0.8 }, { 1, 0.8, 0.8 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 10
                        }, {
                            k = "Curve",
                            n = "initialRotationRate",
                            kf = { { 0, 6 }, { 1, 12 } }
                        } }
                }
            },
            ps_god_rays = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -54 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.5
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
                            v = "s_god_rays"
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
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 1, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -75,
                            max = 75
                        } }
                }
            }
        },
        rr = {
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
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_back_cloud",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -52 },
                        scale = { 0.6, 0.6 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Action1.None",
                        name = "s_animal",
                        blend = "ADDITIVE",
                        shadow = false,
                        off = { -3, -50 },
                        scale = { 0.35, 0.35 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Action1.Punch",
                        name = "s_animal_punch",
                        blend = "ADDITIVE",
                        shadow = false,
                        off = { -3, -50 },
                        scale = { 0.35, 0.35 }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_PLAYER_SHADOW"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_RAINBOW_GUY"
                                } }
                        }
                    },
                    {
                        t = "ParticleSystemRender",
                        onState = "Action1.None",
                        name = "ps_front_cloud"
                    },
                    {
                        t = "ParticleSystemRender",
                        onState = "Action1.Punch",
                        name = "ps_front_cloud_punch"
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_god_rays"
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isMannequin"
                                } }
                        }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_front_cloud",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -52 },
                        scale = { 0.6, 0.6 }
                    }
                }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_necklace",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            }
        }
    }
};