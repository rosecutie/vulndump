-- Decompiled with Potassium's decompiler.

return {
    ["feathersoffate.xml"] = {
        sp = {
            s_cape = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 15
            },
            s_mantle = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 6
            },
            s_trail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 15
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_cape",
                sprite = "s_cape",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 18, 15 }, { 19, 15 }, { 20, 15 }, { 21, 15 }, { 22, 15 }, { 23, 15 }, { 24, 15 }, { 25, 15 }, { 26, 15 }, { 27, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "a_trail",
                sprite = "s_trail",
                time = 200,
                frames = { { 28, 15 }, { 29, 15 } }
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
        ps = {
            ps_trail = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Moving",
                renderStage = "RenderChestItem",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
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
                            v = 2
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -20, -8 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 230,
                            aMax = 310,
                            rMin = 5,
                            rMax = 25,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "gravityVector",
                            min = { 0, 15 },
                            max = { 0, 30 }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -60,
                            max = 60
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_mantle",
                        align = "CENTER",
                        off = { 0, -16 }
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_cape",
                        align = "CENTER",
                        off = { -22, -14 }
                    } }
            }
        }
    },
    ["firecrackerwings.xml"] = {
        sp = {
            item_Sprite = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 9
            },
            sparkle_sprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 6
            },
            jump_trail_sprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 7
            },
            jump_heart_sprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 7
            },
            double_jump_particle_Sprite = {
                s = "particles12.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "double_jump_particle_Sprite_frames",
                sprite = "double_jump_particle_Sprite",
                time = 100,
                loop = false,
                auto = false,
                frames = { { 29, 8 }, { 30, 8 }, { 31, 8 } }
            } },
        opt = {
            HideParticlesOnTransform = true,
            HideParticlesOnTheaterSeat = true
        },
        ps = {
            double_jump_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 24, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 9
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "double_jump_particle_Sprite"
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.2,
                            max = 0.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 50,
                            rMax = 100,
                            useFacing = false
                        } }
                }
            },
            double_jump_particle2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -24, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 9
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = false
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "double_jump_particle_Sprite"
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
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.2,
                            max = 0.5
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 50,
                            rMax = 100,
                            useFacing = false
                        } }
                }
            },
            sparklesParticle = {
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
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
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
                            k = "Set",
                            n = "sprite",
                            v = "sparkle_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -30, -26.5 }, { -24, -24 }, { -18, -20 }, { -12, -15.5 }, { -29.5, -21 }, { -24, -17.5 }, { -18, -14.5 }, { -12, -11 }, { -27, -13 }, { -20.5, -9 }, { -12, -6 }, { 30, -27 }, { 24, -24 }, { 18, -20 }, { 12, -16 }, { 29, -22 }, { 24, -18 }, { 18, -14.5 }, { 12, -12 }, { 28, -14 }, { 20.5, -10 }, { 12, -7 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -10, 15 },
                            max = { 10, 20 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, 0 },
                            max = { 2, 0 }
                        } }
                }
            },
            jumpTrailParticle = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = { 0, 6 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_trail_sprite"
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
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = -90
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 250 }
                        } }
                }
            },
            jumpHeartsParticle = {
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
                            v = { 0, 8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_heart_sprite"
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
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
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
                            v = { 0.4, 0.2 }
                        }, {
                            k = "Increment",
                            n = "initialScale"
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.2, 0.6 }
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
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        off = { 0, -32 }
                    }, {
                        t = "ParticleSystemRender",
                        name = "sparklesParticle"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH|JUMP",
                        name = "sparklesParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP",
                        name = "jumpTrailParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "jumpHeartsParticle"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "FALL|JUMPDOUBLE",
                        name = "double_jump_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "FALL|JUMPDOUBLE",
                        name = "double_jump_particle2"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "sparklesParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpTrailParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpHeartsParticle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "double_jump_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "double_jump_particle2"
                    } }
            }
        }
    },
    ["firefly_model.xml"] = {
        sp = {
            p_effect = {
                s = "firefly_particles_large.png",
                w = 64,
                h = 64
            },
            firefly = {
                s = "firefly_model.png",
                w = 64,
                h = 64
            },
            punch_firefly = {
                s = "firefly_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "firefly_idle",
                sprite = "firefly",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "firefly_walk",
                sprite = "firefly",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 7, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "firefly_jump",
                sprite = "firefly",
                time = 300,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "firefly_fall",
                sprite = "firefly",
                time = 400,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 3, 3 }, { 4, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "firefly_punch",
                sprite = "punch_firefly",
                time = 600,
                loop = true,
                auto = true,
                onState = "Action1.Punch",
                frames = { { 1, 4 }, { 2, 4 }, { 3, 4 } }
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
                        from = "Jump|Fall|Idle|Move",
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
            UserNameOffset = 40,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            HasDeathParticles = true,
            IgnorePunchTypeCheck = true,
            HideAvatarOnDeath = true,
            IncludeAllActions = true,
            PlayDefaultPunchAudio = false,
            PunchSoundOverride = "SHIRT",
            HideAvatar = true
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
                        name = "punch_firefly",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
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
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall",
                        name = "firefly",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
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
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 12, 16 }
        }
    },
    ["fireflysword.xml"] = {
        sp = {
            sword_Sprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32,
                fx = 3,
                fy = 7
            },
            fireSprite1 = {
                s = "particles_large3.png",
                w = 64,
                h = 64
            },
            sword_slash_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 14
            },
            hit_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 14
            },
            break_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 14
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "sword_slash_frames",
                sprite = "sword_slash_Sprite",
                auto = false,
                frames = { { 10, 14 }, { 9, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 13, 14 }, { 14, 14 }, { 12, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "fireAnimation1",
                sprite = "fireSprite1",
                time = 1600,
                loop = true,
                auto = false,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            } },
        opt = {
            HideParticlesOnTransform = false,
            IgnoreDefaultDestroyedTileEffect = true,
            PunchSoundOverride = "HAND"
        },
        ps = {
            fireParticle1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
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
            slash_particle = {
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
                            v = "sword_slash_Sprite"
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
            hit_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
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
                    p = {
                        {
                            k = "Set",
                            n = "sprite",
                            v = "hit_Sprite"
                        },
                        {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        },
                        {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        },
                        {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        },
                        {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 100 }
                        },
                        {
                            k = "Set",
                            n = "initalRGB",
                            v = { 1, 1, 1 }
                        },
                        {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 15
                        },
                        {
                            k = "Set",
                            n = "finalRotationRate",
                            v = 5
                        },
                        {
                            k = "Set",
                            n = "initialAlpha",
                            v = 1
                        },
                        {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0
                        },
                        {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        },
                        {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        },
                        {
                            k = "Random",
                            n = "finalScale",
                            min = { 0.2, 0.2 },
                            max = { 0.5, 0.5 }
                        },
                        {
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        },
                        {
                            k = "Random",
                            n = "initialAngle",
                            min = -360,
                            max = 360
                        },
                        {
                            k = "Random",
                            n = "finalAngle",
                            min = -360,
                            max = 360
                        },
                        {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 30,
                            aMax = 330,
                            rMin = 13.5,
                            rMax = 150,
                            useFacing = false
                        },
                        {
                            k = "Random",
                            n = "posOffset",
                            min = { 0, 0 },
                            max = { 16, 16 }
                        }
                    }
                }
            },
            break_particle = {
                em = {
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
                            n = "sprite",
                            v = "break_Sprite"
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
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.3, 1.3 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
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
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                val = "1.23,7.3",
                acts = { {
                        t = "SpriteRender",
                        name = "sword_Sprite"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "break_particle"
                    }, {
                        t = "ParticleSystemRender",
                        name = "hit_particle"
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
                            armAngle = 1200,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "slash_particle"
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "break_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "fireParticle1"
                    } }
            },
            RenderAura = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "fireParticle1"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "fireParticle1"
                    }, {
                        t = "ParticleSystemOff",
                        name = "slash_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "break_particle"
                    } }
            }
        }
    },
    ["fireworkscart.xml"] = {
        sp = {
            s_cartFront = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 10
            },
            s_cartBack = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 10
            },
            s_trailSpark = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 30
            },
            s_trailSmoke = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 30
            },
            s_trailSparks = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 30
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_cartFrontIdle",
                sprite = "s_cartFront",
                time = 100,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 13, 10 } }
            }, {
                t = "SpriteAnimation",
                name = "a_cartFrontMove",
                sprite = "s_cartFront",
                time = 500,
                loop = true,
                onState = "Motion.Move",
                frames = { { 11, 11 }, { 12, 11 }, { 13, 11 }, { 14, 11 }, { 15, 11 } }
            }, {
                t = "SpriteAnimation",
                name = "a_trailSparks",
                sprite = "s_trailSparks",
                frames = { { 26, 30 }, { 27, 30 }, { 28, 30 } }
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
        opt = {
            PlayDefaultPunchAudio = true,
            ClothingOffsetFromShoes = 0,
            UserNameOffset = 11,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsToRenderPants = false,
            IsRidingBird = true
        },
        ps = {
            ps_trailFlash = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Move",
                renderStage = "RenderShoes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -30, -6 }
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
                            v = 0.4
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
                            v = "s_trailSpark"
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
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, 0 },
                            max = { 8, 8 }
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            ps_trailSmoke = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Move",
                renderStage = "RenderShoes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -30, -6 }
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
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "delayTimer",
                            v = 0.25
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trailSmoke"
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
                            kf = { { 0, 0.5, 0.5 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, 0 },
                            max = { 8, 8 }
                        } }
                }
            },
            ps_trailSparks = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Move",
                renderStage = "RenderShoes",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -24, -4 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.04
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
                            v = "s_trailSparks"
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
                            n = "initialRotationRate",
                            kf = { { 0, 15 }, { 1, 5 } }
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
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.3,
                            max = 0.6
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, -3 },
                            max = { 2, 3 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                        t = "SpriteRender",
                        name = "s_cartBack",
                        align = "DOWN_CENTER",
                        off = { -6, 27 }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_cartFront",
                        align = "DOWN_CENTER",
                        off = { -6, 3 }
                    }, {
                        t = "AvatarTransform",
                        onState = "Motion.Move",
                        cls = "Emotion",
                        sets = {
                            emotion = "SURPRISED"
                        }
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
    ["fireworksmohawk.xml"] = {
        sp = {
            item_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "item_animation",
                sprite = "item_Sprite",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 0, 12 }, { 1, 12 }, { 2, 12 }, { 3, 12 }, { 4, 12 }, { 5, 12 } }
            } },
        rr = {
            RenderHair = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -32 }
                    } }
            }
        }
    },
    ["fistofinfinity.xml"] = {
        sp = {
            s_gauntletBase = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 24
            },
            s_gauntletAccent = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 24
            },
            s_gauntletPower = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 24
            },
            s_timeDilation = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 7
            },
            s_punchLaser = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 30
            },
            s_punchFire = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 29
            },
            s_punchSlash = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 7
            },
            s_hitFlash = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 7
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PunchChains",
                sprite = "s_punchLaser",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 8, 30 }, { 9, 30 }, { 10, 30 }, { 11, 30 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PunchFire",
                sprite = "s_punchFire",
                time = 400,
                frames = { { 8, 29 }, { 9, 29 }, { 10, 29 }, { 11, 29 } }
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = false
        },
        ps = {
            ps_punchFire = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -4, -14 }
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
                            v = 10
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchFire"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, 0 },
                            max = { 2, 0 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.12, 0 }, { 0.2, 1 }, { 0.75, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.25, 0.25 }, { 1, 1.5, 1.5 } }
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
                            k = "Random",
                            n = "targetPosOffset",
                            min = { -4, -3 },
                            max = { 4, 3 }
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
            ps_punchSlash = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -4, -12 }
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
                            v = 10
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchSlash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 0 }, { 0.1, 0, 0 }, { 0.1, 0.5, 0.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.15 }, { 0.5, 0.15 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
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
                        } }
                }
            },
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
                            kf = { { 0, 1, 1 }, { 1, 1.3, 1.3 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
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
                acts = { {
                        t = "SpriteRender",
                        name = "s_gauntletBase",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, -4 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_gauntletAccent",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, -4 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_gauntletPower",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, -4 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "Group",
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
                                onAction = "PUNCH",
                                name = "s_punchLaser",
                                alignL = "LEFT_CENTER",
                                alignR = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = false,
                                stretch = true,
                                off = { 0, 2 }
                            } }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "PUNCH",
                        name = "ps_punchFire"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "PUNCH",
                        name = "ps_punchSlash"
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
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_timeDilation",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, 24 }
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
                        name = "ps_hitFlash"
                    } }
            }
        }
    },
    ["fistoftheundercity.xml"] = {
        sp = {
            Sprite26_front = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 2
            },
            Sprite26_back = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 2
            },
            Sprite26_GLOW_front = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 2
            },
            s_muzzle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 9
            },
            s_punch = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 9
            },
            s_punch_back = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 9,
                fy = 9
            },
            s_hitFlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 9
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "Sprite26_GLOWAnim",
                sprite = "Sprite26_GLOW_front",
                time = 2000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_hitFlash",
                sprite = "s_hitFlash",
                time = 400,
                auto = true,
                frames = { { 13, 9 }, { 14, 9 }, { 15, 9 }, { 16, 9 } }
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
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true,
            IgnoreDefaultDamagedTileEffect = true,
            DefaultRenderMannequinHandItem = false
        },
        var = {
            ["punch.flipY"] = false
        },
        ps = {
            MuzzleFlash1 = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                renderStage = "RenderBackHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -4, 0 }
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
                            v = "s_muzzle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = -0.1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.3, 1.3 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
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
                            n = "flipX",
                            v = true
                        } }
                }
            },
            Punch1 = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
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
                            v = "s_punch_back"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 0.95,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "flipY",
                            src = "punch.flipY"
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "finalAlpha",
                            v = 0.4
                        } }
                }
            },
            MuzzleFlash2 = {
                updateStage = "RenderHandItem",
                updateState = "Action.Punch",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -2, 4 }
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
                            v = "s_muzzle"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = -0.1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.3, 1.3 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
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
                            n = "flipX",
                            v = true
                        } }
                }
            },
            Punch2 = {
                updateStage = "RenderHandItem",
                updateState = "Action.Punch",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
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
                            v = "s_punch"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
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
                            x = 0.95,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "flipY",
                            src = "punch.flipY"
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
                            v = 0.8
                        } }
                }
            },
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
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "Translate",
                                v = { 0, -7, 0 }
                            }, {
                                t = "SpriteRender",
                                name = "Sprite26_front",
                                align = "UPPER_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                name = "Sprite26_GLOW_front",
                                align = "UPPER_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            } }
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Action.Punch",
                        type = "PositionSinPulse",
                        sets = {
                            period = 200,
                            scale = -2,
                            clamp = true
                        }
                    } }
            },
            RenderBackArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Action.Punch",
                        type = "PositionSinPulse",
                        sets = {
                            period = -200,
                            scale = -2,
                            clamp = true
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
                        t = "Translate",
                        v = { -4, -11.8, 0 }
                    }, {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "SpriteRender",
                                name = "Sprite26_back",
                                align = "UPPER_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            } }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "punch.flipY",
                        rhs = "false",
                        op = "Set"
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "punch.flipY",
                        rhs = "true",
                        op = "Set"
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
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    } }
            }
        }
    },
    ["fistsofiron.xml"] = {
        sp = {
            Sprite26_front = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 3
            },
            Sprite26_back = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 3
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 14
            },
            s_hit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 14
            },
            s_aura = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 14
            },
            emberSprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 14
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_aura",
                sprite = "s_aura",
                frames = { { 12, 14 }, { 13, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "a_ember",
                sprite = "emberSprite",
                time = 200,
                loop = false,
                frames = { { 10, 14 }, { 11, 14 } }
            } },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Move", "Punch" },
                tr = { {
                        from = "Move|Punch",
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
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Idle|Punch",
                        to = "Move",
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
                                } }
                        }
                    }, {
                        from = "Idle|Move",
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
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true
        },
        var = {
            ["punch.flipY"] = false,
            facingVariable = { 1, 1, 1 },
            backArmTranslate = { -2.3, 11, 0 },
            projectile_offset = { 0, 0 },
            projectile_angle = 0
        },
        ps = {
            EmberLeftParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.07
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.14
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
                            v = "emberSprite"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -3, 0 },
                            max = { 3, 8 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.2,
                            max = 0.4
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -16 },
                            max = { 0, -30 }
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 360
                        } }
                }
            },
            EmberRightParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -2, -5 }
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.07
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.14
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
                            v = "emberSprite"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -3, 0 },
                            max = { 3, 8 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.2,
                            max = 0.4
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -16 },
                            max = { 0, -30 }
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 360
                        } }
                }
            },
            ps_frontSmoke = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Idle",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.5,
                            max = 1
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
                            k = "Random",
                            n = "offset",
                            min = { -9, -3 },
                            max = { -6, 2 }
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
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.4, 0.4 }, { 1, 0.4, 0.6 } }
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
                updateState = "Motion.Idle",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.5,
                            max = 1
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
                            k = "Random",
                            n = "offset",
                            min = { 6, -3 },
                            max = { 9, 2 }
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
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.4, 0.4 }, { 1, 0.4, 0.6 } }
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
            ps_frontSmokeMove = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Move",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.01,
                            max = 0.1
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
                            k = "Random",
                            n = "offset",
                            min = { -10, -3 },
                            max = { -6, 2 }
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
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.4, 0.4 }, { 1, 0.8, 1.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
                        } }
                }
            },
            ps_backSmokeMove = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Move",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.01,
                            max = 0.1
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
                            k = "Random",
                            n = "offset",
                            min = { 6, -3 },
                            max = { 9, 2 }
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
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 1 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.4, 0.4 }, { 1, 0.8, 1.2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "flipX",
                            min = false,
                            max = true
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
                            kf = { { 0, 1, 1 }, { 1, 2, 2 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.4, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "offset",
                            src = "projectile_offset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "projectile_angle"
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
            Punch1 = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -3, -3 }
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
                            k = "SetVar",
                            n = "projectile_offset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "flipY",
                            src = "punch.flipY"
                        } }
                }
            },
            Punch2 = {
                updateStage = "RenderHandItem",
                updateState = "Action.Punch",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -3, -3 }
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
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "SetVar",
                            n = "projectile_offset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "flipY",
                            src = "punch.flipY"
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Facing.Right",
                        name = "Sprite26_front",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true,
                        rotOff = true,
                        off = { 0.3, 16 },
                        rotPt = { 0.2, 1 }
                    }, {
                        t = "SpriteRender",
                        onState = "Facing.Left",
                        name = "Sprite26_front",
                        align = "CENTER",
                        blend = "NORMAL",
                        shadow = true,
                        rotOff = true,
                        off = { 0.3, 16 },
                        rotPt = { -0.2, 1 }
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MANNEQUIN"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onState = "Action.None",
                        name = "EmberLeftParticle"
                    }, {
                        t = "ParticleSystemRender",
                        name = "EmberLeftParticle"
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Action.Punch",
                        type = "PositionSinPulse",
                        sets = {
                            period = 200,
                            scale = -2,
                            clamp = true
                        }
                    } }
            },
            RenderBackArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Action.Punch",
                        type = "PositionSinPulse",
                        sets = {
                            period = -200,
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
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_backSmoke"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_backSmokeMove"
                    },
                    {
                        t = "Group",
                        onState = "Action.Punch",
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
                                onState = "Facing.Right",
                                name = "Sprite26_back",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true,
                                rotOff = true,
                                off = { -2.8, 11.3 },
                                rotPt = { 1, 1 }
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Left",
                                name = "Sprite26_back",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true,
                                rotOff = true,
                                off = { -2.8, 11.3 },
                                rotPt = { -1, 1 }
                            } }
                    },
                    {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "SpriteRender",
                                onState = "Facing.Right",
                                name = "Sprite26_back",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true,
                                rotOff = true,
                                off = { -2.8, 11.3 },
                                rotPt = { 1, 1 }
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Left",
                                name = "Sprite26_back",
                                align = "CENTER",
                                blend = "NORMAL",
                                shadow = true,
                                rotOff = true,
                                off = { -2.8, 11.3 },
                                rotPt = { -1, 1 }
                            } }
                    },
                    {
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
                    },
                    {
                        t = "ParticleSystemUpdate",
                        onState = "Action.None",
                        name = "EmberRightParticle"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "EmberRightParticle"
                    }
                }
            },
            OnPunchStart = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "punch.flipY",
                        rhs = "false",
                        op = "Set"
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "punch.flipY",
                        rhs = "true",
                        op = "Set"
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
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
                    } }
            }
        }
    },
    ["flyingbell.xml"] = {
        sp = {
            s_Basket = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 28
            },
            s_Bell = {
                s = "p_bell.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_Crack1 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 4
            },
            s_Crack2 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 5
            },
            s_Crack3 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 6
            },
            s_Crack4 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 7
            },
            s_Egg1 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 4
            },
            s_Egg2 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 5
            },
            s_Egg3 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 6
            },
            s_Egg4 = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 7
            },
            s_Splat = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 8
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Bell",
                sprite = "s_Bell",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 0, 0 }, { 1, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Crack1",
                sprite = "s_Crack1",
                time = 300,
                frames = { { 1, 4 }, { 2, 4 }, { 3, 4 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Crack2",
                sprite = "s_Crack2",
                time = 300,
                frames = { { 1, 5 }, { 2, 5 }, { 3, 5 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Crack3",
                sprite = "s_Crack3",
                time = 300,
                frames = { { 1, 6 }, { 2, 6 }, { 3, 6 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Crack4",
                sprite = "s_Crack4",
                time = 300,
                frames = { { 1, 7 }, { 2, 7 }, { 3, 7 } }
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
            NeedRenderPet = true,
            IgnoreDefaultDamagedTileEffect = true,
            HideParticlesOnTransform = false,
            PetOffsetDuplication = { -48, 0 }
        },
        var = {
            ["target.angle"] = 0,
            ["target.origin.offset"] = { 0, 0, 0 }
        },
        ps = {
            ps_Crack = {
                em = {
                    p = { {
                            k = "Set",
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 6
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    UseParentVariantId = true,
                    p = { {
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_Crack1\"", "\"s_Crack2\"", "\"s_Crack3\"", "\"s_Crack4\"" }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.9, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.7
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 30,
                            rMax = 60,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -250,
                            max = 250
                        } }
                }
            },
            ps_PunchParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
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
                            k = "Select",
                            n = "sprite",
                            vals = { "\"s_Egg1\"", "\"s_Egg2\"", "\"s_Egg3\"", "\"s_Egg4\"" }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -10, 0 },
                            max = { 10, 0 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.8, 0.8 }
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
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = -300,
                            max = 300
                        }, {
                            k = "Random",
                            n = "variantId",
                            min = 0,
                            max = 4
                        }, {
                            k = "OnFinish",
                            spawn = ""
                        } }
                }
            },
            ps_Splat = {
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
                            v = "s_Splat"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4.01, -4 },
                            max = { 4, 4 }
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
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 20 }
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
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Basket",
                        align = "UPPER_CENTER",
                        off = { 0, 1 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    }, {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "SpriteRender",
                                name = "s_Bell",
                                align = "DOWN_CENTER",
                                scale = { 0.8, 0.8 }
                            } }
                    }, {
                        t = "Group",
                        onState = "Action.Punch",
                        acts = { {
                                t = "Group",
                                acts = { {
                                        t = "Rotate",
                                        v = "target.angle",
                                        force = true
                                    }, {
                                        t = "Rotate",
                                        v = { -90, 0, 0, 1 }
                                    }, {
                                        t = "Rotate",
                                        onState = "Facing.Left",
                                        v = { 180, 0, 0, 1 }
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_Bell",
                                        align = "DOWN_CENTER",
                                        scale = { 0.8, 0.8 }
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
                                        name = "ps_PunchParticle"
                                    } }
                            } }
                    } }
            }
        }
    },
    ["forgotten_monster.xml"] = {
        sp = {
            md_sprite = {
                s = "the_forgotten_monster.png",
                w = 571,
                h = 573
            },
            s_eff_awet = {
                s = "particles2.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 50
            },
            s_eff_rame = {
                s = "particles2.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 11
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "gigi_Idle_Animation",
                sprite = "md_sprite",
                time = 800,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 0, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Walk_Animation",
                sprite = "md_sprite",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 }, { 0, 2 }, { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Punch_Animation",
                sprite = "md_sprite",
                time = 400,
                loop = false,
                onState = "Motion.Punch",
                frames = { { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Jump_Animation",
                sprite = "md_sprite",
                time = 600,
                onState = "Motion.Jump",
                frames = { { 2, 4 } }
            }, {
                t = "SpriteAnimation",
                name = "gigi_Fall_Animation",
                sprite = "md_sprite",
                time = 600,
                onState = "Motion.Fall",
                frames = { { 1, 4 } }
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
            UserNameOffset = 15,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false
        },
        ps = {
            ps_monster_awet = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderInFront",
                em = {
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.5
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
                            v = "s_eff_awet"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -150, -10150 },
                            max = { 150, -9950 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -10, -10 },
                            max = { 10, 10 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.2, 0.8 }, { 0.8, 0.8 }, { 1, 0 } }
                        } }
                }
            },
            ps_monster_rame = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderInFront",
                em = {
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.04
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
                            v = "s_eff_rame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -160, -10160 },
                            max = { 160, -9940 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -25, -25 },
                            max = { 25, 25 }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.15, 0.9 }, { 0.8, 0.9 }, { 1, 0 } }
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
                        align = "DOWN_CENTER",
                        shadow = true,
                        off = { 0, -9900 },
                        scale = { 0.7, 0.7 }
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
    ["francistherayoflight.xml"] = {
        sp = {
            s_explosion = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 5,
                fy = 2
            },
            s_fish = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 1
            },
            s_fishTrail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 1
            },
            s_ray = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 1
            },
            s_shoe1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 20
            },
            s_shoe2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 21
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_ray",
                sprite = "s_ray",
                time = 800,
                loop = true,
                onState = "Swirl.No",
                frames = { { 6, 1 }, { 7, 1 }, { 8, 1 }, { 9, 1 }, { 10, 1 }, { 11, 1 }, { 12, 1 }, { 13, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_raySwirl",
                sprite = "s_ray",
                time = 800,
                loop = true,
                onState = "Swirl.Yes",
                frames = { { 6, 2 }, { 7, 2 }, { 8, 2 }, { 9, 2 }, { 10, 2 }, { 11, 2 }, { 12, 2 }, { 13, 2 } }
            } },
        sm = {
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
                name = "Swirl",
                states = { "No", "Yes" },
                tr = { {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.x",
                                    op = "Greater",
                                    abs = true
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
            },
            {
                name = "Explosion",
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
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE",
                                    op = "NotEqual"
                                } }
                        }
                    } }
            },
            {
                name = "Trail",
                states = { "No", "Yes" },
                tr = { {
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
                    }, {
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
                    } }
            }
        },
        opt = {
            ClothingOffsetFromShoes = -18,
            IgnoreDefaultDamagedTileEffect = true,
            UserNameOffset = 22,
            ShouldHover = true,
            AllowChangePunchType = true,
            IncludeAllActions = true,
            IgnorePunchTypeCheck = true
        },
        var = {
            FishRotation = 0,
            FishRotationRate = 0,
            FishRotationRateTemp = 50,
            DeltaTime = 1,
            FishTranslation = { 40, 0, 0 }
        },
        ps = {
            explosion_particle = {
                updateStage = "AddClothingParticles",
                updateState = "Explosion.Yes",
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
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 6 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_explosion"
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
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 2, 2 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            trail_particle1 = {
                em = {
                    att = "contextRotation",
                    p = { {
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
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_fishTrail"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.1, 0 }, { 0.25, 0.5 }, { 0.6, 0.3 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 2, 2 }, { 1, 4, 4 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -20, 0 }
                        } }
                }
            },
            trail_particle2 = {
                em = {
                    att = "contextRotation",
                    p = { {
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
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_fishTrail"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.1, 0 }, { 0.25, 0.5 }, { 0.6, 0.3 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 2, 2 }, { 1, 4, 4 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -20, 0 }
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
                                    t = "IsZombified",
                                    v = true
                                } }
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
                    },
                    {
                        t = "Group",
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
                                onState = "Mobility.Moving",
                                cls = "ArmAngle",
                                sets = {
                                    armName = "arm1Angle",
                                    armAngle = -45
                                }
                            } }
                    },
                    {
                        t = "AvatarTransform",
                        onState = "Mobility.Moving",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 45
                        }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                }, {
                                    t = "IsRenderMod",
                                    v = "RENDER_MOD_MINI_YOU"
                                } }
                        }
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "FishRotationRate",
                        rhs = "FishRotationRateTemp",
                        op = "Set"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "FishRotationRate",
                        rhs = "DeltaTime",
                        op = "Multiply"
                    },
                    {
                        t = "ArithmethicOperation",
                        lhs = "FishRotation",
                        rhs = "FishRotationRate",
                        op = "Add"
                    }
                }
            },
            RenderShoes = {
                acts = {
                    {
                        t = "SpriteRender",
                        name = "s_ray",
                        off = { -2, 31 }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "StopIf",
                                cond = {
                                    mode = "or",
                                    list = { {
                                            t = "IsWearing",
                                            v = "ITEM_ID_RAPTOR_LEGS",
                                            slot = "PANTS"
                                        }, {
                                            t = "IsWearing",
                                            v = "ITEM_ID_MERMAID_TAIL",
                                            slot = "PANTS"
                                        } }
                                }
                            }, {
                                t = "SpriteRender",
                                name = "s_shoe1",
                                off = { 0.5, -16.5 }
                            }, {
                                t = "SpriteRender",
                                name = "s_shoe2",
                                off = { 0.5, -16.5 }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Rotate",
                                v = "FishRotation"
                            }, {
                                t = "Translate",
                                v = "FishTranslation"
                            }, {
                                t = "Rotate",
                                v = { 90, 0, 0, 1 }
                            }, {
                                t = "SpriteRender",
                                name = "s_fish",
                                useFixRot = true,
                                fixRot = 0,
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "IsRenderMod",
                                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                                }, {
                                                    t = "IsRenderMod",
                                                    v = "RENDER_MOD_MINI_YOU"
                                                } }
                                        }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        onState = "Trail.Yes",
                                        name = "trail_particle1"
                                    } }
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Rotate",
                                v = "FishRotation"
                            }, {
                                t = "Rotate",
                                v = { 180, 0, 0, 1 }
                            }, {
                                t = "Translate",
                                v = "FishTranslation"
                            }, {
                                t = "Rotate",
                                v = { 90, 0, 0, 1 }
                            }, {
                                t = "SpriteRender",
                                name = "s_fish",
                                useFixRot = true,
                                fixRot = 0,
                                scale = { 0.5, 0.5 }
                            }, {
                                t = "Group",
                                acts = { {
                                        t = "StopIf",
                                        cond = {
                                            mode = "or",
                                            list = { {
                                                    t = "IsRenderMod",
                                                    v = "RENDER_MOD_SPIRIT_GUIDE"
                                                }, {
                                                    t = "IsRenderMod",
                                                    v = "RENDER_MOD_MINI_YOU"
                                                } }
                                        }
                                    }, {
                                        t = "ParticleSystemUpdate",
                                        onState = "Trail.Yes",
                                        name = "trail_particle2"
                                    } }
                            } }
                    }
                }
            }
        }
    },
    ["freakrstormentedgrasp.xml"] = {
        sp = {
            s_foot1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 12
            },
            s_foot2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 13
            },
            s_equipHandBackLeft = {
                s = "player_feet_large1.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 10
            },
            s_equipHandBackRight = {
                s = "player_feet_large1.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 11
            },
            s_equipFront = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 24
            },
            s_deathHandFront = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 9
            },
            s_deathHandBack = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 10
            },
            s_deathPlayer = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 3
            },
            s_trail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 24
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_equipHandBackLeft",
                sprite = "s_equipHandBackLeft",
                time = 1200,
                loop = true,
                onState = "IsDying.False",
                frames = { { 4, 10 }, { 5, 10 }, { 6, 10 }, { 7, 10 }, { 8, 10 }, { 9, 10 }, { 10, 10 }, { 11, 10 }, { 12, 10 }, { 13, 10 }, { 14, 10 }, { 15, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_equipHandBackRight",
                sprite = "s_equipHandBackRight",
                time = 1200,
                loop = true,
                onState = "IsDying.False",
                frames = { { 4, 11 }, { 5, 11 }, { 6, 11 }, { 7, 11 }, { 8, 11 }, { 9, 11 }, { 10, 11 }, { 11, 11 }, { 12, 11 }, { 13, 11 }, { 14, 11 }, { 15, 11 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_deathHandFront",
                sprite = "s_deathHandFront",
                time = 800,
                frames = { { 13, 9 }, { 6, 9 }, { 7, 9 }, { 8, 9 }, { 9, 9 }, { 10, 9 }, { 11, 9 }, { 12, 9 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_deathHandBack",
                sprite = "s_deathHandBack",
                time = 800,
                frames = { { 13, 10 }, { 6, 10 }, { 7, 10 }, { 8, 10 }, { 9, 10 }, { 10, 10 }, { 11, 10 }, { 12, 10 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_trail",
                sprite = "s_trail",
                frames = { { 0, 24 }, { 2, 24 }, { 1, 24 } }
            }
        },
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
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.1,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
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
            RenderShoesWithMermaidTail = false,
            HasDeathParticles = true,
            IncludeAllActions = true,
            HideAngelOnDeath = true,
            HideAvatarOnDeath = true
        },
        var = {
            leftFootYPos = { 0, 0, 0 },
            rightFootYPos = { 0, 0, 0 }
        },
        ps = {
            ps_deathHandsBack = {
                updateStage = "OnKilled",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.9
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
                            n = "useCharacterPos",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_deathHandBack"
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        } }
                }
            },
            ps_deathPlayer = {
                updateStage = "OnKilled",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.9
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
                            n = "useCharacterPos",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_deathPlayer"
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        } }
                }
            },
            ps_deathHandsFront = {
                updateStage = "OnKilled",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.9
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
                            n = "useCharacterPos",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_deathHandFront"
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        } }
                }
            },
            ps_trail = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Move",
                renderStage = "RenderInFront",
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
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.005,
                            max = 0.05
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
                            n = "useCharacterPos",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -16, 0 }
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_trail"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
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
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 0.2, 1, 1 }, { 1, 0, 0 } }
                        } }
                }
            }
        },
        rr = {
            RenderBehind = {
                val = "playerGround",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsRenderObjectFlag",
                                    v = "RENDER_OBJECT_FLAG_NO_FEET"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isInvisible"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "IsDying.False",
                        name = "s_equipHandBackLeft",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT"
                    }, {
                        t = "SpriteRender",
                        onState = "IsDying.False",
                        name = "s_equipHandBackRight",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT"
                    } }
            },
            RenderInFront = {
                val = "playerGround",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsRenderObjectFlag",
                                    v = "RENDER_OBJECT_FLAG_NO_FEET"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isInvisible"
                                }, {
                                    t = "IsZombified",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        onState = "IsDying.False",
                        name = "s_equipFront",
                        align = "DOWN_CENTER"
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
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
                                name = "s_foot1",
                                align = "DOWN_CENTER"
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "rightFootYPos"
                            }, {
                                t = "SpriteRender",
                                name = "s_foot2",
                                align = "DOWN_CENTER"
                            } }
                    } }
            },
            OnDeath = {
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
    ["furina.xml"] = {
        sp = {
            furina = {
                s = "Furina.png",
                w = 96,
                h = 64
            },
            p_effect = {
                s = "Furina.png",
                w = 96,
                h = 64,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "furina_idle",
                sprite = "furina",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "furina_walk",
                sprite = "furina",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "furina_jump",
                sprite = "furina",
                time = 600,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "furina_fall",
                sprite = "furina",
                time = 600,
                loop = false,
                onState = "Motion.Fall",
                frames = { { 2, 2 }, { 3, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "furina_punch",
                sprite = "furina",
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
                        name = "furina",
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
    ["furiouseye.xml"] = {
        sp = {
            s_eye = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 4
            },
            s_mist = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 4
            },
            s_projectile = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 12
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_eye",
                sprite = "s_eye",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 19, 4 }, { 20, 4 }, { 21, 4 }, { 22, 4 } }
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
    ["fusionblades.xml"] = {
        sp = {
            s_swordBack = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 0,
                fy = 12
            },
            s_swordFront = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 1,
                fy = 12
            },
            s_separateSlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 18
            },
            s_combinedSlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 18
            },
            s_flash = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 7
            },
            s_hitSparks = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 18
            },
            s_hitFlash = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 7
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_swordBackNormalSeparate",
                sprite = "s_swordBack",
                onState = "PunchType.NoneSeparate|PunchType.Separate|PunchType.TransitionFromSeparate",
                frames = { { 0, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_swordBackNormalCombined",
                sprite = "s_swordBack",
                onState = "PunchType.NoneCombined|PunchType.Combined|PunchType.TransitionFromCombine",
                frames = { { 2, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_separateSlash",
                sprite = "s_separateSlash",
                auto = false,
                frames = { { 27, 18 }, { 28, 18 } }
            }, {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "s_hitSparks",
                auto = false,
                frames = { { 29, 18 }, { 30, 18 }, { 31, 18 } }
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
    ["galaxycloak.xml"] = {
        sp = {
            s_capeBack = {
                s = "particles_large13.png",
                w = 64,
                h = 64
            },
            s_capeFront = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 21
            },
            s_sparkle = {
                s = "particles9.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_Sparkles",
                sprite = "s_sparkle",
                time = 300,
                loop = true,
                auto = true,
                frames = { { 8, 8 }, { 9, 8 }, { 10, 8 } }
            }, {
                t = "SpriteAnimation",
                name = "a_cape",
                sprite = "s_capeBack",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 0, 15 }, { 1, 15 }, { 2, 15 }, { 3, 15 }, { 4, 15 }, { 5, 15 } }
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
        opt = {
            ShouldHover = true,
            UserNameOffset = 6
        },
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
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -24, -12 },
                            max = { 24, -2 }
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
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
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
                            min = { -28, -16 },
                            max = { 28, 0 }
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
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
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
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_capeBack",
                        align = "CENTER",
                        off = { 0, -11 }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_Sparkles"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_SparklesTrail"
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
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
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
    ["galaxyskin.xml"] = {
        sp = {
            s_shirt = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 9
            },
            s_skin_dust_blue = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 5
            },
            s_skin_dust_purple = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 5
            },
            s_skin_stars_blue = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_skin_stars_purple = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            s_skin_trail_blue = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 5
            },
            s_skin_trail_purple = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 5
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_skin_stars_purple",
                sprite = "s_skin_stars_purple",
                frames = { { 25, 5 }, { 26, 5 } }
            }, {
                t = "SpriteAnimation",
                name = "a_skin_stars_blue",
                sprite = "s_skin_stars_blue",
                time = 200,
                frames = { { 28, 5 }, { 29, 5 } }
            } },
        ps = {
            ps_dust_blue = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -3, -11 }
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_skin_dust_blue"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -3, -3 },
                            max = { 3, 3 }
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
                            n = "initialAlpha",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        } }
                }
            },
            ps_dust_purple = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 3, -11 }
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_skin_dust_purple"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -3, -3 },
                            max = { 3, 3 }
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
                            n = "initialAlpha",
                            v = 0.15
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2
                        } }
                }
            },
            ps_skin_stars_blue = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                            hasOrbit = true,
                            hAmplitude = 20,
                            hOrbitPeriod = 6000,
                            hTimeOffset = 0,
                            vAmplitude = 12,
                            vOrbitPeriod = 4000,
                            vTimeOffset = 0,
                            minScale = 0.5,
                            maxScale = 0.9
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_skin_trail_blue"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.2, 0.1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            ps_skin_stars_blue2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                            hasOrbit = true,
                            hAmplitude = 20,
                            hOrbitPeriod = -6000,
                            hTimeOffset = 500,
                            vAmplitude = 12,
                            vOrbitPeriod = 4000,
                            vTimeOffset = 1500,
                            minScale = 0.5,
                            maxScale = 0.9
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_skin_trail_blue"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = false
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.5 }, { 0.2, 0.1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            ps_skin_stars_purple = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -10 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    velocityRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_skin_stars_purple"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -6, -4 },
                            max = { 6, 2.5 }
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
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.25, 0.25 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 2.5
                        }, {
                            k = "Set",
                            n = "initialVelocity",
                            v = { -1, 0 }
                        } }
                }
            },
            ps_swirl = {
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
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            hasOrbit = true,
                            hAmplitude = 20,
                            hOrbitPeriod = 6000,
                            hTimeOffset = 0,
                            vAmplitude = 12,
                            vOrbitPeriod = 4000,
                            vTimeOffset = 0,
                            minScale = 0.5,
                            maxScale = 0.9
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_skin_stars_blue"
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
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.2, 1.2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            ps_swirl2 = {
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
                            v = 1
                        }, {
                            k = "OrbitOffset",
                            hasOrbit = true,
                            hAmplitude = 20,
                            hOrbitPeriod = -6000,
                            hTimeOffset = 500,
                            vAmplitude = 12,
                            vOrbitPeriod = 4000,
                            vTimeOffset = 1500,
                            minScale = 0.5,
                            maxScale = 0.9
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_skin_stars_blue"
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
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1.2, 1.2 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            }
        },
        rr = {
            OnDrawCustomOutline = {
                acts = { {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = "getCurrent"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = 3,
                            brightness = 1,
                            contrast = 0.1
                        }
                    }, {
                        t = "AvatarOutline"
                    }, {
                        t = "AvatarTransform",
                        cls = "RenderData",
                        sets = {
                            saturation = 1,
                            brightness = 1,
                            contrast = 0.1
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Scale",
                        sets = {
                            targetScale = "reset"
                        }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_dust_blue"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_dust_purple"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_skin_stars_blue"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_skin_stars_blue2"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_skin_stars_purple"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_swirl"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_swirl2"
                    } }
            },
            RenderShirt = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "s_shirt"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_dust_blue"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_dust_purple"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_skin_stars_purple"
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
                        name = "s_shirt",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "ps_skin_stars_blue"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_skin_stars_blue2"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_swirl"
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_swirl2"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_dust_blue"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_dust_purple"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_skin_stars_blue"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_skin_stars_blue2"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_skin_stars_purple"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_swirl"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_swirl2"
                    } }
            }
        }
    },
    ["garudamount.xml"] = {
        sp = {
            s_foot1 = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 3
            },
            s_foot2 = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 4
            },
            s_feather = {
                s = "particles12.png",
                w = 32,
                h = 32
            },
            s_lines = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 4
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_feathers",
                sprite = "s_feather",
                frames = { { 22, 4 }, { 23, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_lines",
                sprite = "s_lines",
                frames = { { 24, 4 }, { 25, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_idle_foot_1",
                sprite = "s_foot1",
                time = 800,
                loop = true,
                onState = "Action.Idle",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_idle_foot_2",
                sprite = "s_foot2",
                time = 800,
                loop = true,
                onState = "Action.Idle",
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_move_foot_1",
                sprite = "s_foot1",
                time = 800,
                loop = true,
                onState = "Action.Walk",
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_move_foot_2",
                sprite = "s_foot2",
                time = 800,
                loop = true,
                onState = "Action.Walk",
                frames = { { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 }, { 4, 6 }, { 5, 6 }, { 6, 6 }, { 7, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump_foot_1",
                sprite = "s_foot1",
                time = 200,
                loop = false,
                onState = "Action.Jump",
                frames = { { 4, 3 }, { 5, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump_foot_2",
                sprite = "s_foot2",
                time = 200,
                loop = false,
                onState = "Action.Jump",
                frames = { { 4, 4 }, { 5, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall_foot_1",
                sprite = "s_foot1",
                time = 200,
                loop = true,
                onState = "Action.Fall",
                frames = { { 6, 3 }, { 7, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall_foot_2",
                sprite = "s_foot2",
                time = 200,
                loop = true,
                onState = "Action.Fall",
                frames = { { 6, 4 }, { 7, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_attack_foot_1",
                sprite = "s_foot1",
                time = 400,
                loop = true,
                onState = "Action.Attack",
                frames = { { 8, 3 }, { 9, 3 }, { 10, 3 }, { 11, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_attack_foot_2",
                sprite = "s_foot2",
                time = 400,
                loop = true,
                onState = "Action.Attack",
                frames = { { 8, 4 }, { 9, 4 }, { 10, 4 }, { 11, 4 } }
            }
        },
        sm = {
            {
                name = "Action",
                states = { "Idle", "Walk", "Jump", "Fall", "Attack" },
                tr = {
                    {
                        from = "Fall|Walk|Attack",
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
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Fall|Idle|Jump|Attack",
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
                        from = "Idle|Fall|Walk|Attack",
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
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Walk|Attack",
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
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "Jump|Idle|Walk|Fall",
                        to = "Attack",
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
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                }, {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            }
        },
        opt = {
            ClothingOffsetFromShoes = -14.5,
            IsToRenderPants = true,
            IncludeAllActions = true,
            UserNameOffset = 10,
            ShoesShouldIgnoreRaptorLegsOffset = false,
            IsVehicle = true,
            IsHorse = true,
            IsCar = false,
            ShoesHidesBodyLegs = false,
            RenderShoesWithMermaidTail = true
        },
        var = {
            featherFlipX = false
        },
        ps = {
            ps_lines = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 22, -10 }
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
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 0.25
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    autoLifeTimeToTarget = true,
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -6, 6 },
                            max = { 6, 16 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_lines"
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
                            v = { 0.75, 0.75 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1.5,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "flipX",
                            src = "featherFlipX"
                        } }
                }
            },
            ps_feathers = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 22, -10 }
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
                            n = "infLifeTime",
                            v = true
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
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
                            v = 0.125
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    autoLifeTimeToTarget = true,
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
                            n = "offset",
                            min = { -6, 6 },
                            max = { 6, 16 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.24,
                            max = 0.48
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1.5,
                            angle = 0,
                            offset = "targetPosOffset"
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 70,
                            max = 90
                        }, {
                            k = "Set",
                            n = "flipX",
                            src = "featherFlipX"
                        } }
                }
            },
            ps_destroyFeathers = {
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
                            n = "particlesToEmit",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 0, 0.1 },
                            max = { 16, 16.1 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_feather"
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
                            k = "Random",
                            n = "initialScale",
                            min = 0.2,
                            max = 0.4
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 70,
                            max = 90
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 30,
                            aMax = 330,
                            rMin = 80,
                            rMax = 200,
                            useFacing = false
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
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "BUILD"
                                }, {
                                    t = "IsSitting",
                                    v = true
                                }, {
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
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -45
                        }
                    } }
            },
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Action.Attack",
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
                                    v = false
                                } }
                        }
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_feathers"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_lines"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_destroyFeathers"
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
                        name = "s_foot2",
                        off = { 7, -17 }
                    } }
            },
            OnPunchStop = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_feathers"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_lines"
                    } }
            },
            OnPunchStart = {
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
                        t = "ArithmethicOperation",
                        onState = "Facing.Right",
                        lhs = "featherFlipX",
                        rhs = "false",
                        op = "Set"
                    }, {
                        t = "ArithmethicOperation",
                        onState = "Facing.Left",
                        lhs = "featherFlipX",
                        rhs = "true",
                        op = "Set"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_feathers"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_lines"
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
                        name = "s_foot1",
                        off = { 10, -18.5 }
                    } }
            }
        }
    },
    ["ghostpiratecharm.xml"] = {
        sp = {
            s_equip = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 29
            },
            s_muzzleFlash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 2
            },
            s_pirate = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 6
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 2
            }
        },
        an = {
            {
                t = "SpriteSinPulseAnimation",
                name = "a_pirateIdleStretchX",
                sprite = "s_pirate",
                onState = "Action1.None",
                params = { {
                        name = "scale.x",
                        offset = 1,
                        period = 3000,
                        scale = 0.05
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_pirateIdleStretchY",
                sprite = "s_pirate",
                onState = "Action1.None",
                params = { {
                        name = "scale.y",
                        offset = 1,
                        period = 2500,
                        scale = 0.05
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_piratePunchStretchX",
                sprite = "s_pirate",
                onState = "Action1.Punch",
                params = { {
                        name = "scale.x",
                        offset = 1,
                        period = 3000,
                        scale = 0
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "a_piratePunchStretchY",
                sprite = "s_pirate",
                onState = "Action1.Punch",
                params = { {
                        name = "scale.y",
                        offset = 1,
                        period = 2500,
                        scale = 0
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "s_pirateIdle",
                sprite = "s_pirate",
                time = 100,
                loop = true,
                onState = "Action1.None",
                frames = { { 11, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_piratePunch",
                sprite = "s_pirate",
                time = 200,
                loop = true,
                onState = "Action1.Punch",
                frames = { { 12, 6 }, { 13, 6 }, { 14, 6 }, { 15, 6 } }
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
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "isMannequin"
                                }, {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    } }
            } },
        opt = {
            IncludeAllActions = true,
            PlayDefaultPunchAudio = true,
            DefaultPunchSound = "audio/shotgun.wav",
            IsToRenderParticlesWhenShrunken = true
        },
        var = {
            muzzleFlipX = false
        },
        ps = {
            ps_muzzleFlash = {
                updateState = "Action1.Punch",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 27, -32 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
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
                            kf = { { 0, 1 }, { 1, 0 } }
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
                            n = "initialVelocity",
                            v = { 0, -100 }
                        }, {
                            k = "Set",
                            n = "flipX",
                            src = "muzzleFlipX"
                        } }
                }
            },
            ps_punch = {
                updateStage = "AddClothingParticles",
                updateState = "Action1.Punch",
                renderStage = "RenderBehind",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 12, -37 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.2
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
                            v = "s_punch"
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
                            v = 0.4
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
            AddClothingParticles = {
                acts = { {
                        t = "Group",
                        onState = "Action1.Punch",
                        acts = { {
                                t = "ArithmethicOperation",
                                onState = "Facing.Right",
                                lhs = "muzzleFlipX",
                                rhs = "false",
                                op = "Set"
                            }, {
                                t = "ArithmethicOperation",
                                onState = "Facing.Left",
                                lhs = "muzzleFlipX",
                                rhs = "true",
                                op = "Set"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_muzzleFlash"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_punch"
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
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "Translate",
                        v = { -16, -46, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_pirate",
                        align = "CENTER",
                        blend = "ADDITIVE",
                        shadow = false
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_equip",
                        align = "DOWN_CENTER",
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
                            armAngle = 20
                        }
                    } }
            }
        }
    },
    ["gojo.xml"] = {
        sp = {
            md_sprite = {
                s = "gojo_sp.png",
                w = 64,
                h = 64
            },
            md_punch = {
                s = "gojo_punch.png",
                w = 128,
                h = 128
            },
            md_eff = {
                s = "particles_large1.png",
                w = 64,
                h = 64
            },
            md_eff2 = {
                s = "particles2.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 5
            },
            md_eff4 = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 5
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "ge_eff2",
                sprite = "md_eff4",
                time = 800,
                loop = true,
                onState = "Motion.Punch|Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall",
                frames = { { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 }, { 8, 5 }, { 9, 5 }, { 10, 5 }, { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 }, { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "ge_eff",
                sprite = "md_eff",
                time = 800,
                loop = true,
                onState = "Motion.Punch|Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 }, { 7, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "gigi_Idle_Animation",
                sprite = "md_sprite",
                time = 14000,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 2, 1 }, { 1, 1 }, { 0, 1 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 2, 1 }, { 1, 1 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "gigi_Punch_Animation",
                sprite = "md_sprite",
                time = 400,
                onState = "Motion.Punch",
                frames = { { 0, 5 }, { 1, 5 }, { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "gigi_Jump_Animation",
                sprite = "md_sprite",
                time = 400,
                onState = "Motion.Jump",
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "gigi_Fall_Animation",
                sprite = "md_sprite",
                time = 400,
                onState = "Motion.Fall",
                frames = { { 3, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "gigi_Walk_Animation",
                sprite = "md_sprite",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 }, { 7, 3 } }
            }
        },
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
            ps_flex = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderInFront",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -20, -10002 },
                            max = { 20, -10070 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.07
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
                            v = "md_eff2"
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
                            n = "initialVelocity",
                            v = { 0, -3 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.4,
                            max = 0.6
                        } }
                }
            },
            punch_projectile = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, -10030 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 10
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
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 0 }, { 1, 0.7, 0.7 } }
                        }, {
                            k = "Random",
                            n = "initialRotationRate",
                            min = 360,
                            max = -360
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
                acts = {
                    {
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
                    },
                    {
                        t = "AvatarSilhouetteRender",
                        onState = "Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch"
                    },
                    {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "md_eff",
                        shadow = false,
                        off = { -3, -10028.5 },
                        scale = { 0, 1.5 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "md_eff4",
                        shadow = true,
                        off = { 3, -10060 },
                        scale = { 2, 2.5 },
                        tint = { 255, 50, 255, 255 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "md_eff4",
                        shadow = false,
                        off = { 3, -10060 },
                        scale = { 2, 2.5 },
                        tint = { 255, 50, 255, 255 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "md_eff4",
                        shadow = false,
                        off = { 3, -10060 },
                        scale = { 2, 2.5 },
                        tint = { 255, 50, 255, 255 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "md_sprite",
                        shadow = true,
                        off = { 0, -10028.5 },
                        scale = { 1, 1 }
                    },
                    {
                        t = "SpriteRender",
                        onState = "Motion.Idle|Motion.Move|Motion.Jump|Motion.Fall|Motion.Punch",
                        name = "md_eff",
                        shadow = false,
                        off = { -3, -10028.5 },
                        flip = { 1, 0 },
                        scale = { 1, 1.5 },
                        tint = { 0, 0, 0, 60 }
                    }
                }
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
    ["goldenhyperlightwings.xml"] = {
        sp = {
            s_wing = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 3
            },
            s_wing_right = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 16,
                fy = 3
            },
            s_back_strap = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 3
            },
            s_mist_particle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 10
            },
            s_glitter_particle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 10
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "s_wing_dance_Animation",
                sprite = "s_wing",
                time = 400,
                loop = true,
                onState = "Motion.Dance",
                frames = { { 16, 3 }, { 17, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_wing_2_dance_Animation",
                sprite = "s_wing_right",
                time = 400,
                loop = true,
                onState = "Motion.Dance",
                frames = { { 16, 3 }, { 17, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_wing_idle_Animation",
                sprite = "s_wing",
                time = 50,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 16, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "s_wing_2_idle_Animation",
                sprite = "s_wing_right",
                time = 50,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 16, 3 } }
            },
            {
                t = "CurveAnimationVec4",
                name = "staff_fixed_rotation",
                time = 2110,
                loop = true,
                auto = true,
                curves = { {
                        name = "hair_rotation",
                        kf = { { 0, 25, 0, 0, 1 }, { 0.5, 15, 0, 0, 1 }, { 1, 25, 0, 0, 1 } }
                    } }
            },
            {
                t = "CurveAnimationVec4",
                name = "staff_fixed_rotation2",
                time = 2110,
                loop = true,
                auto = true,
                curves = { {
                        name = "hair_rotation_SECOND",
                        kf = { { 0, -15, 0, 0, 1 }, { 0.5, -25, 0, 0, 1 }, { 1, -15, 0, 0, 1 } }
                    } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Dance", "Vertical" },
                tr = { {
                        from = "Dance|Vertical",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE"
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                }, {
                                    t = "IsAction",
                                    v = "JUMP",
                                    op = "NotEqual"
                                }, {
                                    t = "IsDancing",
                                    v = false
                                } }
                        }
                    }, {
                        from = "Idle|Vertical",
                        to = "Dance",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsDancing",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Dance|Idle",
                        to = "Vertical",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE",
                                    op = "NotEqual"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0,
                                    n = "speed.y",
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
            },
            {
                name = "Movement",
                states = { "None", "Movement" },
                tr = { {
                        from = "Movement",
                        to = "None",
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
                        from = "None",
                        to = "Movement",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                } }
                        }
                    } }
            }
        },
        opt = {
            ShouldHover = true,
            HideParticlesOnTheaterSeat = true
        },
        var = {
            hair_rotation = { 0, 0, 0, 1 },
            hair_position = { -9, -15, 0 },
            hair_position_SECOND = { 9, -15, 0 },
            hair_rotation_SECOND = { 0, 0, 0, 1 }
        },
        ps = {
            MistParticles = {
                updateStage = "RenderBackpack",
                updateState = "Movement.Movement",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -15 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = 8
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 8
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Select",
                            n = "offset",
                            vals = { { -24, 0 }, { -8, 0 }, { 8, 0 }, { 24, 0 }, { -24, 0 }, { -8, 0 }, { 8, 0 }, { 24, 0 } }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_mist_particle"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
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
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        } }
                }
            },
            EmberLeftParticleLeft = {
                updateStage = "RenderBackpack",
                updateState = "Movement.Movement",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -20, -15 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = "s_glitter_particle"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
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
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        } }
                }
            },
            EmberLeftParticleRight = {
                updateStage = "RenderBackpack",
                updateState = "Movement.Movement",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 20, -15 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = "s_glitter_particle"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = false
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8 },
                            max = { 8, 8 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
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
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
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
                    } }
            },
            RenderBackpack = {
                acts = {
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
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "EmberLeftParticleLeft"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "EmberLeftParticleRight"
                    },
                    {
                        t = "SpriteRender",
                        name = "s_back_strap",
                        align = "DOWN_CENTER",
                        off = { 0, 0 },
                        scale = { 1, 1 }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "hair_position"
                            }, {
                                t = "Rotate",
                                v = "hair_rotation"
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Right",
                                name = "s_wing",
                                align = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Left",
                                name = "s_wing",
                                align = "LEFT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            } }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "hair_position_SECOND"
                            }, {
                                t = "Rotate",
                                v = "hair_rotation_SECOND"
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Right",
                                name = "s_wing_right",
                                align = "LEFT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true,
                                flip = { 1, 0 }
                            }, {
                                t = "SpriteRender",
                                onState = "Facing.Left",
                                name = "s_wing_right",
                                align = "RIGHT_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true,
                                flip = { 1, 0 }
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
                    }
                }
            }
        }
    },
    ["goldenmobilesuitwings.xml"] = {
        sp = {
            item_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 12
            },
            item_glow_Sprite = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 13
            },
            thruster_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 13
            },
            sparkle_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 27,
                fy = 13
            },
            jump_trail_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 13
            },
            jump_sparkle_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 13
            },
            jump_heart_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 13
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "wing_glow",
                sprite = "item_glow_Sprite",
                time = 4000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            } },
        opt = {
            HideParticlesOnTransform = true,
            HideParticlesOnTheaterSeat = true
        },
        ps = {
            thrusterLeft = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -18, -2 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "thruster_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        } }
                }
            },
            thrusterRight = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.25
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 18, -2 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "thruster_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "UPPER_CENTER"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
                        } }
                }
            },
            sparklesLeft = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -18, -3 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sparkle_sprite"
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
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, 10 },
                            max = { 20, 20 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, 0 },
                            max = { 2, 0 }
                        } }
                }
            },
            sparklesRight = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 18, -3 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sparkle_sprite"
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
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, 10 },
                            max = { 20, 20 }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -2, 0 },
                            max = { 2, 0 }
                        } }
                }
            },
            jumpTrailLeft = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = { -18, 8 }
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_trail_sprite"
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
                            v = { 0.75, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 250 }
                        } }
                }
            },
            jumpTrailRight = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = { 18, 8 }
                        } }
                },
                pt = {
                    angleRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_trail_sprite"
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
                            v = { 0.75, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "useGravity",
                            v = true
                        }, {
                            k = "Set",
                            n = "gravityVector",
                            v = { 0, 250 }
                        } }
                }
            },
            jumpSparkleLeft = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = { -18, 8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_sparkle_sprite"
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
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -5, 0 },
                            max = { 5, 5 }
                        } }
                }
            },
            jumpSparkleRight = {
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
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.025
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
                            v = { 18, 8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_sparkle_sprite"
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
                            n = "initialScale",
                            v = { 0.5, 0.5 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.3, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -5, 0 },
                            max = { 5, 5 }
                        } }
                }
            },
            jumpHeartsLeft = {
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
                            v = { -18, 8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_heart_sprite"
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
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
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
                            v = { 0.4, 0.2 }
                        }, {
                            k = "Increment",
                            n = "initialScale"
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.2, 0.6 }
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
            jumpHeartsRight = {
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
                            v = { 18, 8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "jump_heart_sprite"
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
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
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
                            v = { 0.4, 0.2 }
                        }, {
                            k = "Increment",
                            n = "initialScale"
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 1.2, 0.6 }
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
            randomWingSparklesLeft = {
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
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sparkle_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -180, 180 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -32, -32 },
                            max = { -16, 0 }
                        } }
                }
            },
            randomWingSparklesRight = {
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
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "intervalMax",
                            v = 2
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "sparkle_sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -180, 180 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 16, 0 },
                            max = { 32, -32 }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { 0, -32 }
                    }, {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { 0, -32 },
                        flip = { 1, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "item_glow_Sprite",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -32 }
                    }, {
                        t = "SpriteRender",
                        name = "item_glow_Sprite",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -32 },
                        flip = { 1, 0 }
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH",
                        name = "thrusterLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH",
                        name = "sparklesLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP",
                        name = "jumpTrailLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP",
                        name = "jumpSparkleLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "jumpHeartsLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH",
                        name = "thrusterRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH",
                        name = "sparklesRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP",
                        name = "jumpTrailRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMP",
                        name = "jumpSparkleRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPSTART|JUMPDOUBLE",
                        name = "jumpHeartsRight"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "randomWingSparklesLeft"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "randomWingSparklesRight"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "thrusterLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "sparklesLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpTrailLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpSparkleLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpHeartsLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "thrusterRight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "sparklesRight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpTrailRight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpSparkleRight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "jumpHeartsRight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "randomWingSparklesLeft"
                    }, {
                        t = "ParticleSystemOff",
                        name = "randomWingSparklesRight"
                    } }
            }
        }
    },
    ["goldenribbonwings.xml"] = {
        sp = {
            s_bow = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 3
            },
            s_ribbonLeft = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 16
            },
            s_ribbonRight = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 11,
                fy = 16
            },
            s_sparkle = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 1
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_ribbonLeftIdle",
                sprite = "s_ribbonLeft",
                time = 1000,
                loop = true,
                onState = "Action.Idle",
                frames = { { 10, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ribbonRightIdle",
                sprite = "s_ribbonRight",
                time = 1000,
                loop = true,
                onState = "Action.Idle",
                frames = { { 11, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ribbonLeftMove",
                sprite = "s_ribbonLeft",
                time = 600,
                loop = true,
                onState = "Action.Walk|Action.JumpStraight|Action.JumpDiagonal|Action.FallStraight|Action.FallDiagonal",
                frames = { { 17, 16 }, { 12, 16 }, { 13, 16 }, { 12, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ribbonRightFall",
                sprite = "s_ribbonRight",
                time = 600,
                loop = true,
                onState = "Action.FallStraight|Action.FallDiagonal",
                frames = { { 13, 16 }, { 12, 16 }, { 17, 16 }, { 12, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_ribbonRightMove",
                sprite = "s_ribbonRight",
                time = 600,
                loop = true,
                onState = "Action.Walk|Action.JumpStraight|Action.JumpDiagonal",
                frames = { { 14, 16 }, { 15, 16 }, { 16, 16 }, { 15, 16 } }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_idleLeftRot",
                time = 600,
                onState = "Action.Idle",
                var = "belt_rotationLeft",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_walkLeftRot",
                time = 400,
                onState = "Action.Walk",
                var = "belt_rotationLeft",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_fallLeftRotFallStraight",
                time = 1000,
                onState = "Action.FallStraight",
                var = "belt_rotationLeft",
                tVal = { 15, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_fallLeftRotFallDiagonal",
                time = 400,
                onState = "Action.FallDiagonal",
                var = "belt_rotationLeft",
                tVal = { 15, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_jumpLeftRotJumpStraight",
                time = 1000,
                onState = "Action.JumpStraight",
                var = "belt_rotationLeft",
                tVal = { -40, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_jumpLeftRotJumpDiagonal",
                time = 400,
                onState = "Action.JumpDiagonal",
                var = "belt_rotationLeft",
                tVal = { 10, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_idleRightRot",
                time = 600,
                onState = "Action.Idle",
                var = "belt_rotationRight",
                tVal = { 0, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_walkRightRot",
                time = 400,
                onState = "Action.Walk",
                var = "belt_rotationRight",
                tVal = { 40, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_fallRightRotFallStraight",
                time = 1000,
                onState = "Action.FallStraight",
                var = "belt_rotationRight",
                tVal = { -15, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_fallRightRotFallDiagonal",
                time = 400,
                onState = "Action.FallDiagonal",
                var = "belt_rotationRight",
                tVal = { -15, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_jumpRightRotJumpStraight",
                time = 1000,
                onState = "Action.JumpStraight",
                var = "belt_rotationRight",
                tVal = { 40, 0, 0, 1 }
            },
            {
                t = "InterpolationVec4Animation",
                name = "a_jumpRightRotJumpDiagonal",
                time = 400,
                onState = "Action.JumpDiagonal",
                var = "belt_rotationRight",
                tVal = { 40, 0, 0, 1 }
            }
        },
        sm = {
            {
                name = "Action",
                states = { "Idle", "Walk", "JumpStraight", "JumpDiagonal", "FallStraight", "FallDiagonal" },
                tr = {
                    {
                        from = "Walk|FallStraight|FallDiagonal",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE"
                                } }
                        }
                    },
                    {
                        from = "Idle|FallDiagonal|FallStraight",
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
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|FallStraight|JumpDiagonal|FallDiagonal",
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
                                } }
                        }
                    },
                    {
                        from = "Idle|Walk|FallStraight|JumpStraight|FallDiagonal",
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
                                } }
                        }
                    },
                    {
                        from = "Walk|FallDiagonal|JumpStraight|JumpDiagonal|Idle",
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
                                } }
                        }
                    },
                    {
                        from = "Walk|FallStraight|JumpStraight|JumpDiagonal|Idle",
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
                                } }
                        }
                    }
                }
            }
        },
        var = {
            belt_rotationLeft = { 0, 0, 0, 1 },
            belt_rotationRight = { 0, 0, 0, 1 }
        },
        ps = {
            randomWingSparklesLeft = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackpack",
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
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "intervalMax",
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
                            n = "blendingMode",
                            v = "ADDITIVE"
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
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -180, 180 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 0 }, { 0.3, 0.5, 0.5 }, { 0.6, 0.5, 0.5 }, { 1, 0, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -24, -32 },
                            max = { -16, -8 }
                        } }
                }
            },
            randomWingSparklesRight = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderBackpack",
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
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "randomizeInterval",
                            v = true
                        }, {
                            k = "Set",
                            n = "intervalMin",
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "intervalMax",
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
                            n = "blendingMode",
                            v = "ADDITIVE"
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
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Select",
                            n = "initialRotationRate",
                            vals = { -180, 180 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 1 }, { 0.6, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 0 }, { 0.3, 0.5, 0.5 }, { 0.6, 0.5, 0.5 }, { 1, 0, 0 } }
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { 16, -8 },
                            max = { 24, -32 }
                        } }
                }
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_bow",
                        alignL = "LEFT_CENTER",
                        alignR = "RIGHT_CENTER",
                        off = { 0, -17 }
                    }, {
                        t = "SpriteRender",
                        name = "s_bow",
                        alignL = "RIGHT_CENTER",
                        alignR = "LEFT_CENTER",
                        off = { 0, -17 },
                        flip = { 1, 0 }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Rotate",
                                v = "belt_rotationLeft"
                            }, {
                                t = "SpriteRender",
                                name = "s_ribbonLeft",
                                alignL = "UPPER_LEFT",
                                alignR = "UPPER_RIGHT",
                                off = { -2, -15 }
                            } }
                    }, {
                        t = "Group",
                        acts = { {
                                t = "Rotate",
                                v = "belt_rotationRight"
                            }, {
                                t = "Group",
                                onState = "Action.Idle",
                                acts = { {
                                        t = "SpriteRender",
                                        name = "s_ribbonRight",
                                        alignL = "UPPER_RIGHT",
                                        alignR = "UPPER_LEFT",
                                        off = { 2, -15 }
                                    } }
                            }, {
                                t = "Group",
                                onState = "Action.Walk|Action.JumpStraight|Action.JumpDiagonal|Action.FallStraight|Action.FallDiagonal",
                                acts = { {
                                        t = "SpriteRender",
                                        name = "s_ribbonRight",
                                        alignL = "UPPER_RIGHT",
                                        alignR = "UPPER_LEFT",
                                        off = { 2, -15 },
                                        flip = { 1, 0 }
                                    } }
                            } }
                    } }
            }
        }
    },
    ["goldensparklingmallet.xml"] = {
        sp = {
            s_snowflakes = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 1
            },
            s_snowflakesHit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 2
            },
            s_sword = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 7,
                fy = 6
            },
            s_punchCurve = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 0
            },
            s_HitStampParticle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_snowflakes",
                sprite = "s_snowflakes",
                frames = { { 4, 1 }, { 5, 1 }, { 6, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_snowflakesHit",
                sprite = "s_snowflakesHit",
                frames = { { 4, 2 }, { 5, 2 } }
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
    ["goodwitchwand.xml"] = {
        sp = {
            s_wand = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 9
            },
            s_wandGlow = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 9
            },
            s_Sparkles = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 23
            },
            s_wandGodRays = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 13
            },
            s_damageGodRays = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 7
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_wandGodRays",
                sprite = "s_wandGodRays",
                frames = { { 12, 13 }, { 13, 13 }, { 14, 13 }, { 15, 13 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Sparkles",
                sprite = "s_Sparkles",
                time = 400,
                loop = true,
                auto = true,
                frames = { { 28, 23 }, { 29, 23 }, { 30, 23 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_wandGlow",
                sprite = "s_wandGlow",
                time = 3000,
                loop = true,
                onState = "Punch.False",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_wandGlowPunch",
                sprite = "s_wandGlow",
                time = 3000,
                loop = true,
                onState = "Punch.True",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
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
            }, {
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
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            DefaultRenderMannequinHandItem = false,
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = false,
            IgnoreDefaultDamagedTileEffect = true,
            RenderBackArmAfterItem = true
        },
        var = {
            wand_offset = { 6, 2, 0 },
            sparkles_offset_right = { 0, -12, 0 }
        },
        ps = {
            ps_wandSparkles = {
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8.1 },
                            max = { 8, 8.1 }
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
            ps_wandSparklesMove = {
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
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8.1 },
                            max = { 8, 8.1 }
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
                            k = "Random",
                            n = "offset",
                            min = { -8, -8.1 },
                            max = { 8, 8.1 }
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
            ps_wandGodRays = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 15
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
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_wandGodRays"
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
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 0.5, 0.75, 0.75 }, { 1, 0.75, 0.75 } }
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
            ps_wandGodRaysIdle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 15
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.8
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
                    randomSpriteFrame = true,
                    usePlayerFacing = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_wandGodRays"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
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
                            kf = { { 0, 0 }, { 0.25, 0.2 }, { 0.75, 0.2 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 0.5, 0.75, 0.75 }, { 1, 0.75, 0.75 } }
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
            },
            ps_damageGodRays = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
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
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_damageGodRays"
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
                            kf = { { 0, 0.75, 0.75 }, { 0.5, 1.25, 1.25 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                            face = "NORMAL"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            animTime = 700
                        },
                        curves = { {
                                name = "Curve",
                                kf = { { 0, 270 }, { 0.5, 300 }, { 1, 270 } }
                            } }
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
                        t = "Translate",
                        v = "wand_offset"
                    },
                    {
                        t = "Rotate",
                        v = { 90, 0, 0, 1 }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_wand",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        rotPt = { 0, 1 }
                    },
                    {
                        t = "SpriteRender",
                        name = "s_wandGlow",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        rotOff = true,
                        rotPt = { 0, 1 }
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsZombified",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                } }
                        }
                    },
                    {
                        t = "Group",
                        acts = { {
                                t = "Translate",
                                v = "sparkles_offset_right"
                            }, {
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
                                t = "ParticleSystemUpdate",
                                name = "ps_wandSparkles"
                            }, {
                                t = "ParticleSystemRender",
                                onState = "Motion.Idle",
                                name = "ps_wandSparkles"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_wandSparklesMove"
                            }, {
                                t = "ParticleSystemRender",
                                onState = "Motion.Move",
                                name = "ps_wandSparklesMove"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Punch.True",
                                name = "ps_wandGodRays"
                            }, {
                                t = "ParticleSystemUpdate",
                                name = "ps_wandGodRaysIdle"
                            }, {
                                t = "ParticleSystemRender",
                                name = "ps_wandGodRaysIdle"
                            }, {
                                t = "ParticleSystemUpdate",
                                onState = "Punch.True",
                                name = "ps_wandSparklesPunchTarget"
                            } }
                    }
                }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_damageGodRays"
                    } }
            }
        }
    },
    ["grandminimuscrown.xml"] = {
        sp = {
            item_Sprite = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 7
            }
        },
        rr = {
            RenderHat = {
                acts = { {
                        t = "SpriteRender",
                        name = "item_Sprite",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { -13, -13 }
                    } }
            }
        }
    },
    ["grandminimusmagic.xml"] = {
        sp = {
            s_frontArm = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 6
            },
            s_backArm = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 6
            },
            s_robe = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 6
            },
            s_punchGodRays = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 1
            },
            s_damageGodRays = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 1
            },
            s_punchSparkles = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 17
            },
            s_transform = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 15
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_robe",
                sprite = "s_robe",
                time = 200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 30, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_robePunch",
                sprite = "s_robe",
                time = 200,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 30, 6 }, { 31, 6 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchGodRays",
                sprite = "s_punchGodRays",
                frames = { { 10, 1 }, { 11, 1 }, { 12, 1 }, { 13, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchSparkles",
                sprite = "s_punchSparkles",
                time = 850,
                frames = { { 2, 17 }, { 0, 17 }, { 1, 17 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_idle",
                sprite = "s_transform",
                time = 1600,
                loop = true,
                onState = "Transform.Idle",
                frames = { { 0, 15 }, { 1, 15 }, { 2, 15 }, { 3, 15 }, { 4, 15 }, { 5, 15 }, { 6, 15 }, { 7, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_walk",
                sprite = "s_transform",
                time = 500,
                loop = true,
                onState = "Transform.Walk",
                frames = { { 8, 15 }, { 9, 15 }, { 10, 15 }, { 11, 15 }, { 12, 15 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_transform",
                time = 400,
                loop = true,
                onState = "Transform.Jump",
                frames = { { 9, 14 }, { 10, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_transform",
                time = 400,
                loop = true,
                onState = "Transform.Fall",
                frames = { { 11, 14 }, { 12, 14 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_transform",
                time = 200,
                loop = true,
                onState = "Transform.Punch",
                frames = { { 13, 14 }, { 14, 14 } }
            }
        },
        sm = {
            {
                name = "Motion",
                states = { "Idle", "Punch" },
                tr = { {
                        from = "Punch",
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
                        from = "Idle",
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
                name = "Transform",
                states = { "Idle", "Walk", "Jump", "Fall", "Punch" },
                tr = {
                    {
                        from = "Walk|Fall|Punch|Jump",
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
                        from = "Idle|Fall|Punch|Jump",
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
                        from = "Idle|Walk|Fall|Punch",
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
                        from = "Jump|Idle|Walk|Punch",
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
                        from = "Idle|Walk|Jump|Fall",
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
            },
            {
                name = "IsTransformed",
                states = { "No", "Yes" },
                tr = { {
                        from = "No",
                        to = "Yes",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        from = "Yes",
                        to = "No",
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
            IgnoreDefaultDamagedTileEffect = true,
            RenderBackArmInfected = false,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = true,
            IncludeAllActions = true,
            DefaultRenderMannequinHandItem = false
        },
        var = {
            frontArmRotation = { 0, 0, 0, 1 },
            backArmRotation = { 0, 0, 0, 1 }
        },
        ps = {
            ps_punchGodRays = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Punch",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 15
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
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -44 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchGodRays"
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
                            kf = { { 0, 0 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.5, 0.5 }, { 0.5, 0.75, 0.75 }, { 1, 0.75, 0.75 } }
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
            ps_punchSparkles = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Punch",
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
                            n = "offset",
                            v = { 0, -44 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchSparkles"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -16 },
                            max = { 16, 16 }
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
            ps_sparklesPunchTarget = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Punch",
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
                            v = "s_punchSparkles"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -8, -8.1 },
                            max = { 8, 8.1 }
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
            ps_damageGodRays = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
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
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_damageGodRays"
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
                            kf = { { 0, 0.75, 0.75 }, { 0.5, 1.25, 1.25 }, { 1, 1.25, 1.25 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                        name = "s_backArm",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -3, -6 },
                        rotPt = { 0, 0 }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_frontArm",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -1, -1 },
                        rotPt = { 0, 0 }
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_robe",
                        align = "DOWN_CENTER",
                        useFixRot = true,
                        fixRot = 0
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
                                }, {
                                    t = "IsItemTransformed",
                                    v = true
                                } }
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "Emotion",
                        sets = {
                            emotion = "SURPRISED"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 220
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 150
                        }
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
    ["greatpinkjawbreakers.xml"] = {
        sp = {
            Sprite26 = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 29
            },
            s_muzzle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 2
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 3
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
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            IncludeAllActions = true
        },
        var = {
            ["punch.flipY"] = false
        },
        ps = {
            MuzzleFlash1 = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                renderStage = "RenderBackHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 25 }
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
                            v = "s_muzzle"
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
                            kf = { { 0, 1 }, { 1, 0 } }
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
            Punch1 = {
                updateStage = "RenderBackHandItem",
                updateState = "Action.Punch",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 4 }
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
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "flipY",
                            src = "punch.flipY"
                        } }
                }
            },
            MuzzleFlash2 = {
                updateStage = "RenderHandItem",
                updateState = "Action.Punch",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 25 }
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
                            v = "s_muzzle"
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
                            kf = { { 0, 1 }, { 1, 0 } }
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
            Punch2 = {
                updateStage = "RenderHandItem",
                updateState = "Action.Punch",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 4 }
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
                            k = "VectorTo",
                            n = "initialVelocity",
                            source = "targetPos",
                            duration = "lifeTime",
                            x = 1,
                            offset = "targetPosOffset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "flipY",
                            src = "punch.flipY"
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "Sprite26",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = true
                    } }
            },
            RenderFrontArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Action.Punch",
                        type = "PositionSinPulse",
                        sets = {
                            period = 200,
                            scale = -2,
                            clamp = true
                        }
                    } }
            },
            RenderBackArm = {
                acts = { {
                        t = "ContextUpdate",
                        onState = "Action.Punch",
                        type = "PositionSinPulse",
                        sets = {
                            period = -200,
                            scale = -2,
                            clamp = true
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
                        t = "Translate",
                        v = { -2, -5, 0 }
                    }, {
                        t = "Group",
                        onState = "Action.Punch",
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
                                name = "Sprite26",
                                align = "UPPER_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            } }
                    }, {
                        t = "Group",
                        onState = "Action.None",
                        acts = { {
                                t = "SpriteRender",
                                name = "Sprite26",
                                align = "UPPER_CENTER",
                                blend = "PREMULTIPLIED_ALPHA",
                                shadow = true
                            } }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "punch.flipY",
                        rhs = "false",
                        op = "Set"
                    }, {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsFacingLeft",
                                    v = false
                                } }
                        }
                    }, {
                        t = "ArithmethicOperation",
                        lhs = "punch.flipY",
                        rhs = "true",
                        op = "Set"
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
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            pointTowardsPunchTarget = true
                        }
                    } }
            }
        }
    },
    ["growcakesuit.xml"] = {
        sp = {
            s_shirt = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 23
            },
            s_chunksTrail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 29
            },
            s_groundTrail = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 30
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_shirt",
                sprite = "s_shirt",
                time = 1000,
                loop = true,
                auto = true,
                frames = { { 14, 23 }, { 15, 23 }, { 16, 23 }, { 17, 23 } }
            }, {
                t = "SpriteAnimation",
                name = "a_groundTrail",
                sprite = "s_groundTrail",
                frames = { { 12, 30 }, { 13, 30 }, { 14, 30 } }
            } },
        sm = { {
                name = "sm_moveTrail",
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
            }, {
                name = "sm_groundTrail",
                states = { "Idle", "Move" },
                tr = { {
                        from = "Idle",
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
                                }, {
                                    t = "IsVariableBool",
                                    v = false,
                                    n = "onGround"
                                } }
                        }
                    } }
            } },
        opt = {
            PlayDefaultPunchAudio = true
        },
        ps = {
            ps_cakeChunks = {
                updateStage = "AddClothingParticles",
                updateState = "sm_moveTrail.Move",
                renderStage = "RenderShirt",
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
                            n = "checkParticleNumToEmit",
                            v = true
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -16, -14 },
                            max = { -16, -6 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.2
                        } }
                },
                pt = {
                    usePlayerFacing = true,
                    velocityRelativeToPlayerSpeed = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_chunksTrail"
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
                            v = { 1, 1 }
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
            ps_groundTrail = {
                updateStage = "AddClothingParticles",
                updateState = "sm_groundTrail.Move",
                renderStage = "RenderShirt",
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
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.1
                        }, {
                            k = "Set",
                            n = "useCharacterPos",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -32, 0 }
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_groundTrail"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.2 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.25
                        } }
                }
            }
        },
        rr = {
            RenderShirt = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_shirt",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -16 }
                    } }
            }
        }
    },
    ["growchbod.xml"] = {
        sp = {
            s_frontArm = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 25
            },
            s_backArm = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 25
            },
            s_landingParticleFront = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 28,
                fy = 29
            },
            s_landingParticleBack = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 29
            },
            s_punchSlash = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 30
            },
            s_hitFlash = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 30
            }
        },
        an = {
            {
                t = "SpriteCurveAnimation",
                name = "backArmPunchScaled",
                sprite = "s_backArm",
                time = 100,
                loop = true,
                onState = "Motion.Punch",
                curves = { {
                        name = "scale",
                        kf = { { 0, 1.5, 1.5 }, { 1, 1.5, 1.5 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "backArmPunchScaledIdle",
                sprite = "s_backArm",
                time = 100,
                loop = true,
                onState = "Motion.Idle|Motion.Dance",
                curves = { {
                        name = "scale",
                        kf = { { 0, 1, 1 }, { 1, 1, 1 } }
                    } }
            },
            {
                t = "CurveAnimationVec4",
                name = "backArmRotDance",
                time = 500,
                loop = true,
                onState = "Motion.Dance",
                curves = { {
                        name = "backArmRotation",
                        kf = { { 0, 30, 0, 0, 1 }, { 0.5, -30, 0, 0, 1 }, { 1, 30, 0, 0, 1 } }
                    } }
            },
            {
                t = "CurveAnimationVec4",
                name = "frontArmRotDance",
                time = 500,
                loop = true,
                onState = "Motion.Dance",
                curves = { {
                        name = "frontArmRotation",
                        kf = { { 0, 30, 0, 0, 1 }, { 0.5, -30, 0, 0, 1 }, { 1, 30, 0, 0, 1 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_landingParticlesFront",
                sprite = "s_landingParticleFront",
                time = 200,
                loop = true,
                auto = true,
                frames = { { 28, 29 }, { 29, 29 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_landingParticlesBack",
                sprite = "s_landingParticleBack",
                time = 200,
                loop = true,
                auto = true,
                frames = { { 30, 29 }, { 31, 29 } }
            }
        },
        sm = { {
                name = "Motion",
                states = { "Idle", "Dance", "Punch" },
                tr = { {
                        from = "Dance|Punch",
                        to = "Idle",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsDancing",
                                    v = false
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Idle|Punch",
                        to = "Dance",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsDancing",
                                    v = true
                                }, {
                                    t = "IsAction",
                                    v = "PUNCH",
                                    op = "NotEqual"
                                } }
                        }
                    }, {
                        from = "Idle|Dance",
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
                name = "LandingParticle",
                states = { "OnGround", "InAir", "AirToGround" },
                tr = { {
                        from = "AirToGround",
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
                    }, {
                        from = "InAir",
                        to = "AirToGround",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    } }
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            IncludeAllActions = true,
            IgnoreDefaultDamagedTileEffect = true,
            RenderBackArmInfected = false,
            RenderBackArmBuild = true,
            DefaultRenderMannequinHandItem = false
        },
        var = {
            frontArmRotation = { 0, 0, 0, 1 },
            backArmRotation = { 0, 0, 0, 1 }
        },
        ps = {
            ps_landingParticlesRightFront = {
                updateStage = "AddClothingParticles",
                updateState = "LandingParticle.AirToGround",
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
                            n = "checkParticleNumToEmit",
                            v = true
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
                            v = { 0, 5 }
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
                            v = "s_landingParticleFront"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 25, 0 },
                            max = { 50, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 18, 0 }
                        } }
                }
            },
            ps_landingParticlesLeftFront = {
                updateStage = "AddClothingParticles",
                updateState = "LandingParticle.AirToGround",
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
                            n = "checkParticleNumToEmit",
                            v = true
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
                            v = { 0, 5 }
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
                            v = "s_landingParticleFront"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -25, 0 },
                            max = { -50, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -18, 0 }
                        } }
                }
            },
            ps_landingParticlesRightBack = {
                updateStage = "AddClothingParticles",
                updateState = "LandingParticle.AirToGround",
                renderStage = "RenderBehind",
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
                            n = "checkParticleNumToEmit",
                            v = true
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
                            v = { 0, 6 }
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
                            v = "s_landingParticleBack"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 20, 0 },
                            max = { 30, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 18, 0 }
                        } }
                }
            },
            ps_landingParticlesLeftBack = {
                updateStage = "AddClothingParticles",
                updateState = "LandingParticle.AirToGround",
                renderStage = "RenderBehind",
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
                            n = "checkParticleNumToEmit",
                            v = true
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
                            n = "offsetFacing",
                            v = false
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, 6 }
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
                            v = "s_landingParticleBack"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "DOWN_CENTER"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Set",
                            n = "flipX",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { -18, 0 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, 0 },
                            max = { -30, 0 }
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        } }
                }
            },
            ps_punchSlash = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Punch",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 10, -12 }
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
                            v = 10
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_punchSlash"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0, 0 }, { 0.1, 0, 0 }, { 0.1, 0.5, 0.5 }, { 1, 1.5, 1.5 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.15 }, { 0.5, 0.15 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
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
                        } }
                }
            },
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
                            kf = { { 0, 1, 1 }, { 1, 1.3, 1.3 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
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
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsDancing",
                                    v = true
                                }, {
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
                        name = "s_backArm",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -2, -7 },
                        rotPt = { 0, 0 }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsDancing",
                                    v = true
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_frontArm",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 0, -2 },
                        rotPt = { 0, 0 }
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
                            armAngle = 1200,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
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
            RenderInFront = {
                acts = {
                    {
                        t = "ParticleSystemRender",
                        name = "ps_landingParticlesLeftFront"
                    },
                    {
                        t = "ParticleSystemRender",
                        name = "ps_landingParticlesRightFront"
                    },
                    {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsDancing",
                                    v = false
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
                                    t = "IsSleepingOnaBed",
                                    v = true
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
                                t = "Group",
                                acts = { {
                                        t = "Rotate",
                                        v = "frontArmRotation"
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_frontArm",
                                        align = "UPPER_CENTER",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        rotOff = true,
                                        off = { -8, -16 },
                                        rotPt = { -8, -14 }
                                    } }
                            }, {
                                t = "Group",
                                onState = "Motion.Dance",
                                acts = { {
                                        t = "Rotate",
                                        v = "backArmRotation"
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_backArm",
                                        align = "UPPER_CENTER",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        rotOff = true,
                                        off = { 8, -16 },
                                        flip = { 1, 0 },
                                        rotPt = { 8, -14 }
                                    } }
                            } }
                    },
                    {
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
                                t = "Group",
                                acts = { {
                                        t = "Rotate",
                                        v = "frontArmRotation"
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_frontArm",
                                        align = "UPPER_CENTER",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        rotOff = true,
                                        off = { -8, -16 },
                                        rotPt = { 8, -14 }
                                    } }
                            }, {
                                t = "Group",
                                onState = "Motion.Dance",
                                acts = { {
                                        t = "Rotate",
                                        v = "backArmRotation"
                                    }, {
                                        t = "SpriteRender",
                                        name = "s_backArm",
                                        align = "UPPER_CENTER",
                                        blend = "PREMULTIPLIED_ALPHA",
                                        rotOff = true,
                                        off = { 8, -16 },
                                        flip = { 1, 0 },
                                        rotPt = { -8, -14 }
                                    } }
                            } }
                    }
                }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    } }
            }
        }
    },
    ["growmojislittlepartner.xml"] = {
        sp = {
            s_umbrella = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 0
            },
            s_pet = {
                s = "p_little_partern.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_non_jump",
                sprite = "s_umbrella",
                time = 100,
                onState = "Player.OnGround",
                frames = { { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_umbrella",
                time = 100,
                onState = "Player.InAir",
                frames = { { 4, 0 } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_rotate_jump_right",
                sprite = "s_umbrella",
                loop = true,
                onState = "Player.InAir",
                facing = "RIGHT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 140 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_rotate_jump_left",
                sprite = "s_umbrella",
                loop = true,
                onState = "Player.InAir",
                facing = "LEFT",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 220 } }
                    } }
            },
            {
                t = "SpriteCurveAnimation",
                name = "a_rotate_on_ground",
                sprite = "s_umbrella",
                loop = true,
                onState = "Player.OnGround",
                curves = { {
                        name = "rotation",
                        kf = { { 0, 0 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Attack",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.Punch",
                frames = { { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.Down",
                frames = { { 2, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.None",
                frames = { { 0, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Idle_anim",
                sprite = "s_pet",
                time = 1000,
                loop = false,
                onState = "Pet.NoneAnimated",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 4, 0 }, { 3, 0 }, { 2, 0 }, { 1, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Pet.Up",
                frames = { { 1, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_pet",
                time = 300,
                loop = true,
                onState = "Pet.Horizontal",
                frames = { { 6, 0 }, { 7, 0 }, { 0, 1 } }
            }
        },
        sm = {
            {
                name = "Pet",
                states = { "None", "NoneAnimated", "Up", "Down", "Horizontal", "Punch" },
                tr = {
                    {
                        from = "Punch|Up|Down|Horizontal|NoneAnimated",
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
                                    t = "IsAnimationFinished",
                                    v = "a_Idle_anim"
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "None",
                        to = "NoneAnimated",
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
                                    t = "CheckRandomRangeNumber",
                                    v = 0,
                                    EndNumber = 100
                                } }
                        }
                    },
                    {
                        from = "Punch|None|Down|Horizontal|NoneAnimated",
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
                        from = "Punch|None|Up|Horizontal|NoneAnimated",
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
                        from = "Punch|None|Down|Up|NoneAnimated",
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
                                }, {
                                    t = "IsVariableBool",
                                    v = true,
                                    n = "onGround"
                                } }
                        }
                    },
                    {
                        from = "None|Up|Down|Horizontal|NoneAnimated",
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
                name = "Player",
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
            }
        },
        opt = {
            IgnorePunchTypeCheck = true,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInfected = true,
            RenderFrontArmInTheFront = true,
            NeedRenderPet = true,
            UsePetForceFaceTime = false,
            PetOffsetDuplication = { -32, 0 }
        },
        rr = {
            Update = {
                acts = { {
                        t = "AvatarTransform",
                        onState = "Player.InAir",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = -140
                        }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Player.OnGround",
                        name = "s_umbrella",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 8, 8 }
                    }, {
                        t = "SpriteRender",
                        onState = "Player.InAir",
                        name = "s_umbrella",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 5, 16 }
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pet",
                        align = "DOWN_CENTER",
                        off = { -16, 0 }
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
                    } }
            }
        }
    },
    ["growtronicglider.xml"] = {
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
                fy = 12
            },
            s_missile = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 12
            },
            s_muzzle = {
                s = "particles_large13.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 2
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
                frames = { { 5, 18 }, { 6, 18 }, { 7, 18 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glider_right",
                sprite = "s_glider_right",
                time = 300,
                loop = true,
                onState = "Action.None",
                frames = { { 5, 19 }, { 6, 19 }, { 7, 19 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glider_left_punch",
                sprite = "s_glider_left",
                time = 300,
                loop = true,
                onState = "Action.Punch",
                frames = { { 8, 18 }, { 9, 18 }, { 10, 18 } }
            }, {
                t = "SpriteAnimation",
                name = "a_glider_right_punch",
                sprite = "s_glider_right",
                time = 300,
                loop = true,
                onState = "Action.Punch",
                frames = { { 8, 19 }, { 9, 19 }, { 10, 19 } }
            }, {
                t = "SpriteAnimation",
                name = "a_hit",
                sprite = "s_hit",
                time = 800,
                frames = { { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 6, 2 }, { 7, 2 }, { 8, 2 } }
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
    }
};