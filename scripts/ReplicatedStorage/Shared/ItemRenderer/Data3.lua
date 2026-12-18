-- Decompiled with Potassium's decompiler.

return {
    ["customhanditem13.xml"] = {
        sp = {
            scythe = {
                s = "firefly_particles_large.png",
                w = 64,
                h = 64,
                fx = 3,
                fy = 2
            },
            punch_effect = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 14
            },
            ances = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 12
            },
            hitspark_sprite = {
                s = "particles.png",
                w = 32,
                h = 32
            },
            trail_sprite = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "sword_slash_frames",
                sprite = "punch_effect",
                auto = false,
                frames = { { 10, 14 }, { 9, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "HitSpark_Anim",
                sprite = "hitspark_sprite",
                time = 200,
                loop = false,
                auto = false,
                frames = { { 7, 5 }, { 8, 5 }, { 9, 5 } }
            }, {
                t = "SpriteAnimation",
                name = "trail_anim",
                sprite = "trail_sprite",
                time = 1200,
                auto = true,
                frames = { { 3, 0 }, { 4, 0 } }
            } },
        opt = {
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderBackArmBuild = false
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
                            v = "punch_effect"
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
                            kf = { { 1.5, 1.5, 1.5 }, { 3, 3, 3 } }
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
            extra_left = {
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
                            n = "offset",
                            min = { 9, 0 },
                            max = { 16, 0 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "ances"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.7, 0, 0.7 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                            v = { 0.25, 0.25 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.25, 0.25 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, -42 },
                            max = { 20, -30 }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = 91,
                            max = 340
                        } }
                }
            },
            extra_right = {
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
                            n = "offset",
                            min = { -16, 0 },
                            max = { -9, 0 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "ances"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.7, 0, 0.7 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                            v = { 0.25, 0.25 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.25, 0.25 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -20, -42 },
                            max = { 20, -30 }
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 0
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = 91,
                            max = 340
                        } }
                }
            },
            ances_left = {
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
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 9, 0 },
                            max = { 16, 0 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "ances"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.7, 0, 0.7 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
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
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.45, 0.2 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0, 0.55 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -16 },
                            max = { 0, -14 }
                        } }
                }
            },
            ances_right = {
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
                            v = 3
                        } }
                },
                pt = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -16, 0 },
                            max = { -9, 0 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "ances"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initalRGB",
                            v = { 0.7, 0, 0.7 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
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
                            n = "interpolateAlpha",
                            v = true
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.45, 0.2 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0, 0.55 }
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -16 },
                            max = { 0, -14 }
                        } }
                }
            },
            ps_hitspark = {
                secondary = "trail_hitspark",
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
                            v = "hitspark_sprite"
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
                            min = { 0.1, 0.1 },
                            max = { 0.4, 0.4 }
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
            trail_hitspark = {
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
                            v = "trail_sprite"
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
                            n = "initalRGB",
                            v = { 0.7, 0, 0.7 }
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
            }
        },
        rr = {
            RenderBackHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "scythe",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 15, 7 },
                        flip = { 0, 1 },
                        rotPt = { 0, 1 }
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
                        onAction = "PUNCH",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "IDLE|FALL|WALK|JUMP",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 190
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "PUNCH",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = 1200,
                            isAdditive = true,
                            pointTowardsPunchTarget = false
                        }
                    }, {
                        t = "AvatarTransform",
                        onAction = "PUNCH",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 0
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "puncheffect"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitspark"
                    } }
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH|JUMP",
                        name = "ances_left"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH|JUMP",
                        name = "ances_right"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH|JUMP",
                        name = "extra_left"
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|FALL|WALK|PUNCH|JUMP",
                        name = "extra_right"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "puncheffect"
                    } }
            }
        },
        ts = {
            s = "particles9.png",
            FrameCount = 4,
            EndFrame = { 7, 27 }
        }
    },
    ["customhanditem2.xml"] = {
        sp = {
            sword_sprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32
            },
            sword_slash_Sprite = {
                s = "particles10.png",
                w = 32,
                h = 32
            },
            hit_Sprite = {
                s = "particles9.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "Sword",
                sprite = "sword_sprite",
                time = 500,
                loop = true,
                onState = "playerState.Idle|playerState.SpiritGuide|playerState.Move|playerState.SpiritGuide|playerState.Move|playerState.Jump|playerState.Fall|playerState.DoubleJump",
                frames = { { 5, 4 }, { 6, 4 }, { 7, 4 }, { 8, 4 }, { 9, 4 }, { 10, 4 } }
            }, {
                t = "SpriteAnimation",
                name = "sword_slash_frames",
                sprite = "sword_slash_Sprite",
                auto = false,
                frames = { { 0, 25 }, { 1, 25 } }
            }, {
                t = "SpriteAnimation",
                name = "sword_hit_frames",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 15, 2 }, { 16, 2 }, { 17, 2 }, { 18, 2 } }
            } },
        sm = {
            {
                name = "playerState",
                states = { "Idle", "Move", "Fall", "Jump", "DoubleJump", "SpiritGuide" },
                tr = {
                    {
                        from = "SpiritGuide|Jump|Fall|Move|DoubleJump",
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
                    },
                    {
                        from = "SpiritGuide|Jump|Fall|Idle|DoubleJump",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    op = "NotEqual",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsAction",
                                    v = "WALK"
                                } }
                        }
                    },
                    {
                        from = "Move|Jump|Fall|Idle|DoubleJump",
                        to = "SpiritGuide",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "SpiritGuide|Fall|Move|Idle",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    op = "NotEqual",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall",
                        to = "DoubleJump",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    },
                    {
                        from = "DoubleJump|SpiritGuide|Jump|Idle|Move",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.01,
                                    n = "speed.y",
                                    op = "Greater",
                                    abs = false
                                }, {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            HideParticlesOnTransform = false,
            IgnoreDefaultDestroyedTileEffect = true,
            PunchSoundOverride = "HAND"
        },
        ps = {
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
                            v = 4
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 2
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "hit_Sprite"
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
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 15
                        }, {
                            k = "Set",
                            n = "finalRotationRate",
                            v = 5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = { 0.2, 0.2 },
                            max = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 30,
                            aMax = 330,
                            rMin = 13.5,
                            rMax = 150,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "posOffset",
                            min = { 0, 0 },
                            max = { 16, 16 }
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                val = "1.23,7.3",
                acts = { {
                        t = "SpriteRender",
                        name = "sword_sprite"
                    } }
            },
            RenderInFront = {
                acts = { {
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
                        name = "hit_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "slash_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    } }
            }
        }
    },
    ["customhanditem3.xml"] = {
        sp = {
            hit_Sprite = {
                s = "firefly_particle.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 1
            },
            sword_slash_Sprite = {
                s = "firefly_particle.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 0
            },
            sword_sprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32,
                fx = 5,
                fy = 3
            },
            sword_sprite_idle = {
                s = "firefly_particles_large.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "sword_rotation_anim",
                sprite = "sword_sprite",
                time = 500,
                loop = true,
                onState = "playerState.Punch",
                facing = "RIGHT",
                curves = {}
            }, {
                t = "SpriteCurveAnimation",
                name = "sword_rotation_anim_left",
                sprite = "sword_sprite",
                time = 500,
                loop = true,
                onState = "playerState.Punch",
                facing = "LEFT",
                curves = {}
            }, {
                t = "SpriteAnimation",
                name = "punch_anim",
                sprite = "sword_slash_Sprite",
                time = 50,
                auto = false,
                onState = "playerState.Punch",
                frames = { { 3, 0 } }
            } },
        sm = { {
                name = "playerState",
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
            } },
        opt = {
            DefaultRenderMannequinHandItem = false,
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            PunchSoundOverride = "HAND",
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true
        },
        ps = {
            hit_particle = {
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
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 6,
                            max = 8
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "hit_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "finalRotationRate",
                            v = 5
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
                            k = "Random",
                            n = "finalScale",
                            min = { 0.2, 0.2 },
                            max = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 50,
                            rMax = 80,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "posOffset",
                            min = { 0, 0 },
                            max = { 16, 16 }
                        } }
                }
            },
            slash_particle = {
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
                            n = "interpolateScale",
                            v = true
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
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hit_particle"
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
                        t = "AvatarTransform",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armAngle = 1200,
                            armName = "arm2Angle",
                            isAdditive = true,
                            pointTowardsPunchTarget = false
                        }
                    } }
            },
            RenderBackArm = {
                val = "playerCenter",
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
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
                        t = "SpriteRender",
                        onState = "playerState.Idle|playerState.ZombiePunch",
                        name = "sword_sprite_idle",
                        useFixRot = true,
                        fixRot = 0,
                        off = { 0, 5 }
                    } }
            },
            RenderHandItem = {
                val = "1.23,7.3",
                acts = { {
                        t = "SpriteRender",
                        onState = "playerState.Punch",
                        name = "sword_sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "slash_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    } }
            }
        }
    },
    ["customhanditem4.xml"] = {
        sp = {
            axe_handle_sprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32,
                fx = 7,
                fy = 2
            },
            axe_sprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32,
                fx = 8,
                fy = 2
            },
            axe_slash_sprite = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 29,
                fy = 19
            }
        },
        sm = { {
                name = "playerState",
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
            } },
        opt = {
            DefaultRenderMannequinHandItem = false,
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = false,
            IgnoreDefaultDestroyedTileEffect = false,
            PunchSoundOverride = "HAND",
            PlayDefaultPunchAudio = false,
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true
        },
        ps = {
            slash_particle = {
                updateStage = "OnPunchStart",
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
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 1
                        }, {
                            k = "Set",
                            n = "useTargetTileColorForTint",
                            v = true
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "axe_slash_sprite"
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
                            n = "interpolateScale",
                            v = true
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
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "BACKPACK"
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "BACKPACK"
                        }
                    }, {
                        t = "SpriteRender",
                        name = "axe_handle_sprite",
                        align = "CENTER",
                        rotOff = true,
                        off = { 0, 8 }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "BACKPACK",
                            seedBG = true
                        }
                    }, {
                        t = "ContextUpdate",
                        type = "SetTintFromSlot",
                        sets = {
                            slot = "BACKPACK",
                            seedFG = true
                        }
                    }, {
                        t = "SpriteRender",
                        name = "axe_sprite",
                        align = "CENTER",
                        rotOff = true,
                        off = { 0, 8 }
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
            }
        }
    },
    ["customhanditem5.xml"] = {
        sp = {
            sword_sprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32,
                fx = 3,
                fy = 1
            },
            sword_slash_Sprite = {
                s = "particles2.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 1
            },
            hit_Sprite = {
                s = "particles4.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 15
            },
            spark_sprite = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 2
            },
            customskin = {
                s = "player_head_skiny.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "sword_hit_frames",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 3, 15 }, { 4, 15 }, { 5, 15 } }
            } },
        sm = { {
                name = "playerState",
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
            } },
        opt = {
            DefaultRenderMannequinHandItem = false,
            HideParticlesOnTransform = false,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            PunchSoundOverride = "HAND",
            ["Head.Sprite"] = "customskin",
            RenderFrontArmInfected = true,
            RenderBackArmInfected = true
        },
        ps = {
            slash_particle_1 = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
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
                            v = "sword_slash_Sprite"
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
                            v = { 1.25, 1.25 }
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
            slash_particle_2 = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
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
                            v = "sword_slash_Sprite"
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
                            v = { 1.25, 1.25 }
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
                            k = "Random",
                            n = "particlesPerEmission",
                            min = 6,
                            max = 8
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "hit_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "finalRotationRate",
                            v = 5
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
                            v = { 1.5, 1.5 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = { 0.2, 0.2 },
                            max = { 1.5, 1.5 }
                        }, {
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 360,
                            rMin = 50,
                            rMax = 80,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "posOffset",
                            min = { 0, 0 },
                            max = { 16, 16 }
                        } }
                }
            },
            handParticle = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { 3, 7 },
                            max = { 28, 7 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.07,
                            max = 0.14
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
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "spark_sprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -2 },
                            max = { 4, 2 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.35,
                            max = 0.75
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -30 },
                            max = { 0, -20 }
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                val = "1.23,7.3",
                acts = { {
                        t = "SpriteRender",
                        name = "sword_sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true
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
                        name = "sword_sprite",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -3, 4 },
                        rotPt = { 0, 1 }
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
                            armAngle = 1080,
                            isAdditive = true
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 880,
                            isAdditive = true
                        }
                    } }
            }
        }
    },
    ["customhanditem7.xml"] = {
        sp = {
            sword_sprite = {
                s = "firefly_longhand.png",
                w = 64,
                h = 32,
                fx = 2,
                fy = 1
            },
            sword_slash_Sprite = {
                s = "particles4.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 15
            },
            s_snowflakes = {
                s = "particles.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 13
            },
            hit_Sprite = {
                s = "particles9.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "sword_hit_frames",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 18, 7 }, { 19, 7 }, { 20, 7 } }
            } },
        sm = {
            {
                name = "playerState",
                states = { "Idle", "Move", "Fall", "Jump", "DoubleJump", "SpiritGuide" },
                tr = {
                    {
                        from = "SpiritGuide|Jump|Fall|Move|DoubleJump",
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
                    },
                    {
                        from = "SpiritGuide|Jump|Fall|Idle|DoubleJump",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    op = "NotEqual",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsAction",
                                    v = "WALK"
                                } }
                        }
                    },
                    {
                        from = "Move|Jump|Fall|Idle|DoubleJump",
                        to = "SpiritGuide",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "SpiritGuide|Fall|Move|Idle",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    op = "NotEqual",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall",
                        to = "DoubleJump",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    },
                    {
                        from = "DoubleJump|SpiritGuide|Jump|Idle|Move",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.01,
                                    n = "speed.y",
                                    op = "Greater",
                                    abs = false
                                }, {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            HideParticlesOnTransform = false,
            IgnoreDefaultDestroyedTileEffect = true,
            IgnoreDefaultDamagedTileEffect = true,
            PunchSoundOverride = "HAND"
        },
        ps = {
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
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 360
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
                            v = 4
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 2
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "hit_Sprite"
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
                            n = "gravityVector",
                            v = { 0, 100 }
                        }, {
                            k = "Set",
                            n = "initialRotationRate",
                            v = 15
                        }, {
                            k = "Set",
                            n = "finalRotationRate",
                            v = 5
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = { 0.2, 0.2 },
                            max = { 0.5, 0.5 }
                        }, {
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 30,
                            aMax = 330,
                            rMin = 13.5,
                            rMax = 150,
                            useFacing = false
                        }, {
                            k = "Random",
                            n = "posOffset",
                            min = { 0, 0 },
                            max = { 16, 16 }
                        } }
                }
            },
            ps_frontHandSnow = {
                updateStage = "AddClothingParticles",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 30, 7 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.07,
                            max = 0.14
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
                            v = "s_snowflakes"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -2 },
                            max = { 4, 2 }
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "inSpecificOrder",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0.8 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.35,
                            max = 0.75
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { 0, -30 },
                            max = { 0, -20 }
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
                val = "1.23,7.3",
                acts = { {
                        t = "SpriteRender",
                        name = "sword_sprite"
                    } }
            },
            RenderInFront = {
                acts = { {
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
                        name = "hit_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "slash_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    } }
            }
        },
        ts = {
            s = "particles9.png",
            FrameCount = 4,
            EndFrame = { 5, 21 }
        }
    },
    ["customwings1.xml"] = {
        sp = {
            right_wings_sprite = {
                s = "jeruk.png",
                w = 64,
                h = 64
            },
            left_wings_sprite = {
                s = "jeruk.png",
                w = 64,
                h = 64
            },
            s_Sparkle = {
                s = "particles2.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 11
            },
            double_jump_particle_Sprite = {
                s = "particles2.png",
                w = 32,
                h = 32
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "right_wings_Idle",
                sprite = "right_wings_sprite",
                time = 100,
                loop = true,
                onState = "playerState.Idle|playerState.SpiritGuide|playerState.Move",
                frames = { { 0, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "right_wings_Fall",
                sprite = "right_wings_sprite",
                time = 100,
                loop = true,
                onState = "playerState.Fall|playerState.DoubleJump",
                frames = { { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "right_wings_Jump",
                sprite = "right_wings_sprite",
                time = 200,
                loop = true,
                onState = "playerState.Jump",
                frames = { { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "left_wings_Idle",
                sprite = "left_wings_sprite",
                time = 100,
                loop = true,
                onState = "playerState.Idle|playerState.SpiritGuide|playerState.Move",
                frames = { { 0, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "left_wings_Fall",
                sprite = "left_wings_sprite",
                time = 100,
                loop = true,
                onState = "playerState.Fall|playerState.DoubleJump",
                frames = { { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "left_wings_Jump",
                sprite = "left_wings_sprite",
                time = 200,
                loop = true,
                onState = "playerState.Jump",
                frames = { { 1, 0 }, { 2, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "double_jump_particle_Sprite_frames",
                sprite = "double_jump_particle_Sprite",
                time = 100,
                loop = false,
                auto = false,
                frames = { { 3, 11 }, { 4, 11 }, { 5, 11 } }
            }
        },
        sm = {
            {
                name = "playerState",
                states = { "Idle", "Move", "Fall", "Jump", "DoubleJump", "SpiritGuide" },
                tr = {
                    {
                        from = "SpiritGuide|Jump|Fall|Move|DoubleJump",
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
                    },
                    {
                        from = "SpiritGuide|Jump|Fall|Idle|DoubleJump",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    op = "NotEqual",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsAction",
                                    v = "WALK"
                                } }
                        }
                    },
                    {
                        from = "Move|Jump|Fall|Idle|DoubleJump",
                        to = "SpiritGuide",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "SpiritGuide|Fall|Move|Idle",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    op = "NotEqual",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall",
                        to = "DoubleJump",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    },
                    {
                        from = "DoubleJump|SpiritGuide|Jump|Idle|Move",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.01,
                                    n = "speed.y",
                                    op = "Greater",
                                    abs = false
                                }, {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            PlayDefaultPunchAudio = true
        },
        ps = {
            double_jump_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 8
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
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "double_jump_particle_Sprite"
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
                            n = "relativeToEmitter",
                            v = true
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
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = { 0.5, 0.5 },
                            max = { 1, 1 }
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
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "left_wings_sprite",
                        off = { -36, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "right_wings_sprite",
                        off = { 36, -16 },
                        flip = { 1, 0 }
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
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "double_jump_particle"
                    }, {
                        t = "AvatarSilhouetteRender",
                        onState = "playerState.Move|playerState.Jump|playerState.DoubleJump|playerState.Fall"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "double_jump_particle"
                    } }
            }
        }
    },
    ["customwings3.xml"] = {
        sp = {
            wing_Sprite = {
                s = "V1_wings.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            wing_Sprite_glowing_sprite = {
                s = "V1_wings.png",
                w = 64,
                h = 64,
                fx = 1,
                fy = 0
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "glow_anm",
                sprite = "wing_Sprite_glowing_sprite",
                time = 5000,
                loop = true,
                onAction = "Idle|SpiritGuide|Jump|Fall|Move|DoubleJump",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            } },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "wing_Sprite",
                        shadow = false,
                        off = { 0, -16 }
                    }, {
                        t = "SpriteRender",
                        name = "wing_Sprite_glowing_sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -16 }
                    } }
            }
        }
    },
    ["cybercycle.xml"] = {
        sp = {
            s_Bike1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 18
            },
            s_Bike2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 13,
                fy = 19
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
            s_Shoes1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 18
            },
            s_Shoes2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 19
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_BikeIdle1",
                sprite = "s_Bike1",
                time = 400,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 13, 18 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BikeIdle2",
                sprite = "s_Bike2",
                time = 400,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 13, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BikeInAir1",
                sprite = "s_Bike1",
                time = 400,
                loop = true,
                onState = "Motion.Fall|Motion.Jump",
                frames = { { 17, 18 }, { 18, 18 }, { 19, 18 }, { 20, 18 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BikeInAir2",
                sprite = "s_Bike2",
                time = 400,
                loop = true,
                onState = "Motion.Fall|Motion.Jump",
                frames = { { 17, 19 }, { 18, 19 }, { 19, 19 }, { 20, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BikeMove1",
                sprite = "s_Bike1",
                time = 400,
                loop = true,
                onState = "Motion.Move",
                frames = { { 13, 18 }, { 14, 18 }, { 15, 18 }, { 16, 18 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_BikeMove2",
                sprite = "s_Bike2",
                time = 400,
                loop = true,
                onState = "Motion.Move",
                frames = { { 13, 19 }, { 14, 19 }, { 15, 19 }, { 16, 19 } }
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
            ClothingOffsetFromShoes = -10,
            IgnoreDefaultDamagedTileEffect = true,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            IsSurfboard = true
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
                            v = { 2.5, -6 }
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
                            v = "s_Muzzle"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -4, 0 }, { 4, 0 } }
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
                            v = { 0, -6 }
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
                            v = "s_Projectile"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -4, 0 }, { 4, 0 } }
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
                            armName = "arm1Angle",
                            armAngle = -45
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
                        cls = "FootPosition",
                        sets = {
                            foot1dy = 0,
                            foot2dy = 0,
                            foot1y = 0,
                            foot2y = 0
                        }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Bike1",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 0, 10 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Shoes2",
                        align = "DOWN_CENTER"
                    }, {
                        t = "SpriteRender",
                        name = "s_Bike2",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 0, 10 }
                    }, {
                        t = "SpriteRender",
                        name = "s_Shoes1",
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
    ["cyrene_coins.xml"] = {
        sp = {
            s_chest = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 23
            },
            s_chip = {
                s = "cyrene_particle.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 1
            },
            s_chipTrail = {
                s = "particles9.png",
                w = 32,
                h = 32
            },
            trail_Sprite = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 5,
                fy = 6
            },
            s_meteor_chips = {
                s = "cyrene_particle.png",
                w = 32,
                h = 32
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_chipTrail",
                sprite = "s_chipTrail",
                time = 300,
                loop = true,
                frames = { { 5, 6 }, { 6, 6 }, { 7, 6 } }
            }, {
                t = "CurveAnimationFloat",
                name = "chip_angle_rotation",
                time = 5000,
                loop = true,
                auto = true,
                curves = { {
                        name = "orb_angle",
                        kf = { { 0, -45 }, { 0.5, 45 }, { 1, -45 } }
                    } }
            }, {
                t = "SpriteAnimation",
                name = "a_projectile",
                sprite = "s_meteor_chips",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 } }
            } },
        opt = {
            IgnoreDefaultDestroyedTileEffect = true
        },
        var = {
            orb_angle = 0
        },
        ps = {
            orb_chip = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                        }, {
                            k = "OrbitOffset",
                            maxScale = 0.3,
                            hasOrbit = true,
                            hOrbitPeriod = 6000,
                            hAmplitude = 25,
                            hTimeOffset = 0,
                            vAmplitude = 6,
                            vOrbitPeriod = 4000,
                            vTimeOffset = 0,
                            minScale = 0.3
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_chip"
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
                            v = 0.06
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "orb_angle"
                        } }
                }
            },
            chipTrail_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                        }, {
                            k = "OrbitOffset",
                            maxScale = 0.7,
                            hasOrbit = true,
                            hOrbitPeriod = 6000,
                            hAmplitude = 25,
                            hTimeOffset = 0,
                            vAmplitude = 6,
                            vOrbitPeriod = 4000,
                            vTimeOffset = 0,
                            minScale = 0.4
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_chipTrail"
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
            },
            meteor_chip_particles = {
                secondary = "trail_particle",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -30, -48 },
                            max = { 30, -48 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 5
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_meteor_chips"
                        }, {
                            k = "Select",
                            n = "offset",
                            vals = { { -40, -32 }, { 40, -32 }, { 0, -42 } }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "finalScale",
                            v = { 0.8, 0.8 }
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
            trail_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
                            v = 0.4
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
                            v = 0.4
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_meteor_chips"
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
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0, 0 }
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = { 0.1, 0.1 },
                            max = { 0.5, 0.5 }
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
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "meteor_chip_particles"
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
                        name = "orb_chip"
                    }, {
                        t = "ParticleSystemRender",
                        name = "chipTrail_particle"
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
                        name = "chipTrail_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "orb_chip"
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_chest",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "hitSpark_particle"
                    } }
            }
        }
    },
    ["cyrene_model.xml"] = {
        sp = {
            cyrene = {
                s = "cyrene_model.png",
                w = 64,
                h = 96
            },
            p_effect = {
                s = "cyrene_model.png",
                w = 64,
                h = 96,
                fx = 0,
                fy = 4
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "cyrene_idle",
                sprite = "cyrene",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "cyrene_walk",
                sprite = "cyrene",
                time = 600,
                loop = true,
                onState = "Motion.Move",
                frames = { { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 }, { 5, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "cyrene_jump",
                sprite = "cyrene",
                time = 300,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "cyrene_fall",
                sprite = "cyrene",
                onState = "Motion.Fall",
                frames = { { 3, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "cyrene_punch",
                sprite = "cyrene",
                time = 600,
                loop = true,
                auto = true,
                onState = "Action1.Punch",
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 } }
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
            PunchSoundOverride = "HAND",
            RenderBackArmBuild = false,
            HideAvatar = true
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
                        onAction = "PUNCH",
                        cls = "Face",
                        sets = {
                            face = "MAD"
                        }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "puncheffect"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "SpriteRender",
                        name = "cyrene",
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
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 12, 16 }
        }
    },
    ["deckofcards.xml"] = {
        sp = {
            s_Pants = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 30
            },
            s_Pants_deck = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 30
            },
            s_card = {
                s = "particles12.png",
                w = 32,
                h = 32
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
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_card",
                sprite = "s_card",
                time = 6000,
                loop = true,
                frames = { { 10, 6 }, { 10, 6 }, { 9, 6 }, { 7, 6 }, { 4, 6 }, { 5, 6 }, { 5, 6 }, { 5, 6 }, { 5, 6 }, { 6, 6 }, { 8, 6 }, { 11, 6 }, { 10, 6 }, { 10, 6 } }
            }, {
                t = "SpriteAnimation",
                name = "a_card_particle_front",
                sprite = "s_card_particle_front",
                time = 100,
                loop = true,
                frames = { { 4, 4 } }
            }, {
                t = "SpriteAnimation",
                name = "a_card_particle_back",
                sprite = "s_card_particle_back",
                time = 100,
                loop = true,
                frames = { { 5, 4 } }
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
            IncludeAllActions = true,
            IgnorePunchTypeCheck = false,
            IgnorePunchTypeDamagedTileCheck = false,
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
                            v = "s_card"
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
                            v = 5.9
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
                updateStage = "AddClothingParticles",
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
                            v = false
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
                            v = 0.3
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
                            vals = { "\"s_card_particle_front\"", "\"s_card_particle_back\"" }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.4, 0.4 }
                        }, {
                            k = "Set",
                            n = "interpolateScale",
                            v = true
                        }, {
                            k = "Random",
                            n = "finalScale",
                            min = 0.5,
                            max = 0.7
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
                            n = "offset",
                            src = "projectile_offset"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            src = "projectile_angle"
                        }, {
                            k = "Random",
                            n = "finalAngle",
                            min = -360,
                            max = 360
                        }, {
                            k = "Set",
                            n = "interpolateAngle",
                            v = true
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 210,
                            aMax = 330,
                            rMin = 35,
                            rMax = 85,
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
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_tileCard"
                    } }
            },
            OnDestroyedTile = {
                acts = {}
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
                    } }
            }
        }
    },
    ["diamondsparklingsneakers.xml"] = {
        sp = {
            s_foot1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 14
            },
            s_foot2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 30,
                fy = 15
            },
            s_godRays = {
                s = "particles_large11.png",
                w = 64,
                h = 64,
                fx = 5,
                fy = 15
            },
            s_sparks = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 28
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_godRays",
                sprite = "s_godRays",
                frames = { { 5, 15 }, { 8, 14 } }
            }, {
                t = "SpriteAnimation",
                name = "a_sparks",
                sprite = "s_sparks",
                time = 600,
                frames = { { 18, 28 }, { 19, 29 }, { 20, 28 } }
            } },
        opt = {
            HideParticlesOnTransform = true,
            RenderShoesWithMermaidTail = false
        },
        var = {
            leftFootYPos = { 0, 0, 0 },
            rightFootYPos = { 0, 0, 0 }
        },
        ps = {
            ps_godRays = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.7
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
                            v = "s_godRays"
                        }, {
                            k = "Set",
                            n = "relativeToEmitter",
                            v = true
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
                            kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 0.7, 1.75, 1.75 }, { 1, 1.75, 1.75 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
                        } }
                }
            },
            ps_sparkles = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.2,
                            max = 0.4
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
                            v = "s_sparks"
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
                            kf = { { 0, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.7
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -55, -30 },
                            max = { 55, -30 }
                        }, {
                            k = "Set",
                            n = "finalVelocity",
                            v = { 0, 0 }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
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
            }
        }
    },
    ["dirtaura.xml"] = {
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
            dirtSpriteMannequin1 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 19
            },
            dirtSpriteMannequin2 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 19
            },
            dirtSpriteMannequin3 = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 19
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "dirt1",
                sprite = "dirtSprite1",
                time = 800,
                frames = { { 0, 19 }, { 0, 20 }, { 0, 21 }, { 0, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "dirt2",
                sprite = "dirtSprite2",
                time = 800,
                frames = { { 1, 19 }, { 1, 20 }, { 1, 21 }, { 1, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "dirt3",
                sprite = "dirtSprite3",
                time = 600,
                frames = { { 2, 19 }, { 2, 20 }, { 2, 21 } }
            },
            {
                t = "SpriteAnimation",
                name = "dirtMannequin1",
                sprite = "dirtSpriteMannequin1",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 0, 19 }, { 0, 20 }, { 0, 21 }, { 0, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "dirtMannequin2",
                sprite = "dirtSpriteMannequin2",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 1, 19 }, { 1, 20 }, { 1, 21 }, { 1, 22 } }
            },
            {
                t = "SpriteAnimation",
                name = "dirtMannequin3",
                sprite = "dirtSpriteMannequin3",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 2, 19 }, { 2, 20 }, { 2, 21 }, { 2, 22 } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "floatAnim1",
                sprite = "dirtSpriteMannequin1",
                auto = true,
                params = { {
                        name = "pos",
                        period = 2000,
                        scale = 3
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "floatAnim2",
                sprite = "dirtSpriteMannequin2",
                auto = true,
                params = { {
                        name = "pos",
                        period = 2000,
                        scale = -2
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "floatAnim3",
                sprite = "dirtSpriteMannequin3",
                auto = true,
                params = { {
                        name = "pos",
                        period = 4000,
                        scale = -3
                    } }
            }
        },
        ps = {
            dirtOrbit1 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                            hOrbitPeriod = 6000,
                            hAmplitude = 20,
                            hTimeOffset = 0,
                            vAmplitude = 12,
                            vOrbitPeriod = 4000,
                            vTimeOffset = 0,
                            minScale = 0.5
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
                            v = 0.9
                        } }
                }
            },
            dirtOrbit2 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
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
                            hOrbitPeriod = -6000,
                            hAmplitude = 20,
                            hTimeOffset = 500,
                            vAmplitude = 12,
                            vOrbitPeriod = 4000,
                            vTimeOffset = 1500,
                            minScale = 0.5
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
                            v = 0.9
                        } }
                }
            },
            dirtOrbit3 = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.6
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
                            hOrbitPeriod = -6000,
                            hAmplitude = 20,
                            hTimeOffset = 3000,
                            vAmplitude = 6,
                            vOrbitPeriod = 6000,
                            vTimeOffset = 0,
                            minScale = 0.5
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
                            v = 0.7
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "dirtOrbit1"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "dirtOrbit2"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "dirtOrbit3"
                    } }
            },
            RenderInFront = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "dirtOrbit1"
                    }, {
                        t = "ParticleSystemRender",
                        name = "dirtOrbit2"
                    }, {
                        t = "ParticleSystemRender",
                        name = "dirtOrbit3"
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
                        name = "dirtSpriteMannequin1",
                        off = { 8, -8 }
                    }, {
                        t = "SpriteRender",
                        name = "dirtSpriteMannequin2",
                        off = { -20, -22 }
                    } }
            },
            RenderBehind = {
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
                        t = "SpriteRender",
                        name = "dirtSpriteMannequin3",
                        off = { 10, -4 }
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "dirtOrbit1"
                    }, {
                        t = "ParticleSystemOff",
                        name = "dirtOrbit2"
                    }, {
                        t = "ParticleSystemOff",
                        name = "dirtOrbit3"
                    } }
            }
        }
    },
    ["discoballpet.xml"] = {
        sp = {
            s_Pet = {
                s = "p_disco.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 0
            },
            s_luteTrail = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 7,
                fy = 16
            },
            s_Hand = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 22
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_luteTrail",
                sprite = "s_luteTrail",
                time = 600,
                loop = true,
                frames = { { 16, 12 }, { 15, 12 }, { 16, 15 }, { 15, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PetIdle",
                sprite = "s_Pet",
                time = 400,
                loop = true,
                onState = "Action.None",
                frames = { { 0, 0 }, { 1, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_PetPunch",
                sprite = "s_Pet",
                time = 200,
                loop = true,
                onState = "Action.Punch",
                frames = { { 3, 0 }, { 4, 0 } }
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
            IncludeAllActions = true,
            IgnorePunchTypeCheck = true,
            IsPetWithLight = true,
            PetOffsetDuplication = { -48, 0 }
        },
        ps = {
            ps_luteTrail = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, 0 }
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
                            v = "s_luteTrail"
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
                            n = "initialScale",
                            v = { 0.6, 0.6 }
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
                            min = { -4, -6 },
                            max = { 4, 6 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1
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
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_Hand",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA"
                    } }
            },
            RenderPet = {
                acts = { {
                        t = "ParticleSystemRender",
                        name = "ps_luteTrail"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_luteTrail"
                    }, {
                        t = "SpriteRender",
                        name = "s_Pet",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        scale = { 0.7, 0.7 }
                    }, {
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
                        t = "ParticleSystemRender",
                        name = "ps_luteTrail"
                    } }
            }
        }
    },
    ["divineastras.xml"] = {
        sp = {
            s_frontSpear = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 5,
                fy = 13
            },
            s_backSpear = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 6,
                fy = 13
            },
            hit_Sprite = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 2,
                fy = 20
            },
            s_punchStraight = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 20
            },
            s_punchCurve = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 20
            },
            s_back_arms = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 6
            },
            s_back_items = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 6
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 2, 20 }, { 3, 20 } }
            } },
        opt = {
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND",
            RenderBackArmInfected = true,
            RenderFrontArmInfected = true,
            RenderBackArmBuild = false,
            DefaultRenderMannequinHandItem = false,
            RenderFrontArmInTheFront = true
        },
        ps = {
            ps_punchCurved = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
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
                            v = "s_punchCurve"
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
            },
            ps_punchStraight = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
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
                            v = "s_punchStraight"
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
                            v = "hit_Sprite"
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
                            v = { 0.75, 0.75 }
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
            }
        },
        rr = {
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
                                }, {
                                    t = "IsTrnsformed",
                                    v = true
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = true
                                }, {
                                    t = "IsSitting",
                                    v = true,
                                    ItemID = "ITEM_ID_THEATER_SEAT"
                                } }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_back_arms",
                        align = "DOWN_CENTER",
                        tint = "SKIN"
                    }, {
                        t = "SpriteRender",
                        name = "s_back_items",
                        align = "DOWN_CENTER"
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
                                onAction = "IDLE|WALK|JUMP|JUMPSTART|FALL|DANCE",
                                name = "s_backSpear",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                off = { -4, 4 }
                            }, {
                                t = "SpriteRender",
                                onAction = "PUNCH",
                                name = "s_backSpear",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                rotTgt = true,
                                off = { 0, 8 }
                            } }
                    }, {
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
                                name = "s_backSpear",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                off = { 3, 3 }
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
                                onAction = "IDLE|WALK|JUMP|JUMPSTART|FALL|DANCE",
                                name = "s_frontSpear",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                useFixRot = true,
                                off = { 0, 8 }
                            }, {
                                t = "SpriteRender",
                                onAction = "PUNCH",
                                name = "s_frontSpear",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                rotTgt = true,
                                off = { 0, 8 }
                            } }
                    }, {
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
                                name = "s_frontSpear",
                                blend = "PREMULTIPLIED_ALPHA",
                                rotOff = true,
                                off = { 7, 7 }
                            } }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_punchCurved"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_punchStraight"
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
                            armAngle = 1080,
                            angleOffset = -1,
                            isAdditive = true
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 1080,
                            angleOffset = 1,
                            isAdditive = true
                        }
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
                        name = "hit_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_punchCurved"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_punchStraight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    } }
            }
        }
    },
    ["dominationarmor.xml"] = {
        sp = {
            s_shirt = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 12
            },
            s_orbit = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 24
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 12,
                fy = 24
            },
            s_aura = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 15
            },
            s_Hit = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 13
            },
            s_Sparkle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 14,
                fy = 24
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_shirt",
                sprite = "s_shirt",
                time = 1200,
                loop = true,
                auto = true,
                frames = { { 23, 12 }, { 24, 12 }, { 25, 12 }, { 26, 12 }, { 27, 12 }, { 28, 12 } }
            }, {
                t = "SpriteAnimation",
                name = "a_orbit",
                sprite = "s_orbit",
                frames = { { 10, 24 }, { 11, 24 } }
            }, {
                t = "SpriteAnimation",
                name = "a_aura",
                sprite = "s_aura",
                frames = { { 12, 15 }, { 13, 15 }, { 14, 15 }, { 15, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Sparkle",
                sprite = "s_Sparkle",
                frames = { { 14, 24 }, { 15, 24 }, { 16, 24 } }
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
    ["draconicguardian.xml"] = {
        sp = {
            s_body = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 10,
                fy = 0
            },
            s_head = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 15
            },
            s_tail = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 3,
                fy = 17
            },
            s_PunchFireSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 21
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_body",
                sprite = "s_body",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 10, 0 }, { 11, 0 }, { 12, 0 }, { 13, 0 }, { 14, 0 }, { 15, 0 } }
            }, {
                t = "SpriteAnimation",
                name = "a_head",
                sprite = "s_head",
                time = 600,
                loop = true,
                auto = true,
                onState = "Action.None",
                frames = { { 3, 15 }, { 4, 15 }, { 5, 15 }, { 6, 15 }, { 7, 15 }, { 8, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "a_tail",
                sprite = "s_tail",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 3, 17 }, { 4, 17 }, { 5, 17 }, { 6, 17 }, { 7, 17 }, { 8, 17 } }
            }, {
                t = "SpriteAnimation",
                name = "a_headPunch",
                sprite = "s_head",
                time = 600,
                loop = true,
                onState = "Action.Punch",
                frames = { { 3, 16 }, { 4, 16 }, { 5, 16 }, { 6, 16 }, { 7, 16 }, { 8, 16 } }
            } },
        sm = { {
                name = "Action",
                states = { "None", "Punch" },
                tr = { {
                        from = "Punch",
                        to = "None",
                        cond = {
                            mode = "and",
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
                            mode = "and",
                            list = { {
                                    t = "IsAction",
                                    v = "PUNCH"
                                } }
                        }
                    } }
            }, {
                name = "Render",
                states = { "True", "False" },
                tr = { {
                        from = "False",
                        to = "True",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = true,
                                    op = "Equal",
                                    n = "chest_is_rendering"
                                } }
                        }
                    }, {
                        from = "True",
                        to = "False",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "CompareCustomVariable",
                                    v = false,
                                    op = "Equal",
                                    n = "chest_is_rendering"
                                } }
                        }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = false,
            PunchSoundOverride = "CHESTITEM",
            PlayDefaultPunchAudio = false
        },
        var = {
            chest_is_rendering = false
        },
        ps = {
            ps_PunchFire = {
                updateStage = "RenderChestBackItem",
                updateState = "Action.Punch",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -2, -4 }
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
                            v = "s_PunchFireSprite"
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
                            x = 0.8,
                            offset = "targetPosOffset"
                        } }
                }
            },
            ps_hitFlame = {
                updateStage = "OnPunchStart",
                em = {
                    att = "targetPos",
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        }, {
                            k = "Set",
                            n = "infParticles",
                            v = true
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.05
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
                            v = "s_PunchFireSprite"
                        }, {
                            k = "Random",
                            n = "offset",
                            min = { -4, -8 },
                            max = { 4, 0 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "initialAngle",
                            v = 90
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 2, 2 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.5, 0.5 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.4
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "chest_is_rendering",
                        rhs = "false",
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
                    } }
            },
            RenderInFront = {
                acts = { {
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
                                onState = "Render.True",
                                name = "s_head",
                                off = { -16, -16 }
                            }, {
                                t = "SpriteRender",
                                onState = "Render.True",
                                name = "s_tail",
                                off = { 16, -16 }
                            } }
                    }, {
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
                                onState = "Render.True",
                                name = "s_head",
                                off = { -16, -16 },
                                tint = { 111, 217, 45, 255 }
                            }, {
                                t = "SpriteRender",
                                onState = "Render.True",
                                name = "s_tail",
                                off = { 16, -16 },
                                tint = { 111, 217, 45, 255 }
                            } }
                    } }
            },
            RenderChestBackItem = {
                acts = { {
                        t = "ArithmethicOperation",
                        lhs = "chest_is_rendering",
                        rhs = "true",
                        op = "Set"
                    }, {
                        t = "SpriteRender",
                        name = "s_body",
                        off = { 0, -32 }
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
            }
        }
    },
    ["draconicspirit.xml"] = {
        sp = {
            foot1_Sprite = {
                s = "player_feet_large1.png",
                w = 64,
                h = 64
            },
            foot2_Sprite = {
                s = "player_feet_large1.png",
                w = 64,
                h = 64
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "foot1_Idle",
                sprite = "foot1_Sprite",
                time = 800,
                loop = true,
                onAction = "IDLE",
                frames = { { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Idle",
                sprite = "foot2_Sprite",
                time = 800,
                loop = true,
                onAction = "IDLE",
                frames = { { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Walk",
                sprite = "foot1_Sprite",
                time = 600,
                loop = true,
                onAction = "WALK",
                frames = { { 7, 4 }, { 8, 4 }, { 9, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Walk",
                sprite = "foot2_Sprite",
                time = 600,
                loop = true,
                onAction = "WALK",
                frames = { { 7, 5 }, { 8, 5 }, { 9, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Jump",
                sprite = "foot1_Sprite",
                onAction = "JUMP",
                frames = { { 10, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Jump",
                sprite = "foot2_Sprite",
                onAction = "JUMP",
                frames = { { 10, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Fall",
                sprite = "foot1_Sprite",
                onAction = "FALL",
                frames = { { 11, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Fall",
                sprite = "foot2_Sprite",
                onAction = "FALL",
                frames = { { 11, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Punch",
                sprite = "foot1_Sprite",
                onAction = "PUNCH|JUMPEND",
                frames = { { 12, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Punch",
                sprite = "foot2_Sprite",
                onAction = "PUNCH|JUMPEND",
                frames = { { 12, 5 } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "foot1_Stretch",
                sprite = "foot1_Sprite",
                onAction = "IDLE",
                params = { {
                        name = "scale.x",
                        offset = 1,
                        period = 3000,
                        scale = 0.05
                    } }
            },
            {
                t = "SpriteSinPulseAnimation",
                name = "foot2_Stretch",
                sprite = "foot2_Sprite",
                onAction = "IDLE",
                params = { {
                        name = "scale.x",
                        offset = 1,
                        period = 3000,
                        scale = 0.05
                    } }
            }
        },
        opt = {
            JumpEndStateRange = 100,
            ClothingOffsetFromShoes = -20,
            IsRidingBird = true,
            IsVehicle = true,
            IsPulseShoes = true,
            IsHorse = true,
            IgnorePunchTypeCheck = true,
            UserNameOffset = 23,
            RenderShoesWithMermaidTail = true
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "foot1_Sprite",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        blend = "ADDITIVE",
                        shadow = false,
                        off = { 0, 24 }
                    }, {
                        t = "SpriteRender",
                        name = "foot2_Sprite",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        blend = "ADDITIVE",
                        shadow = false,
                        off = { 0, 24 }
                    } }
            }
        }
    },
    ["dragonflywings.xml"] = {
        sp = {
            s_Wing = {
                s = "particles_large16.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 1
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
                frames = { { 0, 10 }, { 1, 10 }, { 2, 10 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_idle",
                sprite = "s_Wing",
                time = 50,
                loop = true,
                onState = "Action.Idle",
                frames = { { 0, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_walk",
                sprite = "s_Wing",
                time = 200,
                loop = true,
                onState = "Action.Move",
                frames = { { 1, 1 }, { 2, 1 }, { 1, 1 }, { 4, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_jump",
                sprite = "s_Wing",
                time = 100,
                loop = true,
                onState = "Action.JumpStraight",
                frames = { { 5, 1 }, { 6, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "s_Wing_fall",
                sprite = "s_Wing",
                time = 100,
                loop = true,
                onState = "Action.FallStraight",
                frames = { { 7, 1 }, { 8, 1 } }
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
    ["dragonfruitarmor.xml"] = {
        sp = {
            s_smoke = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 12
            },
            s_shirt = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 15,
                fy = 8
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_smoke",
                sprite = "s_smoke",
                frames = { { 14, 12 }, { 15, 12 } }
            }, {
                t = "SequenceAnimation",
                name = "a_shirtSequence",
                loop = true,
                auto = true,
                seq = { {
                        t = "SpriteAnimation",
                        name = "a_wait",
                        sprite = "s_shirt",
                        time = 2000,
                        frames = { { 15, 8 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_anim",
                        sprite = "s_shirt",
                        time = 800,
                        frames = { { 15, 8 }, { 16, 8 }, { 17, 8 }, { 18, 8 }, { 19, 8 }, { 20, 8 }, { 21, 8 }, { 22, 8 } }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true
        },
        ps = {
            ps_smoke = {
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
                        } }
                },
                pt = {
                    particleIndexSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_smoke"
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
                            kf = { { 0, 1 }, { 0.7, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 0.7, 1.1, 1.1 }, { 1, 1.1, 1.1 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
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
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    } }
            },
            RenderAura = {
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
                        name = "ps_smoke"
                    } }
            },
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
                        name = "ps_smoke"
                    } }
            }
        }
    },
    ["dragonfruitbowrider.xml"] = {
        sp = {
            s_backLayer = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 4
            },
            s_frontLayer = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 5
            },
            s_hit = {
                s = "particles10.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 24
            },
            s_legs = {
                s = "player_sit.png",
                w = 32,
                h = 32,
                fx = 1,
                fy = 0
            },
            s_punch = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 22,
                fy = 1
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_backLayer",
                sprite = "s_backLayer",
                time = 200,
                loop = true,
                onState = "Motion.Fall|Motion.Jump|Motion.Move",
                frames = { { 11, 4 }, { 12, 4 } }
            }, {
                t = "SpriteAnimation",
                name = "a_frontLayer1",
                sprite = "s_frontLayer",
                time = 1000,
                loop = true,
                onState = "Action.Punch",
                frames = { { 11, 5 }, { 12, 5 }, { 13, 5 }, { 14, 5 }, { 15, 5 } }
            }, {
                t = "SpriteAnimation",
                name = "a_frontLayer2",
                sprite = "s_frontLayer",
                onState = "Action.None",
                frames = { { 11, 5 } }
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
            ClothingOffsetFromShoes = -14,
            UserNameOffset = 12,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false,
            ShoesShouldIgnoreRaptorLegsOffset = true,
            PlayDefaultPunchAudio = true,
            DefaultPunchSound = "audio/arrow_thwip.wav"
        },
        ps = {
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
                            k = "Set",
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.5, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 0.75, 0.75 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.7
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
            ps_punch = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 8, -14 }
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
                            v = "s_punch"
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "LEFT_CENTER"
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
                        } }
                }
            }
        },
        rr = {
            Update = {
                acts = { {
                        t = "Group",
                        onState = "Motion.Move",
                        acts = { {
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
                            } }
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
                        name = "s_backLayer",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 1, 6 }
                    } }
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
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 3, 14 }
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
    ["dragonfruitdragonwings.xml"] = {
        sp = {
            left_wing_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 20
            },
            right_wing_sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 20
            },
            double_jump_particle_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "left_wing_Idle",
                sprite = "left_wing_sprite",
                time = 100,
                loop = true,
                onState = "playerState.Idle|playerState.SpiritGuide|playerState.Move",
                frames = { { 8, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "right_wing_Idle",
                sprite = "right_wing_sprite",
                time = 100,
                loop = true,
                onState = "playerState.Idle|playerState.SpiritGuide|playerState.Move",
                frames = { { 8, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "left_wing_Fall",
                sprite = "left_wing_sprite",
                time = 100,
                loop = true,
                onState = "playerState.Fall|playerState.DoubleJump",
                frames = { { 11, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "right_wing_Fall",
                sprite = "right_wing_sprite",
                time = 100,
                loop = true,
                onState = "playerState.Fall|playerState.DoubleJump",
                frames = { { 11, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "left_wing_Jump",
                sprite = "left_wing_sprite",
                time = 200,
                loop = true,
                onState = "playerState.Jump",
                frames = { { 9, 20 }, { 10, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "right_wing_Jump",
                sprite = "right_wing_sprite",
                time = 200,
                loop = true,
                onState = "playerState.Jump",
                frames = { { 9, 20 }, { 10, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "double_jump_particle_Sprite_frames",
                sprite = "double_jump_particle_Sprite",
                time = 100,
                loop = false,
                auto = false,
                frames = { { 6, 19 }, { 7, 19 }, { 8, 19 } }
            }
        },
        sm = {
            {
                name = "playerState",
                states = { "Idle", "Move", "Fall", "Jump", "DoubleJump", "SpiritGuide" },
                tr = {
                    {
                        from = "SpiritGuide|Jump|Fall|Move|DoubleJump",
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
                    },
                    {
                        from = "SpiritGuide|Jump|Fall|Idle|DoubleJump",
                        to = "Move",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    op = "NotEqual",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsAction",
                                    v = "WALK"
                                } }
                        }
                    },
                    {
                        from = "Move|Jump|Fall|Idle|DoubleJump",
                        to = "SpiritGuide",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsVariableFloat",
                                    v = 0,
                                    n = "speed.length",
                                    op = "Greater",
                                    abs = true
                                }, {
                                    t = "IsAction",
                                    v = "FALL",
                                    op = "NotEqual"
                                } }
                        }
                    },
                    {
                        from = "SpiritGuide|Fall|Move|Idle",
                        to = "Jump",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsWearing",
                                    v = "ITEM_ID_HAUNTED",
                                    op = "NotEqual",
                                    slot = "CHESTITEM"
                                }, {
                                    t = "IsAction",
                                    v = "JUMP"
                                } }
                        }
                    },
                    {
                        from = "Jump|Fall",
                        to = "DoubleJump",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "JUMPDOUBLE"
                                } }
                        }
                    },
                    {
                        from = "DoubleJump|SpiritGuide|Jump|Idle|Move",
                        to = "Fall",
                        cond = {
                            mode = "and",
                            list = { {
                                    t = "IsVariableFloat",
                                    v = 0.01,
                                    n = "speed.y",
                                    op = "Greater",
                                    abs = false
                                }, {
                                    t = "IsAction",
                                    v = "FALL"
                                } }
                        }
                    }
                }
            }
        },
        opt = {
            PlayDefaultPunchAudio = true
        },
        ps = {
            double_jump_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -24 }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 8
                        }, {
                            k = "Set",
                            n = "particlesToEmit",
                            v = 8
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
                            n = "delayTimer",
                            v = 0
                        } }
                },
                pt = {
                    randomSpriteFrame = true,
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "double_jump_particle_Sprite"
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
                            n = "relativeToEmitter",
                            v = true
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
                            n = "lifeTime",
                            v = 0.75
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.5,
                            max = 1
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
            }
        },
        rr = {
            RenderBackpack = {
                acts = { {
                        t = "SpriteRender",
                        name = "left_wing_sprite",
                        off = { -24, -20 }
                    }, {
                        t = "SpriteRender",
                        name = "right_wing_sprite",
                        off = { 24, -20 },
                        flip = { 1, 0 }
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
            },
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        onAction = "JUMPDOUBLE",
                        name = "double_jump_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "double_jump_particle"
                    } }
            }
        }
    },
    ["dragonhuntersblade.xml"] = {
        sp = {
            s_emberHit = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 21
            },
            s_sword = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 25
            },
            s_punchCurve = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 31
            },
            s_hitFlash = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 13
            }
        },
        an = {
            {
                t = "SequenceAnimation",
                name = "a_swordAnim",
                loop = true,
                auto = true,
                onState = "Motion.Idle",
                seq = { {
                        t = "SpriteAnimation",
                        name = "a_sword",
                        sprite = "s_sword",
                        time = 700,
                        frames = { { 4, 25 }, { 5, 25 }, { 6, 25 }, { 7, 25 }, { 8, 25 }, { 9, 25 }, { 10, 25 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_swordBlank",
                        sprite = "s_sword",
                        time = 4000,
                        frames = { { 4, 25 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_sword",
                        sprite = "s_sword",
                        time = 700,
                        frames = { { 4, 25 }, { 5, 25 }, { 6, 25 }, { 7, 25 }, { 8, 25 }, { 9, 25 }, { 10, 25 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_swordBlank",
                        sprite = "s_sword",
                        time = 2000,
                        frames = { { 4, 25 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_sword",
                        sprite = "s_sword",
                        time = 700,
                        frames = { { 4, 25 }, { 5, 25 }, { 6, 25 }, { 7, 25 }, { 8, 25 }, { 9, 25 }, { 10, 25 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_swordBlank",
                        sprite = "s_sword",
                        time = 1000,
                        frames = { { 4, 25 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_swordIdle",
                sprite = "s_sword",
                time = 100,
                onState = "Motion.Moving",
                frames = { { 4, 25 } }
            }
        },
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
            }, {
                name = "Motion",
                states = { "Idle", "Moving" },
                tr = { {
                        from = "Moving",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE"
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Moving",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE",
                                    op = "NotEqual"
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
        ps = {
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
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_emberHit"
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
                            min = -8,
                            max = 8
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
            ps_breakSparkles = {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_emberHit"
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
                            aMin = 0,
                            aMax = 360,
                            rMin = 40,
                            rMax = 100,
                            useFacing = false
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
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.7, 0.7 } }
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
                        off = { 8, 1 },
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
                            animTime = 500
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
                        name = "ps_hitEmbers"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_breakSparkles"
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 29, 18 }
        }
    },
    ["dragonhuntersdualwield.xml"] = {
        sp = {
            s_emberHit = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 21
            },
            s_sword = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 25
            },
            s_punchCurve = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 31
            },
            s_hitFlash = {
                s = "particles_large14.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 13
            },
            s_FrontArm = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 26
            },
            s_PunchFireSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 21
            },
            s_idleFlame = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 8
            }
        },
        an = {
            {
                t = "SequenceAnimation",
                name = "a_swordAnim",
                loop = true,
                auto = true,
                onState = "Motion.Idle",
                seq = { {
                        t = "SpriteAnimation",
                        name = "a_sword",
                        sprite = "s_sword",
                        time = 700,
                        frames = { { 4, 25 }, { 5, 25 }, { 6, 25 }, { 7, 25 }, { 8, 25 }, { 9, 25 }, { 10, 25 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_swordBlank",
                        sprite = "s_sword",
                        time = 4000,
                        frames = { { 4, 25 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_sword",
                        sprite = "s_sword",
                        time = 700,
                        frames = { { 4, 25 }, { 5, 25 }, { 6, 25 }, { 7, 25 }, { 8, 25 }, { 9, 25 }, { 10, 25 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_swordBlank",
                        sprite = "s_sword",
                        time = 2000,
                        frames = { { 4, 25 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_sword",
                        sprite = "s_sword",
                        time = 700,
                        frames = { { 4, 25 }, { 5, 25 }, { 6, 25 }, { 7, 25 }, { 8, 25 }, { 9, 25 }, { 10, 25 } }
                    }, {
                        t = "SpriteAnimation",
                        name = "a_swordBlank",
                        sprite = "s_sword",
                        time = 1000,
                        frames = { { 4, 25 } }
                    } }
            },
            {
                t = "SpriteAnimation",
                name = "a_swordIdle",
                sprite = "s_sword",
                time = 100,
                onState = "Motion.Moving",
                frames = { { 4, 25 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_PunchArm",
                sprite = "s_FrontArm",
                time = 100,
                loop = true,
                onState = "Punch.False",
                frames = { { 10, 26 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_NonPunchArm",
                sprite = "s_FrontArm",
                time = 100,
                loop = true,
                onState = "Punch.True",
                frames = { { 11, 26 } }
            }
        },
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
            }, {
                name = "Motion",
                states = { "Idle", "Moving" },
                tr = { {
                        from = "Moving",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE"
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Moving",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE",
                                    op = "NotEqual"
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
        ps = {
            ps_PunchFire = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.True",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -8, 2 }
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
                            v = "s_PunchFireSprite"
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
            ps_shieldFlames = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Idle",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -8, -2 },
                            max = { -6, -10 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.1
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
                            v = "s_idleFlame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.2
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
                            kf = { { 0, 0 }, { 0.5, 0.4 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.1,
                            max = 0.3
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
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_emberHit"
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
                            min = -8,
                            max = 8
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
            ps_breakSparkles = {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_emberHit"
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
                            aMin = 0,
                            aMax = 360,
                            rMin = 40,
                            rMax = 100,
                            useFacing = false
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
                            v = 0.6
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 0.6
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
                            kf = { { 0, 0.5, 0.5 }, { 1, 0.7, 0.7 } }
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
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Punch.False",
                        name = "s_FrontArm",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -4, 0 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.True",
                        name = "s_FrontArm",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -2, 0 },
                        rotPt = { 0, 1 }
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
                        off = { 8, 1 },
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
                            animTime = 700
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
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitEmbers"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitFlash"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_breakSparkles"
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 29, 18 }
        }
    },
    ["dragonhuntersshield.xml"] = {
        sp = {
            s_FrontArm = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 10,
                fy = 26
            },
            s_PunchFireSprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 21
            },
            s_idleFlame = {
                s = "particles9.png",
                w = 32,
                h = 32,
                fx = 0,
                fy = 8
            },
            s_emberHit = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 21
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_PunchArm",
                sprite = "s_FrontArm",
                time = 100,
                loop = true,
                onState = "Punch.False",
                frames = { { 10, 26 } }
            }, {
                t = "SpriteAnimation",
                name = "a_NonPunchArm",
                sprite = "s_FrontArm",
                time = 100,
                loop = true,
                onState = "Punch.True",
                frames = { { 11, 26 } }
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
                states = { "Idle", "Moving" },
                tr = { {
                        from = "Moving",
                        to = "Idle",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE"
                                } }
                        }
                    }, {
                        from = "Idle",
                        to = "Moving",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsAction",
                                    v = "IDLE",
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
            IgnoreDefaultDamagedTileEffect = true
        },
        ps = {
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
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_emberHit"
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
                            min = -8,
                            max = 8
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
            ps_breakSparkles = {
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_emberHit"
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
                            aMin = 0,
                            aMax = 360,
                            rMin = 40,
                            rMax = 100,
                            useFacing = false
                        } }
                }
            },
            ps_PunchFire = {
                updateStage = "AddClothingParticles",
                updateState = "Punch.True",
                renderStage = "RenderHandItem",
                em = {
                    att = "handspotRoot",
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { -8, 2 }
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
                            v = "s_PunchFireSprite"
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
            ps_shieldFlames = {
                updateStage = "AddClothingParticles",
                updateState = "Motion.Idle",
                renderStage = "RenderHandItem",
                em = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -8, -2 },
                            max = { -6, -10 }
                        }, {
                            k = "Random",
                            n = "emissionInterval",
                            min = 0.05,
                            max = 0.1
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
                            v = "s_idleFlame"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.2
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
                            kf = { { 0, 0 }, { 0.5, 0.4 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.1,
                            max = 0.3
                        } }
                }
            }
        },
        rr = {
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        onState = "Punch.False",
                        name = "s_FrontArm",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -4, 0 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        onState = "Punch.True",
                        name = "s_FrontArm",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -2, 0 },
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
                            pointTowardsPunchTarget = true
                        }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_hitEmbers"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_breakSparkles"
                    } }
            }
        },
        ts = {
            s = "particles11.png",
            FrameCount = 4,
            EndFrame = { 29, 18 }
        }
    },
    ["dualobsidianspears.xml"] = {
        sp = {
            s_frontSpear = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 2,
                fy = 6
            },
            s_backSpear = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 3,
                fy = 6
            },
            glove = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 22
            },
            hit_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 27
            },
            s_punchStraight = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 18,
                fy = 27
            },
            s_punchCurve = {
                s = "particles_large10.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 9
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 19, 27 }, { 20, 27 } }
            } },
        opt = {
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND",
            RenderBackArmInfected = true,
            RenderBackArmBuild = false,
            DefaultRenderMannequinHandItem = false
        },
        ps = {
            ps_punchCurved = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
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
                            v = "s_punchCurve"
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
            ps_punchStraight = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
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
                            v = "s_punchStraight"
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
            hit_particle = {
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
                            v = "hit_Sprite"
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
                        onAction = "IDLE|WALK|JUMP|JUMPSTART|FALL|DANCE",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -130
                        }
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
                        name = "glove",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -4.6, 11 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_backSpear",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 8, 4 },
                        rotPt = { 0, 1 }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "glove",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true
                    }, {
                        t = "SpriteRender",
                        onAction = "IDLE|WALK|JUMP|JUMPSTART|FALL|DANCE",
                        name = "s_frontSpear",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        useFixRot = true,
                        off = { 0, 8 }
                    }, {
                        t = "SpriteRender",
                        onAction = "PUNCH",
                        name = "s_frontSpear",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        rotTgt = true,
                        off = { 0, 8 }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_punchCurved"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_punchStraight"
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
                            armAngle = 1080,
                            isAdditive = true
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 1080,
                            isAdditive = true
                        }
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
                        name = "hit_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "ps_punchCurved"
                    }, {
                        t = "ParticleSystemOff",
                        name = "ps_punchStraight"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    } }
            }
        }
    },
    ["dualspearsofdiarmuid.xml"] = {
        sp = {
            red_spear_Sprite = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 5,
                fy = 2
            },
            yellow_spear_Sprite = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 4,
                fy = 2
            },
            glove = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 21,
                fy = 11
            },
            hit_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            },
            particle_red = {
                s = "particles11.png",
                w = 32,
                h = 32,
                fx = 23,
                fy = 15
            },
            particle_yellow = {
                s = "particles_large12.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "hit_Sprites",
                sprite = "hit_Sprite",
                auto = false,
                frames = { { 21, 15 }, { 22, 15 } }
            } },
        opt = {
            HideParticlesOnTransform = false,
            PunchSoundOverride = "HAND",
            RenderBackArmInfected = true,
            RenderBackArmBuild = false,
            DefaultRenderMannequinHandItem = false
        },
        ps = {
            yellow_slash_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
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
                            v = "particle_yellow"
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
            red_slash_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -18 }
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
                            v = "particle_red"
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
            hit_particle = {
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
                            v = "hit_Sprite"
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
                        onAction = "IDLE|WALK|JUMP|JUMPSTART|FALL|DANCE",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm1Angle",
                            armAngle = -130
                        }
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
                        name = "glove",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { -4.6, 11 },
                        rotPt = { 0, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "yellow_spear_Sprite",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        off = { 8, 4 },
                        rotPt = { 0, 1 }
                    } }
            },
            RenderHandItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "glove",
                        align = "UPPER_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true
                    }, {
                        t = "SpriteRender",
                        onAction = "IDLE|WALK|JUMP|JUMPSTART|FALL|DANCE",
                        name = "red_spear_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        useFixRot = true,
                        off = { 0, 8 }
                    }, {
                        t = "SpriteRender",
                        onAction = "PUNCH",
                        name = "red_spear_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        rotOff = true,
                        rotTgt = true,
                        off = { 0, 8 }
                    } }
            },
            OnPunchStart = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "yellow_slash_particle"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "red_slash_particle"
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
                            armAngle = 1080,
                            isAdditive = true
                        }
                    }, {
                        t = "AvatarTransform",
                        cls = "ArmAngle",
                        sets = {
                            armName = "arm2Angle",
                            armAngle = 1080,
                            isAdditive = true
                        }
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
                        name = "hit_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "yellow_slash_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "red_slash_particle"
                    }, {
                        t = "ParticleSystemOff",
                        name = "hit_particle"
                    } }
            }
        }
    },
    ["ducklinghood.xml"] = {
        sp = {
            s_hood = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 1
            },
            s_wings = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 0
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_wings",
                sprite = "s_wings",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 6, 0 }, { 7, 0 }, { 8, 0 }, { 9, 0 }, { 10, 0 }, { 11, 0 } }
            } },
        rr = {
            RenderHair = {
                acts = { {
                        t = "Translate",
                        v = { 0, -20, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_hood",
                        shadow = true
                    } }
            },
            RenderBackHair = {
                acts = { {
                        t = "Translate",
                        v = { 0, -20, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wings",
                        shadow = true
                    } }
            }
        }
    },
    ["easterclouds.xml"] = {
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
                fx = 30,
                fy = 15
            },
            s_gardland = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 4,
                fy = 7
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_clouds",
                sprite = "s_clouds",
                time = 200,
                loop = true,
                auto = true,
                frames = { { 30, 15 }, { 31, 15 } }
            }, {
                t = "SpriteAnimation",
                name = "a_clouds2",
                sprite = "s_clouds2",
                time = 200,
                loop = true,
                auto = true,
                frames = { { 31, 15 }, { 30, 15 } }
            } },
        ps = {
            ps_cloud_1 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -6 }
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
                            v = 2.3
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
                            min = { -14, -2 },
                            max = { 14, 5 }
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 5
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.75,
                            max = 1.25
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -5, -1 },
                            max = { 5, 1 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 0.9 }, { 0.7, 0.9 }, { 1, 0 } }
                        } }
                }
            },
            ps_cloud_2 = {
                updateStage = "AddClothingParticles",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 2, -16 }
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
                            v = 2.6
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
                            min = { 15, -6 },
                            max = { -15, 6 }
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
                            n = "isBackgroundParticle",
                            v = true
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 5
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 0.75,
                            max = 1.25
                        }, {
                            k = "Random",
                            n = "initialVelocity",
                            min = { -5, -1 },
                            max = { 5, 1 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.3, 0.9 }, { 0.7, 0.9 }, { 1, 0 } }
                        } }
                }
            }
        },
        rr = {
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
                    } }
            },
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_gardland",
                        align = "DOWN_CENTER",
                        off = { 0, 0 }
                    } }
            }
        }
    },
    ["eclipsewings.xml"] = {
        sp = {
            s_wings = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 4,
                fy = 6
            },
            s_flare = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 8,
                fy = 6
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
                frames = { { 4, 6 }, { 5, 6 }, { 6, 6 }, { 7, 6 } }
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
                            kf = { { 0, 1 }, { 0.45, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.3, 0.3 }, { 1, 1.1, 1.1 } }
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
                            kf = { { 0, 1 }, { 0.45, 1 }, { 1, 0 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.3, 0.3 }, { 1, 1.1, 1.1 } }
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
    ["edward.xml"] = {
        sp = {
            s_pendant = {
                s = "player_cosmetics3.png",
                w = 32,
                h = 32,
                fx = 31,
                fy = 26
            },
            s_transform = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 3
            },
            s_flash = {
                s = "tf_page4.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 4
            },
            s_slash = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 6,
                fy = 4
            },
            s_shard = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 8,
                fy = 4
            },
            s_hit = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 11,
                fy = 0
            },
            s_break = {
                s = "particles_large15.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 0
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
                frames = { { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 }, { 7, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_walk",
                sprite = "s_transform",
                time = 600,
                loop = true,
                onState = "Main.Walk",
                frames = { { 8, 3 }, { 9, 3 }, { 10, 3 }, { 11, 3 }, { 12, 3 }, { 13, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_jump",
                sprite = "s_transform",
                time = 100,
                loop = true,
                onState = "Main.Jump",
                frames = { { 14, 3 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_fall",
                sprite = "s_transform",
                time = 200,
                loop = true,
                onState = "Main.Fall",
                frames = { { 15, 3 }, { 15, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punch",
                sprite = "s_transform",
                time = 1100,
                loop = true,
                onState = "Main.PunchOnGround",
                frames = { { 0, 4 }, { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 4 }, { 5, 4 }, { 6, 4 }, { 7, 4 }, { 8, 4 }, { 9, 4 }, { 10, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchFallJump",
                sprite = "s_transform",
                time = 400,
                loop = true,
                onState = "Main.PunchInAir",
                frames = { { 12, 4 }, { 13, 4 }, { 14, 4 }, { 15, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_shards",
                sprite = "s_shard",
                frames = { { 8, 4 }, { 9, 4 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_punchParticles",
                sprite = "s_slash",
                frames = { { 6, 4 }, { 7, 4 } }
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
            IncludeAllActions = false,
            IgnoreDefaultDamagedTileEffect = true,
            AllowChangePunchType = true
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
            },
            p_hit = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.5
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
                            v = 0.5
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 360
                        } }
                }
            },
            p_punch = {
                updateStage = "OnPunchStart",
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 10, -26 }
                        }, {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    alternateSpriteFrameWithPunch = true,
                    autoLifeTimeToTarget = true,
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
                            n = "rotateWithVelocity",
                            v = true
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 2, 2 }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.8, 1 }, { 1, 0 } }
                        }, {
                            k = "RandomRadial",
                            n = "initialVelocity",
                            aMin = 0,
                            aMax = 0,
                            rMin = 160,
                            rMax = 160,
                            useFacing = false
                        } }
                }
            },
            ps_hitEmbers = {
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
                            v = "s_shard"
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
                        } }
                }
            }
        },
        rr = {
            RenderChestItem = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_pendant",
                        align = "DOWN_CENTER"
                    } }
            },
            RenderTransform = {
                acts = { {
                        t = "SpriteRender",
                        name = "s_transform",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, -8 }
                    } }
            },
            OnDamagedTile = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsItemTransformed",
                                    v = false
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
                                    t = "IsItemTransformed",
                                    v = false
                                } }
                        }
                    } }
            }
        },
        ts = {
            s = "particles12.png",
            FrameCount = 4,
            EndFrame = { 9, 5 }
        }
    },
    ["eldritchspawn.xml"] = {
        sp = {
            s_tentacle = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 26,
                fy = 16
            },
            s_mist = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 6,
                fy = 12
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
                fy = 12
            },
            s_chest = {
                s = "player_cosmetics4.png",
                w = 32,
                h = 32,
                fx = 19,
                fy = 7
            },
            s_pet = {
                s = "p_espawn.png",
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
                frames = { { 26, 16 }, { 27, 16 }, { 28, 16 }, { 29, 16 }, { 30, 16 }, { 31, 16 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_cthuluAttack",
                sprite = "s_cthulu",
                time = 600,
                loop = true,
                onState = "PunchAnim.Start|PunchAnim.Continue|PunchAnim.End",
                frames = { { 0, 12 }, { 1, 12 }, { 2, 12 }, { 3, 12 }, { 4, 12 }, { 5, 12 } }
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
                name = "a_Attack",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 4, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Motion.Down",
                frames = { { 3, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Idle",
                sprite = "s_pet",
                time = 400,
                loop = true,
                onState = "Motion.None",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_pet",
                time = 100,
                loop = true,
                onState = "Motion.Up",
                frames = { { 2, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Move",
                sprite = "s_pet",
                time = 600,
                loop = true,
                onState = "Motion.Horizontal",
                frames = { { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 0, 1 }, { 1, 1 } }
            }
        },
        sm = {
            {
                name = "Motion",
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
            },
            {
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
            }
        },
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
            },
            UpdatePet = {
                acts = { {
                        t = "ContextUpdate",
                        type = "SetPetWalkRunJump",
                        sets = {
                            ["PetWalkRunJump.minSpeed"] = 500,
                            ["PetWalkRunJump.distSpeedMult"] = 20
                        }
                    } }
            }
        }
    },
    ["enbarrtheflowingmane.xml"] = {
        sp = {
            foot1_Sprite = {
                s = "player_feet16.png",
                w = 32,
                h = 32
            },
            foot2_Sprite = {
                s = "player_feet16.png",
                w = 32,
                h = 32
            },
            splash_Sprite = {
                s = "particles11.png",
                w = 32,
                h = 32
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "foot1_Idle",
                sprite = "foot1_Sprite",
                time = 800,
                loop = true,
                onAction = "IDLE|PUNCH",
                frames = { { 1, 20 }, { 2, 20 }, { 3, 20 }, { 4, 20 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Idle",
                sprite = "foot2_Sprite",
                time = 800,
                loop = true,
                onAction = "IDLE|PUNCH",
                frames = { { 1, 21 }, { 2, 21 }, { 3, 21 }, { 4, 21 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Move",
                sprite = "foot1_Sprite",
                time = 400,
                loop = true,
                onAction = "WALK",
                frames = { { 1, 20 }, { 1, 18 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Move",
                sprite = "foot2_Sprite",
                time = 400,
                loop = true,
                onAction = "WALK",
                frames = { { 1, 21 }, { 1, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Swim",
                sprite = "foot1_Sprite",
                time = 400,
                loop = true,
                onAction = "SWIM",
                frames = { { 1, 20 }, { 1, 18 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Swim",
                sprite = "foot2_Sprite",
                time = 400,
                loop = true,
                onAction = "SWIM",
                frames = { { 1, 21 }, { 1, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Jump",
                sprite = "foot1_Sprite",
                onAction = "JUMP",
                frames = { { 2, 18 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Jump",
                sprite = "foot2_Sprite",
                onAction = "JUMP",
                frames = { { 2, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot1_Fall",
                sprite = "foot1_Sprite",
                onAction = "FALL",
                frames = { { 3, 18 } }
            },
            {
                t = "SpriteAnimation",
                name = "foot2_Fall",
                sprite = "foot2_Sprite",
                onAction = "FALL",
                frames = { { 3, 19 } }
            },
            {
                t = "SpriteAnimation",
                name = "splash_Sprites",
                sprite = "splash_Sprite",
                time = 500,
                auto = false,
                frames = { { 28, 16 }, { 29, 16 }, { 30, 16 }, { 31, 16 } }
            }
        },
        opt = {
            ClothingOffsetFromShoes = -7,
            IsToRenderPants = true,
            IgnoreDefaultDamagedTileEffect = true,
            IsVehicle = true,
            IsHorse = true,
            IsSurfboard = true,
            IncludeAllActions = true
        },
        ps = {
            splash_particle = {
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
                            v = 3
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
                            v = 0.2
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -8 }
                        } }
                },
                pt = {
                    p = { {
                            k = "Random",
                            n = "offset",
                            min = { -15, 0 },
                            max = { 15, 0 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "splash_Sprite"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.8
                        }, {
                            k = "Set",
                            n = "initialScale",
                            v = { 1, 1 }
                        }, {
                            k = "Select",
                            n = "finalAlpha",
                            vals = { 1, 0, 0 }
                        }, {
                            k = "Set",
                            n = "initialAlpha",
                            v = 0
                        }, {
                            k = "Set",
                            n = "interpolateAlpha",
                            v = true
                        } }
                }
            }
        },
        rr = {
            RenderShoes = {
                acts = { {
                        t = "SpriteRender",
                        name = "foot1_Sprite",
                        alignL = "DOWN_LEFT",
                        alignR = "DOWN_RIGHT",
                        off = { 2, 8 }
                    }, {
                        t = "SpriteRender",
                        name = "foot2_Sprite",
                        alignL = "DOWN_RIGHT",
                        alignR = "DOWN_LEFT",
                        off = { 2, 8 }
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
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    }, {
                        t = "ParticleSystemUpdate",
                        onAction = "IDLE|WALK|PUNCH|SWIM",
                        name = "splash_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "splash_particle"
                    } }
            }
        }
    },
    ["enchantedforestaura.xml"] = {
        sp = {
            s_foot1 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 26
            },
            s_foot2 = {
                s = "player_feet16.png",
                w = 32,
                h = 32,
                fx = 9,
                fy = 27
            },
            s_moon = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 25,
                fy = 16
            },
            s_trees = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 12,
                fy = 10
            },
            s_grass = {
                s = "particles_large17.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 9
            },
            s_firefly = {
                s = "particles12.png",
                w = 32,
                h = 32,
                fx = 24,
                fy = 16
            }
        },
        an = { {
                t = "SpriteAnimation",
                name = "a_trees",
                sprite = "s_trees",
                time = 800,
                loop = true,
                auto = true,
                frames = { { 12, 10 }, { 13, 10 }, { 14, 10 }, { 15, 10 } }
            }, {
                t = "SpriteAnimation",
                name = "a_firefly",
                sprite = "s_firefly",
                time = 600,
                loop = true,
                auto = true,
                frames = { { 23, 16 }, { 24, 16 } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_grass",
                sprite = "s_grass",
                time = 10000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.75 }, { 1, 0.75 } }
                    } }
            } },
        opt = {
            UserNameOffset = 20,
            IgnorePunchTypeCheck = true
        },
        var = {
            leftFootYPos = { 0, 0, 0 },
            rightFootYPos = { 0, 0, 0 }
        },
        ps = {
            ps_fireflies_back = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 2.3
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
                            k = "Random",
                            n = "offset",
                            min = { -16, -32 },
                            max = { 16, -16 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_firefly"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 1 }, { 0.9, 1 }, { 1, 0 } }
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 1,
                            max = 1.5
                        }, {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { 5, 5 }, { 5, -5 }, { -5, 5 }, { -5, -5 } }
                        }, {
                            k = "Select",
                            n = "finalVelocity",
                            vals = { { 5, 5 }, { 5, -5 }, { -5, 5 }, { -5, -5 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        } }
                }
            },
            ps_fireflies_front = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -16 }
                        }, {
                            k = "Set",
                            n = "emissionInterval",
                            v = 2.3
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
                            k = "Random",
                            n = "offset",
                            min = { -16, -32 },
                            max = { 16, -16 }
                        }, {
                            k = "Set",
                            n = "sprite",
                            v = "s_firefly"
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
                            n = "isBackgroundParticle",
                            v = false
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 5
                        }, {
                            k = "Random",
                            n = "initialScale",
                            min = 1,
                            max = 1.5
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 0 }, { 0.25, 1 }, { 0.9, 1 }, { 1, 0 } }
                        }, {
                            k = "Select",
                            n = "initialVelocity",
                            vals = { { 5, 5 }, { 5, -5 }, { -5, 5 }, { -5, -5 } }
                        }, {
                            k = "Select",
                            n = "finalVelocity",
                            vals = { { 5, 5 }, { 5, -5 }, { -5, 5 }, { -5, -5 } }
                        }, {
                            k = "Set",
                            n = "interpolateVelocity",
                            v = true
                        } }
                }
            }
        },
        rr = {
            AddClothingParticles = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_fireflies_back"
                    }, {
                        t = "ParticleSystemUpdate",
                        name = "ps_fireflies_front"
                    } }
            },
            RenderBehind = {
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
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_moon",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 16, -52 }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_fireflies_back"
                    }, {
                        t = "SpriteRender",
                        name = "s_trees",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, -28 }
                    }, {
                        t = "ParticleSystemRender",
                        name = "ps_fireflies_front"
                    } }
            },
            RenderShoes = {
                acts = { {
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
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    }, {
                        t = "SpriteRender",
                        name = "s_grass",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        off = { 0, 5 }
                    } }
            }
        }
    },
    ["enja_idle.xml"] = {
        sp = {
            samurai_idle = {
                s = "enja_idle.png",
                w = 160,
                h = 160
            },
            s_tileHit = {
                s = "enja_particle.png",
                w = 192,
                h = 192
            },
            s_respawn = {
                s = "enja_idle.png",
                w = 160,
                h = 160
            },
            s_DestroyImpact = {
                s = "enja_particle.png",
                w = 192,
                h = 192
            }
        },
        an = {
            {
                t = "SpriteAnimation",
                name = "a_DestroyImpact",
                sprite = "s_DestroyImpact",
                time = 300,
                frames = { { 1, 1 }, { 2, 1 }, { 3, 1 }, { 0, 2 }, { 1, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "a_Attack_particle",
                sprite = "s_tileHit",
                time = 200,
                loop = true,
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 0, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "samurai_Idle_Animation",
                sprite = "samurai_idle",
                time = 1200,
                loop = true,
                onState = "Motion.Idle",
                frames = { { 0, 0 }, { 1, 0 }, { 2, 0 }, { 3, 0 }, { 4, 0 }, { 5, 0 }, { 6, 0 }, { 7, 0 }, { 8, 0 }, { 0, 1 }, { 1, 1 }, { 2, 1 }, { 3, 1 }, { 4, 1 } }
            },
            {
                t = "SpriteAnimation",
                name = "samurai_Punch_Animation",
                sprite = "samurai_idle",
                time = 500,
                loop = false,
                onState = "Motion.Punch",
                frames = { { 2, 5 }, { 3, 5 }, { 4, 5 }, { 5, 5 }, { 6, 5 }, { 7, 5 }, { 8, 5 }, { 0, 6 }, { 1, 6 }, { 2, 6 }, { 3, 6 }, { 4, 6 }, { 5, 6 }, { 6, 6 }, { 7, 6 }, { 8, 6 }, { 0, 7 }, { 1, 7 }, { 2, 7 }, { 3, 7 } }
            },
            {
                t = "SpriteAnimation",
                name = "samurai_Jump_Animation",
                sprite = "samurai_idle",
                time = 300,
                loop = false,
                onState = "Motion.Jump",
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 }, { 5, 2 }, { 6, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "samurai_Fall_Animation",
                sprite = "samurai_idle",
                time = 400,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 7, 2 } }
            },
            {
                t = "SpriteAnimation",
                name = "samurai_Respawn_Animation",
                sprite = "s_respawn",
                time = 1600,
                loop = false,
                frames = { { 8, 2 }, { 0, 3 }, { 1, 3 }, { 2, 3 }, { 3, 3 }, { 4, 3 }, { 5, 3 }, { 6, 3 }, { 7, 3 }, { 8, 3 }, { 0, 4 }, { 1, 4 }, { 2, 4 }, { 6, 4 }, { 1, 5 } }
            },
            {
                t = "SpriteAnimation",
                name = "samurai_Walk_Animation",
                sprite = "samurai_idle",
                time = 300,
                loop = true,
                onState = "Motion.Move",
                frames = { { 5, 1 }, { 6, 1 }, { 7, 1 }, { 8, 1 } }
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
            },
            {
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
            }
        },
        opt = {
            JumpEndStateRange = 100,
            ClothingOffsetFromShoes = 10000,
            IsRidingBird = true,
            IsVehicle = true,
            UserNameOffset = 20,
            RenderShoesWithMermaidTail = true,
            ShoesHidesBodyLegs = true,
            IsToRenderPants = false,
            IgnoreDefaultDamagedTileEffect = true,
            IgnoreDefaultDestroyedTileEffect = true,
            HasDeathParticles = true,
            HideAvatarOnDeath = true,
            HideAngelOnDeath = true
        },
        ps = {
            ps_tileHit = {
                updateStage = "OnDamagedTile",
                em = {
                    p = { {
                            k = "Set",
                            n = "particlesPerEmission",
                            v = 1
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -73 }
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
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_tileHit"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "ADDITIVE"
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.6, 0.6 }, { 1, 0.6, 0.6 } }
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 0, 1 }, { 0.65, 1 }, { 1, 0 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 0.3
                        }, {
                            k = "Random",
                            n = "initialAngle",
                            min = 0,
                            max = 0
                        } }
                }
            },
            DeathParticle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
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
                            n = "particlesPerEmission",
                            v = 1
                        } }
                },
                pt = {
                    p = { {
                            k = "Set",
                            n = "sprite",
                            v = "s_respawn"
                        }, {
                            k = "Set",
                            n = "offset",
                            v = { 0, -9 }
                        }, {
                            k = "Set",
                            n = "renderAlignment",
                            v = "CENTER"
                        }, {
                            k = "Set",
                            n = "blendingMode",
                            v = "PREMULTIPLIED_ALPHA"
                        }, {
                            k = "Curve",
                            n = "initialAlpha",
                            kf = { { 1, 0.6, 0.6 }, { 1, 0.6, 0.6 } }
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 1, 0.6, 0.6 }, { 1, 0.6, 0.6 } }
                        }, {
                            k = "Set",
                            n = "lifeTime",
                            v = 1.5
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
                            max = 0
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 1, 1 }, { 1, 1, 1 } }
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
                        onState = "Motion.Idle",
                        name = "samurai_idle",
                        shadow = true,
                        off = { 0, -10020 },
                        scale = { 0.6, 0.6 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Punch",
                        name = "samurai_idle",
                        shadow = true,
                        off = { 0, -10033 },
                        scale = { 0.6, 0.6 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Move|Motion.Jump|Motion.Fall",
                        name = "samurai_idle",
                        shadow = true,
                        off = { 0, -10026 },
                        scale = { 0.6, 0.6 }
                    } }
            },
            RenderShoes = {
                acts = { {
                        t = "StopIf",
                        cond = {
                            mode = "or",
                            list = { {
                                    t = "IsSitting",
                                    v = false
                                }, {
                                    t = "IsSleepingOnaBed",
                                    v = false
                                }, {
                                    t = "IsWearing",
                                    v = "ITEM_ID_TACTICAL_STEALTH_DEVICE",
                                    slot = "SHIRT"
                                } }
                        }
                    } }
            },
            OnKilled = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "DeathParticle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "DeathParticle"
                    } }
            },
            OnDestroyedTile = {
                acts = { {
                        t = "ParticleSystemUpdate",
                        name = "ps_destroyImpact"
                    } }
            }
        }
    },
    ["erwinherssaijoowazamono.xml"] = {
        sp = {
            sword_Sprite = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 6,
                fy = 1
            },
            sword_glowing_Sprite = {
                s = "player_longhanditem4.png",
                w = 64,
                h = 32,
                fx = 7,
                fy = 1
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
                t = "SpriteCurveAnimation",
                name = "sword_glowing_Sprite_idle",
                sprite = "sword_glowing_Sprite",
                time = 5000,
                loop = true,
                onAction = "IDLE|WALK|FALL|JUMP",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0 }, { 0.2, 0 }, { 0.4, 1 }, { 0.8, 1 }, { 1, 0 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "sword_glowing_Sprite_punch",
                sprite = "sword_glowing_Sprite",
                time = 100,
                loop = true,
                onAction = "PUNCH",
                curves = { {
                        name = "alpha",
                        kf = { { 0, 1 }, { 1, 1 } }
                    } }
            }, {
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
            } },
        opt = {
            HideParticlesOnTransform = false,
            IgnoreDefaultDestroyedTileEffect = true,
            PunchSoundOverride = "HAND"
        },
        ps = {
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
                            min = 0.2,
                            max = 0.5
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
                    }, {
                        t = "SpriteRender",
                        name = "sword_glowing_Sprite",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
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
            SwitchOffClothingParticles = {
                acts = { {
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
    ["evanescia.xml"] = {
        sp = {
            s_body = {
                s = "evanescia_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 0
            },
            s_slash = {
                s = "evanescia_model.png",
                w = 64,
                h = 64,
                fx = 0,
                fy = 5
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
                frames = { { 0, 2 }, { 1, 2 }, { 2, 2 }, { 3, 2 }, { 4, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Jump",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 1, 1 }, { 2, 1 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Fall",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 0, 3 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Punch",
                sprite = "s_body",
                time = 250,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 3, 4 }, { 4, 4 } }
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
    ["evernight.xml"] = {
        sp = {
            s_body = {
                s = "evernight_model.png",
                w = 64,
                h = 96,
                fx = 0,
                fy = 0
            },
            s_attack = {
                s = "evernight_attacks.png",
                w = 160,
                h = 96,
                fx = 0,
                fy = 0
            },
            s_attackparticle = {
                s = "evernight_model.png",
                w = 64,
                h = 96,
                fx = 0,
                fy = 3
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
                name = "a_Jump",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Jump",
                frames = { { 1, 0 } }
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
                name = "a_Fall",
                sprite = "s_body",
                time = 300,
                loop = true,
                onState = "Motion.Fall",
                frames = { { 0, 2 } }
            }, {
                t = "SpriteAnimation",
                name = "a_Punch",
                sprite = "s_attack",
                time = 250,
                loop = true,
                onState = "Motion.Punch",
                frames = { { 0, 1 }, { 0, 2 }, { 0, 0 } }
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
            attack_particle = {
                em = {
                    p = { {
                            k = "Set",
                            n = "offset",
                            v = { 0, -32 }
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
                            v = "s_attackparticle"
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
                            v = 0.35
                        }, {
                            k = "Curve",
                            n = "initialScale",
                            kf = { { 0, 0.8, 0.8 }, { 1, 1.1, 1.1 } }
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
                        onState = "Motion.Idle",
                        name = "s_body",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Move",
                        name = "s_body",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Jump",
                        name = "s_body",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Fall",
                        name = "s_body",
                        align = "DOWN_CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        off = { 0, 0 }
                    }, {
                        t = "SpriteRender",
                        onState = "Motion.Punch",
                        name = "s_attack",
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
                        name = "attack_particle"
                    } }
            },
            SwitchOffClothingParticles = {
                acts = { {
                        t = "ParticleSystemOff",
                        name = "attack_particle"
                    } }
            }
        },
        ts = {
            s = "firefly_particle.png",
            FrameCount = 3,
            EndFrame = { 7, 1 }
        }
    },
    ["farmeraura.xml"] = {
        sp = {
            s_glow = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 15,
                fy = 5
            },
            s_wheat = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 13,
                fy = 5
            },
            s_carrot = {
                s = "particles_large18.png",
                w = 64,
                h = 64,
                fx = 14,
                fy = 5
            }
        },
        an = { {
                t = "SpriteCurveAnimation",
                name = "a_glow",
                sprite = "s_glow",
                time = 10000,
                loop = true,
                auto = true,
                curves = { {
                        name = "alpha",
                        kf = { { 0, 0.5 }, { 0.45, 1 }, { 0.55, 1 }, { 1, 0.5 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_wheat",
                sprite = "s_wheat",
                time = 10000,
                loop = true,
                auto = true,
                curves = { {
                        name = "rotation",
                        kf = { { 0, 0 }, { 1, -360 } }
                    } }
            }, {
                t = "SpriteCurveAnimation",
                name = "a_carrot",
                sprite = "s_carrot",
                time = 10000,
                loop = true,
                auto = true,
                curves = { {
                        name = "rotation",
                        kf = { { 0, 0 }, { 1, 360 } }
                    } }
            } },
        opt = {
            IgnorePunchTypeCheck = true,
            DisableDefaultAncestralParticleEffects = true,
            UserNameOffset = 16
        },
        rr = {
            RenderBehind = {
                val = "playerCenter",
                acts = { {
                        t = "ContextUpdate",
                        type = "SetFlip",
                        sets = {
                            flip = { 0, 0 }
                        }
                    }, {
                        t = "Translate",
                        v = { 0, -28, 0 }
                    }, {
                        t = "SpriteRender",
                        name = "s_glow",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false,
                        scale = { 1.5, 1.5 }
                    }, {
                        t = "Scale",
                        v = { 0.9, 0.9, 1 }
                    }, {
                        t = "SpriteRender",
                        name = "s_wheat",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    }, {
                        t = "SpriteRender",
                        name = "s_carrot",
                        align = "CENTER",
                        blend = "PREMULTIPLIED_ALPHA",
                        shadow = false
                    } }
            }
        }
    }
};