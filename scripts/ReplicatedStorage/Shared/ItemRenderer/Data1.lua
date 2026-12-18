-- Decompiled with Potassium's decompiler.

return {
    ["14devilsfriendlydoggyleash.xml"] = {
        sp = {
            s_Pants = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_Dog = {
                s = "p_friendly_dog.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_Punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 3
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "s_Dog_Idle",
                sprite = "s_Dog",
                time = 400,
                loop = true,
                onState = "Motion.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Dog_Death",
                sprite = "s_Dog",
                time = 2000,
                loop = false,
                onState = "Motion.Death",
                frames = { { 4, 1 }, { 5, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Dog_Sleep",
                sprite = "s_Dog",
                time = 100,
                loop = true,
                onState = "Motion.Sleep",
                frames = { { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Dog_Jump",
                sprite = "s_Dog",
                time = 100,
                loop = true,
                onState = "Motion.Up",
                frames = { { 7, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Dog_Fall",
                sprite = "s_Dog",
                time = 100,
                loop = true,
                onState = "Motion.Down",
                frames = { { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Dog_Move",
                sprite = "s_Dog",
                time = 300,
                loop = true,
                onState = "Motion.Horizontal",
                frames = { { 4, 0 }, { 5, 0 }, { 6, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_Dog_Punch",
                sprite = "s_Dog",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 1, 1 }, { 2, 1 } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "None", "Up", "Down", "Horizontal", "Punch", "Death", "Sleep" },
                tr = {
                    {
                        from = "Punch|Up|Down|Horizontal|Sleep|Death",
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
                                }, {
                                    t = "IsAction",
                                    v = "SLEEP",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "DIE",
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
                        from = "None|Up|Down|Horizontal|Sleep",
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
                        from = "None",
                        to = "Sleep",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "SLEEP"
                                } }
                        }
                    },
                    {
                        from = "None|Punch|Up|Down|Horizontal|Sleep",
                        to = "Death",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                } }
                        }
                    }
                }
            },
            {
                name = "SleepParticle",
                states = { "On", "Off" },
                tr = { {
                        from = "Off",
                        to = "On",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "SLEEP"
                                } }
                        }
                    }, {
                        from = "On",
                        to = "Off",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    } }
            }
        },
        opt = {
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            HideParticlesOnTransform = false,
            IncludeAllActions = true,
            IgnorePunchTypeCheck = true,
            PetOffsetDuplication = { -32, 0 }
        },
        ps = {
            PunchParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 10, -16 }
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
                            v = false
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.2, 1.2 } }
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
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isBattleLeash"
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Punch",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "Translate",
                        v = { -16, 0, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Dog",
                        align = "DOWN_CENTER"
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isBattleLeash"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Punch",
                        name = "PunchParticle"
                    }, {
                        t = "Group",
                        onState = "SleepParticle.On",
                        acts = { {
                                t = "ParticleSystemLegacy"
                            } }
                    } }
            },
            UpdatePunch = {
                acts = {}
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 10
                        }
                    } }
            }
        }
    },
    ["adatlegtattoos.xml"] = {
        sp = {
            s_leg1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 26
            },
            s_leg2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 27
            },
            s_foot1 = {
                s = "player_feet.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_foot2 = {
                s = "player_feet.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 1
            }
        },
        opt = {
            HideParticlesOnTransform = true,
            RenderShoesWithMermaidTail = false
        },
        var = {
            leftFootYPos = { 0, 0, 0 },
            rightFootYPos = { 0, 0, 0 }
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_RAPTOR_LEGS",
                                    slot = "PANTS"
                                }, {
                                    t = "IsRenderObjectFlag",
                                    v = "RENDER_OBJECT_FLAG_NO_FEET"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isInvisible"
                                } }
                        }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "leftFootYPos"
                            }, {
                                t = "SpriteRender",
                                name = "s_leg1",
                                align = "DOWN_CENTER"
                            }, {
                                t = "SpriteRender",
                                name = "s_foot1",
                                align = "DOWN_CENTER",
                                tint = "SKIN"
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "rightFootYPos"
                            }, {
                                t = "SpriteRender",
                                name = "s_leg2",
                                align = "DOWN_CENTER"
                            }, {
                                t = "SpriteRender",
                                name = "s_foot2",
                                align = "DOWN_CENTER",
                                tint = "SKIN"
                            } }
                    } }
            }
        }
    },
    ["alebrijewings.xml"] = {
        sp = {
            s_wings = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 12
            },
            s_angel = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 17
            },
            s_petal = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 17
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_equip",
                sprite = "s_wings",
                time = 1200,
                loop = true,
                onState = "Action.Equip",
                frames = { { 7, 12 }, { 8, 12 }, { 9, 12 }, { 10, 12 }, { 9, 12 }, { 8, 12 } }
            }, {
                t = "SequenceAnimation",
                name = "a_BackJump",
                onState = "Action.Jump",
                seq = { {
                        t = "SpriteAnimation",
                        name = "a_BackJump1",
                        sprite = "s_wings",
                        time = 100,
                        frames = { { 7, 12 }, { 11, 12 }, { 12, 12 }, { 11, 12 }, { 7, 12 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_BackJump2",
                        sprite = "s_wings",
                        time = 200,
                        frames = { { 7, 12 }, { 11, 12 }, { 12, 12 }, { 13, 12 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_wings",
                time = 1000,
                loop = true,
                onState = "Action.Fall",
                frames = { { 13, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_angel",
                sprite = "s_angel",
                time = 400,
                frames = { { 14, 17 }, { 15, 17 } }
            }, {
                t = "SpriteAnimation",
                name = "a_petal",
                sprite = "s_petal",
                frames = { { 16, 17 }, { 17, 17 } }
            } },
        sm = { {
                name = "Action",
                states = { "Equip", "Jump", "Fall" },
                tr = { {
                        from = "Fall|Jump",
                        to = "Equip",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Equip|Fall",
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
                        from = "Equip|Jump",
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
            IgnorePunchTypeCheck = true,
            HideAngelOnDeath = true,
            HasDeathParticles = true,
            IncludeAllActions = true
        },
        ps = {
            ps_angel = {
                updateStage = "OnKilled",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 5.1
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
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_angel"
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
                            n = "initialVelocity",
                            v = { 0, -20 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 5
                        } }
                }
            },
            ps_petals = {
                updateStage = "OnKilled",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 8
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -15, -20 },
                            max = { 15, 0 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_petal"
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
                            v = { 0, 40 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        }, {
                            k = "Curve",
                            n = "initialAngle",
                            kf = { { 0, 0 }, { 0.2, -15 }, { 0.4, 15 }, { 0.6, -15 }, { 0.8, 15 }, { 1, 0, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialVelocity",
                            kf = { { 0, 0, 0 }, { 0.2, -20, 0 }, { 0.4, 20, 0 }, { 0.6, -20, 0 }, { 0.8, 20, 0 }, { 1, 0, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.75 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_wings",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -22 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wings",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -22 },
                        flip = { 1, 0 }
                    } }
            }
        }
    },
    ["alya3.xml"] = {
        sp = {
            md_sprite = {
                s = "alya.png",
                w = 64,
                h = 64
            },
            md_punch = {
                s = "alya.png",
                w = 64,
                h = 64
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "ge_punch_eff",
                sprite = "md_punch",
                time = 120,
                loop = false,
                frames = { { 2, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Idle_Animation",
                sprite = "md_sprite",
                time = 800,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Punch_Animation",
                sprite = "md_sprite",
                time = 400,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Jump_Animation",
                sprite = "md_sprite",
                time = 600,
                onState = "Motion.Jump",
                frames = { { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Fall_Animation",
                sprite = "md_sprite",
                time = 600,
                onState = "Motion.Fall",
                frames = { { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Walk_Animation",
                sprite = "md_sprite",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Jump", "Fall", "Punch", "Respawn" },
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
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "isAttacking"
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
                            mode = "and",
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
            JumpEndStateRange = 100,
            ClothingOffsetFromShoes = 10000,
            IsRidingBird = true,
            IsVehicle = true,
            UserNameOffset = 30,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false
        },
        ps = {
            ps_punchCurved = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 30, -10030 }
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
                            v = "md_punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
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
                            v = { 1, 1 }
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
            RenderInFront = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "md_sprite",
                        shadow = true,
                        off = { 0, -10028 },
                        scale = { 1, 1 }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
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
                    } }
            },
            OnPunchStart = {
                acts = {}
            }
        }
    },
    ["angelanddevil.xml"] = {
        sp = {
            s_angel = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_devil = {
                s = "particles11.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_angel_active",
                sprite = "s_angel",
                time = 200,
                loop = true,
                onState = "ActiveType.Angel",
                frames = { { 20, 19 }, { 21, 19 } }
            }, {
                t = "SpriteAnimation",
                name = "a_devil_active",
                sprite = "s_devil",
                time = 200,
                loop = true,
                onState = "ActiveType.Devil",
                frames = { { 20, 18 }, { 21, 18 } }
            }, {
                t = "SpriteAnimation",
                name = "a_angel_idle",
                sprite = "s_angel",
                time = 200,
                loop = true,
                onState = "ActiveType.Devil",
                frames = { { 22, 19 }, { 23, 19 } }
            }, {
                t = "SpriteAnimation",
                name = "a_devil_idle",
                sprite = "s_devil",
                time = 200,
                loop = true,
                onState = "ActiveType.Angel",
                frames = { { 22, 18 }, { 23, 18 } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "a_angel_float",
                sprite = "s_angel",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 2000,
                        scale = 2
                    } }
            }, {
                t = "SpriteSinPulseAnimation",
                name = "a_devil_float",
                sprite = "s_devil",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 2000,
                        scale = 2
                    } }
            } },
        sm = { {
                name = "ActiveType",
                states = { "Angel", "Devil" },
                tr = { {
                        from = "Devil",
                        to = "Angel",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "MOD_TYPE_BLOCK"
                                } }
                        }
                    }, {
                        from = "Angel",
                        to = "Devil",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "ItemHasTag",
                                    v = "MOD_TYPE_GEM"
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
            IncludeAllActions = true
        },
        rr = {
            Update = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "SLEEP"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "ActiveType.Angel",
                        cls = "Emotion",
                        sets = {
                            emotion = "LOOKLEFT"
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "ActiveType.Devil",
                        cls = "Emotion",
                        sets = {
                            emotion = "LOOKRIGHT"
                        }
                    } }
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
                        onState = "Facing.Right",
                        name = "s_angel",
                        align = "DOWN_CENTER",
                        shadow = false,
                        off = { 14, -10 },
                        scale = { 0.5, 0.5 }
                    }, {
                        t = "SpriteRender",
                        onState = "Facing.Left",
                        name = "s_devil",
                        align = "DOWN_CENTER",
                        shadow = false,
                        off = { 14, -10 },
                        scale = { 0.5, 0.5 }
                    } }
            },
            RenderInFront = {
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
                        onState = "Facing.Right",
                        name = "s_devil",
                        align = "DOWN_CENTER",
                        shadow = false,
                        off = { -14, -10 },
                        scale = { 0.5, 0.5 }
                    }, {
                        t = "SpriteRender",
                        onState = "Facing.Left",
                        name = "s_angel",
                        align = "DOWN_CENTER",
                        shadow = false,
                        off = { -14, -10 },
                        scale = { 0.5, 0.5 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = false
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "Facing.Right",
                        name = "s_angel",
                        align = "DOWN_CENTER",
                        shadow = false,
                        off = { 14, -10 },
                        scale = { 0.5, 0.5 }
                    } }
            }
        }
    },
    ["angeliccirclet.xml"] = {
        sp = {
            s_circlet = {
                s = "particles_large9.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 15
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_circlet",
                sprite = "s_circlet",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 13, 15 }, { 14, 15 }, { 15, 15 }, { 15, 14 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_circletFloat",
                sprite = "s_circlet",
                time = 1400,
                loop = true,
                auto = true,
                curves = { {
                        name = "pos.y",
                        kf = { { 0, -4 }, { 0.5, 0 }, { 1, -4 } }
                    } }
            } },
        rr = {
            RenderBackHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_circlet",
                        align = "DOWN_CENTER",
                        shadow = false,
                        off = { -5, 0 }
                    } }
            }
        }
    },
    ["anomalyaura.xml"] = {
        sp = {
            auraBack = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            },
            auraFront = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 5
            },
            s_hitFlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 1
            },
            s_Sparkles = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 1
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "darkEnabledBack",
                sprite = "auraBack",
                time = 900,
                loop = true,
                onState = "ActiveType.Dark",
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 }, { 8, 5 }, { 9, 5 }, { 10, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "darkEnabledFront",
                sprite = "auraFront",
                time = 900,
                loop = true,
                onState = "ActiveType.Dark",
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 }, { 7, 4 }, { 8, 4 }, { 9, 4 }, { 10, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "lightEnabledBack",
                sprite = "auraBack",
                time = 900,
                loop = true,
                onState = "ActiveType.Light",
                frames = { { 0, 7 }, { 1, 7 }, { 2, 7 }, { 3, 7 }, { 4, 7 }, { 5, 7 }, { 6, 7 }, { 7, 7 }, { 8, 7 }, { 9, 7 }, { 10, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "lightEnabledFront",
                sprite = "auraFront",
                time = 900,
                loop = true,
                onState = "ActiveType.Light",
                frames = { { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 }, { 4, 6 }, { 5, 6 }, { 6, 6 }, { 7, 6 }, { 8, 6 }, { 9, 6 }, { 10, 6 } }
            }
        },
        sm = {
            {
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
            },
            {
                name = "ActiveType",
                states = { "Light", "Dark", "None", "Both" },
                tr = { {
                        from = "Dark|Light|None",
                        to = "Both",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "darkAnomaly"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "lightAnomaly"
                                } }
                        }
                    }, {
                        from = "Dark|Light",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "darkAnomaly"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "lightAnomaly"
                                } }
                        }
                    }, {
                        from = "None|Dark",
                        to = "Light",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "darkAnomaly"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "lightAnomaly"
                                } }
                        }
                    }, {
                        from = "None|Light",
                        to = "Dark",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "darkAnomaly"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "lightAnomaly"
                                } }
                        }
                    } }
            },
            {
                name = "TimerState",
                states = { "Stay", "Reset", "Idle", "Init", "TimerChanged" },
                tr = { {
                        from = "Stay|Reset",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    n = "timeCycle_On"
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Init",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "timeCycle_On"
                                } }
                        }
                    }, {
                        from = "Stay",
                        to = "TimerChanged",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 15,
                                    op = "NotEqual",
                                    n = "timeCyclePrevious",
                                    RightHSVariableNameToCompare = "timeCycle"
                                } }
                        }
                    }, {
                        from = "Reset|Init|TimerChanged",
                        to = "Stay",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Greater",
                                    n = "timeCycleTemp"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "timeCycle_On"
                                } }
                        }
                    }, {
                        from = "Stay|TimerChanged",
                        to = "Reset",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = 0,
                                    op = "Less",
                                    n = "timeCycleTemp"
                                }, {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    n = "timeCycle_On"
                                } }
                        }
                    } }
            }
        },
        opt = {
            ShouldHover = true,
            DisableWalkAnimation = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnorePunchTypeDamagedTileCheck = true,
            IgnorePunchTypeCheck = true,
            UserNameOffset = 8,
            DisableDefaultAncestralParticleEffects = true
        },
        var = {
            ItemUIDescription = "You can customize the Anomaly Aura from this popup.",
            timeCycle = 15,
            timeCycleTemp = 15,
            timeCyclePrevious = 15,
            timeCycle_On = true,
            darkAnomaly = false,
            lightAnomaly = false,
            lightAnomalyTemp = true,
            DeltaTime = 0,
            sittingOffset = { 0, 0, 0 },
            sittingOffsetTemp = { 0, 0, 0 }
        },
        ps = {
            ps_hitFlash = {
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
                            v = "s_hitFlash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1.6, 1.6 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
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
            ps_wandSparklesPunchTarget = {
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
                            v = 0.2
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Sparkles"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.3,
                            max = 0.8
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 70,
                            rMax = 80,
                            useFacing = false
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = {
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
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
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "TimerState.TimerChanged|TimerState.Init",
                        lhs = "timeCycleTemp",
                        rhs = "timeCycle",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "TimerState.Init|TimerState.TimerChanged",
                        lhs = "timeCyclePrevious",
                        rhs = "timeCycle",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "TimerState.Stay",
                        lhs = "timeCycleTemp",
                        rhs = "DeltaTime",
                        op = "Substract"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "TimerState.Reset",
                        lhs = "timeCycleTemp",
                        rhs = "timeCycle",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "ActiveType.None|ActiveType.Both",
                        lhs = "lightAnomaly",
                        rhs = "true",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "ActiveType.None|ActiveType.Both",
                        lhs = "darkAnomaly",
                        rhs = "false",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "TimerState.Reset",
                        lhs = "lightAnomalyTemp",
                        rhs = "lightAnomaly",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "TimerState.Reset",
                        lhs = "lightAnomaly",
                        rhs = "darkAnomaly",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        onState = "TimerState.Reset",
                        lhs = "darkAnomaly",
                        rhs = "lightAnomalyTemp",
                        op = "Set"
                    }
                }
            },
            RenderInFront = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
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
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "auraFront",
                        shadow = false,
                        off = { 0, -20 },
                        scale = { 1.1, 1.1 }
                    } }
            },
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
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
                                }, {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "auraBack",
                        shadow = false,
                        off = { 0, -20 },
                        scale = { 1.1, 1.1 }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_wandSparklesPunchTarget"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_wandSparklesPunchTarget"
                    } }
            }
        }
    },
    ["aquaticvolcaniccannon.xml"] = {
        sp = {
            s_cannon = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 9
            },
            s_ember = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 21
            },
            s_muzzleFlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 1
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 1
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_cannon",
                sprite = "s_cannon",
                time = 400,
                loop = true,
                onState = "Idle.No",
                frames = { { 0, 9 }, { 1, 9 }, { 2, 9 }, { 3, 9 } }
            }, {
                t = "SpriteAnimation",
                name = "a_cannonIdle",
                sprite = "s_cannon",
                time = 400,
                loop = true,
                onState = "Idle.Yes",
                frames = { { 4, 9 }, { 5, 9 }, { 6, 9 }, { 7, 9 } }
            }, {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_punch",
                time = 200,
                frames = { { 30, 1 }, { 31, 1 } }
            } },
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
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH"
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
                                    n = "speed.length",
                                    op = "Less",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            }, {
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
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmBuild = false,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false
        },
        ps = {
            ps_ember = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 16, 8 }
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
                            v = "s_ember"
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 210,
                            aMax = 330,
                            rMin = 5,
                            rMax = 15,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -90,
                            max = 90
                        } }
                }
            },
            ps_muzzleFlash = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 2, 24 }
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
                            v = "s_muzzleFlash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.2, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        } }
                }
            },
            ps_punch = {
                updateStage = "RenderBackHandItem",
                updateState = "Punch.Yes",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 19 }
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
                    randomSpriteFrame = true,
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
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Idle.Yes",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -90
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Punch.No",
                        name = "ps_ember"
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
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            RenderBackArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Punch.Yes",
                        type = "PositionSinPulse",
                        sets = {
                            period = 200,
                            scale = -2,
                            clamp = true
                        }
                    } }
            },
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
                        t = "ParticleSystemRender",
                        name = "ps_ember"
                    },
                    {
                        t = "Group",
                        onState = "Idle.Yes",
                        acts = { {
                                t = "Rotate",
                                v = { 180, 0, 0, 1 }
                            }, {
                                t = "Translate",
                                v = { -2, -8, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_cannon",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                flip = { 1, 0 },
                                rotPt = { 0, 1 }
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Punch.Yes",
                        acts = { {
                                t = "Rotate",
                                v = { 90, 0, 0, 1 }
                            }, {
                                t = "Translate",
                                v = { -6, 0, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_cannon",
                                align = "CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                rotPt = { 0, 1 }
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_muzzleFlash"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_muzzleFlash"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Punch.No",
                        acts = { {
                                t = "Group",
                                onState = "Idle.No",
                                acts = { {
                                        t = "Translate",
                                        v = { -4, 2, 0 }
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_cannon",
                                        align = "CENTER",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        rotOff = true,
                                        rotPt = { 0, 1 }
                                    } }
                            } }
                    }
                }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            RenderObjectName = "AquaticVolcanicCannonTileStamp",
            RenderDefaultCracks = true,
            EndFrame = { 29, 19 }
        }
    },
    ["aquaticvolcaniccrown.xml"] = {
        sp = {
            s_hat = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 14
            },
            s_hat_glow = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 14
            },
            smoke = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 21
            },
            ember = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 21
            },
            fire = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 19
            },
            meteor = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 19
            },
            HitSpark_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            trail_Sprite = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "HitSpark_Anim",
                sprite = "HitSpark_Sprite",
                time = 200,
                loop = false,
                auto = false,
                frames = { { 30, 18 }, { 30, 19 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "hat",
                sprite = "s_hat_glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "smoke_anim",
                sprite = "smoke",
                time = 1000,
                auto = true,
                frames = { { 24, 20 }, { 25, 20 }, { 26, 20 }, { 27, 20 } }
            }, {
                t = "SpriteAnimation",
                name = "trail_anim",
                sprite = "trail_Sprite",
                time = 1200,
                auto = true,
                frames = { { 3, 0 }, { 4, 0 } }
            } },
        opt = {
            IncludeAllActions = true,
            UserNameOffset = 8,
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAT",
            PlayDefaultPunchAudio = false
        },
        ps = {
            ember_particle_left = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -7, -40 }
                        }, {
                            k = "Set",
                            n = "enable",
                            v = true
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.6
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
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "ember"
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
                            v = false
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
                            n = "initialScale",
                            min = 0.75,
                            max = 1.25
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 50,
                            aMax = 95,
                            rMin = -20,
                            rMax = -60,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 45 }
                        } }
                }
            },
            ember_particle_right = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 7, -40 }
                        }, {
                            k = "Set",
                            n = "enable",
                            v = true
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.6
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
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "ember"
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
                            v = false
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
                            n = "initialScale",
                            min = 0.75,
                            max = 1.25
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = -50,
                            aMax = -95,
                            rMin = 20,
                            rMax = 60,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 45 }
                        } }
                }
            },
            fire_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -38 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.08
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "fire"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -40, -36 }, { 40, -36 }, { 0, -46 } }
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
                            n = "initialAlpha",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.3,
                            max = 0.5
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
                            v = { 0.5, 1 }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1
                        } }
                }
            },
            meteor_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -48 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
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
                            v = "meteor"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -40, -32 }, { 40, -32 }, { 0, -42 } }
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
            hitSpark_particle = {
                secondary = "trail_particle",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Set",
                            n = "useTargetTileColorForTint",
                            v = true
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
                            v = { 2, 2 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.1,
                            max = 0.4
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -300,
                            max = 300
                        }, {
                            k = "Random",
                            n = "posOffset",
                            min = { 0.1, 0 },
                            max = { 16.1, 16.3 }
                        } }
                }
            },
            trail_particle = {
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
                            v = 80
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "trail_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.2
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 150
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 0 }, { 0.4, 1, 1 }, { 0.8, 0.3, 0.3 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.8, 0 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, 0 }
                        } }
                }
            },
            smoke_particle = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 1.5, -49 }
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
                            v = "smoke"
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
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 2, 2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -40 }
                        } }
                }
            }
        },
        rr = {
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "fire_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "meteor_particle"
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
                            pointTowardsPunchTarget = true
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
                        name = "smoke_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ember_particle_left"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ember_particle_right"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "punch_particleTrail"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hitSpark_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ember_particle_left"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ember_particle_right"
                    }, {
                        t = "ParticleSystemOff",
                        name = "smoke_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "fire_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "meteor_particle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hitSpark_particle"
                    } }
            },
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_hat",
                        align = "DOWN_CENTER",
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_hat_glow",
                        align = "DOWN_CENTER",
                        off = { 0, -16 }
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 29, 19 }
        }
    },
    ["aquaticvolcanicgauntlets.xml"] = {
        sp = {
            s_punch = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 26
            },
            s_gloveBack = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 8
            },
            s_gloveBack_glow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 8
            },
            s_gloveFront = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 8
            },
            s_gloveFront_glow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 8
            },
            s_aura = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 19
            },
            s_Trail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 26
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_gloveFront_glow",
                sprite = "s_gloveFront_glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_gloveBack_glow",
                sprite = "s_gloveBack_glow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_punch",
                time = 200,
                frames = { { 12, 26 }, { 13, 26 }, { 14, 26 }, { 15, 26 } }
            }, {
                t = "SpriteAnimation",
                name = "a_aura",
                sprite = "s_aura",
                frames = { { 23, 19 }, { 24, 19 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Trail",
                sprite = "s_Trail",
                time = 400,
                frames = { { 12, 26 }, { 13, 26 }, { 14, 26 }, { 15, 26 } }
            } },
        sm = { {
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
            }, {
                name = "Horizontal",
                states = { "No", "Yes" },
                tr = { {
                        from = "Yes",
                        to = "No",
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
                        from = "No",
                        to = "Yes",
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
            }, {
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
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmBuild = true,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false,
            TargetPosUseTileHealth = true,
            IgnoreDefaultDamagedTileEffect = true
        },
        var = {
            thrustVel = { 0, 0 },
            platformVel = { 0, 0 },
            ["Player.GetFacing"] = 0
        },
        ps = {
            ps_punchBack = {
                updateStage = "RenderBackHandItem",
                updateState = "Punch.Yes",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -2, 6 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.01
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
                            n = "sprite",
                            v = "s_punch"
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
                            v = 0.45
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0, 0.53, 0.78 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 0.3, 0.94, 1 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 0.5 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 0.6
                        } }
                }
            },
            ps_punchFront = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 10 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.01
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
                            n = "sprite",
                            v = "s_punch"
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
                            v = 0.45
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0, 0.53, 0.78 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 0.3, 0.94, 1 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 0.5 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 0.6
                        } }
                }
            },
            ps_thrustBack = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 12, 24 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.07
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
                            n = "sprite",
                            v = "s_punch"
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
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            src = "thrustVel"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0, 0.53, 0.78 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 0.3, 0.94, 1 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 0.5 } }
                        } }
                }
            },
            ps_thrustFront = {
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 1, 13 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.07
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
                            n = "sprite",
                            v = "s_punch"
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
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            src = "thrustVel"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0, 0.53, 0.78 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 0.3, 0.94, 1 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 1, 0.5 } }
                        } }
                }
            },
            ps_frontSmoke = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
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
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -8, 0 }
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
                            v = "s_aura"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -5, -7 },
                            max = { 5, -10 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.75 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.75, 0.75 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        } }
                }
            },
            ps_backSmoke = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackHandItem",
                em = {
                    p = { {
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
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 10, 0 }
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
                            v = "s_aura"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -5, -7 },
                            max = { 5, -10 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.75 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.75, 0.75 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        } }
                }
            },
            ps_Platform = {
                updateStage = "RenderHandItem",
                updateState = "Moving.Yes",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 40, 19 }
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
                            v = "s_Trail"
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
                            n = "initialVelocity",
                            src = "platformVel"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0.5 } }
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.3, 0.94, 1 }
                        }, {
                            k = "Set",
                            n = "finalRGB",
                            v = { 0, 0.633, 0.78 }
                        }, {
                            k = "Set",
                            n = "interpolateRGB",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 1, 1 },
                            max = { 0.8, 0.8 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        } }
                }
            },
            ps_Trail = {
                updateStage = "RenderHandItem",
                updateState = "Horizontal.Yes",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 5, 19 }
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
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.3
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_Trail"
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
                            kf = { { 0, 0 }, { 0.1, 0.5 }, { 0.3, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 0.9 }, { 1, 1, 0.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0, 0.633, 0.78 }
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "thrustVel",
                        rhs = "30,20",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "thrustVel.x",
                        rhs = "Player.GetFacing",
                        op = "Multiply"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "platformVel",
                        rhs = "-95,0",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "platformVel.x",
                        rhs = "Player.GetFacing",
                        op = "Multiply"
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
                        t = "Group",
                        onState = "Moving.Yes",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "Face",
                                sets = {
                                    face = "MAD"
                                }
                            }, {
                                t = "Group",
                                onState = "Punch.No",
                                acts = { {
                                        t = "AvatarTransform",
                                        cls = "ArmAngle",
                                        sets = {
                                            armName = "arm1Angle",
                                            armAngle = -50
                                        }
                                    } }
                            }, {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    armAngle = -50
                                }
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
                        t = "Group",
                        onState = "Moving.Yes",
                        acts = { {
                                t = "Group",
                                onState = "Punch.No",
                                acts = { {
                                        t = "ParticleSystemUpdate",
                                        name = "ps_thrustBack"
                                    } }
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_thrustFront"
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
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
                    }, {
                        t = "Group",
                        onState = "Moving.No",
                        acts = { {
                                t = "AvatarTransform",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    pointTowardsPunchTarget = true
                                }
                            } }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_gloveFront",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "SpriteRender",
                        name = "s_gloveFront_glow",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    }, {
                        t = "Group",
                        onState = "Moving.No",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                onState = "Punch.Yes",
                                name = "ps_punchFront"
                            } }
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
                        t = "SpriteRender",
                        name = "s_gloveBack",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -2, 5 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_gloveBack_glow",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -3, 5 },
                        rotPt = { 0, 1 }
                    } }
            }
        },
        ts = {
            RenderObjectName = "AquaticVolcanicGauntletsTileStamp",
            RenderDefaultCracks = true
        }
    },
    ["arcanearmor.xml"] = {
        sp = {
            hit_Sprite_circle = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 2,
                fy = 9
            },
            hit_Sprite_spark = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 20
            },
            left_arm = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 8
            },
            left_arm_glow = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 9
            },
            magic_symbol = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 2,
                fy = 8
            },
            punch_continue_sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 7
            },
            punch_end_sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 5,
                fy = 7
            },
            punch_start_sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 2,
                fy = 7
            },
            right_arm = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 8
            },
            right_arm_glow = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 9
            },
            s_armor = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 17
            },
            s_armor_glow = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 17
            },
            punch_continue_trail_sprite = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 7,
                fy = 7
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
                frames = { { 30, 20 }, { 31, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "punch_continue",
                sprite = "punch_continue_sprite",
                time = 200,
                loop = true,
                onAction = "PUNCH",
                frames = { { 6, 7 }, { 7, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "punch_end",
                sprite = "punch_end_sprite",
                time = 220,
                onAction = "IDLE",
                frames = { { 5, 7 }, { 4, 7 }, { 3, 7 }, { 2, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "punch_start",
                sprite = "punch_start_sprite",
                time = 200,
                onAction = "PUNCH",
                frames = { { 2, 7 }, { 3, 7 }, { 4, 7 }, { 5, 7 } }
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
            Update = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "PUNCH",
                        name = "punch_continue_particle"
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
    ["architectsgate.xml"] = {
        sp = {
            s_clouds = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 3
            },
            s_clouds2 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 3
            },
            s_pants = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 8
            },
            s_door = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 13
            },
            s_door_glow = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 13
            },
            particle_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 20
            },
            particle_punch_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 20
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_particle_punch_trail",
                sprite = "particle_punch_trail",
                frames = { { 29, 20 }, { 30, 20 }, { 31, 20 } }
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
                frames = { { 31, 15 }, { 30, 15 } }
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
                sprite = "s_door_glow",
                time = 200,
                onState = "Punch.Start",
                frames = { { 12, 13 }, { 13, 13 }, { 14, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_door_on_punch_continue",
                sprite = "s_door_glow",
                time = 50,
                onState = "Punch.Punching",
                frames = { { 15, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_door_on_punch_end",
                sprite = "s_door_glow",
                time = 200,
                onState = "Punch.PunchStop",
                frames = { { 14, 13 }, { 13, 13 }, { 12, 13 } }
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
                        t = "SpriteRender",
                        name = "s_door",
                        align = "DOWN_CENTER"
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
    ["arlecchino.xml"] = {
        sp = {
            arlecchino = {
                s = "ARLECCHINO.png",
                w = 96,
                h = 96
            },
            p_effect = {
                s = "ARLECCHINO.png",
                w = 96,
                h = 96,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "arlecchino_idle",
                sprite = "arlecchino",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "arlecchino_walk",
                sprite = "arlecchino",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "arlecchino_jump",
                sprite = "arlecchino",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "arlecchino_fall",
                sprite = "arlecchino",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 2, 2 }, { 3, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "arlecchino_punch",
                sprite = "arlecchino",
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
            OnDrawCustomOutline = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = { 1.3, 1.3 }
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
                        name = "arlecchino",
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
    ["ashsblade.xml"] = {
        sp = {
            s_hit = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 10
            },
            s_sword = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 2,
                fy = 7
            },
            s_swordGlow = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 1,
                fy = 7
            },
            s_punchCurve = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 9
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_glow",
                sprite = "s_swordGlow",
                time = 3000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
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
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            UserNameOffset = 15,
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
            ps_hitFlash = {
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
                            v = "PREMULTIPLIED_ALPHA"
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
                        off = { 13, 2 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_swordGlow",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 13, 2 },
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
                            armName = "arm1Angle",
                            animTime = 400
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 215 }, { 0.3, 360 }, { 0.8, 360 }, { 0.81, 215 }, { 1, 215 } }
                            } }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 45
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    } }
            }
        }
    },
    ["astralaurablackcat.xml"] = {
        sp = {
            chestBackgroundSprite = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 14
            },
            chestBackgroundSpriteCats = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 13
            },
            chestBackgroundSpriteCatsNoAnim = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 13
            },
            chestForegroundSprite = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 1
            },
            chestForegroundSpriteGlow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 1
            },
            emberSprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 8
            },
            flameSprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 8
            },
            respawnParticle = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 11
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "MantleAnimation",
                sprite = "chestBackgroundSprite",
                time = 3200,
                loop = true,
                auto = true,
                frames = { { 0, 14 }, { 1, 14 }, { 2, 14 }, { 3, 14 }, { 4, 14 }, { 5, 14 }, { 6, 14 }, { 7, 14 }, { 8, 14 }, { 9, 14 }, { 10, 14 }, { 11, 14 }, { 12, 14 }, { 13, 14 }, { 14, 14 }, { 15, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "MantleAnimationCats",
                sprite = "chestBackgroundSpriteCats",
                time = 0,
                loop = true,
                auto = true,
                frames = { { 0, 13 }, { 1, 13 }, { 2, 13 }, { 3, 13 }, { 4, 13 }, { 5, 13 }, { 6, 13 }, { 7, 13 }, { 8, 13 }, { 9, 13 }, { 10, 13 }, { 11, 13 }, { 12, 13 }, { 13, 13 }, { 14, 13 }, { 15, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "emberAnimation",
                sprite = "emberSprite",
                time = 300,
                frames = { { 24, 8 }, { 25, 8 }, { 26, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "flameAnimation",
                sprite = "flameSprite",
                time = 300,
                frames = { { 27, 8 }, { 28, 8 }, { 29, 8 } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "chestForegroundSpriteGlowAnim",
                sprite = "chestForegroundSpriteGlow",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }
        },
        sm = { {
                name = "IsPunching",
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
            }, {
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
                name = "IsDying",
                states = { "False", "True" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            HideParticlesOnTransform = true,
            HideParticlesOnTheaterSeat = true,
            HasDeathParticles = true,
            IncludeAllActions = true
        },
        var = {
            punchAnimTime = 1600
        },
        ps = {
            MistParticles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -16, -16 }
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
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.02
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "flameSprite"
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
                            kf = { { 0, 1, 1 }, { 1, 4, 1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -50, 0 }
                        } }
                }
            },
            EmberLeftParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    velocityRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "emberSprite"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -24, -24 },
                            max = { 24, 8 }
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
                            k = "Random",
                            n = "initialScale",
                            min = { 1, 1 },
                            max = { 1.5, 1.5 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = { 1.25, 1.25 },
                            max = { 2, 2 }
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
                            n = "initialVelocity",
                            min = { -25, 0 },
                            max = { -50, 0 }
                        } }
                }
            },
            SpawnParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -500 }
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
                            v = "respawnParticle"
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
                            kf = { { 0, 1, 1 }, { 1, 3, 3 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        } }
                }
            },
            SpawnParticleRabbits = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -500 }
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
                            v = "chestBackgroundSpriteCatsNoAnim"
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
                            kf = { { 0, 1, 1 }, { 1, 3, 3 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        } }
                }
            },
            SpawnSparkle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -900 }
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "emberSprite"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -24, -16 },
                            max = { 24, 16 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 1,
                            max = 1.5
                        }, {
                            k = "Increment",
                            n = "finalScale"
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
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
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "chestForegroundSprite",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    }, {
                        t = "SpriteRender",
                        name = "chestForegroundSpriteGlow",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Moving",
                        name = "MistParticles"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Moving",
                        name = "EmberLeftParticle"
                    } }
            },
            OnRespawned = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "SpawnParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "SpawnParticleRabbits"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "SpawnSparkle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "SpawnParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "SpawnParticleRabbits"
                    }, {
                        t = "ParticleSystemOff",
                        name = "SpawnSparkle"
                    } }
            },
            RenderInFront = {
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
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    }, {
                        t = "Group",
                        onState = "IsDying.False",
                        acts = { {
                                t = "SpriteRender",
                                name = "chestBackgroundSpriteCats",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, 6 }
                            } }
                    } }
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
                        t = "Group",
                        onState = "IsDying.False",
                        acts = { {
                                t = "ArithmethicOperation",
                                onState = "IsPunching.False",
                                lhs = "punchAnimTime",
                                rhs = "1600",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                onState = "IsPunching.True",
                                lhs = "punchAnimTime",
                                rhs = "800",
                                op = "Set"
                            }, {
                                t = "SpriteRender",
                                name = "chestBackgroundSprite",
                                align = "DOWN_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 0, 6 }
                            } }
                    } }
            }
        }
    },
    ["augmentedwings.xml"] = {
        sp = {
            s_WingFront = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 13
            },
            s_WingFrontGlow = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 13
            },
            s_WingBack = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 14
            },
            s_WingBackGlow = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 14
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
                frames = { { 2, 13 }, { 3, 13 }, { 4, 13 }, { 5, 13 }, { 6, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BackFall",
                sprite = "s_WingBack",
                time = 100,
                loop = true,
                onState = "Movement.Fall",
                frames = { { 10, 13 } }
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
                        frames = { { 7, 13 }, { 8, 13 }, { 7, 13 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_BackJump2",
                        sprite = "s_WingBack",
                        time = 200,
                        frames = { { 7, 13 }, { 8, 13 }, { 9, 13 }, { 10, 13 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BackFallToGround",
                sprite = "s_WingBack",
                time = 150,
                onState = "Movement.FallToGround",
                frames = { { 9, 13 }, { 8, 13 }, { 7, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BackGroundToFall",
                sprite = "s_WingBack",
                time = 150,
                onState = "Movement.GroundToFall",
                frames = { { 7, 13 }, { 8, 13 }, { 9, 13 }, { 10, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BackWalk",
                sprite = "s_WingBack",
                time = 500,
                loop = true,
                onState = "Movement.Walk",
                frames = { { 6, 14 }, { 2, 14 }, { 3, 14 }, { 4, 14 }, { 5, 14 } }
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
                frames = { { 0, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontIdle",
                sprite = "s_WingFront",
                time = 100,
                onState = "Movement.Idle",
                frames = { { 0, 13 } }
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
    ["auraofzen.xml"] = {
        sp = {
            s_Cloth = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 16
            },
            s_GodRays = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 2
            },
            s_HealthCross = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 20
            },
            s_Pants = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 16
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_GodRays",
                sprite = "s_GodRays",
                time = 200,
                frames = { { 14, 2 }, { 15, 2 } }
            } },
        opt = {
            ShouldHover = true,
            IgnorePunchTypeCheck = true,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false
        },
        ps = {
            ps_GodRays = {
                updateStage = "AddClothingParticles",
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_GodRays"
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
                            kf = { { 0, 0.5 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.75, 0.75 }, { 0.5, 1.75, 1.75 }, { 1, 1.75, 1.75 } }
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
                            min = -75,
                            max = 75
                        } }
                }
            },
            ps_HealthCross1 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 22, -18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.3,
                            max = 0.6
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
                            v = "s_HealthCross"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4.01 }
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
                            kf = { { 0, 0 }, { 0.1, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.75,
                            max = 1.25
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -30 }
                        } }
                }
            },
            ps_HealthCross2 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -22, -18 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.3,
                            max = 0.6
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
                            v = "s_HealthCross"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4.01 }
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
                            kf = { { 0, 0 }, { 0.1, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.75,
                            max = 1.25
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -30 }
                        } }
                }
            },
            ps_HealthCross3 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -36 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.3,
                            max = 0.6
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
                            v = "s_HealthCross"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -4 },
                            max = { 4, 4.01 }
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
                            kf = { { 0, 0 }, { 0.1, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.75,
                            max = 1.25
                        }, {
                            k = "Random",
                            n = "lifeTime",
                            min = 0.8,
                            max = 1.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -30 }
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
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
                        }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "SHOES"
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "PANTS"
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_Pants",
                        align = "DOWN_CENTER",
                        off = { 0.5, 2 }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "SHOES",
                            seedFG = true
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "PANTS",
                            seedFG = true
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_Cloth",
                        align = "DOWN_CENTER",
                        off = { 0.5, 2 }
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
                        name = "ps_GodRays"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_HealthCross1"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_HealthCross2"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_HealthCross3"
                    } }
            }
        }
    },
    ["aurorarobe.xml"] = {
        sp = {
            s_equip = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 23
            },
            s_sparkle = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 29
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_equip",
                sprite = "s_equip",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 3, 23 }, { 4, 23 }, { 5, 23 }, { 6, 23 }, { 7, 23 }, { 8, 23 }, { 9, 23 }, { 10, 23 } }
            }, {
                t = "SpriteAnimation",
                name = "a_sparkle",
                sprite = "s_sparkle",
                time = 300,
                loop = true,
                auto = true,
                frames = { { 12, 29 }, { 13, 29 }, { 14, 29 } }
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
            ps_Sparkles = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.4,
                            max = 0.8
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
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, -8 },
                            max = { 10, -2 }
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
                            kf = { { 0, 0.8 }, { 0.8, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Select",
                            n = "lifeTime",
                            vals = { 0.3, 0.6 }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 0.8
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_SparklesTrail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
                            v = true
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
                            k = "Random",
                            n = "offset",
                            min = { -18, -8 },
                            max = { 0, 0 }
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
                            kf = { { 0, 0.8 }, { 0.8, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Select",
                            n = "lifeTime",
                            vals = { 0.3, 0.6 }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 0.8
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
                        name = "ps_Sparkles"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Motion.Move",
                        name = "ps_SparklesTrail"
                    } }
            },
            RenderShirt = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_equip",
                        align = "DOWN_CENTER"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_Sparkles"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_SparklesTrail"
                    } }
            }
        }
    },
    ["axedtree.xml"] = {
        sp = {
            s_HandItem = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 20
            },
            s_PunchParticle = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 11
            },
            s_Sparkles = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 25
            },
            s_Tree = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 11
            },
            s_SparkleTrail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 11
            },
            s_HitStampParticle = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 25
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Sparkles",
                sprite = "s_Sparkles",
                time = 300,
                loop = true,
                auto = true,
                frames = { { 12, 25 }, { 13, 25 }, { 14, 25 } }
            }, {
                t = "SpriteAnimation",
                name = "a_SparkleTrail",
                sprite = "s_SparkleTrail",
                frames = { { 12, 25 }, { 13, 25 }, { 14, 25 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Tree",
                sprite = "s_Tree",
                time = 1400,
                loop = true,
                auto = true,
                frames = { { 8, 11 }, { 9, 11 }, { 10, 11 }, { 11, 11 }, { 12, 11 }, { 13, 11 }, { 14, 11 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_treeAlpha",
                sprite = "s_Tree",
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.5 } }
                    } }
            } },
        opt = {
            ShouldHover = true,
            IgnoreDefaultDamagedTileEffect = true,
            RenderFrontArmInfected = true,
            DefaultRenderMannequinHandItem = false,
            UserNameOffset = 28
        },
        ps = {
            ps_Punch = {
                secondary = "trail_particle",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 0, -32 },
                            max = { -50, -48 }
                        }, {
                            k = "Set",
                            n = "offsetFacing",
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
                            v = "s_PunchParticle"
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
                            n = "initialScale",
                            v = { 0.4, 0.4 }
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
            trail_particle = {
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
                            v = 15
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
                            k = "Set",
                            n = "sprite",
                            v = "s_SparkleTrail"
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
            ps_TreeSparkles = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -26, -40 }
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
                            v = "s_Sparkles"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -32, -18 },
                            max = { 32, 16 }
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
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.85
                        } }
                }
            },
            hit_particle_spark = {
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
                            v = "s_SparkleTrail"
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
            destroy_particle_spark = {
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
                            v = "s_SparkleTrail"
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
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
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
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 180
                        }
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
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_HandItem",
                        rotOff = true,
                        off = { 8, -2 },
                        rotPt = { 0, 1 }
                    } }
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
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_Tree",
                        shadow = false,
                        off = { -26, -26 }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_Punch"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle_spark"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hit_stamp_particle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "destroy_particle_spark"
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 11, 25 }
        }
    },
    ["bagofchurros.xml"] = {
        sp = {
            item_Sprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 28
            }
        },
        opt = {
            PunchSoundOverride = "HAND",
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            RenderFrontArmInTheFront = true
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        stretch = false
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
                            armAngle = -90
                        }
                    } }
            }
        }
    },
    ["balloonbackpack.xml"] = {
        sp = {
            s_ballons = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 13
            },
            s_ballons_pop = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            }
        },
        an = { {
                t = "CurveAnimationVec3",
                name = "BalloonPosMove",
                time = 8000,
                loop = true,
                auto = true,
                curves = { {
                        name = "BalloonPos",
                        kf = { { 0, 0, 0, 0 }, { 0.25, -4, 0, 0 }, { 0.5, 0, 0, 0 }, { 0.75, 4, 0, 0 }, { 1, 0, 0, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_ballons_pop",
                sprite = "s_ballons_pop",
                time = 300,
                frames = { { 0, 13 }, { 1, 13 }, { 2, 13 }, { 3, 13 }, { 4, 13 }, { 5, 13 } }
            } },
        sm = { {
                name = "Mobility",
                states = { "OnGround", "InAir" },
                tr = { {
                        from = "InAir",
                        to = "OnGround",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "OnGround",
                        to = "InAir",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            }, {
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
                                } }
                        }
                    }, {
                        from = "None|Sleep",
                        to = "Punch",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                }, {
                                    t = "IsAction",
                                    v = "SLEEP",
                                    op = "NotEqual"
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
            } },
        opt = {
            ShouldHover = true,
            IncludeAllActions = true,
            IgnorePunchTypeCheck = true
        },
        var = {
            BaloonOffset1 = { 0, 0, 0 },
            BaloonOffset2 = { 0, 0, 0 },
            BaloonOffset3 = { 0, 0, 0 },
            BaloonOffset = { 0, -16, 0 },
            BalloonPos = { 0, 0, 0 }
        },
        ps = {
            ps_balloon_pop = {
                updateStage = "OnKilled",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -58 }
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
                            v = "s_ballons_pop"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.25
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
                        onState = "Action.None",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.None",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 0
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Action.None",
                        cls = "Face",
                        sets = {
                            face = "NORMAL"
                        }
                    }, {
                        t = "AvatarTransform",
                        onState = "Mobility.OnGround",
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    } }
            },
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "Translate",
                        v = "BalloonPos"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "BaloonOffset1",
                        rhs = "-9,-45,0",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "BaloonOffset2",
                        rhs = "-1,-60,0",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "BaloonOffset3",
                        rhs = "7,-48,0",
                        op = "Set"
                    }, {
                        t = "LineRender",
                        StartPointVariableName = "BaloonOffset",
                        EndPointVariableName = "BaloonOffset1",
                        color = { 235, 235, 235, 255 }
                    }, {
                        t = "LineRender",
                        StartPointVariableName = "BaloonOffset",
                        EndPointVariableName = "BaloonOffset2",
                        color = { 235, 235, 235, 255 }
                    }, {
                        t = "LineRender",
                        StartPointVariableName = "BaloonOffset",
                        EndPointVariableName = "BaloonOffset3",
                        color = { 235, 235, 235, 255 }
                    }, {
                        t = "SpriteRender",
                        name = "s_ballons",
                        align = "DOWN_CENTER",
                        off = { 0, -44 }
                    } }
            }
        }
    },
    ["bandagecannon.xml"] = {
        sp = {
            s_cannon = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 7,
                fy = 7
            },
            s_MuzzleFlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 18
            },
            s_Projectile = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 18
            }
        },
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
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            RenderFrontArmInTheFront = true
        },
        ps = {
            MuzzleFlash = {
                updateStage = "RenderHandItem",
                updateState = "Punch.True",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 38, 6 }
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
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 24, 6 }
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
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_cannon",
                        blend = "PREMULTIPLIED_ALPHA",
                        useFixRot = true,
                        fixRot = 0,
                        off = { -4, 8 }
                    } }
            },
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 30
                        }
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
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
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
                    } }
            }
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            EndFrame = { 6, 18 }
        }
    },
    ["barongdancecostumeshirt.xml"] = {
        sp = {
            item_Sprite = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 29
            }
        },
        rr = {
            RenderShirt = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -0.5, -20 }
                    } }
            }
        }
    },
    ["batallionchestplate.xml"] = {
        sp = {
            s_front = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 0
            },
            s_back = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 0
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
                            v = { 0.9882, 0.7843, 0.0941 }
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
                            v = { 0.9882, 0.7843, 0.0941 }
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
                        t = "SpriteRender",
                        name = "s_front",
                        align = "DOWN_CENTER",
                        shadow = true
                    } }
            },
            RenderChestBackItem = {
                acts = { {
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
    ["battlegriddiscs.xml"] = {
        sp = {
            s_discBack = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 3
            },
            s_discFront = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 3
            },
            s_discProjectile = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 11
            },
            s_hitExplosion = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 11
            },
            s_hitExplosionSpark = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 5
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_discBack",
                sprite = "s_discBack",
                time = 2000,
                loop = true,
                auto = true,
                frames = { { 25, 3 }, { 25, 3 }, { 25, 3 }, { 26, 3 }, { 27, 3 }, { 27, 3 }, { 27, 3 }, { 28, 3 }, { 29, 3 }, { 29, 3 }, { 29, 3 }, { 30, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "a_discFront",
                sprite = "s_discFront",
                time = 2000,
                loop = true,
                auto = true,
                frames = { { 25, 3 }, { 25, 3 }, { 25, 3 }, { 26, 3 }, { 27, 3 }, { 27, 3 }, { 27, 3 }, { 28, 3 }, { 29, 3 }, { 29, 3 }, { 29, 3 }, { 30, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "a_hitExplosion",
                sprite = "s_hitExplosion",
                time = 400,
                frames = { { 31, 11 }, { 28, 11 }, { 29, 11 }, { 30, 11 } }
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInTheFront = true,
            RenderBackArmAfterItem = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true
        },
        ps = {
            ps_punchProjectile = {
                updateStage = "OnPunchUpdate",
                secondary = "ps_discTrail",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 12, -24 },
                            max = { 12, -8 }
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
                            max = 3
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_discProjectile"
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { { 1, 0.851, 0.043 }, { 0.016, 0.925, 0.282 }, { 1, 0.043, 0.874 } }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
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
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_discTrail = {
                em = {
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
                            v = 80
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.001
                        } }
                },
                pt = {
                    UseParentVariantId = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_discProjectile"
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { { 1, 0.851, 0.043 }, { 0.016, 0.925, 0.282 }, { 1, 0.043, 0.874 } }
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
                            kf = { { 0, 0.5 }, { 1, 0 } }
                        } }
                }
            },
            ps_hitDiscTrail = {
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
                            v = 80
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        } }
                },
                pt = {
                    UseParentVariantId = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_discProjectile"
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { { 1, 0.851, 0.043 }, { 0.016, 0.925, 0.282 }, { 1, 0.043, 0.874 } }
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
                            n = "initialAlpha",
                            kf = { { 0, 0.25 }, { 1, 0 } }
                        } }
                }
            },
            ps_bouncedDisc = {
                secondary = "ps_hitDiscTrail",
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
                    UseParentVariantId = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_discProjectile"
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { { 1, 0.851, 0.043 }, { 0.016, 0.925, 0.282 }, { 1, 0.043, 0.874 } }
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
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -80, -150 },
                            max = { 80, -150 }
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 150 }
                        } }
                }
            },
            ps_explosion = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 30
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_hitExplosionSpark"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.05,
                            max = 0.075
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
                            rMax = 50,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 75 }
                        }, {
                            k = "Set",
                            n = "TintTargetTileColorVariable",
                            v = "random"
                        } }
                }
            },
            ps_explosionBreak = {
                updateStage = "OnDestroyedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 60
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_hitExplosionSpark"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "TintTargetTileColorVariable",
                            v = "random"
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.05,
                            max = 0.075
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
                            rMax = 50,
                            useFacing = false
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 75 }
                        } }
                }
            },
            ps_explosionAnim = {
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
                            v = "s_hitExplosion"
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
                            n = "TintTargetTileColorVariable",
                            v = "random"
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
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_discFront",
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
                        name = "s_discBack",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true,
                        rotOff = true,
                        off = { -2.8, 11.3 },
                        rotPt = { 1, 1 }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_explosionAnim"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_explosionAnim"
                    } }
            }
        }
    },
    ["battlegridhelmet.xml"] = {
        sp = {
            s_helmet = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_helmet",
                sprite = "s_helmet",
                time = 2000,
                loop = true,
                auto = true,
                frames = { { 23, 4 }, { 23, 4 }, { 23, 4 }, { 24, 4 }, { 25, 4 }, { 25, 4 }, { 25, 4 }, { 26, 4 }, { 27, 4 }, { 27, 4 }, { 27, 4 }, { 28, 4 } }
            } },
        rr = {
            RenderFaceItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_helmet",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    } }
            }
        }
    },
    ["beachaura.xml"] = {
        sp = {
            s_BeachCircle = {
                s = "particles_large9.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 13
            },
            s_Cloud1 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 20
            },
            s_Cloud2 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 20
            },
            s_Cloud3 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 17,
                fy = 20
            },
            s_Sandtopian1 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 20
            },
            s_Sandtopian2 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 20
            },
            s_Sandtopian3 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 20
            },
            s_Sun = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 20
            }
        },
        an = {
            {
                t = "SpriteSinPulseAnimation",
                name = "a_Cloud1",
                sprite = "s_Cloud1",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 4000,
                        scale = 2
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_Cloud2",
                sprite = "s_Cloud2",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 4500,
                        scale = 2
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_Cloud3",
                sprite = "s_Cloud3",
                auto = true,
                params = { {
                        name = "pos.y",
                        period = 5000,
                        scale = 1
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_Cloud1_alpha",
                sprite = "s_Cloud1",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_Cloud2_alpha",
                sprite = "s_Cloud2",
                time = 4500,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_Cloud3_alpha",
                sprite = "s_Cloud3",
                time = 5500,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            },
            {
                t = "SequenceAnimation",
                name = "a_Sandtopian_fadeIn",
                onState = "Motion.Idle",
                seq = { {
                        t = "SpriteCurveAnimation",
                        sprite = "s_Sandtopian1",
                        time = 1,
                        curves = { {
                                name = "alpha",
                                kf = { { 0, 0 } }
                            } }
                    }, {
                        t = "SpriteCurveAnimation",
                        sprite = "s_Sandtopian2",
                        time = 1,
                        curves = { {
                                name = "alpha",
                                kf = { { 0, 0 } }
                            } }
                    }, {
                        t = "SpriteCurveAnimation",
                        sprite = "s_Sandtopian3",
                        time = 1,
                        curves = { {
                                name = "alpha",
                                kf = { { 0, 0 } }
                            } }
                    }, {
                        t = "DelayAnimation"
                    }, {
                        t = "SpriteCurveAnimation",
                        sprite = "s_Sandtopian1",
                        time = 3000,
                        curves = { {
                                name = "alpha",
                                kf = { { 0, 0 }, { 1, 1 } }
                            } }
                    }, {
                        t = "SpriteCurveAnimation",
                        sprite = "s_Sandtopian2",
                        time = 3000,
                        curves = { {
                                name = "alpha",
                                kf = { { 0, 0 }, { 1, 1 } }
                            } }
                    }, {
                        t = "SpriteCurveAnimation",
                        sprite = "s_Sandtopian3",
                        time = 3000,
                        curves = { {
                                name = "alpha",
                                kf = { { 0, 0 }, { 1, 1 } }
                            } }
                    } }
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
            } },
        rr = {
            RenderBackpack = {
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
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_Cloud3",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { -23, -27 },
                        scale = { 0.7, 0.7 }
                    }, {
                        t = "SpriteRender",
                        name = "s_BeachCircle",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, 8 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Sun",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 20, -28 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Cloud1",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 25, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Cloud2",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -31 },
                        scale = { 0.7, 0.7 }
                    } }
            },
            RenderInFront = {
                val = "playerGround",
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
                        onState = "Motion.Idle",
                        name = "s_Sandtopian1",
                        align = "DOWN_CENTER",
                        off = { -22, 0 },
                        scale = { 0.8, 0.8 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle",
                        name = "s_Sandtopian2",
                        align = "DOWN_CENTER",
                        off = { -22, 0 },
                        scale = { 0.8, 0.8 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Idle",
                        name = "s_Sandtopian3",
                        align = "DOWN_CENTER",
                        off = { -22, 0 },
                        scale = { 0.8, 0.8 }
                    } }
            }
        }
    },
    ["beatmasteraura.xml"] = {
        sp = {
            s_Equaliser = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 8
            },
            s_JumpDouble = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 8
            },
            s_Punch = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 8
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Low",
                sprite = "s_Equaliser",
                time = 1200,
                loop = true,
                onState = "Equalizer.Low",
                frames = { { 0, 8 }, { 1, 8 }, { 2, 8 }, { 3, 8 }, { 4, 8 }, { 5, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Medium",
                sprite = "s_Equaliser",
                time = 800,
                loop = true,
                onState = "Equalizer.Medium",
                frames = { { 6, 8 }, { 7, 8 }, { 8, 8 }, { 9, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_High",
                sprite = "s_Equaliser",
                time = 800,
                loop = true,
                onState = "Equalizer.High",
                frames = { { 10, 8 }, { 11, 8 }, { 12, 8 }, { 13, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_JumpDouble",
                sprite = "s_JumpDouble",
                time = 800,
                loop = true,
                onState = "Equalizer.High",
                frames = { { 10, 8 }, { 11, 8 }, { 12, 8 }, { 13, 8 } }
            } },
        sm = {
            {
                name = "Equalizer",
                states = { "Low", "Medium", "High" },
                tr = { {
                        from = "Medium|High",
                        to = "Low",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "JUMP",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Low|High",
                        to = "Medium",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "SubCondition",
                                    sub = {
                                        mode = "or",
                                        list = { {
                                                t = "IsAction",
                                                v = "JUMP"
                                            }, {
                                                t = "IsAction",
                                                v = "JUMPDOUBLE"
                                            }, {
                                                t = "IsAction",
                                                v = "FALL"
                                            } }
                                    }
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Low|Medium",
                        to = "High",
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
            }
        },
        opt = {
            IgnorePunchTypeCheck = true
        },
        var = {
            variantIdVar = 0
        },
        ps = {
            ps_PunchTarget1 = {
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
                            v = 0.2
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
                            n = "lifeTime",
                            v = 0.3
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
                            v = "s_Punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 2, 2 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 3
                        }, {
                            k = "SetVar",
                            n = "variantIdVar"
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { { 1, 0, 1 }, { 1, 1, 0 }, { 0, 1, 0 } }
                        } }
                }
            },
            ps_PunchTarget2 = {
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
                            v = 0.2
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
                            n = "lifeTime",
                            v = 0.3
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
                            v = "s_Punch"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.15, 0.15 }, { 1, 1, 1 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "variantId",
                            src = "variantIdVar"
                        }, {
                            k = "Select",
                            n = "initalRGB",
                            vals = { { 1, 0, 1 }, { 1, 1, 0 }, { 0, 1, 0 } }
                        } }
                }
            },
            ps_JumpDouble = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 32 }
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
                            v = "s_JumpDouble"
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
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "flipY",
                            v = true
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
                        t = "SpriteRender",
                        name = "s_Equaliser",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    } }
            },
            Update = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Punch.Yes",
                        name = "ps_PunchTarget1"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Punch.Yes",
                        name = "ps_PunchTarget2"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "ps_JumpDouble"
                    } }
            }
        }
    },
    ["behellmouth.xml"] = {
        sp = {
            s_land_foot1 = {
                s = "player_feet_large3.png",
                w = 64,
                h = 64
            },
            s_land_foot2 = {
                s = "player_feet_large3.png",
                w = 64,
                h = 64
            },
            s_water_foot1 = {
                s = "player_feet_large3.png",
                w = 64,
                h = 64
            },
            s_water_foot2 = {
                s = "player_feet_large3.png",
                w = 64,
                h = 64
            },
            s_dead_foot1 = {
                s = "player_feet_large3.png",
                w = 64,
                h = 64
            },
            s_dead_foot2 = {
                s = "player_feet_large3.png",
                w = 64,
                h = 64
            },
            s_spawn_foot1 = {
                s = "player_feet_large3.png",
                w = 64,
                h = 64
            },
            s_spawn_foot2 = {
                s = "player_feet_large3.png",
                w = 64,
                h = 64
            },
            s_trail_sprite = {
                s = "particles12.png",
                w = 32,
                h = 32
            },
            s_punch_laser_sprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 17
            },
            s_plasma_sprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 20,
                fy = 17
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "a_punch_laser_sprite",
                sprite = "s_punch_laser_sprite",
                time = 400,
                loop = true,
                onState = "Land.Punch",
                curves = { {
                        name = "scale",
                        kf = { { 0, 0.1, 0.75 }, { 0.5, 0.75, 1 }, { 1, 1.25, 1.25 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch_plasma",
                sprite = "s_plasma_sprite",
                time = 200,
                loop = true,
                onState = "Punch.Yes",
                frames = { { 20, 17 }, { 21, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_land_foot1_idle_anim",
                sprite = "s_land_foot1",
                time = 1200,
                loop = true,
                onState = "Land.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_land_foot2_idle_anim",
                sprite = "s_land_foot2",
                time = 1200,
                loop = true,
                onState = "Land.Idle",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_water_foot1_idle_anim",
                sprite = "s_water_foot1",
                time = 1200,
                loop = true,
                onState = "Punch.No",
                frames = { { 6, 2 }, { 7, 2 }, { 8, 2 }, { 9, 2 }, { 10, 2 }, { 11, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_water_foot2_idle_anim",
                sprite = "s_water_foot2",
                time = 1200,
                loop = true,
                onState = "Punch.No",
                frames = { { 6, 3 }, { 7, 3 }, { 8, 3 }, { 9, 3 }, { 10, 3 }, { 11, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_water_foot1_punch_anim",
                sprite = "s_water_foot1",
                time = 1200,
                loop = true,
                onState = "Punch.Yes",
                frames = { { 6, 4 }, { 7, 4 }, { 8, 4 }, { 9, 4 }, { 10, 4 }, { 11, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_water_foot2_punch_anim",
                sprite = "s_water_foot2",
                time = 1200,
                loop = true,
                onState = "Punch.Yes",
                frames = { { 6, 5 }, { 7, 5 }, { 8, 5 }, { 9, 5 }, { 10, 5 }, { 11, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_dead_foot1_idle_anim",
                sprite = "s_dead_foot1",
                time = 600,
                loop = false,
                onState = "Health.DeathAnim",
                frames = { { 13, 4 }, { 12, 2 }, { 13, 2 }, { 14, 2 }, { 15, 2 }, { 12, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_dead_foot2_idle_anim",
                sprite = "s_dead_foot2",
                time = 600,
                loop = false,
                onState = "Health.DeathAnim",
                frames = { { 13, 5 }, { 12, 3 }, { 13, 3 }, { 14, 3 }, { 15, 3 }, { 12, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_spawn_foot1_idle_anim",
                sprite = "s_spawn_foot1",
                time = 600,
                loop = false,
                onState = "Health.Spawn",
                frames = { { 15, 0 }, { 12, 0 }, { 13, 0 }, { 14, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_spawn_foot2_idle_anim",
                sprite = "s_spawn_foot2",
                time = 600,
                loop = false,
                onState = "Health.Spawn",
                frames = { { 15, 1 }, { 12, 1 }, { 13, 1 }, { 14, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_land_foot1_move_anim",
                sprite = "s_land_foot1",
                time = 600,
                loop = true,
                onState = "Land.Move",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_land_foot2_move_anim",
                sprite = "s_land_foot2",
                time = 600,
                loop = true,
                onState = "Land.Move",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_land_foot1_jump_anim",
                sprite = "s_land_foot1",
                time = 1200,
                loop = true,
                onState = "Land.Jump|Land.Fall",
                frames = { { 6, 2 }, { 7, 2 }, { 8, 2 }, { 9, 2 }, { 10, 2 }, { 11, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_land_foot2_jump_anim",
                sprite = "s_land_foot2",
                time = 1200,
                loop = true,
                onState = "Land.Jump|Land.Fall",
                frames = { { 6, 3 }, { 7, 3 }, { 8, 3 }, { 9, 3 }, { 10, 3 }, { 11, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_land_foot1_punch_anim",
                sprite = "s_land_foot1",
                time = 1200,
                loop = true,
                onState = "Land.Punch",
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_land_foot2_punch_anim",
                sprite = "s_land_foot2",
                time = 1200,
                loop = true,
                onState = "Land.Punch",
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_trail_Sprites",
                sprite = "s_trail_sprite",
                auto = false,
                frames = { { 22, 17 }, { 23, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch_laser_Sprites",
                sprite = "s_punch_laser_sprite",
                time = 200,
                loop = true,
                auto = false,
                onState = "Land.Punch",
                frames = { { 18, 17 }, { 19, 17 } }
            }
        },
        sm = {
            {
                name = "Land",
                states = { "Idle", "Punch", "Move", "Jump", "Fall" },
                tr = {
                    {
                        from = "Fall|Move|Punch",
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
                        from = "Idle|Move|Jump|Fall",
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
                    }
                }
            },
            {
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
            },
            {
                name = "Swim",
                states = { "No", "Yes" },
                tr = { {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    } }
            },
            {
                name = "Punch",
                states = { "No", "Yes" },
                tr = { {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    }, {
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
                    } }
            },
            {
                name = "Health",
                states = { "Alive", "DeathAnim", "Dead", "PreSpawn", "SpawnL", "SpawnR" },
                tr = { {
                        from = "Alive",
                        to = "DeathAnim",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE"
                                } }
                        }
                    }, {
                        from = "DeathAnim",
                        to = "Dead",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    }, {
                        from = "Dead",
                        to = "PreSpawn",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "DIE",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "PreSpawn",
                        to = "SpawnL",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = true
                                } }
                        }
                    }, {
                        from = "PreSpawn",
                        to = "SpawnR",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    }, {
                        from = "SpawnL",
                        to = "Alive",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    }, {
                        from = "SpawnR",
                        to = "Alive",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    } }
            },
            {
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
            PunchSoundOverride = "SHOES",
            PlayDefaultPunchAudio = false,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsSurfboard = true,
            IsVehicle = false,
            IsRidingBird = false,
            ClothingOffsetFromShoes = -20,
            UserNameOffset = 24,
            IgnoreDefaultDamagedTileEffect = false,
            IgnoreDefaultDestroyedTileEffect = false,
            AllowChangePunchType = true,
            IncludeAllActions = true,
            HideAvatarOnDeath = true,
            HideAngelOnDeath = false,
            HasDeathParticles = true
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
                            v = 0.033
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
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
                            n = "offset",
                            v = { -28, -7 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.06
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail_sprite"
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
                            n = "initialVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, -8 },
                            max = { 10, 8 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 1, 3, 3 } }
                        } }
                }
            },
            p_punch = {
                em = {
                    att = "contextRotation",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 14, 11 }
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
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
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
                            v = "s_punch_laser_sprite"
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
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 2, 2 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.1, 0 }, { 0.2, 1 }, { 1, 0 } }
                        } }
                }
            },
            p_death = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 14, 13 }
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
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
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
                            v = "s_punch_laser_sprite"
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
                            v = 1
                        } }
                }
            },
            p_SpawnParticleR1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -54 }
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
                            v = "s_spawn_foot1"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        } }
                }
            },
            p_SpawnParticleR2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -54 }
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
                            v = "s_spawn_foot2"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        } }
                }
            },
            p_SpawnParticleL1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -54 }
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
                            v = "s_spawn_foot2"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            p_SpawnParticleL2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -54 }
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
                            v = "s_spawn_foot1"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            p_DeathParticleR1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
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
                            v = "s_dead_foot1"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        } }
                }
            },
            p_DeathParticleR2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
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
                            v = "s_dead_foot2"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        } }
                }
            },
            p_DeathParticleL1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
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
                            v = "s_dead_foot2"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "RIGHT_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        } }
                }
            },
            p_DeathParticleL2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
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
                            v = "s_dead_foot1"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "flipX",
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
                        onState = "trailParticleState.Move",
                        name = "ps_trail"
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
                        t = "Group",
                        onState = "Health.Alive",
                        acts = { {
                                t = "Group",
                                onState = "Swim.No",
                                acts = { {
                                        t = "SpriteRender",
                                        name = "s_land_foot1",
                                        alignL = "LEFT_CENTER",
                                        alignR = "RIGHT_CENTER",
                                        off = { 0, -12 }
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_land_foot2",
                                        alignL = "RIGHT_CENTER",
                                        alignR = "LEFT_CENTER",
                                        off = { 0, -12 }
                                    } }
                            }, {
                                t = "Group",
                                onState = "Swim.Yes",
                                acts = { {
                                        t = "SpriteRender",
                                        name = "s_water_foot1",
                                        alignL = "LEFT_CENTER",
                                        alignR = "RIGHT_CENTER",
                                        off = { 0, -12 }
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_water_foot2",
                                        alignL = "RIGHT_CENTER",
                                        alignR = "LEFT_CENTER",
                                        off = { 0, -12 }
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
                                t = "SpriteRender",
                                onState = "Punch.Yes",
                                name = "s_plasma_sprite",
                                alignL = "LEFT_CENTER",
                                alignR = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                stretch = true,
                                off = { 14, 7 },
                                flip = { 1, 0 }
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Health.SpawnR",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                name = "p_SpawnParticleR1"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "p_SpawnParticleR2"
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Health.SpawnL",
                        acts = { {
                                t = "ParticleSystemUpdate",
                                name = "p_SpawnParticleL1"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "p_SpawnParticleL2"
                            } }
                    }
                }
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
                        name = "p_punch"
                    } }
            },
            OnKilled = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onState = "Facing.Left",
                        name = "p_DeathParticleL1"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Facing.Left",
                        name = "p_DeathParticleL2"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Facing.Right",
                        name = "p_DeathParticleR1"
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Facing.Right",
                        name = "p_DeathParticleR2"
                    } }
            }
        }
    },
    ["bekandcal.xml"] = {
        sp = {
            s_chair = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 0
            },
            s_backLayer = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 1
            },
            s_backLayer_hair = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 0
            },
            s_frontLayer = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 1
            },
            s_frontLayer_hair = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 0
            },
            s_legs = {
                s = "player_sit.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_backLayer_idle",
                sprite = "s_backLayer",
                time = 200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 15, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontLayer_idle",
                sprite = "s_frontLayer",
                time = 200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 14, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_backLayer_hair_idle",
                sprite = "s_backLayer_hair",
                time = 200,
                loop = true,
                onState = "Action.None",
                frames = { { 15, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontLayer_hair_idle",
                sprite = "s_frontLayer_hair",
                time = 200,
                loop = true,
                onState = "Action.None",
                frames = { { 14, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_backLayer_move",
                sprite = "s_backLayer",
                time = 200,
                loop = true,
                onState = "Motion.Move",
                frames = { { 11, 11 }, { 11, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontLayer_move",
                sprite = "s_frontLayer",
                time = 200,
                loop = true,
                onState = "Motion.Move",
                frames = { { 9, 11 }, { 9, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_backLayer_hair_move",
                sprite = "s_backLayer_hair",
                time = 200,
                loop = true,
                onState = "Action.Move",
                frames = { { 10, 11 }, { 10, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontLayer_hair_move",
                sprite = "s_frontLayer_hair",
                time = 200,
                loop = true,
                onState = "Action.Move",
                frames = { { 8, 11 }, { 8, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_backLayer_jump",
                sprite = "s_backLayer",
                time = 200,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 15, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontLayer_jump",
                sprite = "s_frontLayer",
                time = 200,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 14, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_backLayer_hair_jump",
                sprite = "s_backLayer_hair",
                time = 200,
                loop = true,
                onState = "Action.Jump",
                frames = { { 15, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontLayer_hair_jump",
                sprite = "s_frontLayer_hair",
                time = 200,
                loop = true,
                onState = "Action.Jump",
                frames = { { 14, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_backLayer_fall",
                sprite = "s_backLayer",
                time = 200,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 12, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontLayer_fall",
                sprite = "s_frontLayer",
                time = 200,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 11, 8 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_backLayer_hair_fall",
                sprite = "s_backLayer_hair",
                time = 200,
                loop = true,
                onState = "Action.Fall",
                frames = { { 12, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontLayer_hair_fall",
                sprite = "s_frontLayer_hair",
                time = 200,
                loop = true,
                onState = "Action.Fall",
                frames = { { 11, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_backLayer_hair_punch",
                sprite = "s_backLayer_hair",
                time = 200,
                loop = true,
                onState = "Action.Punch",
                frames = { { 14, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_frontLayer_hair_punch",
                sprite = "s_frontLayer_hair",
                time = 200,
                loop = true,
                onState = "Action.Punch",
                frames = { { 13, 7 } }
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
                name = "Action",
                states = { "None", "Punch", "Move", "Jump", "Fall" },
                tr = {
                    {
                        from = "Punch|Move|Jump|Fall",
                        to = "None",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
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
                        from = "None|Move|Jump|Fall",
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
                        from = "Jump|Fall|None|Punch",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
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
                        from = "None|Move|Punch",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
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
                        from = "Jump|None|Move|Punch",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                }, {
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
                    }
                }
            }
        },
        opt = {
            IgnorePunchTypeCheck = true,
            IncludeAllActions = true,
            ClothingOffsetFromShoes = -9,
            UserNameOffset = 12,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false,
            ShoesShouldIgnoreRaptorLegsOffset = true
        },
        rr = {
            Update = {
                acts = { {
                        t = "Group",
                        onState = "Motion.Move",
                        acts = { {
                                t = "AvatarTransform",
                                onState = "Action.None|Action.Move",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    armAngle = 0
                                }
                            }, {
                                t = "AvatarTransform",
                                onState = "Action.None|Action.Move",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm2Angle",
                                    armAngle = 0
                                }
                            } }
                    } }
            },
            RenderBehind = {
                val = "playerCenter",
                acts = {
                    {
                        t = "Group",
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
                                t = "Translate",
                                v = { 0, -9, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "s_backLayer",
                                blend = "PREMULTIPLIED_ALPHA",
                                tint = "SKIN",
                                off = { 3, -23 }
                            }, {
                                t = "SpriteRender",
                                name = "s_backLayer_hair",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 3, -23 }
                            }, {
                                t = "SpriteRender",
                                name = "s_chair",
                                blend = "PREMULTIPLIED_ALPHA",
                                off = { 1, -9 }
                            } }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                } }
                        }
                    },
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
                        t = "SpriteRender",
                        name = "s_backLayer",
                        blend = "PREMULTIPLIED_ALPHA",
                        tint = "SKIN",
                        off = { 3, -23 }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_backLayer_hair",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 3, -23 }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_chair",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 1, -9 }
                    }
                }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_legs",
                        tint = "SKINORPANTS",
                        off = { 1, -7 }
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
                        t = "SpriteRender",
                        name = "s_frontLayer",
                        tint = "SKIN",
                        off = { 3, -23 }
                    }, {
                        t = "SpriteRender",
                        name = "s_frontLayer_hair",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 3, -23 }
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
                    } }
            }
        }
    },
    ["berserkerclaws.xml"] = {
        sp = {
            s_backClaw = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 11
            },
            s_frontClaw = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 11
            },
            s_aura = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 15
            },
            s_speed_lines = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 22
            },
            s_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 22
            },
            s_chunks = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 22
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_speed_lines",
                sprite = "s_speed_lines",
                auto = false,
                frames = { { 8, 22 }, { 9, 22 } }
            }, {
                t = "SpriteAnimation",
                name = "a_slash",
                sprite = "s_slash",
                auto = false,
                frames = { { 2, 22 }, { 3, 22 }, { 4, 22 } }
            }, {
                t = "SpriteAnimation",
                name = "a_chunks",
                sprite = "s_chunks",
                auto = false,
                frames = { { 5, 22 }, { 6, 22 }, { 7, 22 } }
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
    ["biologicalblade.xml"] = {
        sp = {
            s_FrontArm = {
                s = "particles_large11.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 13
            },
            s_PunchSlash = {
                s = "particles_large11.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 11
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PunchArm",
                sprite = "s_FrontArm",
                time = 700,
                loop = true,
                onState = "Punch.False",
                frames = { { 13, 13 }, { 14, 13 }, { 15, 13 }, { 8, 13 } }
            }, {
                t = "SpriteAnimation",
                name = "a_NonPunchArm",
                sprite = "s_FrontArm",
                time = 100,
                loop = true,
                onState = "Punch.True",
                frames = { { 15, 10 } }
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
            slash_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                            v = "s_PunchSlash"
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
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_FrontArm",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, 0 },
                        rotPt = { 0, 1 }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "slash_particle"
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
                            armAngle = 1200,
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
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 17, 23 }
        }
    },
    ["birubiru.xml"] = {
        sp = {
            rimuru = {
                s = "birubiru.png",
                w = 96,
                h = 96
            },
            p_effect = {
                s = "birubiru.png",
                w = 96,
                h = 96,
                fx = 0,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "rimuru_idle",
                sprite = "rimuru",
                time = 7500,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 8, 0 }, { 9, 0 }, { 10, 0 }, { 11, 0 }, { 11, 0 }, { 11, 0 }, { 12, 0 }, { 12, 0 }, { 12, 0 }, { 12, 0 }, { 12, 0 }, { 12, 0 }, { 12, 0 }, { 12, 0 }, { 13, 0 }, { 13, 0 }, { 13, 0 }, { 13, 0 }, { 13, 0 }, { 13, 0 }, { 13, 0 }, { 13, 0 }, { 13, 0 }, { 14, 0 }, { 15, 0 }, { 16, 0 }, { 17, 0 }, { 18, 0 }, { 19, 0 }, { 20, 0 }, { 21, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "rimuru_walk",
                sprite = "rimuru",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "rimuru_jump",
                sprite = "rimuru",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "rimuru_fall",
                sprite = "rimuru",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 4, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "rimuru_punch",
                sprite = "rimuru",
                time = 400,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 } }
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
            UserNameOffset = 47,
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
                            targetScale = { 0.8, 0.8 }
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
                        name = "rimuru",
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
    ["blackcrystalballhead.xml"] = {
        sp = {
            s_brain = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 18
            },
            s_punchStart = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 12
            },
            s_punchContinue = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 13
            },
            s_punchEnd = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 12
            },
            s_projectile = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 23
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_brainNonPunch",
                sprite = "s_brain",
                time = 2600,
                loop = true,
                onState = "Punch.False",
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 }, { 7, 4 }, { 8, 4 }, { 9, 4 }, { 10, 4 }, { 11, 4 }, { 12, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_brainPunch",
                sprite = "s_brain",
                time = 1300,
                loop = true,
                onState = "Punch.True",
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 }, { 8, 5 }, { 9, 5 }, { 10, 5 }, { 11, 5 }, { 12, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchContinue",
                sprite = "s_punchContinue",
                time = 500,
                loop = true,
                onState = "PunchAnim.Continue",
                frames = { { 8, 13 }, { 9, 13 }, { 10, 13 }, { 11, 13 }, { 12, 13 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchEnd",
                sprite = "s_punchEnd",
                time = 500,
                onState = "PunchAnim.End",
                frames = { { 8, 12 }, { 12, 12 }, { 11, 12 }, { 10, 12 }, { 9, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchStart",
                sprite = "s_punchStart",
                time = 500,
                onState = "PunchAnim.Start",
                frames = { { 12, 12 }, { 8, 12 }, { 9, 12 }, { 10, 12 }, { 11, 12 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_projectile",
                sprite = "s_projectile",
                frames = { { 10, 23 }, { 11, 23 } }
            }
        },
        sm = { {
                name = "Punch",
                states = { "True", "False" },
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
                                }, {
                                    t = "IsAnimationFinished",
                                    v = "a_punchStart"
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
                                    v = "a_punchEnd"
                                } }
                        }
                    } }
            } },
        ps = {
            punch_start_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -64 }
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
                            v = "s_punchStart"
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
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        } }
                }
            },
            punch_continue_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -64 }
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
                            v = "s_punchContinue"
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
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        } }
                }
            },
            punch_end_particle = {
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -64 }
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
                            v = "s_punchEnd"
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
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.5, 1.5 }
                        } }
                }
            },
            ps_punchProjectile = {
                updateStage = "OnDamagedTile",
                updateState = "Punch.True",
                em = {
                    p = { {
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
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useTargetTileColorForTint",
                            v = true
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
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
                            v = 0.3
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { 0, -220 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, -8 },
                            max = { 10, 8 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 50,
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
                        t = "ParticleSystemUpdate",
                        name = "punch_continue_particle"
                    } }
            },
            OnPunchBegin = {
                acts = { {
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
                        name = "punch_continue_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "punch_start_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "punch_end_particle"
                    } }
            },
            RenderHair = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_brain",
                        align = "DOWN_CENTER",
                        off = { 0, -16 }
                    } }
            },
            RenderInFront = {
                acts = { {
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
                    } }
            }
        }
    },
    ["blackfirecrown.xml"] = {
        sp = {
            s_hatForeground = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 14
            },
            s_Punch_aura = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 3
            },
            s_Punch_speed_lines = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 9
            },
            s_Jump_stars1 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 10
            },
            s_Jump_stars2 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 10
            },
            s_Jump_stars3 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 10
            },
            s_Jump_stars4 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 10
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "s_hatForeground_Anim",
                sprite = "s_hatForeground",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 19, 1 }, { 20, 1 }, { 21, 1 }, { 22, 1 }, { 23, 1 }, { 24, 1 }, { 25, 1 }, { 26, 1 }, { 27, 1 }, { 28, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "double_jump_particle_Sprite_frames",
                sprite = "s_Jump_stars",
                loop = false,
                auto = false,
                frames = { { 28, 10 }, { 29, 10 }, { 30, 10 }, { 31, 10 } }
            }, {
                t = "SpriteAnimation",
                name = "Punch_speed_lines_anim",
                sprite = "s_Punch_speed_lines",
                auto = false,
                frames = { { 30, 9 }, { 31, 9 } }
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
            }, {
                name = "DoDoubleJump",
                states = { "No", "Yes" },
                tr = { {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    }, {
                        from = "Yes",
                        to = "No",
                        cond = {
                            mode = "or",
                            list = {}
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            UserNameOffset = 7,
            IncludeAllActions = true
        },
        var = {
            parent1Velocity = { 0, 0 },
            parent2Velocity = { 0, 0 },
            parent3Velocity = { 0, 0 },
            parent4Velocity = { 0, 0 },
            parent5Velocity = { 0, 0 },
            ["exhaust.scale"] = { 0, 0 }
        },
        ps = {
            double_jump_particle = {
                updateStage = "AddClothingParticles",
                updateState = "DoDoubleJump.Yes",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 12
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
                        } }
                },
                pt = {
                    p = {
                        {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        },
                        {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        },
                        {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        },
                        {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        },
                        {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        },
                        {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        },
                        {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 8
                        },
                        {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        },
                        {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_Jump_stars1\"", "\"s_Jump_stars3\"", "\"s_Jump_stars4\"", "\"s_Jump_stars2\"", "\"s_Jump_stars3\"", "\"s_Jump_stars1\"", "\"s_Jump_stars2\"", "\"s_Jump_stars4\"" }
                        },
                        {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { 132.24, 1.16 }, { 87.12, 91.96 }, { 9.36, 134 }, { -84.48, 80.12 }, { -134.6, -7.04 }, { -88.88, -78.72 }, { -9.28, -126.2 }, { 80.08, -93.52 } }
                        },
                        {
                            k = "Select",
                            n = "finalVelocity",
                            vals = { { 145.46, 1.28 }, { 95.83, 101.16 }, { 10.3, 147.4 }, { -92.93, 88.13 }, { -148.06, -7.74 }, { -97.77, -86.59 }, { -10.21, -138.82 }, { 88.09, -102.87 } }
                        }
                    }
                }
            },
            ps_sparkTrail = {
                updateStage = "AddClothingParticles",
                updateState = "DoDoubleJump.Yes",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 12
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
                        } }
                },
                pt = {
                    p = {
                        {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        },
                        {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        },
                        {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.85, 0.85 }
                        },
                        {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 8
                        },
                        {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        },
                        {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_Jump_stars1\"", "\"s_Jump_stars3\"", "\"s_Jump_stars4\"", "\"s_Jump_stars2\"", "\"s_Jump_stars3\"", "\"s_Jump_stars1\"", "\"s_Jump_stars2\"", "\"s_Jump_stars4\"" }
                        },
                        {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { 119.02, 1.04 }, { 78.41, 82.76 }, { 8.42, 120.6 }, { -76.03, 72.11 }, { -121.14, -6.34 }, { -79.99, -70.85 }, { -8.35, -113.58 }, { 72.07, -84.17 } }
                        },
                        {
                            k = "Select",
                            n = "finalVelocity",
                            vals = { { 132.24, 1.16 }, { 87.12, 91.96 }, { 9.36, 134 }, { -84.48, 80.12 }, { -134.6, -7.04 }, { -88.88, -78.72 }, { -9.28, -126.2 }, { 80.08, -93.52 } }
                        },
                        {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.85 }, { 1, 0 } }
                        }
                    }
                }
            },
            ps_sparkTrail2 = {
                updateStage = "AddClothingParticles",
                updateState = "DoDoubleJump.Yes",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 12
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
                        } }
                },
                pt = {
                    p = {
                        {
                            k = "Set",
                            n = "sprite",
                            v = "s_Jump_stars"
                        },
                        {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        },
                        {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        },
                        {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.7, 0.7 }
                        },
                        {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 8
                        },
                        {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        },
                        {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_Jump_stars1\"", "\"s_Jump_stars3\"", "\"s_Jump_stars4\"", "\"s_Jump_stars2\"", "\"s_Jump_stars3\"", "\"s_Jump_stars1\"", "\"s_Jump_stars2\"", "\"s_Jump_stars4\"" }
                        },
                        {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { 105.79, 0.93 }, { 69.7, 73.57 }, { 7.49, 107.2 }, { -67.58, 64.1 }, { -107.68, -5.63 }, { -71.1, -62.98 }, { -7.42, -100.96 }, { 64.06, -74.82 } }
                        },
                        {
                            k = "Select",
                            n = "finalVelocity",
                            vals = { { 119.02, 1.04 }, { 78.41, 82.76 }, { 8.42, 120.6 }, { -76.03, 72.11 }, { -121.14, -6.34 }, { -79.99, -70.85 }, { -8.35, -113.58 }, { 72.07, -84.17 } }
                        },
                        {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.7 }, { 1, 0 } }
                        }
                    }
                }
            },
            ps_sparkTrail3 = {
                updateStage = "AddClothingParticles",
                updateState = "DoDoubleJump.Yes",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 12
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
                        } }
                },
                pt = {
                    p = {
                        {
                            k = "Set",
                            n = "sprite",
                            v = "s_Jump_stars"
                        },
                        {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        },
                        {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        },
                        {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.55, 0.55 }
                        },
                        {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 8
                        },
                        {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        },
                        {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_Jump_stars1\"", "\"s_Jump_stars3\"", "\"s_Jump_stars4\"", "\"s_Jump_stars2\"", "\"s_Jump_stars3\"", "\"s_Jump_stars1\"", "\"s_Jump_stars2\"", "\"s_Jump_stars4\"" }
                        },
                        {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { 95.21, 0.84 }, { 62.73, 66.21 }, { 6.74, 96.48 }, { -60.82, 57.69 }, { -96.91, -5.07 }, { -63.99, -56.68 }, { -6.68, -90.86 }, { 57.65, -67.34 } }
                        },
                        {
                            k = "Select",
                            n = "finalVelocity",
                            vals = { { 105.79, 0.93 }, { 69.7, 73.57 }, { 7.49, 107.2 }, { -67.58, 64.1 }, { -107.68, -5.63 }, { -71.1, -62.98 }, { -7.42, -100.96 }, { 64.06, -74.82 } }
                        },
                        {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.55 }, { 1, 0 } }
                        }
                    }
                }
            },
            ps_Aura = {
                updateStage = "AddClothingParticles",
                updateState = "Action.Punch",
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
                            v = "s_Punch_aura"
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
                updateState = "Action.Punch",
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
                            v = "s_Punch_speed_lines"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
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
            }
        },
        rr = {
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_hatForeground",
                        align = "DOWN_CENTER",
                        off = { 0, -16 },
                        scale = { 1, 1 }
                    } }
            }
        }
    },
    ["mercuryhammer.xml"] = {
        sp = {
            CoreSpark = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 3
            },
            HammerSprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32,
                fx = 2,
                fy = 3
            },
            SlashSprite = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 0
            }
        },
        opt = {
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND"
        },
        ps = {
            CoreSparkParticle = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 25.2, 7.3 }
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
                            v = "CoreSpark"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -1.5, -1.5 },
                            max = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.639, 1, 0.91 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.25,
                            max = 0.45
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.45
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 8,
                            rMax = 28,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            SlashParticle = {
                updateStage = "OnPunchStart",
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
                            v = { 0.639, 1, 0.91 }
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
            RenderHandItem = {
                val = "1.23,7.3",
                acts = { {
                        t = "SpriteRender",
                        name = "HammerSprite",
                        off = { -1, -1.5 }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "SlashParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "CoreSparkParticle"
                    } }
            }
        }
    },
    ["sunblade.xml"] = {
        sp = {
            BladeSprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32,
                fx = 2,
                fy = 4
            },
            Ember = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 2
            },
            SlashSprite = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 0
            },
            Sun = {
                s = "particles5.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 14
            },
            SunSpark = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 2
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "sun_rotation_right",
                sprite = "Sun",
                time = 5000,
                loop = true,
                auto = true,
                facing = "RIGHT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 0 }, { 1, 360 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "sun_rotation_left",
                sprite = "Sun",
                time = 5000,
                loop = true,
                auto = true,
                facing = "LEFT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 0 }, { 1, -360 } }
                    } }
            } },
        opt = {
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND"
        },
        ps = {
            BladeEmbers = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 15, 3 },
                            max = { 30, 3 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.08,
                            max = 0.16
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
                            v = "Ember"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -3, -2 },
                            max = { 3, 2 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.55
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 0.6 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.12,
                            max = 0.22
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -4, -30 },
                            max = { 4, -18 }
                        } }
                }
            },
            SlashParticle = {
                updateStage = "OnPunchStart",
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
                            v = { 1, 0.72, 0.28 }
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
            SunBurst = {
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
                            v = "SunSpark"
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
            RenderHandItem = {
                val = "2,6",
                acts = { {
                        t = "SpriteRender",
                        name = "BladeSprite"
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Scale",
                                v = 0.6
                            }, {
                                t = "SpriteRender",
                                name = "Sun",
                                rotOff = true,
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                off = { 9.5, -1 },
                                flip = { -1, 0 }
                            } }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "SlashParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "BladeEmbers"
                    }, {
                        t = "ParticleSystemOff",
                        name = "SunBurst"
                    } }
            }
        }
    },
    ["buzzerslicer.xml"] = {
        sp = {
            BladeSprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32,
                fx = 1,
                fy = 4
            },
            SlashSprite = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 0
            },
            TipSpark = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 2
            }
        },
        opt = {
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND"
        },
        ps = {
            TipSparkParticle = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 19, 5.5 }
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
                            v = "TipSpark"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -1.5, -1.5 },
                            max = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.18,
                            max = 0.32
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 6,
                            rMax = 20,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            SlashParticle = {
                updateStage = "OnPunchStart",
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
                            v = { 1, 0.816, 0.094 }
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
            HitSparkParticle = {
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
                            v = "TipSpark"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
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
                            max = 0.7
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = 0.12
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 35,
                            rMax = 80,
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
            RenderHandItem = {
                val = "2,6",
                acts = { {
                        t = "SpriteRender",
                        name = "BladeSprite"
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
                            animTime = 800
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
                        name = "SlashParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "TipSparkParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "HitSparkParticle"
                    } }
            }
        }
    }
};