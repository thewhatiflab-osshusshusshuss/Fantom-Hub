local function geniter(f, s, c)
	if type(f) == "table" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		else
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))
		c = r[1]
		return r[1] ~= nil, table.unpack(r, 1, r.n)
	end
end

local Players, TweenService, UserInputService, RunService, HttpService, TeleportService, MarketplaceService, ReplicatedStorage, TextService, CoreGui
local localPlayer, tbl, tbl2, tbl3, tbl4, tbl5, v, flag, tbl6, tbl7
local tbl8, fn, fn2, fn3, fn4, fn5, fn6, fn7, fn8, fn9
local fn10, fn11, fn12, fn13, fn14
local n, n2, ScreenGui

do
	Players = game:GetService("Players")
	TweenService = game:GetService("TweenService")
	UserInputService = game:GetService("UserInputService")
	RunService = game:GetService("RunService")
	HttpService = game:GetService("HttpService")
	TeleportService = game:GetService("TeleportService")
	MarketplaceService = game:GetService("MarketplaceService")
	ReplicatedStorage = game:GetService("ReplicatedStorage")
	TextService = game:GetService("TextService")
	CoreGui = game:GetService("CoreGui")
	localPlayer = Players.LocalPlayer
	local ok, result = pcall(getfenv)

	if ok and type(result) == "table" then
		tbl = result
	else
		tbl = {}
	end

	local tbl9 = { "Blocking", "Block", "IsBlocking", "Guarding" }
	local tbl10 = { "Parry", "Counter", "Countering" }
	local tbl11 = { Blocking = true, Block = true, BlockShield = true }

	local tbl12 = {
		Counter = true,
		HunterCounter = true,
		AtomicCounter = true,
		AbsoluteImmortal = true,
		Parry = true,
	}

	local tbl13 = { ["10470389827"] = true, ["13380778193"] = true }

	local tbl14 = {
		BeingLaunched = true,
		Ragdoll = true,
		RagdollSim = true,
		KnockedDown = true,
		Hit = true,
		HitBy = true,
		Stun = true,
		Stunned = true,
		Slowed = true,
		M1Stun = true,
		StopActions = true,
		NoJump = true,
		Launched = true,
		Freeze = true,
		Grabbed = true,
		Lethal = true,
	}

	local tbl15 = { "Live", "Dummies", "NPCs", "Enemies", "Training" }

	local function fn15(instance)
		local humanoidRootPart = instance:FindFirstChild("HumanoidRootPart")

		if not humanoidRootPart then
			humanoidRootPart = instance:FindFirstChild("UpperTorso")

			if not humanoidRootPart then
				humanoidRootPart = instance:FindFirstChild("LowerTorso")
				if not humanoidRootPart then
					return (instance:FindFirstChild("Torso"))
				end
			end
		end

		return humanoidRootPart
	end

	local function fn16(arg, arg2)
		return arg:match("%f[%a]" .. arg2 .. "%f[%A]") ~= nil
	end

	tbl2 = {
		Name = "L3ethality Hub",
		Version = "v1.9",
		Mode = "Universal",
		Changelog = {
			{
				version = "v1.9.1",
				notes = {
					"Block & autoblock detection for Dash Path and all Techs",
					"Perform radius & anti-miss hit check (no dash on whiff)",
					"Lag-free GIF pipeline with 10 MB cap",
					"Spacious Settings layout & smoother UI interactions",
				},
			},
			{
				version = "v1.9 HD",
				notes = {
					"HD background & GIF pipeline (up to 512px, Giphy/Tenor full-res)",
					"360-degree background rotation & direction quick buttons",
					"High-contrast frosted tabs & header buttons over any background",
					"Removed offscreen CanvasGroup blur & idle frame loops",
				},
			},
			{
				version = "v1.9",
				notes = {
					"Liquid glass red UI, mobile responsive",
					"New glass welcome intro & pill toggle bar",
					"Fixed Trinity Dash & Grave Dash detection",
					"Updated icons & balanced sidebar tabs",
				},
			},
		},
		Combat = {
			BlockDetect = true,
			RequireHit = true,
			Radius = 16,
			Anims = {
				frontDash = "10479335397",
				rsideDash = "10480793962",
				lsideDash = "10480796021",
				uppercut = "10503381238",
				euppercut = "13379003796",
				backDash = "10491993682",
				lethal = "12296113986",
			},
		},
		IsTargetCountering = function(instance)
			if instance then
				if instance.Parent then
					for _, v2 in ipairs(tbl10) do
						if instance:GetAttribute(v2) == true then
							return true
						end
					end

					for _, child in ipairs(instance:GetChildren()) do
						if tbl12[child.Name] then
							return true
						end
					end

					local humanoid = instance:FindFirstChildOfClass("Humanoid")

					if humanoid then
						local animator = humanoid:FindFirstChildOfClass("Animator")

						if animator then
							for _, v2 in ipairs(animator:GetPlayingAnimationTracks()) do
								if v2.IsPlaying and not (v2.WeightCurrent <= 0.05) then
									local animation = v2.Animation
									local str = ((animation and animation.Name or "") .. " " .. (v2.Name or "")):lower()
									if fn16(str, "parry") then
										return true
									end

									if fn16(str, "counter") then
										return true
									end
								end
							end

							return false
						end
					end

					return false
				end

				return false
			end

			return false
		end,
		IsTargetBlocked = function(instance)
			if instance then
				if instance.Parent then
					if tbl2.IsTargetCountering(instance) then
						return true
					end

					for _, v2 in ipairs(tbl9) do
						if instance:GetAttribute(v2) == true then
							return true
						end
					end

					for _, child in ipairs(instance:GetChildren()) do
						if tbl11[child.Name] then
							return true
						end

						if child:IsA("ForceField") then
							return true
						end
					end

					local humanoid = instance:FindFirstChildOfClass("Humanoid")

					if humanoid then
						local animator = humanoid:FindFirstChildOfClass("Animator")

						if animator then
							for _, v2 in ipairs(animator:GetPlayingAnimationTracks()) do
								if v2.IsPlaying and not (v2.WeightCurrent <= 0.05) then
									local animation = v2.Animation

									if animation then
										local animationId = animation.AnimationId

										if animationId then
											local v3 = string.match(animationId, "%d+")
											if v3 and tbl13[v3] then
												return true
											end
										end
									end

									local str = ((animation and animation.Name or "") .. " " .. (v2.Name or "")):lower()
									if fn16(str, "block") then
										return true
									end

									if fn16(str, "blocking") then
										return true
									end

									if fn16(str, "guard") then
										return true
									end

									if fn16(str, "guarding") then
										return true
									end
								end
							end

							return false
						end
					end

					return false
				end

				return false
			end

			return false
		end,
		IsFinisherActive = function(instance, instance2)
			local finisher = "Finisher"

			if instance2 then
				if instance2:GetAttribute(finisher) == true then
					return true
				end

				if instance2:GetAttribute("Executing") == true then
					return true
				end
			end

			if instance then
				local humanoid = instance:FindFirstChildOfClass("Humanoid")

				if humanoid then
					if humanoid.Health <= 0 then
						return true
					end

					if humanoid:GetState() ~= Enum.HumanoidStateType.Dead then
						if instance:GetAttribute(finisher) ~= true then
							if instance:GetAttribute("Finished") ~= true then
								if instance:GetAttribute("Executed") ~= true then
									if instance:GetAttribute("BeingFinished") ~= true then
										if instance:GetAttribute("DeathCutscene") ~= true then
											local flag2 = instance:FindFirstChild(finisher) ~= nil
											local flag21

											if not flag2 then
												flag21 = instance:FindFirstChild("BeingFinished") ~= nil
												if not flag21 then
													return instance:FindFirstChild("DeathCutscene") ~= nil
												end
											end

											return true
										end

										return true
									end

									return true
								end

								return true
							end

							return true
						end

						return true
					end

					return true
				end

				return true
			end

			return false
		end,
		FindTargetInRadius = function(huge, vector)
			local character = localPlayer.Character

			if character then
				local v2 = fn15(character)

				if v2 then
					local position = v2.Position
					local x = position.X
					local y = position.Y
					local z = position.Z
					local flag2 = vector and vector.Magnitude > 0.0001
					local n3 = 0
					local n4 = 0
					local v7, v8

					if flag2 then
						local x2 = vector.X
						local z2 = vector.Z
						local v3 = math.sqrt(x2 * x2 + z2 * z2)
						local n5, n6

						if v3 > 0.0001 then
							n5 = x2 / v3
							n6 = z2 / v3
						else
							n5 = 0
							n6 = 0
							flag2 = false
						end

						v7 = n5
						v8 = n6
					else
						v7 = n3
						v8 = n4
					end

					local v9 = flag2
					huge = huge or math.huge
					local v3 = huge * huge
					local model2
					local v10
					local humanoid2
					local huge2 = math.huge
					local huge3 = math.huge
					local tbl16 = {}

					local function fn17(model)
						if not model then
							return
						end

						if tbl16[model] then
							return
						end

						if not (model ~= character and model:IsA("Model")) then
							return
						end

						tbl16[model] = true
						local humanoid = model:FindFirstChildOfClass("Humanoid")
						local v4 = fn15(model)
						if not humanoid then
							return
						end

						if humanoid.Health <= 0 then
							return
						end

						if v4 then
							local position2 = v4.Position
							local n5 = position2.X - x
							local n6 = position2.Y - y
							local n7 = position2.Z - z
							local n8 = n5 * n5 + n7 * n7
							local v5 = n8 + n6 * n6
							if v5 <= 0.01 then
								return
							end

							if v3 < n8 and v3 < v5 then
								return
							end
							local v6 = math.sqrt(n8)
							local n9 = math.min(v6, math.sqrt(v5))
							local v11

							if v9 then
								if v6 > 0.5 then
									v11 = n9 + (1 - (v7 * n5 + v8 * n7) / v6) * 10
								else
									v11 = n9
								end
							else
								v11 = n9
							end

							if v11 < huge3 then
								model2 = model
								v10 = v4
								humanoid2 = humanoid
								huge2 = n9
								huge3 = v11
							end
						end
					end

					for _, player in ipairs(Players:GetPlayers()) do
						if player ~= localPlayer and player.Character then
							fn17(player.Character)
						end
					end

					for _, v4 in ipairs(tbl15) do
						local instance = workspace:FindFirstChild(v4)

						if instance then
							for _, child in ipairs(instance:GetChildren()) do
								fn17(child)
							end
						end
					end

					return model2, v10, humanoid2, huge2
				end
			end

			return nil, nil, nil, math.huge
		end,
	}

	local function fn17(
		instance,
		attribute,
		attribute2,
		instance2,
		instance3,
		humanoid,
		health,
		health3,
		health4,
		y,
		flag5
	)
		if instance and instance:GetAttribute("LastM1Hitted") ~= attribute then
			return true
		end

		if localPlayer and localPlayer:GetAttribute("LastM1Hitted") ~= attribute2 then
			return true
		end
		local freeze = "Freeze"
		local lethal = "Lethal"

		if instance2 and instance2.Parent then
			if instance3 then
				if instance3.Parent then
					if humanoid then
						local n3 = math.max(health or 0, health3 or 0)

						if n3 > 0 then
							if humanoid.Health < n3 - 0.05 then
								return true
							end

							if health4 and health and health4 < health - 0.05 then
								return true
							end
						end

						local assemblyLinearVelocity = instance3.AssemblyLinearVelocity
						if assemblyLinearVelocity.Y > 4 then
							return true
						end

						if assemblyLinearVelocity.X * assemblyLinearVelocity.X + assemblyLinearVelocity.Z * assemblyLinearVelocity.Z > 196 then
							return true
						end

						if y and y + 0.45 < instance3.Position.Y then
							return true
						end

						if humanoid.PlatformStand then
							return true
						end
						local state = humanoid:GetState()
						if state == Enum.HumanoidStateType.Physics then
							return true
						end

						if state ~= Enum.HumanoidStateType.FallingDown then
							if state ~= Enum.HumanoidStateType.Ragdoll then
								for _, child in ipairs(instance2:GetChildren()) do
									if tbl14[child.Name] then
										return true
									end
								end

								if instance2:GetAttribute("BeingLaunched") ~= nil or instance2:GetAttribute("Ragdoll") ~= nil then
									return true
								end

								if instance2:GetAttribute("Stunned") ~= true then
									if instance2:GetAttribute("LastHit") ~= nil then
										return true
									end

									for _, child in ipairs(instance3:GetChildren()) do
										if child:IsA("BodyVelocity") then
											return true
										end

										if child:IsA("BodyPosition") then
											return true
										end

										if child:IsA("LinearVelocity") then
											return true
										end
									end

									local animator = humanoid:FindFirstChildOfClass("Animator")

									if animator then
										for _, v2 in ipairs(animator:GetPlayingAnimationTracks()) do
											local animation = v2.Animation
											local str = ((animation and animation.Name or "") .. " " .. (v2.Name or "")):lower()

											if str:find(
												"hit",
												1,
												true
											) or str:find("hurt", 1, true) or str:find("knock", 1, true) or str:find("launch", 1, true) or str:find("ragdoll", 1, true) then
												return true
											end

											if str:find("stun", 1, true) then
												return true
											end

											if str:find("slam", 1, true) then
												return true
											end

											if str:find("victim", 1, true) then
												return true
											end
										end

										if flag5 then
											if instance and (instance:FindFirstChild(lethal) ~= nil or instance:GetAttribute(lethal) == true or instance:FindFirstChild(freeze) ~= nil) or instance2:FindFirstChild(freeze) ~= nil or instance2:FindFirstChild(lethal) ~= nil then
												return true
											end

											if instance2:GetAttribute(lethal) ~= true then
												if instance2:FindFirstChild("Grabbed") ~= nil then
													return true
												end
												return false
											end

											return true
										end
									elseif flag5 then
										if instance and (instance:FindFirstChild(lethal) ~= nil or instance:GetAttribute(lethal) == true or instance:FindFirstChild(freeze) ~= nil) or instance2:FindFirstChild(freeze) ~= nil or instance2:FindFirstChild(lethal) ~= nil then
											return true
										end

										if instance2:GetAttribute(lethal) ~= true then
											if instance2:FindFirstChild("Grabbed") ~= nil then
												return true
											end
											return false
										end

										return true
									end

									return false
								end

								return true
							end

							return true
						end

						return true
					end

					return false
				end

				return false
			end

			return false
		end

		return false
	end

	function tbl2.WaitAndVerifyCombat(arg)
		local n3 = math.max(0, tonumber(arg.delay) or 0)
		local radius = tonumber(arg.radius) or tbl2.Combat.Radius
		local flag2 = arg.blockDetect ~= false
		local flag3 = arg.requireHit ~= false
		local flag4 = arg.requireTarget ~= false
		local flag5 = arg.isLethal == true
		local n4

		if flag5 then
			n4 = math.max(radius, 22)
		else
			n4 = radius
		end

		local isAlive = arg.isAlive
		local character = localPlayer.Character
		local missed = "missed"
		local blocked = "blocked"

		if character then
			local v2 = fn15(character)
			local humanoid = character:FindFirstChildOfClass("Humanoid")

			if v2 and humanoid then
				if humanoid.Health > 0 then
					local str = tostring(character:GetAttribute("Character") or ""):lower()
					local flag6 = str == "batter" or str == "metal bat" or character:FindFirstChild("Metal Bat") ~= nil
					local n5 = (flag5 or flag6) and 0.65 or 0.56
					local max = math.max
					local tonumber = tonumber

					local n6 = max(n3, tonumber(arg.maxHitWait) or n5)
					local attribute = character:GetAttribute("LastM1Hitted")
					local attribute2 = localPlayer and localPlayer:GetAttribute("LastM1Hitted") or nil
					local v6, v7, humanoid2 = tbl2.FindTargetInRadius(n4, arg.preferLook)
					local flag7, health

					if flag5 then
						flag7 = v6 ~= nil

						if humanoid2 then
							health = humanoid2.Health or nil
						else
							health = nil
						end
					else
						flag7 = false

						if humanoid2 then
							health = humanoid2.Health or nil
						else
							health = nil
						end
					end

					local health3 = health
					local health4 = health
					local y

					if v7 then
						y = v7.Position.Y or nil
					else
						y = nil
					end

					local now = os.clock()

					local function fn18()
						local v3, v4, v5 = tbl2.FindTargetInRadius(n4, arg.preferLook)
						if not (v3 and v3 ~= v6) then
							return
						end

						v6 = v3
						v7 = v4
						humanoid2 = v5

						if flag5 then
							flag7 = true
						end

						health = humanoid2 and humanoid2.Health or nil
						local health2 = health
						health3 = health
						health4 = health2
						y = v7 and v7.Position.Y or nil
					end

					local flag8 = false
					local now2
					local exitTo
					local character2, v3

					while true do
						local n7 = os.clock() - now

						if isAlive and not isAlive() then
							exitTo = 1
							break
						else
							character2 = localPlayer.Character

							if character2 then
								v3 = fn15(character2)
								local humanoid3 = character2:FindFirstChildOfClass("Humanoid")

								if v3 then
									if humanoid3 then
										if humanoid3.Health > 0 then
											if flag5 and (v6 and tbl2.IsFinisherActive(v6, character2) or flag7 and (not v6 or not v6.Parent)) then
												exitTo = 4
												break
											else
												if not v6 or not v6.Parent or not v7 then
													fn18()
												elseif v7.Parent then
													if not flag8 and n4 + 4 < (v7.Position - v3.Position).Magnitude then
														fn18()
													end
												else
													fn18()
												end

												if humanoid2 then
													local health2 = humanoid2.Health

													if not health3 or health2 > health3 then
														health3 = health2
													end

													if not health4 or health2 < health4 then
														health4 = health2
													end
												end

												if not flag8 and fn17(
													character2,
													attribute,
													attribute2,
													v6,
													v7,
													humanoid2,
													health,
													health3,
													health4,
													y,
													flag5
												) then
													flag8 = true
												end

												if flag2 then
													if v6 then
														if tbl2.IsTargetCountering(v6) then
															exitTo = 6
															break
														elseif not flag5 and not flag8 then
															if tbl2.IsTargetBlocked(v6) then
																now2 = now2 or os.clock()

																if os.clock() - now2 >= 0.14 then
																	exitTo = 7
																	break
																elseif n3 <= n7 then
																	if flag3 then
																		if flag8 or n6 <= n7 then
																			exitTo = 5
																			break
																		else
																			RunService.Heartbeat:Wait()
																			continue
																		end
																	else
																		exitTo = 5
																		break
																	end
																else
																	RunService.Heartbeat:Wait()
																	continue
																end
															else
																now2 = nil

																if n3 <= n7 then
																	if flag3 then
																		if flag8 or n6 <= n7 then
																			exitTo = 5
																			break
																		else
																			RunService.Heartbeat:Wait()
																			continue
																		end
																	else
																		exitTo = 5
																		break
																	end
																else
																	RunService.Heartbeat:Wait()
																	continue
																end
															end
														else
															now2 = nil

															if n3 <= n7 then
																if flag3 then
																	if flag8 or n6 <= n7 then
																		exitTo = 5
																		break
																	else
																		RunService.Heartbeat:Wait()
																		continue
																	end
																else
																	exitTo = 5
																	break
																end
															else
																RunService.Heartbeat:Wait()
																continue
															end
														end
													else
														now2 = nil

														if n3 <= n7 then
															if flag3 then
																if flag8 or n6 <= n7 then
																	exitTo = 5
																	break
																else
																	RunService.Heartbeat:Wait()
																	continue
																end
															else
																exitTo = 5
																break
															end
														else
															RunService.Heartbeat:Wait()
															continue
														end
													end
												else
													now2 = nil

													if n3 <= n7 then
														if flag3 then
															if flag8 or n6 <= n7 then
																exitTo = 5
																break
															else
																RunService.Heartbeat:Wait()
																continue
															end
														else
															exitTo = 5
															break
														end
													else
														RunService.Heartbeat:Wait()
														continue
													end
												end
											end
										else
											exitTo = 3
											break
										end
									else
										exitTo = 2
										break
									end
								end
							end

							break
						end
					end

					if exitTo == 1 then
						return false, "cancelled"
					end

					if exitTo == 2 then
						return false, "dead"
					end

					if exitTo == 3 then
						return false, "dead"
					end

					if exitTo == 4 then
						return false, "finisher"
					end

					if exitTo == 5 then
						if isAlive and not isAlive() then
							return false, "cancelled"
						end

						if flag5 and (v6 and tbl2.IsFinisherActive(v6, character2) or flag7 and (not v6 or not v6.Parent)) then
							return false, "finisher"
						end

						if not v6 or not v6.Parent or not v7 or not v7.Parent or not humanoid2 or humanoid2.Health <= 0 then
							fn18()
						end

						if flag4 and not (v6 and v6.Parent and v7 and v7.Parent and humanoid2 and humanoid2.Health > 0) then
							return false, "no_target"
						end

						if v6 and v7 then
							if n4 + (flag8 and 8 or 0) < (v7.Position - v3.Position).Magnitude then
								return false, "out_of_range"
							end

							if flag2 then
								if v6 then
									if tbl2.IsTargetCountering(v6) then
										return false, blocked
									end

									if not flag8 and tbl2.IsTargetBlocked(v6) then
										return false, blocked
									end

									if flag3 and not flag8 then
										return false, missed
									end
								elseif flag3 then
									if not flag8 then
										return false, missed
									end
								end
							elseif flag3 then
								if not flag8 then
									return false, missed
								end
							end
						elseif flag2 then
							if v6 then
								if tbl2.IsTargetCountering(v6) then
									return false, blocked
								end

								if not flag8 and tbl2.IsTargetBlocked(v6) then
									return false, blocked
								end

								if flag3 and not flag8 then
									return false, missed
								end
							elseif flag3 then
								if not flag8 then
									return false, missed
								end
							end
						elseif flag3 then
							if not flag8 then
								return false, missed
							end
						end

						return true, v6, flag8
					end

					if exitTo == 6 then
						return false, blocked
					end

					if exitTo == 7 then
						return false, blocked
					end
					return false, "dead"
				end

				return false, "dead"
			end
		end

		return false, "dead"
	end

	function tbl2.LethalConfirmed(arg)
		local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
		local toolName = "ToolName"

		if playerGui then
			local hotbar = playerGui:FindFirstChild("Hotbar", true)

			if hotbar then
				local flag2 = false

				for _, descendant in ipairs(hotbar:GetDescendants()) do
					local isGuiObject = descendant:IsA("GuiObject")
					local isGuiObject2
					local isGuiObject3
					local isGuiObject4

					if isGuiObject then
						isGuiObject2 = descendant.Name == "1"

						if not isGuiObject2 then
							isGuiObject3 = descendant.Name == "2"

							if not isGuiObject3 then
								isGuiObject4 = descendant.Name == "3"

								if isGuiObject4 then
								elseif descendant.Name ~= "4" then
									continue
								end
							end
						end
					else
						continue
					end

					local cooldown = descendant:FindFirstChild("Cooldown", true)
					local base = descendant:FindFirstChild("Base", true)
					local tool

					if base then
						tool = base:FindFirstChild(toolName, true)

						if tool then
							if not cooldown then
								continue
							end
						else
							tool = descendant:FindFirstChild(toolName, true)
							if not cooldown then
								continue
							end
						end
					else
						tool = descendant:FindFirstChild(toolName, true)
						if not cooldown then
							continue
						end
					end

					if cooldown:IsA("GuiObject") and tool and tool:IsA("TextLabel") and (tool.Text or ""):lower():find(
						"lethal",
						1,
						true
					) then
						if cooldown.Visible then
							flag2 = true
							if cooldown.Size.Y.Scale <= 0.05 then
								return true
							end
							continue
						end

						return true
					end
				end

				if flag2 then
					if arg and arg.IsPlaying then
						return true
					end
					return false
				end

				return true
			end
		end

		return true
	end

	local function IsConsoleLocked()
		return false
	end

	tbl2.IsConsoleLocked = IsConsoleLocked
	local ok2, result2 = pcall(game.GetService, game, "VirtualInputManager")

	function tbl2.TriggerRealJumpFirst(arg, humanoid, arg2)
		if ok2 and result2 then
			pcall(result2.SendKeyEvent, result2, true, Enum.KeyCode.Space, false, game)

			task.delay(0.05, function()
				pcall(result2.SendKeyEvent, result2, false, Enum.KeyCode.Space, false, game)
			end)

			if humanoid and humanoid.Parent then
				humanoid.Jump = true
				pcall(humanoid.ChangeState, humanoid, Enum.HumanoidStateType.Jumping)
			end
		elseif humanoid then
			if humanoid.Parent then
				humanoid.Jump = true
				pcall(humanoid.ChangeState, humanoid, Enum.HumanoidStateType.Jumping)
			end
		end

		task.delay(0.03, function()
			if arg and arg.Parent and humanoid and humanoid.Parent and humanoid.Health > 0 and arg.AssemblyLinearVelocity.Y < 18 then
				humanoid.Jump = true
				pcall(humanoid.ChangeState, humanoid, Enum.HumanoidStateType.Jumping)
				local assemblyLinearVelocity = arg.AssemblyLinearVelocity

				arg.AssemblyLinearVelocity = Vector3.new(
					assemblyLinearVelocity.X,
					arg2 or 55,
					assemblyLinearVelocity.Z
				)
			end
		end)
	end

	tbl2.ScaleCap = 1
	tbl2.HideKey = Enum.KeyCode.LeftControl

	tbl3 = {
		"getgenv",
		"getrawmetatable",
		"hookfunction",
		"setclipboard",
		"request",
		"loadstring",
		"getconnections",
		"fireclickdetector",
		"getgc",
		"checkcaller",
	}

	tbl4 = {
		Bg = Color3.new(0.054901961237192154, 0.027450980618596077, 0.035294119268655777),
		Panel = Color3.new(0.078431375324726105, 0.035294119268655777, 0.047058824449777603),
		Card = Color3.new(0.12549020349979401, 0.054901961237192154, 0.070588238537311554),
		CardHover = Color3.new(0.18039216101169586, 0.078431375324726105, 0.094117648899555206),
		Btn = Color3.new(0.18823529779911041, 0.086274512112140656, 0.10196078568696976),
		BtnHover = Color3.new(0.28235295414924622, 0.12156862765550613, 0.14901961386203766),
		Active = Color3.new(0.25098040699958801, 0.094117648899555206, 0.12549020349979401),
		Stroke = Color3.new(0.46274510025978088, 0.20392157137393951, 0.22745098173618317),
		Text = Color3.new(0.98823529481887817, 0.95686274766922, 0.95686274766922),
		Sub = Color3.new(0.7764706015586853, 0.68235296010971069, 0.69803923368453979),
		Dim = Color3.new(0.58039218187332153, 0.47843137383461, 0.49411764740943909),
		Accent = Color3.new(0.90980392694473267, 0.18823529779911041, 0.22745098173618317),
		Warn = Color3.new(0.94117647409439087, 0.66666668653488159, 0.23529411852359772),
	}

	tbl5 = {
		glass = {
			{ tbl4.Card, 0.36 },
			{ tbl4.Panel, 0.56 },
			{ tbl4.Btn, 0.32 },
			{ tbl4.Active, 0.3 },
			{ tbl4.CardHover, 0.28 },
			{ tbl4.BtnHover, 0.24 },
		},
		glassMap = {},
	}

	for _, v2 in ipairs(tbl5.glass) do
		tbl5.glassMap[v2[1]] = v2[2]
	end

	local text = "function"

	if type(tbl.getgenv) ~= text then
		v = _G
	else
		v = tbl.getgenv() or _G
	end

	if v.FantomHubUI and type(v.FantomHubUI.Destroy) == text then
		pcall(v.FantomHubUI.Destroy)
	end

	for _, v2 in ipairs({
		"writefile",
		"readfile",
		"isfile",
		"listfiles",
		"delfile",
		"getcustomasset",
		"isfolder",
		"makefolder",
	}) do
		if type(tbl[v2]) ~= text then
			local flag2 = type(v) == "table" and v[v2] or _G[v2]

			if type(flag2) == text then
				tbl[v2] = flag2
			end
		end
	end

	flag = true
	tbl6 = {}
	tbl7 = {}
	tbl8 = {}
	local store = { data = {}, getters = {}, loaded = false, saveQueued = false }

	local function fs(arg)
		local v2 = tbl[arg]
		local text = "function"

		if type(v2) ~= text then
			if type(v) ~= "table" or type(v[arg]) ~= text then
				if type(_G[arg]) ~= text then
					return nil
				end
				return _G[arg]
			end

			return v[arg]
		end

		return v2
	end

	function store.Load()
		if store.loaded then
			return store.data
		end
		store.loaded = true
		local readfile = fs("readfile")
		local isfile = fs("isfile")
		local text = "FantomHub_UIState.json"

		if readfile then
			local ok3, result3, n3, ok4, data
			local ok6
			local n4
			local ok7
			local data2

			if isfile then
				local ok5, result4 = pcall(isfile, text)

				if ok5 and result4 == true then
					ok3, result3 = pcall(readfile, text)

					if ok3 and type(result3) == "string" then
						n3 = #result3

						if n3 > 0 then
							ok4, data = pcall(function()
								return HttpService:JSONDecode(result3)
							end)

							if n3 == n3 and ok4 and type(data) == "table" then
								store.data = data
							end
						end
					end
				end
			else
				ok6, result3 = pcall(readfile, text)

				if ok6 and type(result3) == "string" then
					n4 = #result3

					if n4 > 0 then
						ok7, data2 = pcall(function()
							return HttpService:JSONDecode(result3)
						end)

						if n4 == n4 and ok7 and type(data2) == "table" then
							store.data = data2
						end
					end
				end
			end
		end

		return store.data
	end

	function store.Get(arg)
		if arg then
			if arg ~= "" then
				store.Load()
				return store.data[arg]
			end
			return nil
		end

		return nil
	end

	function store.Flush()
		store.Load()

		for k, getter in pairs(store.getters) do
			local ok3, result3 = pcall(getter)

			if ok3 and result3 ~= nil then
				if typeof and typeof(result3) == "EnumItem" then
					result3 = result3.Name
				end

				store.data[k] = result3
			end
		end

		local writefile = fs("writefile")

		if writefile then
			local ok3, result3 = pcall(function()
				return HttpService:JSONEncode(store.data)
			end)

			if ok3 then
				if type(result3) ~= "string" then
					return false
				end

				if pcall(writefile, "FantomHub_UIState.json", result3) then
					return true
				end
				return false
			end

			return false
		end

		return false
	end

	function store.Set(arg, arg2)
		if not (arg and arg ~= "") then
			return
		end

		store.Load()

		if typeof and typeof(arg2) == "EnumItem" then
			arg2 = arg2.Name
		end

		store.data[arg] = arg2
		if store.saveQueued then
			return
		end
		store.saveQueued = true

		task.delay(0.35, function()
			store.saveQueued = false

			if flag then
				pcall(store.Flush)
			end
		end)
	end

	function store.Bind(arg, getter)
		if arg then
			if arg == "" then
				return
			end

			if type(getter) == "function" then
				store.getters[arg] = getter
			end
		end
	end

	store.Load()
	tbl2.Store = store
	tbl2.FS = fs

	tbl8[#tbl8 + 1] = function()
		pcall(store.Flush)
	end

	fn = function(arg, arg2)
		local connection = arg:Connect(arg2)
		tbl6[#tbl6 + 1] = connection
	end

	fn2 = function(arg, arg2, arg3)
		local instance = Instance.new(arg)
		local parent

		for k, v2 in pairs(arg2 or {}) do
			if k ~= "Parent" then
				instance[k] = v2
			else
				parent = v2
			end
		end

		if arg2 and arg2.BackgroundColor3 and arg2.BackgroundTransparency == nil then
			local backgroundTransparency = tbl5.glassMap[arg2.BackgroundColor3]

			if backgroundTransparency then
				instance.BackgroundTransparency = backgroundTransparency
			end
		end

		local ipairs = ipairs
		arg3 = {}

		for _, v2 in ipairs(arg3) do
			v2.Parent = instance
		end

		if parent then
			instance.Parent = parent
			return instance
		end
		return instance
	end

	fn3 = function(Parent, arg)
		return fn2("UICorner", { CornerRadius = UDim.new(0, arg), Parent = Parent })
	end

	fn4 = function(Parent, color, arg, arg2)
		return fn2("UIStroke", {
			Color = color,
			Thickness = arg or 1,
			Transparency = arg2 or color ~= tbl4.Stroke and 0 or 0.42,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = Parent,
		})
	end

	fn5 = function(arg, arg2, arg3, arg4, out)
		local TweenService2 = TweenService
		local create = TweenService.Create
		local tweenInfo = TweenInfo.new
		local v2

		if arg4 then
			out = out or Enum.EasingDirection.Out
		else
			arg4 = Enum.EasingStyle.Quad

			if not out then
				out = Enum.EasingDirection.Out
				v2 = create(TweenService2, arg, tweenInfo(arg2, arg4, out), arg3)
				v2:Play()
				return
			end
		end

		local v3 = create(TweenService2, arg, tweenInfo(arg2, arg4, out), arg3)
		v3:Play()
	end

	fn6 = function(parent)
		local UIScale = fn2("UIScale", { Scale = 1, Parent = parent })

		fn(parent.MouseButton1Down, function()
			fn5(UIScale, 0.08, { Scale = 0.94 })
		end)

		fn(parent.MouseButton1Up, function()
			fn5(UIScale, 0.14, { Scale = 1 }, Enum.EasingStyle.Back)
		end)

		fn(parent.MouseLeave, function()
			if UIScale.Scale ~= 1 then
				fn5(UIScale, 0.14, { Scale = 1 })
			end
		end)
	end

	fn7 = function(arg, arg2, arg3)
		local ok3, result3 = pcall(
			TextService.GetTextSize,
			TextService,
			arg or "",
			10,
			Enum.Font.GothamMedium,
			Vector2.new(math.max(120, (arg3 or 480) - arg2), 200)
		)

		local n3

		if ok3 and result3 then
			n3 = math.ceil(result3.Y)
		else
			n3 = 22
		end

		return math.max(52, 26 + n3 + 8)
	end

	fn8 = function(Parent, arg)
		local tbl16 = {
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextColor3 = tbl4.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			Text = "",
			BorderSizePixel = 0,
			Parent = Parent,
		}

		for k, v2 in pairs(arg) do
			tbl16[k] = v2
		end

		return fn2("TextLabel", tbl16)
	end

	function tbl5.kp(arg, arg2, arg3, arg4)
		return ColorSequenceKeypoint.new(arg, Color3.fromRGB(arg2, arg3, arg4))
	end

	function tbl5.ns(arg, arg2)
		return NumberSequenceKeypoint.new(arg, arg2)
	end

	function tbl5.glassText(parent, arg)
		parent.TextColor3 = Color3.new(1, 1, 1)

		fn2("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new({ tbl5.kp(0, 255, 195, 195), tbl5.kp(0.42, 244, 58, 68), tbl5.kp(1, 150, 14, 30) }),
			Parent = parent,
		})

		fn2("UIStroke", {
			Color = Color3.new(1, 0.37647059559822083, 0.41568627953529358),
			Thickness = arg and 1 or 0.7,
			Transparency = 0.5,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
			Parent = parent,
		})

		return parent
	end

	function tbl5.spin(arg, arg2)
		local tween = TweenService:Create(
			arg,
			TweenInfo.new(arg2 or 7, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1),
			{ Rotation = 360 }
		)

		tween:Play()
		tbl7[#tbl7 + 1] = tween
		return tween
	end

	fn9 = function(Parent, arg, arg2, arg3, BackgroundColor3)
		local Frame = fn2("Frame", {
			Position = UDim2.fromOffset(arg, arg2),
			Size = UDim2.fromOffset(arg3, arg3),
			BackgroundColor3 = BackgroundColor3,
			BorderSizePixel = 0,
			Parent = Parent,
		})

		fn3(Frame, arg3 / 2)
		return Frame
	end

	local function fn18(arg, arg2, arg3, arg4, arg5, arg6)
		arg6 = arg6 or 8
		local result3 = {}

		for i = 0, arg6 do
			local v2 = math.rad(arg4 + (arg5 - arg4) * i / arg6)
			result3[#result3 + 1] = { arg + arg3 * math.cos(v2), arg2 + arg3 * math.sin(v2) }
		end

		return result3
	end

	local function getResult3(...)
		local result3 = {}

		for _, v2 in ipairs({ ... }) do
			if type(v2[1]) ~= "number" then
				for _, v3 in ipairs(v2) do
					result3[#result3 + 1] = v3
				end
			else
				result3[#result3 + 1] = v2
			end
		end

		return result3
	end

	local function fn20(...)
		local p = getResult3(...)
		return { k = "l", p = p }
	end

	local function fn21(x, y, r)
		return { k = "c", x = x, y = y, r = r }
	end

	local function getTbl16()
		local result3 = { k = "d", x = 12, y = 12, r = 1.8 }
		return result3
	end

	local function fn22(x, y, w, h, r)
		return { k = "r", x = x, y = y, w = w, h = h, r = r }
	end

	local function getSettings()
		local result3 = { fn21(12, 12, 3), fn21(12, 12, 7) }

		for i = 0, 7 do
			local v2 = math.rad(i * 45)
			local index = #result3 + 1
			local tbl17 = { 12 + 7 * math.cos(v2), 12 + 7 * math.sin(v2) }
			local tbl18 = { 12 + 10 * math.cos(v2), 12 + 10 * math.sin(v2) }
			result3[index] = fn20(tbl17, tbl18)
		end

		return result3
	end

	local v2 = fn20({ 3, 10.5 }, { 12, 3 }, { 21, 10.5 })

	local v3 = fn20(
		{ 5, 9 },
		{ 5, 19 },
		{ 6, 21 },
		{ 18, 21 },
		{ 19, 19 },
		{ 19, 9 }
	)

	local v4 = fn20({ 9.5, 21 }, { 9.5, 14 }, { 14.5, 14 }, { 14.5, 21 })
	local tbl16 = { house = { v2, v3, v4 } }
	local v5 = fn21(12, 12, 10)
	local v6 = fn21(12, 12, 6)
	local tbl18 = getTbl16()
	tbl16.target = { v5, v6, tbl18 }
	local v7 = fn18(10, 6, 2, 90, -90, 6)
	local v8 = fn20({ 2, 8 }, { 10, 8 }, v7)
	local v9 = fn18(17.5, 10, 2, 90, -90, 6)
	local v10 = fn20({ 2, 12 }, { 17.5, 12 }, v9)
	local v11 = fn18(12, 18, 2, -90, 90, 6)
	local v12 = fn20({ 2, 16 }, { 12, 16 }, v11)
	tbl16.wind = { v8, v10, v12 }
	tbl16.zap = { (fn20({ 13, 2 }, { 3, 14 }, { 12, 14 }, { 11, 22 }, { 21, 10 }, { 12, 10 }, { 13, 2 })) }

	local v13 = fn20(
		{ 3, 6.5 },
		{ 9, 3.6 },
		{ 15, 6 },
		{ 21, 3.8 },
		{ 21, 17.5 },
		{ 15, 20.4 },
		{ 9, 18 },
		{ 3, 20.2 },
		{ 3, 6.5 }
	)

	local v14 = fn20({ 9, 3.6 }, { 9, 18 })
	local v15 = fn20({ 15, 6 }, { 15, 20.4 })
	tbl16.map = { v13, v14, v15 }
	local v16 = fn21(11, 11, 8)
	local v17 = fn20({ 21, 21 }, { 16.65, 16.65 })
	tbl16.search = { v16, v17 }
	local settings_ = getSettings()
	tbl16.settings = settings_
	tbl16.minus = { (fn20({ 5, 12 }, { 19, 12 })) }
	local v18 = fn20({ 18, 6 }, { 6, 18 })
	local v19 = fn20({ 6, 6 }, { 18, 18 })
	tbl16.x = { v18, v19 }
	local v20 = fn20({ 15, 4 }, { 20, 4 }, { 20, 9 })
	local v21 = fn20({ 20, 4 }, { 13.5, 10.5 })
	local v22 = fn20({ 9, 20 }, { 4, 20 }, { 4, 15 })
	local v23 = fn20({ 4, 20 }, { 10.5, 13.5 })
	tbl16.expand = { v20, v21, v22, v23 }
	local v24 = fn18(12, 12, 9, 0, 270, 18)
	local v25 = fn20(v24, { 18.74, 5.74 }, { 21, 8 })
	local v26 = fn20({ 21, 3 }, { 21, 8 }, { 16, 8 })
	tbl16["rotate-cw"] = { v25, v26 }

	local v27 = fn20(
		{ 2, 18 },
		{ 4, 18 },
		{ 7, 16 },
		{ 13, 8 },
		{ 16, 6 },
		{ 22, 6 }
	)

	local v28 = fn20({ 18, 2 }, { 22, 6 }, { 18, 10 })
	local v29 = fn20({ 2, 6 }, { 4, 6 }, { 7.5, 8.2 })
	local v30 = fn20({ 22, 18 }, { 16, 18 }, { 13, 16.5 }, { 12.5, 15.8 })
	local v31 = fn20({ 18, 14 }, { 22, 18 }, { 18, 22 })
	tbl16.shuffle = { v27, v28, v29, v30, v31 }
	local users = {}
	local user = fn21(9, 7, 4)
	local v32 = fn18(12, 19, 4, 0, -90, 5)
	local v33 = fn18(6, 19, 4, -90, -180, 5)
	local user2 = fn20({ 16, 21 }, v32, v33, { 2, 21 })
	local v34 = fn18(16, 7, 4, -76, 76, 8)
	local user3 = fn20(v34)
	local v35 = fn18(18, 19, 4, 0, -75, 5)
	local user4 = fn20({ 22, 21 }, { 22, 19 }, v35)
	users[1] = user
	users[2] = user2
	users[3] = user3
	users[4] = user4
	tbl16.users = users
	local v36 = fn22(8, 8, 14, 14, 2)
	local v37 = fn18(4, 14, 2, 90, 180, 4)
	local v38 = fn18(4, 4, 2, 180, 270, 4)
	local v39 = fn18(14, 4, 2, 270, 360, 4)
	local v40 = fn20(v37, { 2, 4 }, v38, { 14, 2 }, v39)
	tbl16.copy = { v36, v40 }
	local v41 = fn22(4, 4, 16, 16, 2)
	local v42 = fn22(9, 9, 6, 6, 1)
	local v43 = fn20({ 15, 2 }, { 15, 4 })
	local v44 = fn20({ 15, 20 }, { 15, 22 })
	local v45 = fn20({ 2, 15 }, { 4, 15 })
	local v46 = fn20({ 2, 9 }, { 4, 9 })
	local v47 = fn20({ 20, 15 }, { 22, 15 })
	local v48 = fn20({ 20, 9 }, { 22, 9 })
	local v49 = fn20({ 9, 2 }, { 9, 4 })
	local v50 = fn20({ 9, 20 }, { 9, 22 })
	tbl16.cpu = { v41, v42, v43, v44, v45, v46, v47, v48, v49, v50 }
	local v51 = fn20({ 15, 12 }, { 10, 12 })
	local v52 = fn20({ 15, 8 }, { 10, 8 })
	local v53 = fn18(17, 5, 2, 0, -90, 4)
	local v54 = fn20({ 19, 17 }, { 19, 5 }, v53, { 4, 3 })
	local v55 = fn18(20, 19, 2, 90, 0, 4)
	local v56 = fn18(8, 19, 2, 0, 180, 8)

	local v57 = fn20(
		{ 8, 21 },
		{ 20, 21 },
		v55,
		{ 22, 18 },
		{ 21, 17 },
		{ 11, 17 },
		{ 10, 18 },
		{ 10, 19 },
		v56
	)

	local v58 = fn18(4, 5, 2, 0, -180, 8)

	local v59 = fn20(
		{ 6, 19 },
		{ 6, 5 },
		v58,
		{ 2, 7 },
		{ 3, 8 },
		{ 6, 8 }
	)

	tbl16["scroll-text"] = { v51, v52, v54, v57, v59 }
	tbl16["chevron-right"] = { (fn20({ 9, 18 }, { 15, 12 }, { 9, 6 })) }

	local tbl17 = {
		info = 124560466474914,
		target = 88392917053533,
		wind = 81872698913435,
		zap = 11702759774,
		map = 7035631382,
		["rotate-cw"] = 132382786975101,
		lowest = 81589895647169,
		shuffle = 13212534398,
		copy = 125851897718493,
		settings = 80758916183665,
		friends = 103005444008339,
		cpu = 77549309870247,
		["scroll-text"] = 130521044774541,
	}

	fn10 = function(parent, arg, arg2, arg3)
		local result3 = {}
		local v60 = tbl17[arg]

		if v60 then
			local ImageLabel = fn2("ImageLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(arg2, arg2),
				Image = "rbxassetid://" .. tostring(v60),
				ScaleType = Enum.ScaleType.Fit,
				ResampleMode = Enum.ResamplerMode.Default,
				ImageColor3 = arg3,
				BorderSizePixel = 0,
				Parent = parent,
			})

			result3.Instance = ImageLabel

			local function SetColor(ImageColor3)
				ImageLabel.ImageColor3 = ImageColor3
			end

			result3.SetColor = SetColor
			return result3
		end

		local Frame = fn2(
			"Frame",
			{ BackgroundTransparency = 1, Size = UDim2.fromOffset(arg2, arg2), Parent = parent }
		)

		result3.Instance = Frame
		local v61 = arg2 / 24
		local thickness = math.max(1.4, 2 * v61)
		local tbl19 = {}
		local tbl20 = {}
		local ipairs = ipairs
		local tbl21 = tbl16[arg] or {}

		for _, v62 in ipairs(tbl21) do
			if v62.k ~= "l" then
				if v62.k ~= "d" then
					if v62.k ~= "c" then
						if v62.k == "r" then
							local Frame2 = fn2("Frame", {
								AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.fromOffset((v62.x + v62.w / 2) * v61, (v62.y + v62.h / 2) * v61),
								Size = UDim2.fromOffset(
									math.max(v62.w * v61 - thickness * 0.5, 1),
									math.max(v62.h * v61 - thickness * 0.5, 1)
								),
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								Parent = Frame,
							})

							fn3(Frame2, math.max(v62.r * v61, 1))
							tbl20[#tbl20 + 1] = fn2("UIStroke", { Color = arg3, Thickness = thickness, Parent = Frame2 })
						end
					else
						local n3 = math.max(v62.r * 2 * v61 - thickness * 0.5, 1)

						local Frame2 = fn2("Frame", {
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.fromOffset(v62.x * v61, v62.y * v61),
							Size = UDim2.fromOffset(n3, n3),
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Parent = Frame,
						})

						fn2("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = Frame2 })
						tbl20[#tbl20 + 1] = fn2("UIStroke", { Color = arg3, Thickness = thickness, Parent = Frame2 })
					end
				else
					local n3 = math.max(v62.r * 2 * v61, thickness)

					local Frame2 = fn2("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromOffset(v62.x * v61, v62.y * v61),
						Size = UDim2.fromOffset(n3, n3),
						BackgroundColor3 = arg3,
						BorderSizePixel = 0,
						Parent = Frame,
					})

					fn3(Frame2, n3 / 2)
					tbl19[#tbl19 + 1] = Frame2
				end
			else
				for i = 1, #v62.p - 1 do
					local v63 = v62.p[i]
					local v64 = v62.p[i + 1]
					local v65 = (v64[1] - v63[1]) * v61
					local v66 = (v64[2] - v63[2]) * v61
					local v67 = math.sqrt(v65 * v65 + v66 * v66)

					if v67 > 0.01 then
						local Frame2 = fn2("Frame", {
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.fromOffset((v63[1] + v64[1]) / 2 * v61, (v63[2] + v64[2]) / 2 * v61),
							Size = UDim2.fromOffset(v67 + thickness, thickness),
							Rotation = math.deg(math.atan2(v66, v65)),
							BackgroundColor3 = arg3,
							BorderSizePixel = 0,
							Parent = Frame,
						})

						fn3(Frame2, thickness / 2)
						tbl19[#tbl19 + 1] = Frame2
					end
				end
			end
		end

		local function SetColor(backgroundColor3)
			for _, v62 in ipairs(tbl19) do
				v62.BackgroundColor3 = backgroundColor3
			end

			for _, v62 in ipairs(tbl20) do
				v62.Color = backgroundColor3
			end
		end

		result3.SetColor = SetColor
		return result3
	end

	fn11 = function()
		local env = getfenv()
		local results = {}
		local count = 0
		local text = "function"

		for i, name in ipairs(tbl3) do
			local ok3 = type(env[name]) == text

			if not (name ~= "request" or ok3) then
				ok3 = type(env.http_request) == text or type(env.syn) == "table" and type(env.syn.request) == text
			end

			results[i] = { name = name, ok = ok3 }

			if ok3 then
				count += 1
			end
		end

		local identifyexecutor = env.identifyexecutor or env.getexecutorname
		local name = "Unknown"
		local version = ""

		if type(identifyexecutor) == text then
			local ok3, result3, result4 = pcall(identifyexecutor)

			if ok3 and result3 then
				name = tostring(result3)

				if result4 then
					version = tostring(result4)
				end
			end
		end

		local n3 = count / #tbl3
		local dim = tbl4.Dim

		if n3 >= 0.8 then
			dim = tbl4.Accent
		elseif n3 >= 0.5 then
			dim = tbl4.Warn
		end

		return { results = results, passed = count, total = #tbl3, name = name, version = version, color = dim }
	end

	fn12 = function(url, Headers)
		local request = tbl.request or tbl.http_request or tbl.syn and tbl.syn.request

		if type(request) == "function" then
			local ok3, result3 = pcall(request, { Url = url, Method = "GET", Headers = Headers })

			if ok3 and type(result3) == "table" and result3.Body then
				if result3.StatusCode == nil then
					return result3.Body
				end

				if result3.StatusCode == 200 then
					return result3.Body
				end
			end
		end

		local ok3, result3 = pcall(function()
			return game:HttpGet(url)
		end)

		if ok3 then
			return result3
		end
		return nil
	end

	fn13 = function(arg, arg2)
		local result4 = {}
		local nextPageCursor

		for i = 1, arg2 do
			local str = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100"):format(
				game.PlaceId,
				arg
			)

			if nextPageCursor then
				str ..= "&cursor=" .. HttpService:UrlEncode(nextPageCursor)
			end

			local v60 = fn12(str)

			if v60 then
				local ok3, result3 = pcall(HttpService.JSONDecode, HttpService, v60)

				if ok3 and type(result3) == "table" and type(result3.data) == "table" then
					for _, v61 in ipairs(result3.data) do
						result4[#result4 + 1] = v61
					end

					nextPageCursor = result3.nextPageCursor
					if nextPageCursor then
						continue
					end
				end
			end

			break
		end

		return result4
	end

	fn14 = function(arg)
		local result3 = {}

		for _, v60 in ipairs(arg) do
			if v60.id ~= game.JobId and type(v60.playing) == "number" and type(v60.maxPlayers) == "number" and v60.playing < v60.maxPlayers then
				result3[#result3 + 1] = v60
			end
		end

		return result3
	end

	n = 700
	n2 = 460

	ScreenGui = fn2("ScreenGui", {
		Name = tbl2.Name .. "UI",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
		DisplayOrder = 999,
	})

	if type(tbl.gethui) == text then
		local ok3, parent = pcall(tbl.gethui)

		if ok3 and parent then
			ScreenGui.Parent = parent
		end
	end
end

local search, uIPadding, uIGradient, tbl9, fn15, flag2, instance2, Frame, scale, n3
local saveTheme, Frame2, n4, n5, tbl10, flag3, tbl11, fn16, v2
local fn17, tbl12, fn18, ScrollingFrame, uIListLayout, tbl13, parent4

do
	local parent = ScreenGui.Parent
	local text5 = "Dash Path"
	local target = "target"
	local movement = "Movement"
	local macros = "Macros"
	local visuals = "Visuals"
	local settings2 = "Settings"
	local text4 = "fantom_gif_meta.json"
	local text3 = "giphy.gif"
	local text2 = "fantom_tema_cache"
	search = "search"
	local settings = "settings"
	local header = "Header"
	uIPadding = "UIPadding"
	local textLabel = "TextLabel"
	local viewportSize = "ViewportSize"
	local uIScale = "UIScale"
	uIGradient = "UIGradient"
	local canvasGroup = "CanvasGroup"
	local window = "Window"
	local Frame3, Frame4, parent2, v3, n6, live, parent3, v4, n7, Frame5, v5, v6, Frame6, tbl14, flag4, fn19, destroy, flag5, flag6, position, position2, Frame7, text19, gif, byte, sub, char, floor, min, max, band, bxor, lshift, rshift, str, now, fn20, tbl15, tbl16, tbl17, fn21, fn22, fn23, tbl18, fn24, fn25, fn26, fn27, fn28, fn29, convert, tbl19, v30, Frame8, fn30, tbl20, fn31, tbl21, fn32, fn33, n8, fn34, fn35, fn36, text20, clean, load, url, v7, v8, v9

	if parent then
		instance2 = fn2(canvasGroup, {
			Name = window,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, 700, 0, 460),
			BackgroundColor3 = tbl4.Bg,
			BackgroundTransparency = 0.14,
			BorderSizePixel = 0,
			GroupTransparency = 1,
			Visible = false,
			Parent = ScreenGui,
		})

		fn3(instance2, 16)

		Frame3 = fn2("Frame", {
			Name = "Sheen",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			ZIndex = 1,
			Parent = instance2,
		})

		fn3(Frame3, 16)

		fn2(uIGradient, {
			Rotation = 35,
			Transparency = NumberSequence.new({ tbl5.ns(0, 0.88), tbl5.ns(0.35, 0.97), tbl5.ns(0.62, 1), tbl5.ns(1, 0.94) }),
			Parent = Frame3,
		})

		Frame4 = fn2("Frame", {
			Name = "Glow",
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, 0),
			Size = UDim2.new(1, 0, 0, 180),
			BackgroundColor3 = Color3.new(0.88627451658248901, 0.17254902422428131, 0.20392157137393951),
			BorderSizePixel = 0,
			ZIndex = 1,
			Parent = instance2,
		})

		fn3(Frame4, 16)

		fn2(uIGradient, {
			Rotation = 90,
			Transparency = NumberSequence.new({ tbl5.ns(0, 1), tbl5.ns(1, 0.82) }),
			Parent = Frame4,
		})

		parent2 = fn4(instance2, Color3.new(1, 1, 1), 1.5, 0.2)

		v3 = fn2(uIGradient, {
			Color = ColorSequence.new({
				tbl5.kp(0, 255, 200, 200),
				tbl5.kp(0.3, 226, 44, 52),
				tbl5.kp(0.55, 70, 16, 22),
				tbl5.kp(0.8, 226, 44, 52),
				tbl5.kp(1, 255, 200, 200),
			}),
			Parent = parent2,
		})

		n6 = 0

		fn(RunService.Heartbeat, function(arg)
			if tbl2.Live() then
				n6 += arg
				if n6 < 0.05 then
					return
				end
				n6 = 0
				v3.Rotation = os.clock() * 51 % 360
			end
		end)

		tbl2.FX = true

		live = function()
			local fx = tbl2.FX

			if fx then
				fx = ScreenGui.Enabled
				if fx then
					return instance2.Visible
				end
			end

			return fx
		end

		tbl2.Live = live
		v2 = fn2(uIScale, { Parent = instance2 })
		scale = 1

		function tbl2.RefreshCanvases()
			for _, descendant in ipairs(instance2:GetDescendants()) do
				if descendant:IsA("ScrollingFrame") then
					local automaticCanvasSize = descendant.AutomaticCanvasSize
					local y = descendant.CanvasPosition.Y

					if automaticCanvasSize ~= Enum.AutomaticSize.None then
						descendant.AutomaticCanvasSize = Enum.AutomaticSize.None
						descendant.AutomaticCanvasSize = automaticCanvasSize
					end

					task.defer(function()
						if descendant.Parent then
							local n9 = math.max(0, descendant.AbsoluteCanvasSize.Y - descendant.AbsoluteWindowSize.Y)
							descendant.CanvasPosition = Vector2.new(0, math.min(y, n9))
						end
					end)
				end
			end
		end

		fn18 = function()
			local currentCamera = workspace.CurrentCamera

			if currentCamera then
				local viewportSize2 = currentCamera.ViewportSize

				scale = math.clamp(
					math.min((viewportSize2.X - 24) / n, (viewportSize2.Y - 24) / n2, tbl2.ScaleCap),
					0.3,
					1
				)

				if instance2.Visible then
					v2.Scale = scale
				end

				task.defer(tbl2.RefreshCanvases)
			end
		end

		fn18()

		if workspace.CurrentCamera then
			fn(workspace.CurrentCamera:GetPropertyChangedSignal(viewportSize), fn18)
		end

		parent3 = fn2(textLabel, {
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -14),
			Size = UDim2.new(0, 0, 0, 30),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = tbl4.BtnHover,
			BackgroundTransparency = 1,
			TextTransparency = 1,
			Text = "",
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextColor3 = tbl4.Text,
			Visible = false,
			ZIndex = 50,
			Parent = instance2,
		})

		fn3(parent3, 15)
		v4 = fn4(parent3, tbl4.Stroke, 1, 1)

		fn2(
			uIPadding,
			{ PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14), Parent = parent3 }
		)

		n7 = 0

		fn15 = function(Text)
			n7 += 1
			local v10 = n7
			parent3.Text = Text
			parent3.MaxVisibleGraphemes = -1
			parent3.BackgroundTransparency = 1
			parent3.TextTransparency = 1
			v4.Transparency = 1
			parent3.Visible = true
			parent3.Position = UDim2.new(0.5, 0, 1, -4)

			fn5(
				parent3,
				0.24,
				{ BackgroundTransparency = 0.05, TextTransparency = 0, Position = UDim2.new(0.5, 0, 1, -14) },
				Enum.EasingStyle.Back
			)

			fn5(v4, 0.24, { Transparency = 0.35 })

			local function fn37()
				if not (flag and n7 == v10) then
					return
				end

				fn5(
					parent3,
					0.24,
					{ BackgroundTransparency = 1, TextTransparency = 1, Position = UDim2.new(0.5, 0, 1, -6) }
				)

				fn5(v4, 0.24, { Transparency = 1 })

				task.delay(0.25, function()
					if flag and n7 == v10 then
						parent3.Visible = false
						parent3.Text = ""
					end
				end)
			end

			task.delay(2.2, fn37)
		end

		Frame5 = fn2("Frame", {
			Name = header,
			Size = UDim2.new(0, 700, 0, 64),
			BackgroundTransparency = 1,
			ZIndex = 2,
			Parent = instance2,
		})

		v5 = fn8(Frame5, {
			Position = UDim2.new(0, 24, 0, 15),
			Size = UDim2.new(0, 200, 0, 22),
			Text = tbl2.Name,
			Font = Enum.Font.GothamBold,
			TextSize = 18,
			ZIndex = 3,
		})

		tbl5.glassText(v5, true)

		v6 = fn8(Frame5, {
			Position = UDim2.new(0, 24, 0, 37),
			Size = UDim2.new(0, 200, 0, 14),
			Text = tbl2.Version,
			TextSize = 10,
			TextColor3 = tbl4.Sub,
			ZIndex = 3,
		})

		Frame6 = fn2("Frame", {
			Size = UDim2.new(0, 530, 0, 64),
			BackgroundTransparency = 1,
			Active = true,
			ZIndex = 3,
			Parent = Frame5,
		})

		tbl14 = {}
		flag4 = false

		fn19 = function(arg, arg2, arg3)
			local TextButton = fn2("TextButton", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -arg2, 0, 17),
				Size = UDim2.new(0, 28, 0, 28),
				BackgroundColor3 = tbl4.Btn,
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 4,
				Parent = Frame5,
			})

			fn3(TextButton, 8)
			local icon = fn10(TextButton, arg, 16, tbl4.Sub)
			icon.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
			icon.Instance.Position = UDim2.new(0.5, 0, 0.5, 0)
			icon.Instance.ZIndex = 5

			for _, descendant in ipairs(icon.Instance:GetDescendants()) do
				if descendant:IsA("GuiObject") then
					descendant.ZIndex = 5
				end
			end

			tbl14[#tbl14 + 1] = { Button = TextButton, Icon = icon }

			local function fn37()
				icon.SetColor(tbl4.Text)
				fn5(TextButton, 0.12, { BackgroundTransparency = 0.4 })
			end

			fn(TextButton.MouseEnter, fn37)

			local function fn38()
				local setColor = icon.SetColor
				local color

				if flag4 then
					color = Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261)
				else
					color = tbl4.Sub
				end

				setColor(color)
				fn5(TextButton, 0.12, { BackgroundTransparency = 1 })
			end

			fn(TextButton.MouseLeave, fn38)
			fn(TextButton.MouseButton1Click, arg3)
			return TextButton
		end

		Frame = fn2("Frame", {
			Name = "Body",
			Position = UDim2.new(0, 0, 0, 64),
			Size = UDim2.new(0, 700, 0, 396),
			BackgroundTransparency = 1,
			ZIndex = 2,
			Parent = instance2,
		})

		flag2 = false

		destroy = function()
			if not flag then
				return
			end

			flag = false

			for _, v10 in ipairs(tbl8) do
				pcall(v10)
			end

			for _, v10 in ipairs(tbl7) do
				pcall(function()
					v10:Cancel()
				end)
			end

			table.clear(tbl7)

			for _, connection in ipairs(tbl6) do
				pcall(function()
					connection:Disconnect()
				end)
			end

			table.clear(tbl6)
			ScreenGui:Destroy()

			if v.FantomHubUI and v.FantomHubUI.Destroy == destroy then
				v.FantomHubUI = nil
			end
		end

		v.FantomHubUI = { Destroy = destroy }
		fn16 = nil
		flag3 = false
		flag5 = false

		fn17 = function()
			if flag3 then
				return
			end

			if flag5 then
				return
			end

			if tbl2.EnsureShown then
				tbl2.EnsureShown()
			end

			flag5 = true

			local TextButton = fn2("TextButton", {
				Name = "ConfirmClose",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 50,
				Parent = instance2,
			})

			local Frame9 = fn2("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 10),
				Size = UDim2.new(0, 300, 0, 130),
				BackgroundColor3 = tbl4.Card,
				BackgroundTransparency = 0.08,
				BorderSizePixel = 0,
				ZIndex = 51,
				Parent = TextButton,
			})

			fn3(Frame9, 14)
			fn4(Frame9, tbl4.Stroke, 1)

			tbl5.glassText(fn8(Frame9, {
				Position = UDim2.new(0, 18, 0, 16),
				Size = UDim2.new(1, -36, 0, 20),
				Text = "Close Fantom Hub?",
				Font = Enum.Font.GothamBold,
				TextSize = 14,
				ZIndex = 52,
			}), true)

			fn8(Frame9, {
				Position = UDim2.new(0, 18, 0, 40),
				Size = UDim2.new(1, -36, 0, 32),
				Text = "Your settings are saved. You will have to run the script again to open it.",
				TextSize = 11,
				TextColor3 = tbl4.Sub,
				TextWrapped = true,
				TextYAlignment = Enum.TextYAlignment.Top,
				ZIndex = 52,
			})

			local function fn37(arg)
				fn5(TextButton, 0.15, { BackgroundTransparency = 1 })
				fn5(Frame9, 0.15, { Position = UDim2.new(0.5, 0, 0.5, 10) })

				task.delay(0.16, function()
					TextButton:Destroy()
					flag5 = false

					if arg then
						arg()
					end
				end)
			end

			local function getTextButton2(Text, arg, BackgroundColor3, TextColor3, arg2)
				local TextButton2 = fn2("TextButton", {
					Position = UDim2.new(0, arg, 1, -44),
					Size = UDim2.new(0, 122, 0, 30),
					BackgroundColor3 = BackgroundColor3,
					Text = Text,
					Font = Enum.Font.GothamBold,
					TextSize = 12,
					TextColor3 = TextColor3,
					AutoButtonColor = false,
					ZIndex = 52,
					Parent = Frame9,
				})

				fn3(TextButton2, 8)
				fn(TextButton2.Activated, arg2)
			end

			local function fn38()
				fn37()
			end

			getTextButton2("Stay", 18, tbl4.Btn, tbl4.Text, fn38)

			local function fn39()
				fn37(function()
					if not flag then
						return
					end

					flag3 = true
					local position3 = instance2.Position

					fn5(instance2, 0.28, {
						GroupTransparency = 1,
						Position = UDim2.new(
							position3.X.Scale,
							position3.X.Offset,
							position3.Y.Scale,
							position3.Y.Offset + 14
						),
					}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

					fn5(v2, 0.28, { Scale = scale * 0.86 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
					task.delay(0.3, destroy)
				end)
			end

			getTextButton2("Close", 160, tbl4.Accent, tbl4.Text, fn39)
			fn5(TextButton, 0.18, { BackgroundTransparency = 0.45 })
			fn5(Frame9, 0.22, { Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Back)
		end

		fn19("x", 18, fn17, 533590667)

		fn19("minus", 50, function()
			if tbl2.ToggleWindow then
				tbl2.ToggleWindow()
				return
			end
			flag2 = not flag2

			if flag2 then
				Frame.Visible = false
				fn5(instance2, 0.25, { Size = UDim2.fromOffset(700, 64) }, Enum.EasingStyle.Quint)
				return
			end

			local v10 = n
			local v11 = n2
			fn5(instance2, 0.25, { Size = UDim2.fromOffset(700, 460) }, Enum.EasingStyle.Quint)
			local delay = task.delay

			if (v10 <= v11) then
				LPH_CRASH()
			end

			delay(0.1, function()
				if flag and not flag2 then
					Frame.Visible = true
				end
			end)

			return
		end, 533590667)

		fn19(settings, 82, function()
			fn16("Settings")
		end, 533590667)

		fn19(search, 114, function()
			if tbl2.OpenSearch then
				tbl2.OpenSearch()
			end
		end, 533590667)

		flag6 = false
		position = nil
		position2 = nil

		fn(Frame6.InputBegan, function(arg)
			if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			flag6 = true
			position = arg.Position
			position2 = instance2.Position
			local connection

			connection = arg.Changed:Connect(function()
				if arg.UserInputState ~= Enum.UserInputState.End then
					return
				end
				flag6 = false
				connection:Disconnect()
			end)
		end)

		fn(UserInputService.InputChanged, function(arg)
			if flag6 and (arg.UserInputType == Enum.UserInputType.MouseMovement or arg.UserInputType == Enum.UserInputType.Touch) then
				local v10 = (arg.Position - position) / v2.Scale

				instance2.Position = UDim2.new(
					position2.X.Scale,
					position2.X.Offset + v10.X,
					position2.Y.Scale,
					position2.Y.Offset + v10.Y
				)
			end
		end)

		Frame7 = fn2("Frame", {
			Position = UDim2.new(0, 12, 0, 4),
			Size = UDim2.new(0, 160, 0, 380),
			BackgroundTransparency = 1,
			ZIndex = 2,
			Parent = Frame,
		})

		Frame2 = fn2("Frame", {
			Position = UDim2.new(0, 184, 0, 4),
			Size = UDim2.new(0, 504, 0, 380),
			BackgroundColor3 = tbl4.Panel,
			BackgroundTransparency = 0.56,
			BorderSizePixel = 0,
			ZIndex = 2,
			Parent = Frame,
		})

		fn3(Frame2, 14)
		fn4(Frame2, tbl4.Stroke, 1)
		text19 = text2
		tbl2.Theme = { Url = "", Dark = 0.22, RandomScare = false, Zoom = 1, Fit = "Fill", Rotation = 0 }
		tbl2.WelcomeOn = true

		pcall(function()
			local text = "fantom_welcome.txt"

			if tbl.isfile and tbl.readfile and tbl.isfile(text) and tostring(tbl.readfile(text)):find("0") then
				tbl2.WelcomeOn = false
			end
		end)

		tbl10 = { Fast = 256, HD = 384, Ultra = 512 }

		tbl2.Gif = {
			Quality = "Ultra",
			CELL_W = 512,
			SHEET_MAX = 1024,
			MAX_SHEETS = 12,
			FPS = 20,
			BLEND_HZ = 30,
			MAX_BYTES = 10485760,
			MAX_WORK = 80000000,
			BUDGET = 0.002,
			SMOOTH = false,
			GIPHY_FILE = text3,
		}

		gif = tbl2.Gif
		byte = string.byte
		sub = string.sub
		char = string.char
		floor = math.floor
		min = math.min
		max = math.max
		band = bit32.band
		bxor = bit32.bxor
		lshift = bit32.lshift
		rshift = bit32.rshift
		str = "\0\0\0"
		now = os.clock()

		fn20 = function()
			if gif.BUDGET <= os.clock() - now then
				RunService.Heartbeat:Wait()
				now = os.clock()
			end
		end

		tbl15 = {}
		tbl16 = {}
		tbl17 = {}

		fn21 = function(arg, arg2, arg3, arg4)
			if arg2 < 1 then
				return 0
			end

			if arg2 > 8 then
				return 0
			end
			local v10 = lshift(1, arg2)
			local v11 = v10 + 1

			for i = 0, v10 - 1 do
				tbl16[i] = i
			end

			local v12 = v10 + 2
			local v13 = arg2 + 1
			local v14 = lshift(1, v13) - 1
			local n9 = #arg
			local index = 0
			local count = 0
			local n10 = 0
			local n11 = 1
			local n12 = 0
			local n13 = -1
			local n14 = 0
			if not (index < arg3) then
				return index
			end

			while true do
				count += 1
				local v16

				if count % 384 ~= 0 then
					v16 = n12

					if n10 < v13 then
						if n9 < n11 then
							return index
						end

						while true do
							v16 += lshift(byte(arg, n11), n10)
							n11 += 1
							n10 += 8

							if n10 < v13 then
								if n9 < n11 then
									return index
								end
							else
								break
							end
						end
					end
				else
					fn20()
					v16 = n12

					if n10 < v13 then
						if n9 < n11 then
							return index
						end

						while true do
							v16 += lshift(byte(arg, n11), n10)
							n11 += 1
							n10 += 8

							if n10 < v13 then
								if n9 < n11 then
									return index
								end
							else
								break
							end
						end
					end
				end

				local v15 = band(v16, v14)
				n12 = rshift(v16, v13)
				n10 -= v13

				if v15 == v10 then
					v13 = arg2 + 1
					v14 = lshift(1, v13) - 1
					v12 = v10 + 2
					n13 = -1
					if index < arg3 then
						continue
					end
					return index
				end

				if v15 ~= v11 then
					if n13 ~= (-1) then
						local index2 = 0
						local v17

						if v12 <= v15 then
							tbl17[1] = n14
							index2 = 1
							v17 = n13

							if v10 <= n13 then
								repeat
									index2 += 1
									tbl17[index2] = tbl16[v17]
									v17 = tbl15[v17]
								until not (v10 <= v17)
							end
						else
							v17 = v15

							if v10 <= v15 then
								repeat
									index2 += 1
									tbl17[index2] = tbl16[v17]
									v17 = tbl15[v17]
								until not (v10 <= v17)
							end
						end

						n14 = tbl16[v17]
						local index3 = index2 + 1
						tbl17[index3] = n14

						if v12 < 4096 then
							tbl15[v12] = n13
							tbl16[v12] = n14
							v12 += 1

							if v14 < v12 and v13 < 12 then
								v13 += 1
								v14 = lshift(1, v13) - 1
							end
						end

						for i = index3, 1, -1 do
							index += 1
							arg4[index] = tbl17[i]
						end

						n13 = v15
						if not (index < arg3) then
							return index
						end
					else
						n14 = tbl16[v15] or 0
						index += 1
						arg4[index] = n14
						n13 = v15
						if not (index < arg3) then
							return index
						end
					end

					continue
				end

				break
			end

			return index
		end

		fn22 = function(arg)
			local result = {}
			local index = 0

			for _, v10 in ipairs({ { 0, 8 }, { 4, 8 }, { 2, 4 }, { 1, 2 } }) do
				local v11 = v10[1]

				if v11 < arg then
					repeat
						result[index] = v11
						index += 1
						v11 += v10[2]
					until not (v11 < arg)
				end
			end

			return result
		end

		fn23 = function(arg)
			if #arg < 20 then
				return nil, "That file is not a GIF"
			end

			if sub(arg, 1, 3) ~= "GIF" then
				return nil, "That file is not a GIF"
			end
			local v10 = byte(arg, 7) + byte(arg, 8) * 256
			local v11 = byte(arg, 9)
			local v12 = byte(arg, 10) * 256

			if not (v12 > (-1)) then
				LPH_CRASH()
			end

			local v13 = v11 + v12
			if v10 < 1 then
				return nil, "Broken GIF"
			end

			if v13 < 1 then
				return nil, "Broken GIF"
			end
			local v14 = byte(arg, 11)
			local n9 = 14
			local gct

			if v14 >= 128 then
				local v15 = lshift(1, v14 % 8 + 1)
				gct = { pos = 14, n = v15 }
				n9 = 14 + v15 * 3
			end

			local frames = {}
			local tbl23 = { disp = 0, delay = 0 }
			local n10 = #arg
			local count = 0

			if n9 <= n10 then
				while true do
					count += 1

					if count % 8 == 0 then
						fn20()
					end

					local v15 = byte(arg, n9)

					if v15 ~= 33 then
						if v15 == 44 then
							local frame = {
								x = byte(arg, n9 + 1) + byte(arg, n9 + 2) * 256,
								y = byte(arg, n9 + 3) + byte(arg, n9 + 4) * 256,
								w = byte(arg, n9 + 5) + byte(arg, n9 + 6) * 256,
								h = byte(arg, n9 + 7) + byte(arg, n9 + 8) * 256,
								disp = tbl23.disp,
								delay = tbl23.delay,
								trans = tbl23.trans,
							}

							local v16 = byte(arg, n9 + 9)
							frame.inter = band(v16, 64) ~= 0
							local pos = n9 + 10

							if v16 >= 128 then
								local v17 = lshift(1, v16 % 8 + 1)
								frame.lct = { pos = pos, n = v17 }
								pos += v17 * 3
							end

							frame.min = byte(arg, pos)
							local data = pos + 1
							frame.data = data
							local v17 = byte(arg, data)

							if v17 then
								while v17 > 0 do
									data = data + v17 + 1
									v17 = byte(arg, data)
									if not v17 then
										break
									end
								end
							end

							n9 = data + 1

							if frame.min then
								frames[#frames + 1] = frame
								tbl23 = { disp = 0, delay = 0 }
								if n9 <= n10 then
									continue
								end
							end
						end
					else
						if byte(arg, n9 + 1) == 249 then
							local v16 = byte(arg, n9 + 3)

							tbl23 = {
								disp = band(rshift(v16, 2), 7),
								delay = byte(arg, n9 + 4) + byte(arg, n9 + 5) * 256,
								trans = band(v16, 1) == 1 and byte(arg, n9 + 6) or nil,
							}
						end

						local v16 = n9 + 2
						local v17 = byte(arg, v16)

						if v17 then
							while v17 > 0 do
								v16 = v16 + v17 + 1
								v17 = byte(arg, v16)
								if not v17 then
									break
								end
							end
						end

						n9 = v16 + 1
						if n9 <= n10 then
							continue
						end
					end

					break
				end
			end

			if #frames ~= 0 then
				return { w = v10, h = v13, gct = gct, frames = frames }
			end
			return nil, "No frames found in that GIF"
		end

		tbl18 = nil

		fn24 = function(arg)
			if not tbl18 then
				tbl18 = {}

				for i = 0, 255 do
					local i3 = i

					for i2 = 1, 8 do
						if i3 % 2 ~= 1 then
							i3 = rshift(i3, 1)
						else
							i3 = bxor(rshift(i3, 1), 3988292384)
						end
					end

					tbl18[i] = i3
				end
			end

			local n9 = #arg
			local n10 = 1
			local n11 = 4294967295

			if n10 <= n9 then
				repeat
					local v10 = min(n10 + 2047, n9)

					for i = n10, v10 do
						n11 = bxor(tbl18[band(bxor(n11, byte(arg, i)), 255)], rshift(n11, 8))
					end

					n10 = v10 + 1
					fn20()
				until not (n10 <= n9)
			end

			return bxor(n11, 4294967295)
		end

		fn25 = function(arg)
			local n9 = #arg
			local n10 = 1
			local n11 = 1
			local n12 = 0

			if n10 <= n9 then
				repeat
					local v10 = min(n10 + 2047, n9)

					for i = n10, v10 do
						n11 += byte(arg, i)
						n12 += n11
					end

					n11 %= 65521
					n12 %= 65521
					n10 = v10 + 1
					fn20()
				until not (n10 <= n9)
			end

			return n12 * 65536 + n11
		end

		fn26 = function(arg)
			return char(
				floor(arg / 16777216) % 256,
				floor(arg / 65536) % 256,
				floor(arg / 256) % 256,
				arg % 256
			)
		end

		fn27 = function(arg, arg2)
			local v10 = fn26(#arg2)
			return v10 .. arg .. arg2 .. fn26(fn24(arg .. arg2))
		end


		fn28 = function(arg, arg2, arg3)
			local tbl22 = { "x\1" }
			local n9 = #arg3
			local n10 = 1

			if n10 <= n9 then
				repeat
					local v10 = min(65535, n9 - n10 + 1)
					local v11 = 65535 - v10

					tbl22[#tbl22 + 1] = char(
						n10 + v10 > n9 and 1 or 0,
						v10 % 256,
						floor(v10 / 256),
						v11 % 256,
						floor(v11 / 256)
					)

					tbl22[#tbl22 + 1] = sub(arg3, n10, n10 + v10 - 1)
					n10 += v10
					fn20()
				until not (n10 <= n9)
			end

			tbl22[#tbl22 + 1] = fn26(fn25(arg3))

			return "\x89PNG\r\n\26\n" .. fn27(
				"IHDR",
				fn26(arg) .. fn26(arg2) .. "\8\2\0\0\0"
			) .. fn27("IDAT", table.concat(tbl22)) .. fn27("IEND", "")
		end

		fn29 = function(arg, arg2, arg3, arg4)
			local n9 = #arg
			local v10 = min(arg4, n9)
			local v11 = v10 * arg2
			local v12 = math.ceil(n9 / arg4) * arg3
			local str2 = string.rep("\0", arg2 * 3)
			local v13 = table.create(v12)
			local v14 = table.create(v10)

			for i = 0, v12 - 1 do
				local v15 = floor(i / arg3)
				local index = i % arg3 + 1

				for i2 = 0, v10 - 1 do
					local v16 = arg[v15 * arg4 + i2 + 1]
					v14[i2 + 1] = v16 and v16[index] or str2
				end

				v13[i + 1] = "\0" .. table.concat(v14, "", 1, v10)

				if i % 8 == 0 then
					fn20()
				end
			end

			fn20()
			return fn28(v11, v12, table.concat(v13))
		end

		convert = function(arg)
			now = os.clock()
			local v10, v11 = fn23(arg)
			if not v10 then
				return nil, v11
			end
			local frames = v10.frames
			local w = v10.w
			local h = v10.h
			local n9 = #frames
			if gif.MAX_WORK < w * h * n9 then
				return nil, "That GIF is too big or too long. Try a smaller one"
			end
			local t = 0

			for i = 1, n9 do
				local delay = frames[i].delay

				if delay < 2 then
					delay = 10
				end

				frames[i].t = t
				t += delay
			end

			local v12 = min(gif.CELL_W, w)
			local v13 = max(1, floor(v12 * h / w + 0.5))
			local sheetMax2, cw

			if gif.SHEET_MAX < v13 then
				local sheetMax = gif.SHEET_MAX
				sheetMax2 = sheetMax
				cw = max(1, floor(sheetMax * w / h))
			else
				cw = v12
				sheetMax2 = v13
			end

			local cols = floor(gif.SHEET_MAX / cw)
			local v14 = cols * floor(gif.SHEET_MAX / sheetMax2)
			local v15 = v14 * gif.MAX_SHEETS
			local v16 = max(100 / gif.FPS, t / v15)
			local v17 = table.create(cw)
			local v18 = table.create(sheetMax2)

			for i = 1, cw do
				v17[i] = floor((i - 0.5) * w / cw) + 1
			end

			for i = 1, sheetMax2 do
				v18[i] = floor((i - 0.5) * h / sheetMax2) * w
			end

			local v19 = w * h
			local v28 = table.create(v19, "\0\0\0")
			local tbl22 = {}
			local tbl23 = {}
			local idx = {}
			local t2 = t
			local tbl25 = {}
			local v20 = table.create(cw)
			local frame2
			local v21
			local n10 = 0

			local function fn37()
				for i = 1, n9 do
					fn20()
					local frame = frames[i]

					if frame2 then
						if frame2.disp ~= 2 then
							if frame2.disp == 3 and v21 then
								v28 = v21
								v21 = nil
							end
						else
							for i2 = frame2.y, min(frame2.y + frame2.h, h) - 1 do
								local v22 = i2 * w + 1

								for i3 = frame2.x, min(frame2.x + frame2.w, w) - 1 do
									v28[v22 + i3] = str
								end

								if i2 % 8 == 0 then
									fn20()
								end
							end
						end
					end

					if frame.disp == 3 then
						v21 = table.move(v28, 1, v19, 1, table.create(v19))
					end

					local lct = frame.lct or v10.gct
					local tbl26 = {}

					if lct then
						for i2 = 0, lct.n - 1 do
							local str2 = sub(arg, lct.pos + i2 * 3, lct.pos + i2 * 3 + 2)

							if #str2 ~= 3 then
								str2 = "\0\0\0"
							end

							tbl26[i2] = str2
						end
					end

					local tbl27 = {}
					local data = frame.data
					local v22 = byte(arg, data)

					if v22 then
						while v22 > 0 do
							tbl27[#tbl27 + 1] = sub(arg, data + 1, data + v22)
							data = data + v22 + 1
							v22 = byte(arg, data)
							if not v22 then
								break
							end
						end
					end

					local w2 = frame.w
					local h2 = frame.h
					local v23 = w2 * h2

					for i2 = fn21(table.concat(tbl27), frame.min, v23, tbl25) + 1, v23 do
						tbl25[i2] = 0
					end

					fn20()
					local inter = frame.inter and fn22(h2) or nil
					local trans = frame.trans
					local v24 = min(w2, w - frame.x)
					local n11 = 1

					for i2 = 0, h2 - 1 do
						local v25 = frame.y + (inter and inter[i2] or i2)

						if v25 < h and v24 > 0 then
							local v26 = v25 * w + frame.x + 1

							for i3 = 0, v24 - 1 do
								local v27 = tbl25[n11 + i3]

								if v27 ~= trans then
									v28[v26 + i3] = tbl26[v27] or "\0\0\0"
								end
							end
						end

						n11 += w2
						fn20()
					end

					if i == 1 or frame.t >= n10 then
						if v15 <= #tbl22 then
							t2 = frame.t
							return
						end
						local v25 = table.create(sheetMax2)

						if cw == w and sheetMax2 == h then
							for i2 = 1, sheetMax2 do
								local v26 = (i2 - 1) * w + 1
								v25[i2] = table.concat(v28, "", v26, v26 + w - 1)

								if i2 % 16 == 0 then
									fn20()
								end
							end
						else
							for i2 = 1, sheetMax2 do
								local v26 = v18[i2]

								for i3 = 1, cw do
									v20[i3] = v28[v26 + v17[i3]]
								end

								v25[i2] = table.concat(v20, "", 1, cw)

								if i2 % 16 == 0 then
									fn20()
								end
							end
						end

						tbl22[#tbl22 + 1] = v25
						tbl23[#tbl22] = frame.t
						idx[#tbl22] = i
						n10 = frame.t + v16
					end

					frame2 = frame
				end
			end

			local ok, result = pcall(fn37)

			if ok then
				if #tbl22 ~= 0 then
					local delays = table.create(#tbl22)

					for i = 1, #tbl22 do
						delays[i] = max(0.04, ((tbl23[i + 1] or t2) - tbl23[i]) / 100)
					end

					local v22 = math.ceil(#tbl22 / v14)
					local sheets = table.create(v22)
					local counts = table.create(v22)

					for i = 1, v22 do
						local tbl26 = {}

						for i2 = (i - 1) * v14 + 1, min(i * v14, #tbl22) do
							tbl26[#tbl26 + 1] = tbl22[i2]
						end

						counts[i] = #tbl26
						sheets[i] = fn29(tbl26, cw, sheetMax2, cols)
						fn20()
					end

					return {
						sheets = sheets,
						counts = counts,
						delays = delays,
						cw = cw,
						ch = sheetMax2,
						cols = cols,
						w = w,
						h = h,
						idx = idx,
					}
				end

				return nil, "Could not read that GIF"
			end

			return nil, "Could not read that GIF (" .. tostring(result):sub(1, 40) .. ")"
		end

		gif.convert = convert
		tbl12 = {}
		tbl19 = {}
		v30 = nil
		Frame8 = nil

		fn30 = function(arg)
			flag4 = arg

			if arg then
				instance2.BackgroundTransparency = 1
				Frame2.BackgroundTransparency = 0.4
				v5.TextStrokeTransparency = 0.65
				v6.TextColor3 = Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261)
				v6.TextStrokeTransparency = 0.7
				Frame8.BackgroundTransparency = 0.3

				for _, v10 in ipairs(tbl14) do
					v10.Button.BackgroundTransparency = 1
					v10.Icon.SetColor(Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261))
				end

				for k, v10 in pairs(tbl12) do
					local flag7 = k == v30

					v10.Label.TextColor3 = flag7 and tbl4.Text or Color3.new(
						0.87843137979507446,
						0.80784314870834351,
						0.82352942228317261
					)

					v10.Label.TextStrokeTransparency = 0.65
					v10.Icon.SetColor(flag7 and tbl4.Text or Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261))
					v10.Button.BackgroundTransparency = 1
				end

				return
			end

			instance2.BackgroundTransparency = 0.14
			Frame2.BackgroundTransparency = 0.56
			v5.TextStrokeTransparency = 1
			v6.TextColor3 = tbl4.Sub
			v6.TextStrokeTransparency = 1
			Frame8.BackgroundTransparency = 0.3

			for _, v10 in ipairs(tbl14) do
				v10.Button.BackgroundTransparency = 1
				v10.Icon.SetColor(tbl4.Sub)
			end

			for k, v10 in pairs(tbl12) do
				local flag7 = k == v30
				v10.Label.TextColor3 = flag7 and tbl4.Text or tbl4.Sub
				v10.Label.TextStrokeTransparency = 1
				v10.Icon.SetColor(flag7 and tbl4.Text or tbl4.Sub)
				v10.Button.BackgroundTransparency = 1
			end
		end

		tbl20 = {}

		fn31 = function()
			tbl2.GifToken = (tbl2.GifToken or 0) + 1

			for _, instance in ipairs(tbl20) do
				pcall(function()
					instance:Destroy()
				end)
			end

			tbl20 = {}
			fn30(false)
		end

		tbl21 = { Fill = Enum.ScaleType.Crop, Fit = Enum.ScaleType.Fit, Stretch = Enum.ScaleType.Stretch }

		fn32 = function()
			local imageLabel = tbl20[1]
			if not (imageLabel and imageLabel.Parent) then
				return
			end

			local zoom = tbl2.Theme.Zoom
			local Rotation = tbl2.Theme.Rotation or 0
			imageLabel.Size = UDim2.fromScale(zoom, zoom)
			imageLabel.Rotation = Rotation
			local uiCorner = imageLabel:FindFirstChildOfClass("UICorner")

			if uiCorner then
				uiCorner:Destroy()
			end

			local crop = tbl21[tbl2.Theme.Fit] or Enum.ScaleType.Crop

			if imageLabel:IsA("ImageLabel") then
				imageLabel.ScaleType = crop
				imageLabel.ResampleMode = Enum.ResamplerMode.Default
				return
			end

			if imageLabel:IsA("Frame") then
				for _, child in ipairs(imageLabel:GetChildren()) do
					if child:IsA("ImageLabel") then
						child.ScaleType = crop
						child.ResampleMode = Enum.ResamplerMode.Default
					end
				end
			end
		end

		fn33 = function(arg, arg2)
			fn31()

			if arg ~= "video" then
				local ImageLabel = fn2("ImageLabel", {
					Name = "Fondo",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(0, 0, 0),
					BorderSizePixel = 0,
					Image = arg2,
					ScaleType = Enum.ScaleType.Crop,
					ResampleMode = Enum.ResamplerMode.Default,
					ZIndex = -2,
					Parent = instance2,
				})

				local Frame9 = fn2("Frame", {
					Name = "FondoSombra",
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(0, 0, 0),
					BackgroundTransparency = 1 - tbl2.Theme.Dark,
					BorderSizePixel = 0,
					ZIndex = -1,
					Parent = instance2,
				})

				fn3(Frame9, 16)
				tbl20 = { ImageLabel, Frame9 }
				fn32()
				fn30(true)
				return
			end

			local VideoFrame = fn2("VideoFrame", {
				Name = "Fondo",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
				Video = arg2,
				Looped = true,
				Volume = 0,
				ZIndex = -2,
				Parent = instance2,
			})

			local Frame9 = fn2("Frame", {
				Name = "FondoSombra",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 1 - tbl2.Theme.Dark,
				BorderSizePixel = 0,
				ZIndex = -1,
				Parent = instance2,
			})

			fn3(Frame9, 16)
			tbl20 = { VideoFrame, Frame9 }
			fn32()
			fn30(true)

			local function fn37()
				VideoFrame:Play()
			end

			pcall(fn37)
		end

		n8 = 0

		fn(RunService.Heartbeat, function(arg)
			local instance = tbl20[1]
			if not (instance and instance.Parent and tbl2.Live()) then
				return
			end

			if instance:GetAttribute("Gif") then
				return
			end
			n8 += arg
			if n8 < 0.033333333333333333 then
				return
			end
			local v10 = n8
			n8 = 0
			local mouseLocation = UserInputService:GetMouseLocation()
			local absolutePosition = instance2.AbsolutePosition
			local absoluteSize = instance2.AbsoluteSize
			if absoluteSize.X <= 0 then
				return
			end

			if absoluteSize.Y <= 0 then
				return
			end

			local n9 = math.clamp(
				(mouseLocation.X - absolutePosition.X + absoluteSize.X / 2) / absoluteSize.X,
				-1,
				1
			)

			local n10 = math.clamp(
				(mouseLocation.Y - absolutePosition.Y + absoluteSize.Y / 2) / absoluteSize.Y,
				-1,
				1
			)

			local position3 = instance.Position
			local n11 = math.min(1, v10 * 6)
			local n12 = 0.5 - n9 * 0.015
			local n13 = 0.5 - n10 * 0.015
			if math.abs(n12 - position3.X.Scale) < 5e-05 and math.abs(n13 - position3.Y.Scale) < 5e-05 then
				return
			end

			instance.Position = UDim2.fromScale(
				position3.X.Scale + (n12 - position3.X.Scale) * n11,
				position3.Y.Scale + (n13 - position3.Y.Scale) * n11
			)
		end)

		fn34 = function(arg)
			if arg:sub(1, 8) ~= "\x89PNG\r\n\26\n" then
				if arg:sub(1, 3) ~= "\xFF\xD8\xFF" then
					if arg:sub(1, 4) ~= "\26Eߣ" then
						if arg:sub(1, 4) ~= "OggS" then
							if arg:sub(5, 8) ~= "ftyp" then
								if arg:sub(1, 3) ~= "GIF" then
									if arg:sub(1, 4) == "RIFF" and arg:sub(9, 12) == "WEBP" then
										return nil, "webp"
									end
									return nil, "unknown"
								end

								return nil, "gif"
							end

							return "video", "mp4"
						end

						return "video", "ogv"
					end

					return "video", "webm"
				end

				return "image", "jpg"
			end

			return "image", "png"
		end

		fn35 = function(arg)
			local str2 = (arg:match("^https?://([^/%?#]+)") or ""):lower()

			if str2 ~= "pin.it" then
				if not str2:match("^[%w%.]*pinterest%.[%a%.]+$") then
					return nil
				end

				if not arg:find("/pin/", 1, true) then
					return nil, "Open a single pin and copy its link"
				end
			end

			local v10 = fn12(arg, {
				["User-Agent"] = "Mozilla/5.0 (compatible; FantomHub/2.0)",
				["Accept-Language"] = "en-US,en;q=0.9",
			})

			if type(v10) ~= "string" then
				return nil, "Could not open that Pinterest link"
			end
			local str3 = v10:gsub("\\u002F", "/"):gsub("\\/", "/")
			local result = {}
			local match = str3:match("https://v1%.pinimg%.com/videos/[%w/_%-%.]+%.mp4")

			if match then
				result[#result + 1] = match
			end

			local match2 = str3:match("https://i%.pinimg%.com/originals/[%w/_%-%.]+%.gif")

			if match2 then
				result[#result + 1] = match2
			end

			local match3 = str3:match("<meta[^>]-property=[\"']og:image[\"'][^>]-content=[\"']([^\"']+)")

			if not match3 then
				match3 = str3:match("<meta[^>]-content=[\"']([^\"']+)[\"'][^>]-property=[\"']og:image[\"']")

				if not match3 then
					if #result > 0 then
						return result
					end
					return nil, "No picture found in that pin"
				end
			end

			local match4, v11 = match3:gsub("&amp;", "&"):match("^https://([^/]+)(/[^%?#]*)")

			if match4 then
				if match4 ~= "pinimg.com" and not match4:match("%.pinimg%.com$") then
					if #result > 0 then
						return result
					end
					return nil, "Unexpected picture link in that pin"
				end

				local str4 = "https://" .. match4 .. v11
				local str5 = str4:gsub("/%d+x%d*/", "/originals/", 1)
				local str6 = str5:gsub("%.%a+$", ".gif")

				if str6 ~= str5 then
					result[#result + 1] = str6

					if str5 ~= str4 then
						result[#result + 1] = str5
					end
				elseif str5 ~= str4 then
					result[#result + 1] = str5
					result[#result + 1] = str4
					return result
				end

				result[#result + 1] = str4
				return result
			end

			if #result > 0 then
				return result
			end
			return nil, "Unexpected picture link in that pin"
		end

		fn36 = function(arg)
			local str2 = (arg:match("^https?://([^/%?#]+)") or ""):lower()
			local match = arg:match("^https?://[^/%?#]+([^%?#]*)")
			local match8
			local text18 = "https://i.imgur.com/%s.gif"
			local text17 = "https://i.imgur.com/%s.png"
			local text16 = "https://i.imgur.com/%s.jpg"
			local text15 = "Could not read that Imgur link"
			local text14 = "Albums are not supported. Open the GIF and copy its image link"
			local text13 = "tenor.com"
			local text12 = "^/embed/([^/]+)"
			local text11 = "^/stickers/([^/]+)"
			local text10 = "Open the GIF on Giphy and copy its link"
			local text9 = "https://media.giphy.com/media/%s/%s"
			local text8 = "https://media.giphy.com/media/%s/480w.gif"
			local text7 = "https://media.giphy.com/media/%s/200w.gif"
			local text6 = "^/(%w+)%.%a+$"
			local text5 = "^(%w+)$"
			local text4 = "%-(%w+)$"
			local text3 = "^/gifs/([^/]+)"
			local text2 = "^/media/(%w+)/"
			local text = "^/media/v1[^/]*/(%w+)/"
			local match2, match3, fn37, v10, v11, fn38, image, tbl22, match4, match5
			local match9
			local match10
			local match11
			local match12
			local match13
			local match14
			local match15
			local match16
			local match17
			local match18
			local match19
			local match20
			local match21
			local match22
			local match23
			local match24
			local match25
			local match26
			local match27
			local match28
			local match29
			local match30
			local match31
			local match32
			local match33
			local match34
			local match35
			local match36
			local match37
			local match38
			local match39
			local match40
			local fn39
			local v12
			local fn40
			local image2
			local tbl55
			local match41
			local match42

			if match then
				if str2 ~= "giphy.com" then
					if str2:match("%.giphy%.com$") then
						match2 = match:match(text)

						if not match2 then
							match2 = match:match(text2)

							if not match2 then
								match3 = match:match(text3)

								if match3 then
									match9 = match3:match(text4)

									if not match9 then
										match9 = match3:match(text5)

										if not match9 then
											match10 = match:match(text6)

											if match10 then
												return {
													text9:format(match10, tbl2.Gif.GIPHY_FILE),
													text8:format(match10),
													text7:format(match10),
												}
											end

											return nil, text10
										end
									end

									return { text9:format(match9, tbl2.Gif.GIPHY_FILE), text8:format(match9), text7:format(match9) }
								else
									match30 = match:match(text11)

									if match30 then
										match11 = match30:match(text4)

										if not match11 then
											match11 = match30:match(text5)

											if not match11 then
												match11 = match:match(text6)
												if not match11 then
													return nil, text10
												end
											end
										end
									else
										match31 = match:match(text12)

										if not match31 then
											match12 = match:match(text6)

											if match12 then
												return {
													text9:format(match12, tbl2.Gif.GIPHY_FILE),
													text8:format(match12),
													text7:format(match12),
												}
											end

											return nil, text10
										end

										match11 = match31:match(text4)

										if not match11 then
											match11 = match31:match(text5)

											if not match11 then
												match11 = match:match(text6)
												if not match11 then
													return nil, text10
												end
											end
										end
									end
								end

								return { text9:format(match11, tbl2.Gif.GIPHY_FILE), text8:format(match11), text7:format(match11) }
							end
						end

						return { text9:format(match2, tbl2.Gif.GIPHY_FILE), text8:format(match2), text7:format(match2) }
					end

					if str2 ~= "imgur.com" and str2 ~= "i.imgur.com" and str2 ~= "m.imgur.com" then
						if str2 ~= text13 and not str2:match("%.tenor%.com$") then
							return nil
						end

						fn37 = function(arg2)
							local match6, v13 = arg2:match("^https://([^/%?#]+)(/[^%?#]*)")

							if match6 then
								if match6 ~= "c.tenor.com" and not match6:match("^media%d*%.tenor%.com$") then
									return nil
								end
								local result = {}
								local match7, v14 = v13:match("([%w_%-]+)/([^/]+)%.%a+$")

								if match7 and #match7 == 16 and match7:sub(12, 13) == "AA" then
									result[1] = ("https://media1.tenor.com/m/%sAAAAC/%s.gif"):format(match7:sub(1, 11), v14)
								end

								result[#result + 1] = "https://" .. match6 .. v13
								return result
							end

							return nil
						end

						if str2 ~= text13 and str2 ~= "www.tenor.com" then
							v10 = fn37(arg)
							if v10 then
								return v10
							end
							return nil, "Could not read that Tenor link"
						end

						v11 = fn12(arg, { ["User-Agent"] = "Mozilla/5.0 (compatible; FantomHub/2.0)" })
						if type(v11) ~= "string" then
							return nil, "Could not open that Tenor link"
						end

						fn38 = function()
							local match6 = v11:match("<meta[^>]-property=[\"']" .. "og:image[\"'][^>]-content=[\"']([^\"']+)") or v11:match("<meta[^>]-content=[\"']([^\"']+)[\"'][^>]-property=[\"']" .. "og:image[\"']")
							return match6
						end

						image = fn38()
						tbl22 = image and fn37(image) or {}
						match4 = v11:match("https://media%d*%.tenor%.com/m/[%w_%-]+/[^\"'%s]+%.gif")

						if match4 then
							if tbl22[1] then
								tbl22[#tbl22 + 1] = match4
							else
								tbl22[1] = match4
							end
						end

						if #tbl22 == 0 then
							return nil, "No GIF found on that Tenor page"
						end
						return tbl22
					end

					if match:find("^/a/") then
						return nil, text14
					end

					if match:find("^/gallery/") then
						return nil, text14
					end

					if match:find("^/t/") then
						return nil, text14
					end
					match5 = match:match("^/(%w+)%.?%a*$")

					if match5 then
						if #match5 < 5 then
							return nil, text15
						end
						return { text18:format(match5), text17:format(match5), text16:format(match5) }
					end

					return nil, text15
				else
					match13 = match:match(text)

					if not match13 then
						match13 = match:match(text2)

						if not match13 then
							match32 = match:match(text3)

							if match32 then
								match13 = match32:match(text4)

								if not match13 then
									match13 = match32:match(text5)

									if not match13 then
										match14 = match:match(text6)

										if match14 then
											return {
												text9:format(match14, tbl2.Gif.GIPHY_FILE),
												text8:format(match14),
												text7:format(match14),
											}
										end

										return nil, text10
									end
								end
							else
								match33 = match:match(text11)

								if match33 then
									match15 = match33:match(text4)

									if match15 then
										return {
											text9:format(match15, tbl2.Gif.GIPHY_FILE),
											text8:format(match15),
											text7:format(match15),
										}
									end

									match16 = match33:match(text5)

									if match16 then
										return {
											text9:format(match16, tbl2.Gif.GIPHY_FILE),
											text8:format(match16),
											text7:format(match16),
										}
									end

									match17 = match:match(text6)

									if match17 then
										return {
											text9:format(match17, tbl2.Gif.GIPHY_FILE),
											text8:format(match17),
											text7:format(match17),
										}
									end

									return nil, text10
								end

								match34 = match:match(text12)

								if match34 then
									match18 = match34:match(text4)

									if match18 then
										return {
											text9:format(match18, tbl2.Gif.GIPHY_FILE),
											text8:format(match18),
											text7:format(match18),
										}
									end

									match19 = match34:match(text5)

									if match19 then
										return {
											text9:format(match19, tbl2.Gif.GIPHY_FILE),
											text8:format(match19),
											text7:format(match19),
										}
									end

									match20 = match:match(text6)

									if match20 then
										return {
											text9:format(match20, tbl2.Gif.GIPHY_FILE),
											text8:format(match20),
											text7:format(match20),
										}
									end

									return nil, text10
								end

								match13 = match:match(text6)
								if not match13 then
									return nil, text10
								end
							end
						end
					end

					return { text9:format(match13, tbl2.Gif.GIPHY_FILE), text8:format(match13), text7:format(match13) }
				end
			else
				match8 = ""

				if str2 ~= "giphy.com" then
					if str2:match("%.giphy%.com$") then
						match21 = match8:match(text)

						if not match21 then
							match21 = match8:match(text2)

							if not match21 then
								match35 = match8:match(text3)

								if match35 then
									match21 = match35:match(text4)

									if not match21 then
										match21 = match35:match(text5)

										if not match21 then
											match22 = match8:match(text6)

											if match22 then
												return {
													text9:format(match22, tbl2.Gif.GIPHY_FILE),
													text8:format(match22),
													text7:format(match22),
												}
											end

											return nil, text10
										end
									end
								else
									match36 = match8:match(text11)

									if match36 then
										match23 = match36:match(text4)

										if match23 then
											return {
												text9:format(match23, tbl2.Gif.GIPHY_FILE),
												text8:format(match23),
												text7:format(match23),
											}
										end

										match24 = match36:match(text5)

										if match24 then
											return {
												text9:format(match24, tbl2.Gif.GIPHY_FILE),
												text8:format(match24),
												text7:format(match24),
											}
										end

										match25 = match8:match(text6)

										if match25 then
											return {
												text9:format(match25, tbl2.Gif.GIPHY_FILE),
												text8:format(match25),
												text7:format(match25),
											}
										end

										return nil, text10
									end

									match37 = match8:match(text12)

									if match37 then
										match26 = match37:match(text4)

										if match26 then
											return {
												text9:format(match26, tbl2.Gif.GIPHY_FILE),
												text8:format(match26),
												text7:format(match26),
											}
										end

										match27 = match37:match(text5)

										if match27 then
											return {
												text9:format(match27, tbl2.Gif.GIPHY_FILE),
												text8:format(match27),
												text7:format(match27),
											}
										end

										match28 = match8:match(text6)

										if match28 then
											return {
												text9:format(match28, tbl2.Gif.GIPHY_FILE),
												text8:format(match28),
												text7:format(match28),
											}
										end

										return nil, text10
									end

									match21 = match8:match(text6)
									if not match21 then
										return nil, text10
									end
								end
							end
						end

						return { text9:format(match21, tbl2.Gif.GIPHY_FILE), text8:format(match21), text7:format(match21) }
					end

					if str2 ~= "imgur.com" and str2 ~= "i.imgur.com" and str2 ~= "m.imgur.com" then
						if str2 ~= text13 and not str2:match("%.tenor%.com$") then
							return nil
						end

						fn39 = function(arg2)
							local match6, v13 = arg2:match("^https://([^/%?#]+)(/[^%?#]*)")

							if match6 then
								if match6 ~= "c.tenor.com" and not match6:match("^media%d*%.tenor%.com$") then
									return nil
								end
								local result = {}
								local match7, v14 = v13:match("([%w_%-]+)/([^/]+)%.%a+$")

								if match7 and #match7 == 16 and match7:sub(12, 13) == "AA" then
									result[1] = ("https://media1.tenor.com/m/%sAAAAC/%s.gif"):format(match7:sub(1, 11), v14)
								end

								result[#result + 1] = "https://" .. match6 .. v13
								return result
							end

							return nil
						end

						if str2 ~= text13 and str2 ~= "www.tenor.com" then
							v12 = fn39(arg)
							if v12 then
								return v12
							end
							return nil, "Could not read that Tenor link"
						end

						v11 = fn12(arg, { ["User-Agent"] = "Mozilla/5.0 (compatible; FantomHub/2.0)" })
						if type(v11) ~= "string" then
							return nil, "Could not open that Tenor link"
						end

						fn40 = function()
							local match6 = v11:match("<meta[^>]-property=[\"']" .. "og:image[\"'][^>]-content=[\"']([^\"']+)") or v11:match("<meta[^>]-content=[\"']([^\"']+)[\"'][^>]-property=[\"']" .. "og:image[\"']")
							return match6
						end

						image2 = fn40()
						tbl55 = image2 and fn39(image2) or {}
						match41 = v11:match("https://media%d*%.tenor%.com/m/[%w_%-]+/[^\"'%s]+%.gif")

						if match41 then
							if tbl55[1] then
								tbl55[#tbl55 + 1] = match41
							else
								tbl55[1] = match41
							end
						end

						if #tbl55 == 0 then
							return nil, "No GIF found on that Tenor page"
						end
						return tbl55
					end

					if match8:find("^/a/") then
						return nil, text14
					end

					if match8:find("^/gallery/") then
						return nil, text14
					end

					if match8:find("^/t/") then
						return nil, text14
					end
					match42 = match8:match("^/(%w+)%.?%a*$")

					if match42 then
						if #match42 < 5 then
							return nil, text15
						end
						return { text18:format(match42), text17:format(match42), text16:format(match42) }
					end

					return nil, text15
				end

				match29 = match8:match(text)

				if not match29 then
					match29 = match8:match(text2)

					if not match29 then
						match38 = match8:match(text3)

						if match38 then
							match29 = match38:match(text4)

							if not match29 then
								match29 = match38:match(text5)

								if not match29 then
									match29 = match8:match(text6)
									if not match29 then
										return nil, text10
									end
								end
							end
						else
							match39 = match8:match(text11)

							if match39 then
								match29 = match39:match(text4)

								if not match29 then
									match29 = match39:match(text5)

									if not match29 then
										match29 = match8:match(text6)
										if not match29 then
											return nil, text10
										end
									end
								end
							else
								match40 = match8:match(text12)

								if match40 then
									match29 = match40:match(text4)

									if not match29 then
										match29 = match40:match(text5)

										if not match29 then
											match29 = match8:match(text6)
											if not match29 then
												return nil, text10
											end
										end
									end
								else
									match29 = match8:match(text6)
									if not match29 then
										return nil, text10
									end
								end
							end
						end
					end
				end
			end

			return { text9:format(match29, tbl2.Gif.GIPHY_FILE), text8:format(match29), text7:format(match29) }
		end

		text20 = text4

		clean = function(arg)
			local tbl22 = arg or {}

			pcall(function()
				if tbl.listfiles and tbl.delfile then
					for _, v10 in ipairs(tbl.listfiles("")) do
						local match = tostring(v10):match("([^/\\]+)$")

						if match and match:sub(1, 11) == "fantom_gif_" and not tbl22[match] then
							pcall(tbl.delfile, v10)
						end
					end

					return
				end

				if tbl.writefile then
					tbl.writefile("fantom_gif_meta.json", "")
				end
			end)
		end

		tbl2.Gif.Clean = clean

		function tbl2.Gif.Show(arg)
			fn31()
			local gifToken = tbl2.GifToken
			local crop = tbl21[tbl2.Theme.Fit] or Enum.ScaleType.Crop
			local zoom = tbl2.Theme.Zoom

			local Frame9 = fn2("Frame", {
				Name = "Fondo",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.fromScale(zoom, zoom),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = -2,
				Parent = instance2,
			})

			Frame9:SetAttribute("Gif", true)
			local tbl22 = {}

			for i, asset in ipairs(arg.assets) do
				tbl22[i] = fn2("ImageLabel", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Image = asset,
					ImageRectOffset = Vector2.new(0, 0),
					ImageRectSize = Vector2.new(arg.cw, arg.ch),
					ScaleType = crop,
					ResampleMode = Enum.ResamplerMode.Default,
					Visible = i == 1,
					ZIndex = -2,
					Parent = Frame9,
				})
			end

			local tbl23 = {}

			for i, asset in ipairs(arg.assets) do
				tbl23[i] = fn2("ImageLabel", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Image = asset,
					ImageRectOffset = Vector2.new(0, 0),
					ImageRectSize = Vector2.new(arg.cw, arg.ch),
					ScaleType = crop,
					ResampleMode = Enum.ResamplerMode.Default,
					ImageTransparency = 1,
					Visible = false,
					ZIndex = -2,
					Parent = Frame9,
				})
			end

			local Frame10 = fn2("Frame", {
				Name = "FondoSombra",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 1 - tbl2.Theme.Dark,
				BorderSizePixel = 0,
				ZIndex = -1,
				Parent = instance2,
			})

			fn3(Frame10, 16)
			tbl20 = { Frame9, Frame10 }
			fn32()
			fn30(true)
			local tbl24 = {}
			local index = 0

			for i, count in ipairs(arg.counts) do
				for i2 = 1, count do
					index += 1

					tbl24[index] = {
						sheet = i,
						off = Vector2.new((i2 - 1) % arg.cols * arg.cw, math.floor((i2 - 1) / arg.cols) * arg.ch),
						delay = tonumber(arg.delays[index]) or 0.1,
					}
				end
			end

			local function fn37()
				local now2 = os.clock()
				local index2 = 1
				local n9 = 0
				local index3 = 1
				local index4 = 1
				local n10 = 0
				local v10
				local now4 = now2

				while flag and tbl2.GifToken == gifToken and Frame9.Parent do
					RunService.Heartbeat:Wait()

					if index > 1 and ScreenGui.Enabled and instance2.Visible then
						local now3 = os.clock()

						if now3 - now2 > 0.5 then
							now4 = now3
						end

						local n11 = math.max(tbl24[index2].delay, 0.02)

						while n11 <= now3 - now4 do
							now4 += n11
							index2 = index2 % index + 1
							n11 = math.max(tbl24[index2].delay, 0.02)
						end

						if index2 ~= n9 then
							local v11 = tbl24[index2]

							if v11.sheet ~= index3 then
								tbl22[index3].Visible = false
								tbl22[v11.sheet].Visible = true
								index3 = v11.sheet
							end

							tbl22[index3].ImageRectOffset = v11.off

							if tbl2.Gif.SMOOTH then
								local v12 = tbl24[index2 % index + 1]

								if v12.sheet ~= index4 then
									tbl23[index4].Visible = false
									index4 = v12.sheet
								end

								tbl23[index4].ImageRectOffset = v12.off
							end

							n10 = 0
							n9 = index2
						end

						if tbl2.Gif.SMOOTH and n11 > 0.07 then
							if now3 - n10 >= 1 / tbl2.Gif.BLEND_HZ or tbl23[index4] ~= v10 then
								v10 = tbl23[index4]
								v10.ImageTransparency = 1 - math.clamp((now3 - now4) / n11, 0, 1)
								n10 = now3
							end

							tbl23[index4].Visible = true
							now2 = now3
						elseif tbl23[index4].Visible then
							tbl23[index4].Visible = false
							now2 = now3
						else
							now2 = now3
						end
					else
						task.wait(0.25)
					end
				end
			end

			task.spawn(fn37)
		end

		function tbl2.Gif.FromCache(url2)
			if tbl.isfile then
				if tbl.readfile then
					if tbl.getcustomasset then
						local function fn37()
							if tbl.isfile("fantom_gif_meta.json") then
								return HttpService:JSONDecode(tbl.readfile("fantom_gif_meta.json"))
							end
						end

						local ok, result = pcall(fn37)

						if ok then
							if type(result) ~= "table" then
								return false
							end

							if result.v ~= 3 then
								return false
							end

							if result.url ~= url2 then
								return false
							end

							if result.quality ~= tbl2.Gif.Quality then
								return false
							end

							if type(result.sheets) ~= "table" then
								return false
							end

							if #result.sheets ~= 0 then
								local assets = {}

								for i, sheet in ipairs(result.sheets) do
									local function fn38()
										if tbl.isfile(sheet) then
											return tbl.getcustomasset(sheet)
										end
									end

									local ok2, result2 = pcall(fn38)

									if ok2 then
										if result2 then
											assets[i] = result2
											continue
										end
										return false
									end

									return false
								end

								tbl2.Gif.Show({
									assets = assets,
									counts = result.counts,
									delays = result.delays,
									cw = result.cw,
									ch = result.ch,
									cols = result.cols,
								})

								return true
							end

							return false
						end

						return false
					end

					return false
				end

				return false
			end

			return false
		end

		load = function(arg, url2, arg2)
			if tbl2.Gif.MAX_BYTES < #arg then
				return false, "That GIF is too big (max 10 MB)"
			end

			if not arg2 then
				fn15("Converting HD GIF, you can keep playing...")
			end

			local v10, v11 = tbl2.Gif.convert(arg)

			if flag then
				if v10 then
					local str2 = tostring(os.time()) .. math.random(100, 999)
					local sheets = {}
					local assets = {}
					local tbl24 = { [text20] = true }

					for i, sheet in ipairs(v10.sheets) do
						local sheet2 = ("fantom_gif_%s_%d.png"):format(str2, i)

						local function fn37()
							tbl.writefile(sheet2, sheet)
							return tbl.getcustomasset(sheet2)
						end

						local ok, result = pcall(fn37)

						if ok then
							if result then
								sheets[i] = sheet2
								assets[i] = result
								tbl24[sheet2] = true
								RunService.Heartbeat:Wait()
								continue
							end

							return false, "Could not load the converted GIF"
						end

						return false, "Could not load the converted GIF"
					end

					pcall(tbl.writefile, "fantom_gif_meta.json", HttpService:JSONEncode({
						v = 3,
						quality = tbl2.Gif.Quality,
						url = url2,
						sheets = sheets,
						counts = v10.counts,
						delays = v10.delays,
						cw = v10.cw,
						ch = v10.ch,
						cols = v10.cols,
					}))

					tbl2.Gif.Clean(tbl24)

					tbl2.Gif.Show({
						assets = assets,
						counts = v10.counts,
						delays = v10.delays,
						cw = v10.cw,
						ch = v10.ch,
						cols = v10.cols,
					})

					return true
				end

				return false, v11
			end

			return false, "Closed"
		end

		tbl2.Gif.Load = load

		saveTheme = function()
			if tbl.writefile then
				pcall(
					tbl.writefile,
					"fantom_tema.txt",
					tbl2.Theme.Url .. "\n" .. string.format(
						"%.2f",
						tbl2.Theme.Dark
					) .. "\n0\n" .. (tbl2.Theme.RandomScare and "1" or "0") .. "\n" .. string.format("%.2f", tbl2.Theme.Zoom) .. "\n" .. tbl2.Theme.Fit .. "\n" .. (tbl2.FX and "1" or "0") .. "\n" .. tostring(tbl2.Theme.Rotation or 0) .. "\n" .. tostring(tbl2.Gif.Quality or "Ultra") .. "\n" .. (tbl2.Gif.SMOOTH and "1" or "0")
				)
			end
		end

		tbl2.SaveTheme = saveTheme

		function tbl2.ApplyTheme(arg, arg2)
			local url2 = tostring(arg or ""):gsub("^%s+", ""):gsub("%s+$", "")
			local text5 = "Could not load the file"
			local text4 = "%s_%d_%d.%s"
			local text3 = "fantom_tema_cache"
			local text2 = "Could not download that link"
			local text = "string"

			if url2 ~= "" then
				if tbl.writefile then
					if tbl.getcustomasset then
						if url2:match("^https?://") then
							if tbl2.Gif.FromCache(url2) then
								tbl2.Theme.Url = url2
								saveTheme()
								return true
							end

							local v23
							local v10, v11 = fn36(url2)
							local v12
							if v11 then
								return false, v11
							end
							local flag7
							local v24, v25, v13, v14, v15, str2, fn37, ok, result, fn38
							local v26
							local v27
							local v16
							local v17
							local v18
							local fn39
							local fn40
							local ok8
							local ok9
							local result5
							local result6
							local fn41
							local fn42

							if v10 then
								v24 = nil
								v25 = nil

								for _, v19 in ipairs(v10) do
									v13 = fn12(v19)

									if type(v13) == text then
										if #v13 >= 16 then
											v14, v15 = fn34(v13)
											v24 = v14
											v25 = v15

											if v14 or v15 == "gif" then
												v23 = v13
												break
											else
												v24 = nil
												v25 = nil
											end
										else
											v24 = nil
											v25 = nil
										end
									else
										v24 = nil
										v25 = nil
									end
								end

								if not v23 then
									return false, text2
								end

								if v24 then
									str2 = string.format(text4, text3, os.time(), math.random(1000, 9999), v25)

									fn37 = function()
										tbl.writefile(str2, v23)
										return tbl.getcustomasset(str2)
									end

									ok, result = pcall(fn37)

									if ok then
										if result then
											fn33(v24, result)

											fn38 = function()
												if tbl.listfiles and tbl.delfile then
													for _, v19 in ipairs(tbl.listfiles("")) do
														local match = tostring(v19):match("([^/\\]+)$")

														if match and match:sub(1, #text19) == text19 and match ~= str2 then
															pcall(tbl.delfile, v19)
														end
													end
												end
											end

											pcall(fn38)
											tbl2.Gif.Clean({})
											tbl2.Theme.Url = url2
											saveTheme()
											return true
										end

										return false, text5
									end

									return false, text5
								end
							else
								local v19
								v12, v19 = fn35(url2)
								if v19 then
									return false, v19
								end
								flag7 = v12 ~= nil

								if v12 then
									v26 = nil
									v25 = nil

									for _, v20 in ipairs(v12) do
										v16 = fn12(v20)

										if type(v16) == text then
											if #v16 >= 16 then
												v17, v18 = fn34(v16)
												v26 = v17
												v25 = v18

												if v17 or v18 == "gif" then
													v23 = v16
													break
												else
													v26 = nil
													v25 = nil
												end
											else
												v26 = nil
												v25 = nil
											end
										else
											v26 = nil
											v25 = nil
										end
									end

									if not v23 then
										if flag7 then
											return false, "Could not get that pin's picture. Copy the image address instead"
										end
										return false, text2
									end

									if v26 then
										str2 = string.format(text4, text3, os.time(), math.random(1000, 9999), v25)

										fn39 = function()
											tbl.writefile(str2, v23)
											return tbl.getcustomasset(str2)
										end

										ok8, result5 = pcall(fn39)

										if ok8 then
											if result5 then
												fn33(v26, result5)

												fn41 = function()
													if tbl.listfiles and tbl.delfile then
														for _, v20 in ipairs(tbl.listfiles("")) do
															local match = tostring(v20):match("([^/\\]+)$")

															if match and match:sub(1, #text19) == text19 and match ~= str2 then
																pcall(tbl.delfile, v20)
															end
														end
													end
												end

												pcall(fn41)
												tbl2.Gif.Clean({})
												tbl2.Theme.Url = url2
												saveTheme()
												return true
											end

											return false, text5
										end

										return false, text5
									end
								else
									v23 = fn12(url2)
									if type(v23) ~= text then
										return false, text2
									end

									if #v23 < 16 then
										return false, text2
									end
									local v20, v21 = fn34(v23)
									v27 = v20
									v25 = v21

									if v20 then
										str2 = string.format(text4, text3, os.time(), math.random(1000, 9999), v25)

										fn40 = function()
											tbl.writefile(str2, v23)
											return tbl.getcustomasset(str2)
										end

										ok9, result6 = pcall(fn40)

										if ok9 then
											if result6 then
												fn33(v27, result6)

												fn42 = function()
													if tbl.listfiles and tbl.delfile then
														for _, v22 in ipairs(tbl.listfiles("")) do
															local match = tostring(v22):match("([^/\\]+)$")

															if match and match:sub(1, #text19) == text19 and match ~= str2 then
																pcall(tbl.delfile, v22)
															end
														end
													end
												end

												pcall(fn42)
												tbl2.Gif.Clean({})
												tbl2.Theme.Url = url2
												saveTheme()
												return true
											end

											return false, text5
										end

										return false, text5
									end
								end
							end

							if v25 ~= "gif" then
								if v25 ~= "webp" then
									return false, "That link is not an image, GIF, webm or mp4"
								end
								return false, ".webp is not supported. Use png, jpg or gif"
							end

							local v19, v20 = tbl2.Gif.Load(v23, url2, arg2)

							if v19 then
								tbl2.Theme.Url = url2
								saveTheme()
								return true
							end

							return false, v20
						end

						return false, "The link must start with http"
					end

					return false, "This executor can't load custom files"
				end

				return false, "This executor can't load custom files"
			end

			return false, "Paste a link first"
		end

		function tbl2.ResetTheme()
			fn31()
			tbl2.Gif.Clean({})
			tbl2.Theme.Url = ""
			saveTheme()
		end

		function tbl2.SetThemeLook(arg, fit)
			if arg then
				tbl2.Theme.Zoom = math.clamp(arg, 0.5, 3)

				if fit and tbl21[fit] then
					tbl2.Theme.Fit = fit
				end
			elseif fit then
				if tbl21[fit] then
					tbl2.Theme.Fit = fit
				end
			end

			fn32()
			saveTheme()
		end

		function tbl2.SetThemeRotation(arg)
			local rotation = (math.floor((tonumber(arg) or 0) + 0.5) % 360 + 360) % 360
			tbl2.Theme.Rotation = rotation
			fn32()
			saveTheme()
			return rotation
		end

		function tbl2.SetThemeDark(arg)
			tbl2.Theme.Dark = math.clamp(arg, 0, 0.9)

			if tbl20[2] then
				tbl20[2].BackgroundTransparency = 1 - tbl2.Theme.Dark
			end

			saveTheme()
		end

		url = ""

		pcall(function()
			local text = "fantom_tema.txt"
			if not (tbl.isfile and tbl.readfile and tbl.isfile(text)) then
				return
			end

			local tbl22 = {}

			for match in (tostring(tbl.readfile(text)) .. "\n"):gmatch("([^\n\r]*)\r?\n") do
				tbl22[#tbl22 + 1] = match
			end

			url = tbl22[1] or ""
			tbl2.Theme.Url = url
			local num = tonumber(tbl22[2])

			if num then
				tbl2.Theme.Dark = math.clamp(num, 0, 0.9)
			end

			if tbl22[4] == "1" then
				tbl2.Theme.RandomScare = true
			end

			local num2 = tonumber(tbl22[5])

			if num2 then
				tbl2.Theme.Zoom = math.clamp(num2, 0.5, 3)
			end

			if tbl22[6] and tbl21[tbl22[6]] then
				tbl2.Theme.Fit = tbl22[6]
			end

			if tbl22[7] == "0" then
				tbl2.FX = false
			end

			local num3 = tonumber(tbl22[8])

			if num3 then
				tbl2.Theme.Rotation = (math.floor(num3 + 0.5) % 360 + 360) % 360
			end

			if tbl22[9] and tbl10[tbl22[9]] then
				tbl2.Gif.Quality = tbl22[9]
				tbl2.Gif.CELL_W = tbl10[tbl22[9]]
			end

			if tbl22[10] == "1" then
				tbl2.Gif.SMOOTH = true
			end
		end)

		task.spawn(function()
			pcall(function()
				if url ~= "" then
					tbl2.ApplyTheme(url, true)
					return
				end

				if tbl.isfile and tbl.getcustomasset and tbl.isfile("fantom_fondo.webm") then
					fn33("video", tbl.getcustomasset("fantom_fondo.webm"))
				end
			end)
		end)

		tbl9 = {
			{ "Info", "info" },
			{ text5, target },
			{ movement, "wind" },
			{ macros, "zap" },
			{ visuals, "map" },
			{ settings2, settings },
		}

		n4 = 0
		n3 = 56
		n5 = 28
		tbl11 = {}

		Frame8 = fn2("Frame", {
			Size = UDim2.new(0, 160, 0, 44),
			Position = UDim2.new(0, 0, 0, 28),
			BackgroundColor3 = tbl4.Active,
			BackgroundTransparency = 0.3,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = Frame7,
		})

		fn3(Frame8, 11)
		fn4(Frame8, tbl4.Stroke, 1, 0.35)

		fn3(fn2("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 4, 0.5, 0),
			Size = UDim2.new(0, 3, 0, 26),
			BackgroundColor3 = tbl4.Accent,
			BorderSizePixel = 0,
			ZIndex = 4,
			Parent = Frame8,
		}), 2)

		fn16 = function(arg, arg2)
			v30 = arg

			for k, v10 in pairs(tbl11) do
				v10.Visible = k == arg
			end

			if not arg2 and tbl11[arg] then
				local v10 = tbl11[arg]
				v10.Position = UDim2.new(0, 0, 0, 14)
				fn5(v10, 0.3, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint)
			end

			local v10 = n5 + (tbl19[arg] - 1) * n3

			if arg2 then
				Frame8.Position = UDim2.fromOffset(0, v10)
			else
				fn5(Frame8, 0.3, { Position = UDim2.fromOffset(0, v10) }, Enum.EasingStyle.Quint)
			end

			local color

			if flag4 then
				color = Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261)
			else
				color = tbl4.Sub
			end

			for k, v11 in pairs(tbl12) do
				local flag7 = k == arg
				v11.Icon.SetColor(flag7 and tbl4.Text or color)
				fn5(v11.Label, 0.15, { TextColor3 = flag7 and tbl4.Text or color })
				fn5(v11.Button, 0.12, { BackgroundTransparency = 1 })
			end
		end

		v7, v8, v9 = ipairs(tbl9)
		R_1 = geniter(v7, v8, v9)
	elseif pcall(function()
			ScreenGui.Parent = CoreGui
		end) then
		local v10, v11, tbl22, text21, gif2, byte2, sub2, char2, floor2
		local min2, max2, str2, now2, fn37, fn38, fn39, fn40, fn41

		do
			do
				local flag7 = not ScreenGui.Parent

				if flag7 then
					ScreenGui.Parent = localPlayer:WaitForChild("PlayerGui")
				end
			end

			instance2 = fn2(canvasGroup, {
				Name = window,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.new(0, 700, 0, 460),
				BackgroundColor3 = tbl4.Bg,
				BackgroundTransparency = 0.14,
				BorderSizePixel = 0,
				GroupTransparency = 1,
				Visible = false,
				Parent = ScreenGui,
			})

			fn3(instance2, 16)

			do
				local Frame9 = fn2("Frame", {
					Name = "Sheen",
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					ZIndex = 1,
					Parent = instance2,
				})

				fn3(Frame9, 16)

				fn2(uIGradient, {
					Rotation = 35,
					Transparency = NumberSequence.new({
						tbl5.ns(0, 0.88),
						tbl5.ns(0.35, 0.97),
						tbl5.ns(0.62, 1),
						tbl5.ns(1, 0.94),
					}),
					Parent = Frame9,
				})
			end

			do
				local Frame9 = fn2("Frame", {
					Name = "Glow",
					AnchorPoint = Vector2.new(0.5, 1),
					Position = UDim2.new(0.5, 0, 1, 0),
					Size = UDim2.new(1, 0, 0, 180),
					BackgroundColor3 = Color3.new(
						0.88627451658248901,
						0.17254902422428131,
						0.20392157137393951
					),
					BorderSizePixel = 0,
					ZIndex = 1,
					Parent = instance2,
				})

				fn3(Frame9, 16)

				fn2(uIGradient, {
					Rotation = 90,
					Transparency = NumberSequence.new({ tbl5.ns(0, 1), tbl5.ns(1, 0.82) }),
					Parent = Frame9,
				})
			end

			do
				local Parent = fn4(instance2, Color3.new(1, 1, 1), 1.5, 0.2)

				local v12 = fn2(uIGradient, {
					Color = ColorSequence.new({
						tbl5.kp(0, 255, 200, 200),
						tbl5.kp(0.3, 226, 44, 52),
						tbl5.kp(0.55, 70, 16, 22),
						tbl5.kp(0.8, 226, 44, 52),
						tbl5.kp(1, 255, 200, 200),
					}),
					Parent = Parent,
				})

				local n9 = 0

				fn(RunService.Heartbeat, function(arg)
					if tbl2.Live() then
						n9 += arg
						if n9 < 0.05 then
							return
						end
						n9 = 0
						v12.Rotation = os.clock() * 51 % 360
					end
				end)
			end

			tbl2.FX = true

			local function Live()
				local fx = tbl2.FX

				if fx then
					fx = ScreenGui.Enabled
					if fx then
						return instance2.Visible
					end
				end

				return fx
			end

			tbl2.Live = Live

			v2 = fn2(uIScale, { Parent = instance2 })
			scale = 1

			function tbl2.RefreshCanvases()
				for _, descendant in ipairs(instance2:GetDescendants()) do
					if descendant:IsA("ScrollingFrame") then
						local automaticCanvasSize = descendant.AutomaticCanvasSize
						local y = descendant.CanvasPosition.Y

						if automaticCanvasSize ~= Enum.AutomaticSize.None then
							descendant.AutomaticCanvasSize = Enum.AutomaticSize.None
							descendant.AutomaticCanvasSize = automaticCanvasSize
						end

						task.defer(function()
							if descendant.Parent then
								local n9 = math.max(0, descendant.AbsoluteCanvasSize.Y - descendant.AbsoluteWindowSize.Y)
								descendant.CanvasPosition = Vector2.new(0, math.min(y, n9))
							end
						end)
					end
				end
			end

			fn18 = function()
				local currentCamera = workspace.CurrentCamera

				if currentCamera then
					local viewportSize2 = currentCamera.ViewportSize

					scale = math.clamp(
						math.min((viewportSize2.X - 24) / n, (viewportSize2.Y - 24) / n2, tbl2.ScaleCap),
						0.3,
						1
					)

					if instance2.Visible then
						v2.Scale = scale
					end

					task.defer(tbl2.RefreshCanvases)
				end
			end

			fn18()

			if workspace.CurrentCamera then
				fn(workspace.CurrentCamera:GetPropertyChangedSignal(viewportSize), fn18)
			end

			do
				local v12 = fn2(textLabel, {
					AnchorPoint = Vector2.new(0.5, 1),
					Position = UDim2.new(0.5, 0, 1, -14),
					Size = UDim2.new(0, 0, 0, 30),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundColor3 = tbl4.BtnHover,
					BackgroundTransparency = 1,
					TextTransparency = 1,
					Text = "",
					Font = Enum.Font.GothamMedium,
					TextSize = 12,
					TextColor3 = tbl4.Text,
					Visible = false,
					ZIndex = 50,
					Parent = instance2,
				})

				fn3(v12, 15)
				local v13 = fn4(v12, tbl4.Stroke, 1, 1)

				fn2(uIPadding, {
					PaddingLeft = UDim.new(0, 14),
					PaddingRight = UDim.new(0, 14),
					Parent = v12,
				})

				local count = 0

				fn15 = function(Text)
					count += 1
					local count2 = count
					v12.Text = Text
					v12.MaxVisibleGraphemes = -1
					v12.BackgroundTransparency = 1
					v12.TextTransparency = 1
					v13.Transparency = 1
					v12.Visible = true
					v12.Position = UDim2.new(0.5, 0, 1, -4)

					fn5(
						v12,
						0.24,
						{ BackgroundTransparency = 0.05, TextTransparency = 0, Position = UDim2.new(0.5, 0, 1, -14) },
						Enum.EasingStyle.Back
					)

					fn5(v13, 0.24, { Transparency = 0.35 })

					local function fn42()
						if not (flag and count == count2) then
							return
						end

						fn5(
							v12,
							0.24,
							{ BackgroundTransparency = 1, TextTransparency = 1, Position = UDim2.new(0.5, 0, 1, -6) }
						)

						fn5(v13, 0.24, { Transparency = 1 })

						task.delay(0.25, function()
							if flag and count == count2 then
								v12.Visible = false
								v12.Text = ""
							end
						end)
					end

					task.delay(2.2, fn42)
				end
			end

			local Frame9

			local fn42

			do
				local Frame10 = fn2("Frame", {
					Name = header,
					Size = UDim2.new(0, 700, 0, 64),
					BackgroundTransparency = 1,
					ZIndex = 2,
					Parent = instance2,
				})

				v10 = fn8(Frame10, {
					Position = UDim2.new(0, 24, 0, 15),
					Size = UDim2.new(0, 200, 0, 22),
					Text = tbl2.Name,
					Font = Enum.Font.GothamBold,
					TextSize = 18,
					ZIndex = 3,
				})

				tbl5.glassText(v10, true)

				v11 = fn8(Frame10, {
					Position = UDim2.new(0, 24, 0, 37),
					Size = UDim2.new(0, 200, 0, 14),
					Text = tbl2.Version,
					TextSize = 10,
					TextColor3 = tbl4.Sub,
					ZIndex = 3,
				})

				Frame9 = fn2("Frame", {
					Size = UDim2.new(0, 530, 0, 64),
					BackgroundTransparency = 1,
					Active = true,
					ZIndex = 3,
					Parent = Frame10,
				})

				tbl22 = {}
				flag4 = false

				fn42 = function(arg, arg2, arg3)
					local TextButton = fn2("TextButton", {
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.new(1, -arg2, 0, 17),
						Size = UDim2.new(0, 28, 0, 28),
						BackgroundColor3 = tbl4.Btn,
						BackgroundTransparency = 1,
						Text = "",
						AutoButtonColor = false,
						ZIndex = 4,
						Parent = Frame10,
					})

					fn3(TextButton, 8)
					local icon = fn10(TextButton, arg, 16, tbl4.Sub)
					icon.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
					icon.Instance.Position = UDim2.new(0.5, 0, 0.5, 0)
					icon.Instance.ZIndex = 5

					for _, descendant in ipairs(icon.Instance:GetDescendants()) do
						if descendant:IsA("GuiObject") then
							descendant.ZIndex = 5
						end
					end

					tbl22[#tbl22 + 1] = { Button = TextButton, Icon = icon }

					local function fn43()
						icon.SetColor(tbl4.Text)
						fn5(TextButton, 0.12, { BackgroundTransparency = 0.4 })
					end

					fn(TextButton.MouseEnter, fn43)

					local function fn44()
						local setColor = icon.SetColor
						local color

						if flag4 then
							color = Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261)
						else
							color = tbl4.Sub
						end

						setColor(color)
						fn5(TextButton, 0.12, { BackgroundTransparency = 1 })
					end

					fn(TextButton.MouseLeave, fn44)
					fn(TextButton.MouseButton1Click, arg3)
				end
			end

			Frame = fn2("Frame", {
				Name = "Body",
				Position = UDim2.new(0, 0, 0, 64),
				Size = UDim2.new(0, 700, 0, 396),
				BackgroundTransparency = 1,
				ZIndex = 2,
				Parent = instance2,
			})

			flag2 = false

			do
				local function destroy2()
					if not flag then
						return
					end

					flag = false

					for _, v12 in ipairs(tbl8) do
						pcall(v12)
					end

					for _, v12 in ipairs(tbl7) do
						pcall(function()
							v12:Cancel()
						end)
					end

					table.clear(tbl7)

					for _, connection in ipairs(tbl6) do
						pcall(function()
							connection:Disconnect()
						end)
					end

					table.clear(tbl6)
					ScreenGui:Destroy()

					if v.FantomHubUI and v.FantomHubUI.Destroy == destroy2 then
						v.FantomHubUI = nil
					end
				end

				v.FantomHubUI = { Destroy = destroy2 }
				fn16 = nil
				flag3 = false
				local flag7 = false

				fn17 = function()
					if flag3 then
						return
					end

					if flag7 then
						return
					end

					if tbl2.EnsureShown then
						tbl2.EnsureShown()
					end

					flag7 = true

					local TextButton = fn2("TextButton", {
						Name = "ConfirmClose",
						Size = UDim2.new(1, 0, 1, 0),
						BackgroundColor3 = Color3.new(0, 0, 0),
						BackgroundTransparency = 1,
						Text = "",
						AutoButtonColor = false,
						ZIndex = 50,
						Parent = instance2,
					})

					local Frame10 = fn2("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0.5, 0, 0.5, 10),
						Size = UDim2.new(0, 300, 0, 130),
						BackgroundColor3 = tbl4.Card,
						BackgroundTransparency = 0.08,
						BorderSizePixel = 0,
						ZIndex = 51,
						Parent = TextButton,
					})

					fn3(Frame10, 14)
					fn4(Frame10, tbl4.Stroke, 1)

					tbl5.glassText(fn8(Frame10, {
						Position = UDim2.new(0, 18, 0, 16),
						Size = UDim2.new(1, -36, 0, 20),
						Text = "Close Fantom Hub?",
						Font = Enum.Font.GothamBold,
						TextSize = 14,
						ZIndex = 52,
					}), true)

					fn8(Frame10, {
						Position = UDim2.new(0, 18, 0, 40),
						Size = UDim2.new(1, -36, 0, 32),
						Text = "Your settings are saved. You will have to run the script again to open it.",
						TextSize = 11,
						TextColor3 = tbl4.Sub,
						TextWrapped = true,
						TextYAlignment = Enum.TextYAlignment.Top,
						ZIndex = 52,
					})

					local function fn43(arg)
						fn5(TextButton, 0.15, { BackgroundTransparency = 1 })
						fn5(Frame10, 0.15, { Position = UDim2.new(0.5, 0, 0.5, 10) })

						task.delay(0.16, function()
							TextButton:Destroy()
							flag7 = false

							if arg then
								arg()
							end
						end)
					end

					local function getTextButton2(Text, arg, BackgroundColor3, TextColor3, arg2)
						local TextButton2 = fn2("TextButton", {
							Position = UDim2.new(0, arg, 1, -44),
							Size = UDim2.new(0, 122, 0, 30),
							BackgroundColor3 = BackgroundColor3,
							Text = Text,
							Font = Enum.Font.GothamBold,
							TextSize = 12,
							TextColor3 = TextColor3,
							AutoButtonColor = false,
							ZIndex = 52,
							Parent = Frame10,
						})

						fn3(TextButton2, 8)
						fn(TextButton2.Activated, arg2)
					end

					local function fn44()
						fn43()
					end

					getTextButton2("Stay", 18, tbl4.Btn, tbl4.Text, fn44)

					local function fn45()
						fn43(function()
							if not flag then
								return
							end

							flag3 = true
							local position3 = instance2.Position

							fn5(instance2, 0.28, {
								GroupTransparency = 1,
								Position = UDim2.new(
									position3.X.Scale,
									position3.X.Offset,
									position3.Y.Scale,
									position3.Y.Offset + 14
								),
							}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

							fn5(v2, 0.28, { Scale = scale * 0.86 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
							task.delay(0.3, destroy2)
						end)
					end

					getTextButton2("Close", 160, tbl4.Accent, tbl4.Text, fn45)
					fn5(TextButton, 0.18, { BackgroundTransparency = 0.45 })
					fn5(Frame10, 0.22, { Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Back)
				end
			end

			fn42("x", 18, fn17)

			fn42("minus", 50, function()
				if tbl2.ToggleWindow then
					tbl2.ToggleWindow()
					return
				end
				flag2 = not flag2

				if flag2 then
					Frame.Visible = false
					fn5(instance2, 0.25, { Size = UDim2.fromOffset(700, 64) }, Enum.EasingStyle.Quint)
					return
				end

				local v12 = n
				local v13 = n2
				fn5(instance2, 0.25, { Size = UDim2.fromOffset(700, 460) }, Enum.EasingStyle.Quint)
				local delay = task.delay

				if (v12 <= v13) then
					LPH_CRASH()
				end

				delay(0.1, function()
					if flag and not flag2 then
						Frame.Visible = true
					end
				end)

				return
			end)

			fn42(settings, 82, function()
				fn16("Settings")
			end)

			fn42(search, 114, function()
				if tbl2.OpenSearch then
					tbl2.OpenSearch()
				end
			end)

			local flag7 = false
			local position3
			local position4

			fn(Frame9.InputBegan, function(arg)
				if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				flag7 = true
				position3 = arg.Position
				position4 = instance2.Position
				local connection

				connection = arg.Changed:Connect(function()
					if arg.UserInputState ~= Enum.UserInputState.End then
						return
					end
					flag7 = false
					connection:Disconnect()
				end)
			end)

			fn(UserInputService.InputChanged, function(arg)
				if flag7 and (arg.UserInputType == Enum.UserInputType.MouseMovement or arg.UserInputType == Enum.UserInputType.Touch) then
					local v12 = (arg.Position - position3) / v2.Scale

					instance2.Position = UDim2.new(
						position4.X.Scale,
						position4.X.Offset + v12.X,
						position4.Y.Scale,
						position4.Y.Offset + v12.Y
					)
				end
			end)

			local rshift2

			Frame7 = fn2("Frame", {
				Position = UDim2.new(0, 12, 0, 4),
				Size = UDim2.new(0, 160, 0, 380),
				BackgroundTransparency = 1,
				ZIndex = 2,
				Parent = Frame,
			})

			Frame2 = fn2("Frame", {
				Position = UDim2.new(0, 184, 0, 4),
				Size = UDim2.new(0, 504, 0, 380),
				BackgroundColor3 = tbl4.Panel,
				BackgroundTransparency = 0.56,
				BorderSizePixel = 0,
				ZIndex = 2,
				Parent = Frame,
			})

			fn3(Frame2, 14)
			fn4(Frame2, tbl4.Stroke, 1)
			text21 = text2
			tbl2.Theme = { Url = "", Dark = 0.22, RandomScare = false, Zoom = 1, Fit = "Fill", Rotation = 0 }
			tbl2.WelcomeOn = true

			pcall(function()
				local text = "fantom_welcome.txt"

				if tbl.isfile and tbl.readfile and tbl.isfile(text) and tostring(tbl.readfile(text)):find("0") then
					tbl2.WelcomeOn = false
				end
			end)

			tbl10 = { Fast = 256, HD = 384, Ultra = 512 }

			tbl2.Gif = {
				Quality = "Ultra",
				CELL_W = 512,
				SHEET_MAX = 1024,
				MAX_SHEETS = 12,
				FPS = 20,
				BLEND_HZ = 30,
				MAX_BYTES = 10485760,
				MAX_WORK = 80000000,
				BUDGET = 0.002,
				SMOOTH = false,
				GIPHY_FILE = text3,
			}

			gif2 = tbl2.Gif
			byte2 = string.byte
			sub2 = string.sub
			char2 = string.char
			floor2 = math.floor
			min2 = math.min
			max2 = math.max
			local band2 = bit32.band
			local bxor2 = bit32.bxor

			do
				local lshift2 = bit32.lshift
				rshift2 = bit32.rshift
				str2 = "\0\0\0"
				now2 = os.clock()

				fn37 = function()
					if gif2.BUDGET <= os.clock() - now2 then
						RunService.Heartbeat:Wait()
						now2 = os.clock()
					end
				end

				local tbl23 = {}
				local tbl24 = {}
				local tbl25 = {}

				fn38 = function(arg, arg2, arg3, arg4)
					if arg2 < 1 then
						return 0
					end

					if arg2 > 8 then
						return 0
					end
					local v12 = lshift2(1, arg2)
					local n9 = v12 + 1

					for i = 0, v12 - 1 do
						tbl24[i] = i
					end

					local index = v12 + 2
					local v13 = arg2 + 1
					local n10 = lshift2(1, v13) - 1
					local n11 = #arg
					local index2 = 0
					local count = 0
					local n12 = 0
					local n13 = 1
					local n14 = 0
					local n15 = -1
					local n16 = 0
					if not (index2 < arg3) then
						return index2
					end

					while true do
						count += 1
						local v15

						if count % 384 ~= 0 then
							v15 = n14

							if n12 < v13 then
								if n11 < n13 then
									return index2
								end

								while true do
									v15 += lshift2(byte2(arg, n13), n12)
									n13 += 1
									n12 += 8

									if n12 < v13 then
										if n11 < n13 then
											return index2
										end
									else
										break
									end
								end
							end
						else
							fn37()
							v15 = n14

							if n12 < v13 then
								if n11 < n13 then
									return index2
								end

								while true do
									v15 += lshift2(byte2(arg, n13), n12)
									n13 += 1
									n12 += 8

									if n12 < v13 then
										if n11 < n13 then
											return index2
										end
									else
										break
									end
								end
							end
						end

						local v14 = band2(v15, n10)
						n14 = rshift2(v15, v13)
						n12 -= v13

						if v14 == v12 then
							v13 = arg2 + 1
							n10 = lshift2(1, v13) - 1
							index = v12 + 2
							n15 = -1
							if index2 < arg3 then
								continue
							end
							return index2
						end

						if v14 ~= n9 then
							if n15 ~= (-1) then
								local index3 = 0
								local v16

								if index <= v14 then
									tbl25[1] = n16
									index3 = 1
									v16 = n15

									if v12 <= n15 then
										repeat
											index3 += 1
											tbl25[index3] = tbl24[v16]
											v16 = tbl23[v16]
										until not (v12 <= v16)
									end
								else
									v16 = v14

									if v12 <= v14 then
										repeat
											index3 += 1
											tbl25[index3] = tbl24[v16]
											v16 = tbl23[v16]
										until not (v12 <= v16)
									end
								end

								n16 = tbl24[v16]
								local index4 = index3 + 1
								tbl25[index4] = n16

								if index < 4096 then
									tbl23[index] = n15
									tbl24[index] = n16
									index += 1

									if n10 < index and v13 < 12 then
										v13 += 1
										n10 = lshift2(1, v13) - 1
									end
								end

								for i = index4, 1, -1 do
									index2 += 1
									arg4[index2] = tbl25[i]
								end

								n15 = v14
								if not (index2 < arg3) then
									return index2
								end
							else
								n16 = tbl24[v14] or 0
								index2 += 1
								arg4[index2] = n16
								n15 = v14
								if not (index2 < arg3) then
									return index2
								end
							end

							continue
						end

						break
					end

					return index2
				end

				fn39 = function(arg)
					local result = {}
					local index = 0

					for _, v12 in ipairs({ { 0, 8 }, { 4, 8 }, { 2, 4 }, { 1, 2 } }) do
						local v13 = v12[1]

						if v13 < arg then
							repeat
								result[index] = v13
								index += 1
								v13 += v12[2]
							until not (v13 < arg)
						end
					end

					return result
				end

				fn40 = function(arg)
					if #arg < 20 then
						return nil, "That file is not a GIF"
					end

					if sub2(arg, 1, 3) ~= "GIF" then
						return nil, "That file is not a GIF"
					end
					local v12 = byte2(arg, 7) + byte2(arg, 8) * 256
					local v13 = byte2(arg, 9)
					local v14 = byte2(arg, 10) * 256

					if not (v14 > (-1)) then
						LPH_CRASH()
					end

					local v15 = v13 + v14
					if v12 < 1 then
						return nil, "Broken GIF"
					end

					if v15 < 1 then
						return nil, "Broken GIF"
					end
					local v16 = byte2(arg, 11)
					local n9 = 14
					local gct

					if v16 >= 128 then
						local v17 = lshift2(1, v16 % 8 + 1)
						gct = { pos = 14, n = v17 }
						n9 = 14 + v17 * 3
					end

					local frames = {}
					local tbl27 = { disp = 0, delay = 0 }
					local n10 = #arg
					local count = 0

					if n9 <= n10 then
						while true do
							count += 1

							if count % 8 == 0 then
								fn37()
							end

							local v17 = byte2(arg, n9)

							if v17 ~= 33 then
								if v17 == 44 then
									local frame = {
										x = byte2(arg, n9 + 1) + byte2(arg, n9 + 2) * 256,
										y = byte2(arg, n9 + 3) + byte2(arg, n9 + 4) * 256,
										w = byte2(arg, n9 + 5) + byte2(arg, n9 + 6) * 256,
										h = byte2(arg, n9 + 7) + byte2(arg, n9 + 8) * 256,
										disp = tbl27.disp,
										delay = tbl27.delay,
										trans = tbl27.trans,
									}

									local v18 = byte2(arg, n9 + 9)
									frame.inter = band2(v18, 64) ~= 0
									local pos = n9 + 10

									if v18 >= 128 then
										local v19 = lshift2(1, v18 % 8 + 1)
										frame.lct = { pos = pos, n = v19 }
										pos += v19 * 3
									end

									frame.min = byte2(arg, pos)
									local data = pos + 1
									frame.data = data
									local v19 = byte2(arg, data)

									if v19 then
										while v19 > 0 do
											data = data + v19 + 1
											v19 = byte2(arg, data)
											if not v19 then
												break
											end
										end
									end

									n9 = data + 1

									if frame.min then
										frames[#frames + 1] = frame
										tbl27 = { disp = 0, delay = 0 }
										if n9 <= n10 then
											continue
										end
									end
								end
							else
								if byte2(arg, n9 + 1) == 249 then
									local v18 = byte2(arg, n9 + 3)

									tbl27 = {
										disp = band2(rshift2(v18, 2), 7),
										delay = byte2(arg, n9 + 4) + byte2(arg, n9 + 5) * 256,
										trans = band2(v18, 1) == 1 and byte2(arg, n9 + 6) or nil,
									}
								end

								local v18 = n9 + 2
								local v19 = byte2(arg, v18)

								if v19 then
									while v19 > 0 do
										v18 = v18 + v19 + 1
										v19 = byte2(arg, v18)
										if not v19 then
											break
										end
									end
								end

								n9 = v18 + 1
								if n9 <= n10 then
									continue
								end
							end

							break
						end
					end

					if #frames ~= 0 then
						return { w = v12, h = v15, gct = gct, frames = frames }
					end
					return nil, "No frames found in that GIF"
				end
			end

			local tbl23

			fn41 = function(arg)
				if not tbl23 then
					tbl23 = {}

					for i = 0, 255 do
						local i3 = i

						for i2 = 1, 8 do
							if i3 % 2 ~= 1 then
								i3 = rshift2(i3, 1)
							else
								i3 = bxor2(rshift2(i3, 1), 3988292384)
							end
						end

						tbl23[i] = i3
					end
				end

				local n9 = #arg
				local n10 = 1
				local n11 = 4294967295

				if n10 <= n9 then
					repeat
						local v12 = min2(n10 + 2047, n9)

						for i = n10, v12 do
							n11 = bxor2(tbl23[band2(bxor2(n11, byte2(arg, i)), 255)], rshift2(n11, 8))
						end

						n10 = v12 + 1
						fn37()
					until not (n10 <= n9)
				end

				return bxor2(n11, 4294967295)
			end
		end

		do
			local fn42

			do
				local function fn43(arg)
					local n9 = #arg
					local n10 = 1
					local n11 = 1
					local n12 = 0

					if n10 <= n9 then
						repeat
							local v12 = min2(n10 + 2047, n9)

							for i = n10, v12 do
								n11 += byte2(arg, i)
								n12 += n11
							end

							n11 %= 65521
							n12 %= 65521
							n10 = v12 + 1
							fn37()
						until not (n10 <= n9)
					end

					return n12 * 65536 + n11
				end

				local function fn44(arg)
					return char2(
						floor2(arg / 16777216) % 256,
						floor2(arg / 65536) % 256,
						floor2(arg / 256) % 256,
						arg % 256
					)
				end

				local function fn45(arg, arg2)
					local v12 = fn44(#arg2)
					return v12 .. arg .. arg2 .. fn44(fn41(arg .. arg2))
				end


				fn42 = function(arg, arg2, arg3)
					local tbl25 = { "x\1" }
					local n9 = #arg3
					local n10 = 1

					if n10 <= n9 then
						repeat
							local v12 = min2(65535, n9 - n10 + 1)
							local v13 = 65535 - v12

							tbl25[#tbl25 + 1] = char2(
								n10 + v12 > n9 and 1 or 0,
								v12 % 256,
								floor2(v12 / 256),
								v13 % 256,
								floor2(v13 / 256)
							)

							tbl25[#tbl25 + 1] = sub2(arg3, n10, n10 + v12 - 1)
							n10 += v12
							fn37()
						until not (n10 <= n9)
					end

					tbl25[#tbl25 + 1] = fn44(fn43(arg3))

					return "\x89PNG\r\n\26\n" .. fn45(
						"IHDR",
						fn44(arg) .. fn44(arg2) .. "\8\2\0\0\0"
					) .. fn45("IDAT", table.concat(tbl25)) .. fn45("IEND", "")
				end
			end

			local function fn43(tbl29, cw, sheetMax2, cols)
				local n9 = #tbl29
				local v12 = min2(cols, n9)
				local v13 = v12 * cw
				local v14 = math.ceil(n9 / cols) * sheetMax2
				local str3 = string.rep("\0", cw * 3)
				local v15 = table.create(v14)
				local v16 = table.create(v12)

				for i = 0, v14 - 1 do
					local v17 = floor2(i / sheetMax2)
					local index = i % sheetMax2 + 1

					for i2 = 0, v12 - 1 do
						local v18 = tbl29[v17 * cols + i2 + 1]
						v16[i2 + 1] = v18 and v18[index] or str3
					end

					v15[i + 1] = "\0" .. table.concat(v16, "", 1, v12)

					if i % 8 == 0 then
						fn37()
					end
				end

				fn37()
				return fn42(v13, v14, table.concat(v15))
			end

			local function convert2(arg)
				now2 = os.clock()
				local v12, v13 = fn40(arg)
				if not v12 then
					return nil, v13
				end
				local frames = v12.frames
				local w = v12.w
				local h = v12.h
				local n9 = #frames
				if gif2.MAX_WORK < w * h * n9 then
					return nil, "That GIF is too big or too long. Try a smaller one"
				end
				local t = 0

				for i = 1, n9 do
					local delay = frames[i].delay

					if delay < 2 then
						delay = 10
					end

					frames[i].t = t
					t += delay
				end

				local v14 = min2(gif2.CELL_W, w)
				local v15 = max2(1, floor2(v14 * h / w + 0.5))
				local sheetMax2, cw

				if gif2.SHEET_MAX < v15 then
					local sheetMax = gif2.SHEET_MAX
					sheetMax2 = sheetMax
					cw = max2(1, floor2(sheetMax * w / h))
				else
					cw = v14
					sheetMax2 = v15
				end

				local cols = floor2(gif2.SHEET_MAX / cw)
				local v16 = cols * floor2(gif2.SHEET_MAX / sheetMax2)
				local v17 = v16 * gif2.MAX_SHEETS
				local v18 = max2(100 / gif2.FPS, t / v17)
				local v19 = table.create(cw)
				local v20 = table.create(sheetMax2)

				for i = 1, cw do
					v19[i] = floor2((i - 0.5) * w / cw) + 1
				end

				for i = 1, sheetMax2 do
					v20[i] = floor2((i - 0.5) * h / sheetMax2) * w
				end

				local v21 = w * h
				local v31 = table.create(v21, "\0\0\0")
				local tbl25 = {}
				local tbl26 = {}
				local idx = {}
				local t2 = t
				local tbl28 = {}
				local v22 = table.create(cw)
				local frame2
				local v23
				local n10 = 0

				local function fn44()
					for i = 1, n9 do
						fn37()
						local frame = frames[i]

						if frame2 then
							if frame2.disp ~= 2 then
								if frame2.disp == 3 and v23 then
									v31 = v23
									v23 = nil
								end
							else
								for i2 = frame2.y, min2(frame2.y + frame2.h, h) - 1 do
									local v24 = i2 * w + 1

									for i3 = frame2.x, min2(frame2.x + frame2.w, w) - 1 do
										v31[v24 + i3] = str2
									end

									if i2 % 8 == 0 then
										fn37()
									end
								end
							end
						end

						if frame.disp == 3 then
							v23 = table.move(v31, 1, v21, 1, table.create(v21))
						end

						local lct = frame.lct or v12.gct
						local tbl29 = {}

						if lct then
							for i2 = 0, lct.n - 1 do
								local str3 = sub2(arg, lct.pos + i2 * 3, lct.pos + i2 * 3 + 2)

								if #str3 ~= 3 then
									str3 = "\0\0\0"
								end

								tbl29[i2] = str3
							end
						end

						local tbl30 = {}
						local data = frame.data
						local v24 = byte2(arg, data)

						if v24 then
							while v24 > 0 do
								tbl30[#tbl30 + 1] = sub2(arg, data + 1, data + v24)
								data = data + v24 + 1
								v24 = byte2(arg, data)
								if not v24 then
									break
								end
							end
						end

						local w2 = frame.w
						local h2 = frame.h
						local v25 = w2 * h2

						for i2 = fn38(table.concat(tbl30), frame.min, v25, tbl28) + 1, v25 do
							tbl28[i2] = 0
						end

						fn37()
						local inter = frame.inter and fn39(h2) or nil
						local trans = frame.trans
						local v26 = min2(w2, w - frame.x)
						local n11 = 1

						for i2 = 0, h2 - 1 do
							local v27 = frame.y + (inter and inter[i2] or i2)

							if v27 < h and v26 > 0 then
								local v28 = v27 * w + frame.x + 1

								for i3 = 0, v26 - 1 do
									local v29 = tbl28[n11 + i3]

									if v29 ~= trans then
										v31[v28 + i3] = tbl29[v29] or "\0\0\0"
									end
								end
							end

							n11 += w2
							fn37()
						end

						if i == 1 or frame.t >= n10 then
							if v17 <= #tbl25 then
								t2 = frame.t
								return
							end
							local v27 = table.create(sheetMax2)

							if cw == w and sheetMax2 == h then
								for i2 = 1, sheetMax2 do
									local v28 = (i2 - 1) * w + 1
									v27[i2] = table.concat(v31, "", v28, v28 + w - 1)

									if i2 % 16 == 0 then
										fn37()
									end
								end
							else
								for i2 = 1, sheetMax2 do
									local v28 = v20[i2]

									for i3 = 1, cw do
										v22[i3] = v31[v28 + v19[i3]]
									end

									v27[i2] = table.concat(v22, "", 1, cw)

									if i2 % 16 == 0 then
										fn37()
									end
								end
							end

							tbl25[#tbl25 + 1] = v27
							tbl26[#tbl25] = frame.t
							idx[#tbl25] = i
							n10 = frame.t + v18
						end

						frame2 = frame
					end
				end

				local ok, result = pcall(fn44)

				if ok then
					if #tbl25 ~= 0 then
						local delays = table.create(#tbl25)

						for i = 1, #tbl25 do
							delays[i] = max2(0.04, ((tbl26[i + 1] or t2) - tbl26[i]) / 100)
						end

						local v24 = math.ceil(#tbl25 / v16)
						local sheets = table.create(v24)
						local counts = table.create(v24)

						for i = 1, v24 do
							local tbl29 = {}

							for i2 = (i - 1) * v16 + 1, min2(i * v16, #tbl25) do
								tbl29[#tbl29 + 1] = tbl25[i2]
							end

							counts[i] = #tbl29
							sheets[i] = fn43(tbl29, cw, sheetMax2, cols)
							fn37()
						end

						return {
							sheets = sheets,
							counts = counts,
							delays = delays,
							cw = cw,
							ch = sheetMax2,
							cols = cols,
							w = w,
							h = h,
							idx = idx,
						}
					end

					return nil, "Could not read that GIF"
				end

				return nil, "Could not read that GIF (" .. tostring(result):sub(1, 40) .. ")"
			end

			gif2.convert = convert2
		end

		tbl12 = {}
		tbl19 = {}
		v30 = nil
		local Frame9 = nil

		local function fn42(arg)
			flag4 = arg

			if arg then
				instance2.BackgroundTransparency = 1
				Frame2.BackgroundTransparency = 0.4
				v10.TextStrokeTransparency = 0.65
				v11.TextColor3 = Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261)
				v11.TextStrokeTransparency = 0.7
				Frame9.BackgroundTransparency = 0.3

				for _, v12 in ipairs(tbl22) do
					v12.Button.BackgroundTransparency = 1
					v12.Icon.SetColor(Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261))
				end

				for k, v12 in pairs(tbl12) do
					local flag7 = k == v30

					v12.Label.TextColor3 = flag7 and tbl4.Text or Color3.new(
						0.87843137979507446,
						0.80784314870834351,
						0.82352942228317261
					)

					v12.Label.TextStrokeTransparency = 0.65
					v12.Icon.SetColor(flag7 and tbl4.Text or Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261))
					v12.Button.BackgroundTransparency = 1
				end

				return
			end

			instance2.BackgroundTransparency = 0.14
			Frame2.BackgroundTransparency = 0.56
			v10.TextStrokeTransparency = 1
			v11.TextColor3 = tbl4.Sub
			v11.TextStrokeTransparency = 1
			Frame9.BackgroundTransparency = 0.3

			for _, v12 in ipairs(tbl22) do
				v12.Button.BackgroundTransparency = 1
				v12.Icon.SetColor(tbl4.Sub)
			end

			for k, v12 in pairs(tbl12) do
				local flag7 = k == v30
				v12.Label.TextColor3 = flag7 and tbl4.Text or tbl4.Sub
				v12.Label.TextStrokeTransparency = 1
				v12.Icon.SetColor(flag7 and tbl4.Text or tbl4.Sub)
				v12.Button.BackgroundTransparency = 1
			end
		end

		local tbl23 = {}

		local function fn43()
			tbl2.GifToken = (tbl2.GifToken or 0) + 1

			for _, instance in ipairs(tbl23) do
				pcall(function()
					instance:Destroy()
				end)
			end

			tbl23 = {}
			fn42(false)
		end

		local tbl24 = {
			Fill = Enum.ScaleType.Crop,
			Fit = Enum.ScaleType.Fit,
			Stretch = Enum.ScaleType.Stretch,
		}

		local function fn44()
			local imageLabel = tbl23[1]
			if not (imageLabel and imageLabel.Parent) then
				return
			end

			local zoom = tbl2.Theme.Zoom
			local Rotation = tbl2.Theme.Rotation or 0
			imageLabel.Size = UDim2.fromScale(zoom, zoom)
			imageLabel.Rotation = Rotation
			local uiCorner = imageLabel:FindFirstChildOfClass("UICorner")

			if uiCorner then
				uiCorner:Destroy()
			end

			local crop = tbl24[tbl2.Theme.Fit] or Enum.ScaleType.Crop

			if imageLabel:IsA("ImageLabel") then
				imageLabel.ScaleType = crop
				imageLabel.ResampleMode = Enum.ResamplerMode.Default
				return
			end

			if imageLabel:IsA("Frame") then
				for _, child in ipairs(imageLabel:GetChildren()) do
					if child:IsA("ImageLabel") then
						child.ScaleType = crop
						child.ResampleMode = Enum.ResamplerMode.Default
					end
				end
			end
		end

		local function fn45(arg, arg2)
			fn43()

			if arg ~= "video" then
				local ImageLabel = fn2("ImageLabel", {
					Name = "Fondo",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(0, 0, 0),
					BorderSizePixel = 0,
					Image = arg2,
					ScaleType = Enum.ScaleType.Crop,
					ResampleMode = Enum.ResamplerMode.Default,
					ZIndex = -2,
					Parent = instance2,
				})

				local Frame10 = fn2("Frame", {
					Name = "FondoSombra",
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(0, 0, 0),
					BackgroundTransparency = 1 - tbl2.Theme.Dark,
					BorderSizePixel = 0,
					ZIndex = -1,
					Parent = instance2,
				})

				fn3(Frame10, 16)
				tbl23 = { ImageLabel, Frame10 }
				fn44()
				fn42(true)
				return
			end

			local VideoFrame = fn2("VideoFrame", {
				Name = "Fondo",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
				Video = arg2,
				Looped = true,
				Volume = 0,
				ZIndex = -2,
				Parent = instance2,
			})

			local Frame10 = fn2("Frame", {
				Name = "FondoSombra",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 1 - tbl2.Theme.Dark,
				BorderSizePixel = 0,
				ZIndex = -1,
				Parent = instance2,
			})

			fn3(Frame10, 16)
			tbl23 = { VideoFrame, Frame10 }
			fn44()
			fn42(true)

			local function fn46()
				VideoFrame:Play()
			end

			pcall(fn46)
		end

		do
			local n9 = 0

			fn(RunService.Heartbeat, function(arg)
				local instance = tbl23[1]
				if not (instance and instance.Parent and tbl2.Live()) then
					return
				end

				if instance:GetAttribute("Gif") then
					return
				end
				n9 += arg
				if n9 < 0.033333333333333333 then
					return
				end
				local v12 = n9
				n9 = 0
				local mouseLocation = UserInputService:GetMouseLocation()
				local absolutePosition = instance2.AbsolutePosition
				local absoluteSize = instance2.AbsoluteSize
				if absoluteSize.X <= 0 then
					return
				end

				if absoluteSize.Y <= 0 then
					return
				end

				local n10 = math.clamp(
					(mouseLocation.X - absolutePosition.X + absoluteSize.X / 2) / absoluteSize.X,
					-1,
					1
				)

				local n11 = math.clamp(
					(mouseLocation.Y - absolutePosition.Y + absoluteSize.Y / 2) / absoluteSize.Y,
					-1,
					1
				)

				local position3 = instance.Position
				local n12 = math.min(1, v12 * 6)
				local n13 = 0.5 - n10 * 0.015
				local n14 = 0.5 - n11 * 0.015
				if math.abs(n13 - position3.X.Scale) < 5e-05 and math.abs(n14 - position3.Y.Scale) < 5e-05 then
					return
				end

				instance.Position = UDim2.fromScale(
					position3.X.Scale + (n13 - position3.X.Scale) * n12,
					position3.Y.Scale + (n14 - position3.Y.Scale) * n12
				)
			end)
		end

		local Load

		local function fn46(arg)
			if arg:sub(1, 8) ~= "\x89PNG\r\n\26\n" then
				if arg:sub(1, 3) ~= "\xFF\xD8\xFF" then
					if arg:sub(1, 4) ~= "\26Eߣ" then
						if arg:sub(1, 4) ~= "OggS" then
							if arg:sub(5, 8) ~= "ftyp" then
								if arg:sub(1, 3) ~= "GIF" then
									if arg:sub(1, 4) == "RIFF" and arg:sub(9, 12) == "WEBP" then
										return nil, "webp"
									end
									return nil, "unknown"
								end

								return nil, "gif"
							end

							return "video", "mp4"
						end

						return "video", "ogv"
					end

					return "video", "webm"
				end

				return "image", "jpg"
			end

			return "image", "png"
		end

		local function fn47(url2)
			local str3 = (url2:match("^https?://([^/%?#]+)") or ""):lower()

			if str3 ~= "pin.it" then
				if not str3:match("^[%w%.]*pinterest%.[%a%.]+$") then
					return nil
				end

				if not url2:find("/pin/", 1, true) then
					return nil, "Open a single pin and copy its link"
				end
			end

			local v12 = fn12(url2, {
				["User-Agent"] = "Mozilla/5.0 (compatible; FantomHub/2.0)",
				["Accept-Language"] = "en-US,en;q=0.9",
			})

			if type(v12) ~= "string" then
				return nil, "Could not open that Pinterest link"
			end
			local str4 = v12:gsub("\\u002F", "/"):gsub("\\/", "/")
			local result = {}
			local match = str4:match("https://v1%.pinimg%.com/videos/[%w/_%-%.]+%.mp4")

			if match then
				result[#result + 1] = match
			end

			local match2 = str4:match("https://i%.pinimg%.com/originals/[%w/_%-%.]+%.gif")

			if match2 then
				result[#result + 1] = match2
			end

			local match3 = str4:match("<meta[^>]-property=[\"']og:image[\"'][^>]-content=[\"']([^\"']+)")

			if not match3 then
				match3 = str4:match("<meta[^>]-content=[\"']([^\"']+)[\"'][^>]-property=[\"']og:image[\"']")

				if not match3 then
					if #result > 0 then
						return result
					end
					return nil, "No picture found in that pin"
				end
			end

			local match4, v13 = match3:gsub("&amp;", "&"):match("^https://([^/]+)(/[^%?#]*)")

			if match4 then
				if match4 ~= "pinimg.com" and not match4:match("%.pinimg%.com$") then
					if #result > 0 then
						return result
					end
					return nil, "Unexpected picture link in that pin"
				end

				local str5 = "https://" .. match4 .. v13
				local str6 = str5:gsub("/%d+x%d*/", "/originals/", 1)
				local str7 = str6:gsub("%.%a+$", ".gif")

				if str7 ~= str6 then
					result[#result + 1] = str7

					if str6 ~= str5 then
						result[#result + 1] = str6
					end
				elseif str6 ~= str5 then
					result[#result + 1] = str6
					result[#result + 1] = str5
					return result
				end

				result[#result + 1] = str5
				return result
			end

			if #result > 0 then
				return result
			end
			return nil, "Unexpected picture link in that pin"
		end

		local function fn48(url2)
			local str3 = (url2:match("^https?://([^/%?#]+)") or ""):lower()
			local match = url2:match("^https?://[^/%?#]+([^%?#]*)")
			local match43
			local text18 = "https://i.imgur.com/%s.gif"
			local text17 = "https://i.imgur.com/%s.png"
			local text16 = "https://i.imgur.com/%s.jpg"
			local text15 = "Could not read that Imgur link"
			local text14 = "Albums are not supported. Open the GIF and copy its image link"
			local text13 = "tenor.com"
			local text12 = "^/embed/([^/]+)"
			local text11 = "^/stickers/([^/]+)"
			local text10 = "Open the GIF on Giphy and copy its link"
			local text9 = "https://media.giphy.com/media/%s/%s"
			local text8 = "https://media.giphy.com/media/%s/480w.gif"
			local text7 = "https://media.giphy.com/media/%s/200w.gif"
			local text6 = "^/(%w+)%.%a+$"
			local text5 = "^(%w+)$"
			local text4 = "%-(%w+)$"
			local text3 = "^/gifs/([^/]+)"
			local text2 = "^/media/(%w+)/"
			local text = "^/media/v1[^/]*/(%w+)/"
			local match2, match3, fn49, v12, v13, fn50, image, tbl25, match4, match5
			local match44
			local match45
			local match46
			local match47
			local match48
			local match49
			local match50
			local match51
			local match52
			local match53
			local match54
			local match55
			local match56
			local match57
			local match58
			local match59
			local match60
			local match61
			local match62
			local match63
			local match64
			local match65
			local match66
			local match67
			local match68
			local match69
			local match70
			local match71
			local match72
			local match73
			local match74
			local match75
			local fn51
			local v14
			local fn52
			local image3
			local tbl56
			local match76
			local match77

			if match then
				if str3 ~= "giphy.com" then
					if str3:match("%.giphy%.com$") then
						match2 = match:match(text)

						if not match2 then
							match2 = match:match(text2)

							if not match2 then
								match3 = match:match(text3)

								if match3 then
									match44 = match3:match(text4)

									if not match44 then
										match44 = match3:match(text5)

										if not match44 then
											match45 = match:match(text6)

											if match45 then
												return {
													text9:format(match45, tbl2.Gif.GIPHY_FILE),
													text8:format(match45),
													text7:format(match45),
												}
											end

											return nil, text10
										end
									end

									return { text9:format(match44, tbl2.Gif.GIPHY_FILE), text8:format(match44), text7:format(match44) }
								else
									match65 = match:match(text11)

									if match65 then
										match46 = match65:match(text4)

										if not match46 then
											match46 = match65:match(text5)

											if not match46 then
												match46 = match:match(text6)
												if not match46 then
													return nil, text10
												end
											end
										end
									else
										match66 = match:match(text12)

										if not match66 then
											match47 = match:match(text6)

											if match47 then
												return {
													text9:format(match47, tbl2.Gif.GIPHY_FILE),
													text8:format(match47),
													text7:format(match47),
												}
											end

											return nil, text10
										end

										match46 = match66:match(text4)

										if not match46 then
											match46 = match66:match(text5)

											if not match46 then
												match46 = match:match(text6)
												if not match46 then
													return nil, text10
												end
											end
										end
									end
								end

								return { text9:format(match46, tbl2.Gif.GIPHY_FILE), text8:format(match46), text7:format(match46) }
							end
						end

						return { text9:format(match2, tbl2.Gif.GIPHY_FILE), text8:format(match2), text7:format(match2) }
					end

					if str3 ~= "imgur.com" and str3 ~= "i.imgur.com" and str3 ~= "m.imgur.com" then
						if str3 ~= text13 and not str3:match("%.tenor%.com$") then
							return nil
						end

						fn49 = function(arg2)
							local match6, v15 = arg2:match("^https://([^/%?#]+)(/[^%?#]*)")

							if match6 then
								if match6 ~= "c.tenor.com" and not match6:match("^media%d*%.tenor%.com$") then
									return nil
								end
								local result = {}
								local match7, v16 = v15:match("([%w_%-]+)/([^/]+)%.%a+$")

								if match7 and #match7 == 16 and match7:sub(12, 13) == "AA" then
									result[1] = ("https://media1.tenor.com/m/%sAAAAC/%s.gif"):format(match7:sub(1, 11), v16)
								end

								result[#result + 1] = "https://" .. match6 .. v15
								return result
							end

							return nil
						end

						if str3 ~= text13 and str3 ~= "www.tenor.com" then
							v12 = fn49(url2)
							if v12 then
								return v12
							end
							return nil, "Could not read that Tenor link"
						end

						v13 = fn12(url2, { ["User-Agent"] = "Mozilla/5.0 (compatible; FantomHub/2.0)" })
						if type(v13) ~= "string" then
							return nil, "Could not open that Tenor link"
						end

						fn50 = function()
							local match6 = v13:match("<meta[^>]-property=[\"']" .. "og:image[\"'][^>]-content=[\"']([^\"']+)") or v13:match("<meta[^>]-content=[\"']([^\"']+)[\"'][^>]-property=[\"']" .. "og:image[\"']")
							return match6
						end

						image = fn50()
						tbl25 = image and fn49(image) or {}
						match4 = v13:match("https://media%d*%.tenor%.com/m/[%w_%-]+/[^\"'%s]+%.gif")

						if match4 then
							if tbl25[1] then
								tbl25[#tbl25 + 1] = match4
							else
								tbl25[1] = match4
							end
						end

						if #tbl25 == 0 then
							return nil, "No GIF found on that Tenor page"
						end
						return tbl25
					end

					if match:find("^/a/") then
						return nil, text14
					end

					if match:find("^/gallery/") then
						return nil, text14
					end

					if match:find("^/t/") then
						return nil, text14
					end
					match5 = match:match("^/(%w+)%.?%a*$")

					if match5 then
						if #match5 < 5 then
							return nil, text15
						end
						return { text18:format(match5), text17:format(match5), text16:format(match5) }
					end

					return nil, text15
				else
					match48 = match:match(text)

					if not match48 then
						match48 = match:match(text2)

						if not match48 then
							match67 = match:match(text3)

							if match67 then
								match48 = match67:match(text4)

								if not match48 then
									match48 = match67:match(text5)

									if not match48 then
										match49 = match:match(text6)

										if match49 then
											return {
												text9:format(match49, tbl2.Gif.GIPHY_FILE),
												text8:format(match49),
												text7:format(match49),
											}
										end

										return nil, text10
									end
								end
							else
								match68 = match:match(text11)

								if match68 then
									match50 = match68:match(text4)

									if match50 then
										return {
											text9:format(match50, tbl2.Gif.GIPHY_FILE),
											text8:format(match50),
											text7:format(match50),
										}
									end

									match51 = match68:match(text5)

									if match51 then
										return {
											text9:format(match51, tbl2.Gif.GIPHY_FILE),
											text8:format(match51),
											text7:format(match51),
										}
									end

									match52 = match:match(text6)

									if match52 then
										return {
											text9:format(match52, tbl2.Gif.GIPHY_FILE),
											text8:format(match52),
											text7:format(match52),
										}
									end

									return nil, text10
								end

								match69 = match:match(text12)

								if match69 then
									match53 = match69:match(text4)

									if match53 then
										return {
											text9:format(match53, tbl2.Gif.GIPHY_FILE),
											text8:format(match53),
											text7:format(match53),
										}
									end

									match54 = match69:match(text5)

									if match54 then
										return {
											text9:format(match54, tbl2.Gif.GIPHY_FILE),
											text8:format(match54),
											text7:format(match54),
										}
									end

									match55 = match:match(text6)

									if match55 then
										return {
											text9:format(match55, tbl2.Gif.GIPHY_FILE),
											text8:format(match55),
											text7:format(match55),
										}
									end

									return nil, text10
								end

								match48 = match:match(text6)
								if not match48 then
									return nil, text10
								end
							end
						end
					end

					return { text9:format(match48, tbl2.Gif.GIPHY_FILE), text8:format(match48), text7:format(match48) }
				end
			else
				match43 = ""

				if str3 ~= "giphy.com" then
					if str3:match("%.giphy%.com$") then
						match56 = match43:match(text)

						if not match56 then
							match56 = match43:match(text2)

							if not match56 then
								match70 = match43:match(text3)

								if match70 then
									match56 = match70:match(text4)

									if not match56 then
										match56 = match70:match(text5)

										if not match56 then
											match57 = match43:match(text6)

											if match57 then
												return {
													text9:format(match57, tbl2.Gif.GIPHY_FILE),
													text8:format(match57),
													text7:format(match57),
												}
											end

											return nil, text10
										end
									end
								else
									match71 = match43:match(text11)

									if match71 then
										match58 = match71:match(text4)

										if match58 then
											return {
												text9:format(match58, tbl2.Gif.GIPHY_FILE),
												text8:format(match58),
												text7:format(match58),
											}
										end

										match59 = match71:match(text5)

										if match59 then
											return {
												text9:format(match59, tbl2.Gif.GIPHY_FILE),
												text8:format(match59),
												text7:format(match59),
											}
										end

										match60 = match43:match(text6)

										if match60 then
											return {
												text9:format(match60, tbl2.Gif.GIPHY_FILE),
												text8:format(match60),
												text7:format(match60),
											}
										end

										return nil, text10
									end

									match72 = match43:match(text12)

									if match72 then
										match61 = match72:match(text4)

										if match61 then
											return {
												text9:format(match61, tbl2.Gif.GIPHY_FILE),
												text8:format(match61),
												text7:format(match61),
											}
										end

										match62 = match72:match(text5)

										if match62 then
											return {
												text9:format(match62, tbl2.Gif.GIPHY_FILE),
												text8:format(match62),
												text7:format(match62),
											}
										end

										match63 = match43:match(text6)

										if match63 then
											return {
												text9:format(match63, tbl2.Gif.GIPHY_FILE),
												text8:format(match63),
												text7:format(match63),
											}
										end

										return nil, text10
									end

									match56 = match43:match(text6)
									if not match56 then
										return nil, text10
									end
								end
							end
						end

						return { text9:format(match56, tbl2.Gif.GIPHY_FILE), text8:format(match56), text7:format(match56) }
					end

					if str3 ~= "imgur.com" and str3 ~= "i.imgur.com" and str3 ~= "m.imgur.com" then
						if str3 ~= text13 and not str3:match("%.tenor%.com$") then
							return nil
						end

						fn51 = function(arg2)
							local match6, v15 = arg2:match("^https://([^/%?#]+)(/[^%?#]*)")

							if match6 then
								if match6 ~= "c.tenor.com" and not match6:match("^media%d*%.tenor%.com$") then
									return nil
								end
								local result = {}
								local match7, v16 = v15:match("([%w_%-]+)/([^/]+)%.%a+$")

								if match7 and #match7 == 16 and match7:sub(12, 13) == "AA" then
									result[1] = ("https://media1.tenor.com/m/%sAAAAC/%s.gif"):format(match7:sub(1, 11), v16)
								end

								result[#result + 1] = "https://" .. match6 .. v15
								return result
							end

							return nil
						end

						if str3 ~= text13 and str3 ~= "www.tenor.com" then
							v14 = fn51(url2)
							if v14 then
								return v14
							end
							return nil, "Could not read that Tenor link"
						end

						v13 = fn12(url2, { ["User-Agent"] = "Mozilla/5.0 (compatible; FantomHub/2.0)" })
						if type(v13) ~= "string" then
							return nil, "Could not open that Tenor link"
						end

						fn52 = function()
							local match6 = v13:match("<meta[^>]-property=[\"']" .. "og:image[\"'][^>]-content=[\"']([^\"']+)") or v13:match("<meta[^>]-content=[\"']([^\"']+)[\"'][^>]-property=[\"']" .. "og:image[\"']")
							return match6
						end

						image3 = fn52()
						tbl56 = image3 and fn51(image3) or {}
						match76 = v13:match("https://media%d*%.tenor%.com/m/[%w_%-]+/[^\"'%s]+%.gif")

						if match76 then
							if tbl56[1] then
								tbl56[#tbl56 + 1] = match76
							else
								tbl56[1] = match76
							end
						end

						if #tbl56 == 0 then
							return nil, "No GIF found on that Tenor page"
						end
						return tbl56
					end

					if match43:find("^/a/") then
						return nil, text14
					end

					if match43:find("^/gallery/") then
						return nil, text14
					end

					if match43:find("^/t/") then
						return nil, text14
					end
					match77 = match43:match("^/(%w+)%.?%a*$")

					if match77 then
						if #match77 < 5 then
							return nil, text15
						end
						return { text18:format(match77), text17:format(match77), text16:format(match77) }
					end

					return nil, text15
				end

				match64 = match43:match(text)

				if not match64 then
					match64 = match43:match(text2)

					if not match64 then
						match73 = match43:match(text3)

						if match73 then
							match64 = match73:match(text4)

							if not match64 then
								match64 = match73:match(text5)

								if not match64 then
									match64 = match43:match(text6)
									if not match64 then
										return nil, text10
									end
								end
							end
						else
							match74 = match43:match(text11)

							if match74 then
								match64 = match74:match(text4)

								if not match64 then
									match64 = match74:match(text5)

									if not match64 then
										match64 = match43:match(text6)
										if not match64 then
											return nil, text10
										end
									end
								end
							else
								match75 = match43:match(text12)

								if match75 then
									match64 = match75:match(text4)

									if not match64 then
										match64 = match75:match(text5)

										if not match64 then
											match64 = match43:match(text6)
											if not match64 then
												return nil, text10
											end
										end
									end
								else
									match64 = match43:match(text6)
									if not match64 then
										return nil, text10
									end
								end
							end
						end
					end
				end
			end

			return { text9:format(match64, tbl2.Gif.GIPHY_FILE), text8:format(match64), text7:format(match64) }
		end

		do
			local text = text4

			local function Clean(arg)
				local tbl25 = arg or {}

				pcall(function()
					if tbl.listfiles and tbl.delfile then
						for _, v12 in ipairs(tbl.listfiles("")) do
							local match = tostring(v12):match("([^/\\]+)$")

							if match and match:sub(1, 11) == "fantom_gif_" and not tbl25[match] then
								pcall(tbl.delfile, v12)
							end
						end

						return
					end

					if tbl.writefile then
						tbl.writefile("fantom_gif_meta.json", "")
					end
				end)
			end

			tbl2.Gif.Clean = Clean

			function tbl2.Gif.Show(arg)
				fn43()
				local gifToken = tbl2.GifToken
				local crop = tbl24[tbl2.Theme.Fit] or Enum.ScaleType.Crop
				local zoom = tbl2.Theme.Zoom

				local Frame10 = fn2("Frame", {
					Name = "Fondo",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Size = UDim2.fromScale(zoom, zoom),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ZIndex = -2,
					Parent = instance2,
				})

				Frame10:SetAttribute("Gif", true)
				local tbl25 = {}

				for i, asset in ipairs(arg.assets) do
					tbl25[i] = fn2("ImageLabel", {
						Size = UDim2.new(1, 0, 1, 0),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Image = asset,
						ImageRectOffset = Vector2.new(0, 0),
						ImageRectSize = Vector2.new(arg.cw, arg.ch),
						ScaleType = crop,
						ResampleMode = Enum.ResamplerMode.Default,
						Visible = i == 1,
						ZIndex = -2,
						Parent = Frame10,
					})
				end

				local tbl26 = {}

				for i, asset in ipairs(arg.assets) do
					tbl26[i] = fn2("ImageLabel", {
						Size = UDim2.new(1, 0, 1, 0),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Image = asset,
						ImageRectOffset = Vector2.new(0, 0),
						ImageRectSize = Vector2.new(arg.cw, arg.ch),
						ScaleType = crop,
						ResampleMode = Enum.ResamplerMode.Default,
						ImageTransparency = 1,
						Visible = false,
						ZIndex = -2,
						Parent = Frame10,
					})
				end

				local Frame11 = fn2("Frame", {
					Name = "FondoSombra",
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(0, 0, 0),
					BackgroundTransparency = 1 - tbl2.Theme.Dark,
					BorderSizePixel = 0,
					ZIndex = -1,
					Parent = instance2,
				})

				fn3(Frame11, 16)
				tbl23 = { Frame10, Frame11 }
				fn44()
				fn42(true)
				local tbl27 = {}
				local index = 0

				for i, count in ipairs(arg.counts) do
					for i2 = 1, count do
						index += 1

						tbl27[index] = {
							sheet = i,
							off = Vector2.new((i2 - 1) % arg.cols * arg.cw, math.floor((i2 - 1) / arg.cols) * arg.ch),
							delay = tonumber(arg.delays[index]) or 0.1,
						}
					end
				end

				local function fn49()
					local now3 = os.clock()
					local index2 = 1
					local n9 = 0
					local index3 = 1
					local index4 = 1
					local n10 = 0
					local v12
					local now5 = now3

					while flag and tbl2.GifToken == gifToken and Frame10.Parent do
						RunService.Heartbeat:Wait()

						if index > 1 and ScreenGui.Enabled and instance2.Visible then
							local now4 = os.clock()

							if now4 - now3 > 0.5 then
								now5 = now4
							end

							local n11 = math.max(tbl27[index2].delay, 0.02)

							while n11 <= now4 - now5 do
								now5 += n11
								index2 = index2 % index + 1
								n11 = math.max(tbl27[index2].delay, 0.02)
							end

							if index2 ~= n9 then
								local v13 = tbl27[index2]

								if v13.sheet ~= index3 then
									tbl25[index3].Visible = false
									tbl25[v13.sheet].Visible = true
									index3 = v13.sheet
								end

								tbl25[index3].ImageRectOffset = v13.off

								if tbl2.Gif.SMOOTH then
									local v14 = tbl27[index2 % index + 1]

									if v14.sheet ~= index4 then
										tbl26[index4].Visible = false
										index4 = v14.sheet
									end

									tbl26[index4].ImageRectOffset = v14.off
								end

								n10 = 0
								n9 = index2
							end

							if tbl2.Gif.SMOOTH and n11 > 0.07 then
								if now4 - n10 >= 1 / tbl2.Gif.BLEND_HZ or tbl26[index4] ~= v12 then
									v12 = tbl26[index4]
									v12.ImageTransparency = 1 - math.clamp((now4 - now5) / n11, 0, 1)
									n10 = now4
								end

								tbl26[index4].Visible = true
								now3 = now4
							elseif tbl26[index4].Visible then
								tbl26[index4].Visible = false
								now3 = now4
							else
								now3 = now4
							end
						else
							task.wait(0.25)
						end
					end
				end

				task.spawn(fn49)
			end

			function tbl2.Gif.FromCache(url2)
				if tbl.isfile then
					if tbl.readfile then
						if tbl.getcustomasset then
							local function fn49()
								if tbl.isfile("fantom_gif_meta.json") then
									return HttpService:JSONDecode(tbl.readfile("fantom_gif_meta.json"))
								end
							end

							local ok, result = pcall(fn49)

							if ok then
								if type(result) ~= "table" then
									return false
								end

								if result.v ~= 3 then
									return false
								end

								if result.url ~= url2 then
									return false
								end

								if result.quality ~= tbl2.Gif.Quality then
									return false
								end

								if type(result.sheets) ~= "table" then
									return false
								end

								if #result.sheets ~= 0 then
									local assets = {}

									for i, sheet in ipairs(result.sheets) do
										local function fn50()
											if tbl.isfile(sheet) then
												return tbl.getcustomasset(sheet)
											end
										end

										local ok2, result2 = pcall(fn50)

										if ok2 then
											if result2 then
												assets[i] = result2
												continue
											end
											return false
										end

										return false
									end

									tbl2.Gif.Show({
										assets = assets,
										counts = result.counts,
										delays = result.delays,
										cw = result.cw,
										ch = result.ch,
										cols = result.cols,
									})

									return true
								end

								return false
							end

							return false
						end

						return false
					end

					return false
				end

				return false
			end

			Load = function(arg, url2, arg2)
				if tbl2.Gif.MAX_BYTES < #arg then
					return false, "That GIF is too big (max 10 MB)"
				end

				if not arg2 then
					fn15("Converting HD GIF, you can keep playing...")
				end

				local v12, v13 = tbl2.Gif.convert(arg)

				if flag then
					if v12 then
						local str3 = tostring(os.time()) .. math.random(100, 999)
						local sheets = {}
						local assets = {}
						local tbl27 = { [text] = true }

						for i, sheet in ipairs(v12.sheets) do
							local sheet2 = ("fantom_gif_%s_%d.png"):format(str3, i)

							local function fn49()
								tbl.writefile(sheet2, sheet)
								return tbl.getcustomasset(sheet2)
							end

							local ok, result = pcall(fn49)

							if ok then
								if result then
									sheets[i] = sheet2
									assets[i] = result
									tbl27[sheet2] = true
									RunService.Heartbeat:Wait()
									continue
								end

								return false, "Could not load the converted GIF"
							end

							return false, "Could not load the converted GIF"
						end

						pcall(tbl.writefile, "fantom_gif_meta.json", HttpService:JSONEncode({
							v = 3,
							quality = tbl2.Gif.Quality,
							url = url2,
							sheets = sheets,
							counts = v12.counts,
							delays = v12.delays,
							cw = v12.cw,
							ch = v12.ch,
							cols = v12.cols,
						}))

						tbl2.Gif.Clean(tbl27)

						tbl2.Gif.Show({
							assets = assets,
							counts = v12.counts,
							delays = v12.delays,
							cw = v12.cw,
							ch = v12.ch,
							cols = v12.cols,
						})

						return true
					end

					return false, v13
				end

				return false, "Closed"
			end
		end

		tbl2.Gif.Load = Load

		saveTheme = function()
			if tbl.writefile then
				pcall(
					tbl.writefile,
					"fantom_tema.txt",
					tbl2.Theme.Url .. "\n" .. string.format(
						"%.2f",
						tbl2.Theme.Dark
					) .. "\n0\n" .. (tbl2.Theme.RandomScare and "1" or "0") .. "\n" .. string.format("%.2f", tbl2.Theme.Zoom) .. "\n" .. tbl2.Theme.Fit .. "\n" .. (tbl2.FX and "1" or "0") .. "\n" .. tostring(tbl2.Theme.Rotation or 0) .. "\n" .. tostring(tbl2.Gif.Quality or "Ultra") .. "\n" .. (tbl2.Gif.SMOOTH and "1" or "0")
				)
			end
		end

		tbl2.SaveTheme = saveTheme

		function tbl2.ApplyTheme(arg, arg2)
			local url2 = tostring(arg or ""):gsub("^%s+", ""):gsub("%s+$", "")
			local text5 = "Could not load the file"
			local text4 = "%s_%d_%d.%s"
			local text3 = "fantom_tema_cache"
			local text2 = "Could not download that link"
			local text = "string"

			if url2 ~= "" then
				if tbl.writefile then
					if tbl.getcustomasset then
						if url2:match("^https?://") then
							if tbl2.Gif.FromCache(url2) then
								tbl2.Theme.Url = url2
								saveTheme()
								return true
							end

							local v25
							local v12, v13 = fn48(url2)
							local v14
							if v13 then
								return false, v13
							end
							local flag7
							local v26, v27, v15, v16, v17, str3, fn49, ok, result, fn50
							local v28
							local v29
							local v18
							local v19
							local v20
							local fn51
							local fn52
							local ok10
							local ok11
							local result7
							local result8
							local fn53
							local fn54

							if v12 then
								v26 = nil
								v27 = nil

								for _, v21 in ipairs(v12) do
									v15 = fn12(v21)

									if type(v15) == text then
										if #v15 >= 16 then
											v16, v17 = fn46(v15)
											v26 = v16
											v27 = v17

											if v16 or v17 == "gif" then
												v25 = v15
												break
											else
												v26 = nil
												v27 = nil
											end
										else
											v26 = nil
											v27 = nil
										end
									else
										v26 = nil
										v27 = nil
									end
								end

								if not v25 then
									return false, text2
								end

								if v26 then
									str3 = string.format(text4, text3, os.time(), math.random(1000, 9999), v27)

									fn49 = function()
										tbl.writefile(str3, v25)
										return tbl.getcustomasset(str3)
									end

									ok, result = pcall(fn49)

									if ok then
										if result then
											fn45(v26, result)

											fn50 = function()
												if tbl.listfiles and tbl.delfile then
													for _, v21 in ipairs(tbl.listfiles("")) do
														local match = tostring(v21):match("([^/\\]+)$")

														if match and match:sub(1, #text21) == text21 and match ~= str3 then
															pcall(tbl.delfile, v21)
														end
													end
												end
											end

											pcall(fn50)
											tbl2.Gif.Clean({})
											tbl2.Theme.Url = url2
											saveTheme()
											return true
										end

										return false, text5
									end

									return false, text5
								end
							else
								local v21
								v14, v21 = fn47(url2)
								if v21 then
									return false, v21
								end
								flag7 = v14 ~= nil

								if v14 then
									v28 = nil
									v27 = nil

									for _, v22 in ipairs(v14) do
										v18 = fn12(v22)

										if type(v18) == text then
											if #v18 >= 16 then
												v19, v20 = fn46(v18)
												v28 = v19
												v27 = v20

												if v19 or v20 == "gif" then
													v25 = v18
													break
												else
													v28 = nil
													v27 = nil
												end
											else
												v28 = nil
												v27 = nil
											end
										else
											v28 = nil
											v27 = nil
										end
									end

									if not v25 then
										if flag7 then
											return false, "Could not get that pin's picture. Copy the image address instead"
										end
										return false, text2
									end

									if v28 then
										str3 = string.format(text4, text3, os.time(), math.random(1000, 9999), v27)

										fn51 = function()
											tbl.writefile(str3, v25)
											return tbl.getcustomasset(str3)
										end

										ok10, result7 = pcall(fn51)

										if ok10 then
											if result7 then
												fn45(v28, result7)

												fn53 = function()
													if tbl.listfiles and tbl.delfile then
														for _, v22 in ipairs(tbl.listfiles("")) do
															local match = tostring(v22):match("([^/\\]+)$")

															if match and match:sub(1, #text21) == text21 and match ~= str3 then
																pcall(tbl.delfile, v22)
															end
														end
													end
												end

												pcall(fn53)
												tbl2.Gif.Clean({})
												tbl2.Theme.Url = url2
												saveTheme()
												return true
											end

											return false, text5
										end

										return false, text5
									end
								else
									v25 = fn12(url2)
									if type(v25) ~= text then
										return false, text2
									end

									if #v25 < 16 then
										return false, text2
									end
									local v22, v23 = fn46(v25)
									v29 = v22
									v27 = v23

									if v22 then
										str3 = string.format(text4, text3, os.time(), math.random(1000, 9999), v27)

										fn52 = function()
											tbl.writefile(str3, v25)
											return tbl.getcustomasset(str3)
										end

										ok11, result8 = pcall(fn52)

										if ok11 then
											if result8 then
												fn45(v29, result8)

												fn54 = function()
													if tbl.listfiles and tbl.delfile then
														for _, v24 in ipairs(tbl.listfiles("")) do
															local match = tostring(v24):match("([^/\\]+)$")

															if match and match:sub(1, #text21) == text21 and match ~= str3 then
																pcall(tbl.delfile, v24)
															end
														end
													end
												end

												pcall(fn54)
												tbl2.Gif.Clean({})
												tbl2.Theme.Url = url2
												saveTheme()
												return true
											end

											return false, text5
										end

										return false, text5
									end
								end
							end

							if v27 ~= "gif" then
								if v27 ~= "webp" then
									return false, "That link is not an image, GIF, webm or mp4"
								end
								return false, ".webp is not supported. Use png, jpg or gif"
							end

							local v21, v22 = tbl2.Gif.Load(v25, url2, arg2)

							if v21 then
								tbl2.Theme.Url = url2
								saveTheme()
								return true
							end

							return false, v22
						end

						return false, "The link must start with http"
					end

					return false, "This executor can't load custom files"
				end

				return false, "This executor can't load custom files"
			end

			return false, "Paste a link first"
		end

		function tbl2.ResetTheme()
			fn43()
			tbl2.Gif.Clean({})
			tbl2.Theme.Url = ""
			saveTheme()
		end

		function tbl2.SetThemeLook(arg, fit)
			if arg then
				tbl2.Theme.Zoom = math.clamp(arg, 0.5, 3)

				if fit and tbl24[fit] then
					tbl2.Theme.Fit = fit
				end
			elseif fit then
				if tbl24[fit] then
					tbl2.Theme.Fit = fit
				end
			end

			fn44()
			saveTheme()
		end

		function tbl2.SetThemeRotation(arg)
			local rotation = (math.floor((tonumber(arg) or 0) + 0.5) % 360 + 360) % 360
			tbl2.Theme.Rotation = rotation
			fn44()
			saveTheme()
			return rotation
		end

		function tbl2.SetThemeDark(arg)
			tbl2.Theme.Dark = math.clamp(arg, 0, 0.9)

			if tbl23[2] then
				tbl23[2].BackgroundTransparency = 1 - tbl2.Theme.Dark
			end

			saveTheme()
		end

		local url2 = ""

		pcall(function()
			local text = "fantom_tema.txt"
			if not (tbl.isfile and tbl.readfile and tbl.isfile(text)) then
				return
			end

			local tbl25 = {}

			for match in (tostring(tbl.readfile(text)) .. "\n"):gmatch("([^\n\r]*)\r?\n") do
				tbl25[#tbl25 + 1] = match
			end

			url2 = tbl25[1] or ""
			tbl2.Theme.Url = url2
			local num = tonumber(tbl25[2])

			if num then
				tbl2.Theme.Dark = math.clamp(num, 0, 0.9)
			end

			if tbl25[4] == "1" then
				tbl2.Theme.RandomScare = true
			end

			local num2 = tonumber(tbl25[5])

			if num2 then
				tbl2.Theme.Zoom = math.clamp(num2, 0.5, 3)
			end

			if tbl25[6] and tbl24[tbl25[6]] then
				tbl2.Theme.Fit = tbl25[6]
			end

			if tbl25[7] == "0" then
				tbl2.FX = false
			end

			local num3 = tonumber(tbl25[8])

			if num3 then
				tbl2.Theme.Rotation = (math.floor(num3 + 0.5) % 360 + 360) % 360
			end

			if tbl25[9] and tbl10[tbl25[9]] then
				tbl2.Gif.Quality = tbl25[9]
				tbl2.Gif.CELL_W = tbl10[tbl25[9]]
			end

			if tbl25[10] == "1" then
				tbl2.Gif.SMOOTH = true
			end
		end)

		task.spawn(function()
			pcall(function()
				if url2 ~= "" then
					tbl2.ApplyTheme(url2, true)
					return
				end

				if tbl.isfile and tbl.getcustomasset and tbl.isfile("fantom_fondo.webm") then
					fn45("video", tbl.getcustomasset("fantom_fondo.webm"))
				end
			end)
		end)

		tbl9 = {
			{ "Info", "info" },
			{ text5, target },
			{ movement, "wind" },
			{ macros, "zap" },
			{ visuals, "map" },
			{ settings2, settings },
		}

		n4 = 0
		n3 = 56
		n5 = 28
		tbl11 = {}

		Frame9 = fn2("Frame", {
			Size = UDim2.new(0, 160, 0, 44),
			Position = UDim2.new(0, 0, 0, 28),
			BackgroundColor3 = tbl4.Active,
			BackgroundTransparency = 0.3,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = Frame7,
		})

		fn3(Frame9, 11)
		fn4(Frame9, tbl4.Stroke, 1, 0.35)

		fn3(fn2("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 4, 0.5, 0),
			Size = UDim2.new(0, 3, 0, 26),
			BackgroundColor3 = tbl4.Accent,
			BorderSizePixel = 0,
			ZIndex = 4,
			Parent = Frame9,
		}), 2)

		fn16 = function(arg, arg2)
			v30 = arg

			for k, v12 in pairs(tbl11) do
				v12.Visible = k == arg
			end

			if not arg2 and tbl11[arg] then
				local v12 = tbl11[arg]
				v12.Position = UDim2.new(0, 0, 0, 14)
				fn5(v12, 0.3, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint)
			end

			local v12 = n5 + (tbl19[arg] - 1) * n3

			if arg2 then
				Frame9.Position = UDim2.fromOffset(0, v12)
			else
				fn5(Frame9, 0.3, { Position = UDim2.fromOffset(0, v12) }, Enum.EasingStyle.Quint)
			end

			local color

			if flag4 then
				color = Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261)
			else
				color = tbl4.Sub
			end

			for k, v13 in pairs(tbl12) do
				local flag7 = k == arg
				v13.Icon.SetColor(flag7 and tbl4.Text or color)
				fn5(v13.Label, 0.15, { TextColor3 = flag7 and tbl4.Text or color })
				fn5(v13.Button, 0.12, { BackgroundTransparency = 1 })
			end
		end

		local v12, v13, v14 = ipairs(tbl9)
		R_1 = geniter(v12, v13, v14)
	else
		ScreenGui.Parent = localPlayer:WaitForChild("PlayerGui")

		instance2 = fn2(canvasGroup, {
			Name = window,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, 700, 0, 460),
			BackgroundColor3 = tbl4.Bg,
			BackgroundTransparency = 0.14,
			BorderSizePixel = 0,
			GroupTransparency = 1,
			Visible = false,
			Parent = ScreenGui,
		})

		fn3(instance2, 16)

		Frame3 = fn2("Frame", {
			Name = "Sheen",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			ZIndex = 1,
			Parent = instance2,
		})

		fn3(Frame3, 16)

		fn2(uIGradient, {
			Rotation = 35,
			Transparency = NumberSequence.new({ tbl5.ns(0, 0.88), tbl5.ns(0.35, 0.97), tbl5.ns(0.62, 1), tbl5.ns(1, 0.94) }),
			Parent = Frame3,
		})

		Frame4 = fn2("Frame", {
			Name = "Glow",
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, 0),
			Size = UDim2.new(1, 0, 0, 180),
			BackgroundColor3 = Color3.new(0.88627451658248901, 0.17254902422428131, 0.20392157137393951),
			BorderSizePixel = 0,
			ZIndex = 1,
			Parent = instance2,
		})

		fn3(Frame4, 16)

		fn2(uIGradient, {
			Rotation = 90,
			Transparency = NumberSequence.new({ tbl5.ns(0, 1), tbl5.ns(1, 0.82) }),
			Parent = Frame4,
		})

		parent2 = fn4(instance2, Color3.new(1, 1, 1), 1.5, 0.2)

		v3 = fn2(uIGradient, {
			Color = ColorSequence.new({
				tbl5.kp(0, 255, 200, 200),
				tbl5.kp(0.3, 226, 44, 52),
				tbl5.kp(0.55, 70, 16, 22),
				tbl5.kp(0.8, 226, 44, 52),
				tbl5.kp(1, 255, 200, 200),
			}),
			Parent = parent2,
		})

		n6 = 0

		fn(RunService.Heartbeat, function(arg)
			if tbl2.Live() then
				n6 += arg
				if n6 < 0.05 then
					return
				end
				n6 = 0
				v3.Rotation = os.clock() * 51 % 360
			end
		end)

		tbl2.FX = true

		live = function()
			local fx = tbl2.FX

			if fx then
				fx = ScreenGui.Enabled
				if fx then
					return instance2.Visible
				end
			end

			return fx
		end

		tbl2.Live = live
		v2 = fn2(uIScale, { Parent = instance2 })
		scale = 1

		function tbl2.RefreshCanvases()
			for _, descendant in ipairs(instance2:GetDescendants()) do
				if descendant:IsA("ScrollingFrame") then
					local automaticCanvasSize = descendant.AutomaticCanvasSize
					local y = descendant.CanvasPosition.Y

					if automaticCanvasSize ~= Enum.AutomaticSize.None then
						descendant.AutomaticCanvasSize = Enum.AutomaticSize.None
						descendant.AutomaticCanvasSize = automaticCanvasSize
					end

					task.defer(function()
						if descendant.Parent then
							local n9 = math.max(0, descendant.AbsoluteCanvasSize.Y - descendant.AbsoluteWindowSize.Y)
							descendant.CanvasPosition = Vector2.new(0, math.min(y, n9))
						end
					end)
				end
			end
		end

		fn18 = function()
			local currentCamera = workspace.CurrentCamera

			if currentCamera then
				local viewportSize2 = currentCamera.ViewportSize

				scale = math.clamp(
					math.min((viewportSize2.X - 24) / n, (viewportSize2.Y - 24) / n2, tbl2.ScaleCap),
					0.3,
					1
				)

				if instance2.Visible then
					v2.Scale = scale
				end

				task.defer(tbl2.RefreshCanvases)
			end
		end

		fn18()

		if workspace.CurrentCamera then
			fn(workspace.CurrentCamera:GetPropertyChangedSignal(viewportSize), fn18)
		end

		parent3 = fn2(textLabel, {
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -14),
			Size = UDim2.new(0, 0, 0, 30),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = tbl4.BtnHover,
			BackgroundTransparency = 1,
			TextTransparency = 1,
			Text = "",
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextColor3 = tbl4.Text,
			Visible = false,
			ZIndex = 50,
			Parent = instance2,
		})

		fn3(parent3, 15)
		v4 = fn4(parent3, tbl4.Stroke, 1, 1)

		fn2(
			uIPadding,
			{ PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14), Parent = parent3 }
		)

		n7 = 0

		fn15 = function(Text)
			n7 += 1
			local v10 = n7
			parent3.Text = Text
			parent3.MaxVisibleGraphemes = -1
			parent3.BackgroundTransparency = 1
			parent3.TextTransparency = 1
			v4.Transparency = 1
			parent3.Visible = true
			parent3.Position = UDim2.new(0.5, 0, 1, -4)

			fn5(
				parent3,
				0.24,
				{ BackgroundTransparency = 0.05, TextTransparency = 0, Position = UDim2.new(0.5, 0, 1, -14) },
				Enum.EasingStyle.Back
			)

			fn5(v4, 0.24, { Transparency = 0.35 })

			local function fn37()
				if not (flag and n7 == v10) then
					return
				end

				fn5(
					parent3,
					0.24,
					{ BackgroundTransparency = 1, TextTransparency = 1, Position = UDim2.new(0.5, 0, 1, -6) }
				)

				fn5(v4, 0.24, { Transparency = 1 })

				task.delay(0.25, function()
					if flag and n7 == v10 then
						parent3.Visible = false
						parent3.Text = ""
					end
				end)
			end

			task.delay(2.2, fn37)
		end

		Frame5 = fn2("Frame", {
			Name = header,
			Size = UDim2.new(0, 700, 0, 64),
			BackgroundTransparency = 1,
			ZIndex = 2,
			Parent = instance2,
		})

		v5 = fn8(Frame5, {
			Position = UDim2.new(0, 24, 0, 15),
			Size = UDim2.new(0, 200, 0, 22),
			Text = tbl2.Name,
			Font = Enum.Font.GothamBold,
			TextSize = 18,
			ZIndex = 3,
		})

		tbl5.glassText(v5, true)

		v6 = fn8(Frame5, {
			Position = UDim2.new(0, 24, 0, 37),
			Size = UDim2.new(0, 200, 0, 14),
			Text = tbl2.Version,
			TextSize = 10,
			TextColor3 = tbl4.Sub,
			ZIndex = 3,
		})

		Frame6 = fn2("Frame", {
			Size = UDim2.new(0, 530, 0, 64),
			BackgroundTransparency = 1,
			Active = true,
			ZIndex = 3,
			Parent = Frame5,
		})

		tbl14 = {}
		flag4 = false

		fn19 = function(arg, arg2, arg3)
			local TextButton = fn2("TextButton", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -arg2, 0, 17),
				Size = UDim2.new(0, 28, 0, 28),
				BackgroundColor3 = tbl4.Btn,
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 4,
				Parent = Frame5,
			})

			fn3(TextButton, 8)
			local icon = fn10(TextButton, arg, 16, tbl4.Sub)
			icon.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
			icon.Instance.Position = UDim2.new(0.5, 0, 0.5, 0)
			icon.Instance.ZIndex = 5

			for _, descendant in ipairs(icon.Instance:GetDescendants()) do
				if descendant:IsA("GuiObject") then
					descendant.ZIndex = 5
				end
			end

			tbl14[#tbl14 + 1] = { Button = TextButton, Icon = icon }

			local function fn37()
				icon.SetColor(tbl4.Text)
				fn5(TextButton, 0.12, { BackgroundTransparency = 0.4 })
			end

			fn(TextButton.MouseEnter, fn37)

			local function fn38()
				local setColor = icon.SetColor
				local color

				if flag4 then
					color = Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261)
				else
					color = tbl4.Sub
				end

				setColor(color)
				fn5(TextButton, 0.12, { BackgroundTransparency = 1 })
			end

			fn(TextButton.MouseLeave, fn38)
			fn(TextButton.MouseButton1Click, arg3)
			return TextButton
		end

		Frame = fn2("Frame", {
			Name = "Body",
			Position = UDim2.new(0, 0, 0, 64),
			Size = UDim2.new(0, 700, 0, 396),
			BackgroundTransparency = 1,
			ZIndex = 2,
			Parent = instance2,
		})

		flag2 = false

		destroy = function()
			if not flag then
				return
			end

			flag = false

			for _, v10 in ipairs(tbl8) do
				pcall(v10)
			end

			for _, v10 in ipairs(tbl7) do
				pcall(function()
					v10:Cancel()
				end)
			end

			table.clear(tbl7)

			for _, connection in ipairs(tbl6) do
				pcall(function()
					connection:Disconnect()
				end)
			end

			table.clear(tbl6)
			ScreenGui:Destroy()

			if v.FantomHubUI and v.FantomHubUI.Destroy == destroy then
				v.FantomHubUI = nil
			end
		end

		v.FantomHubUI = { Destroy = destroy }
		fn16 = nil
		flag3 = false
		flag5 = false

		fn17 = function()
			if flag3 then
				return
			end

			if flag5 then
				return
			end

			if tbl2.EnsureShown then
				tbl2.EnsureShown()
			end

			flag5 = true

			local TextButton = fn2("TextButton", {
				Name = "ConfirmClose",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 50,
				Parent = instance2,
			})

			local Frame9 = fn2("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 10),
				Size = UDim2.new(0, 300, 0, 130),
				BackgroundColor3 = tbl4.Card,
				BackgroundTransparency = 0.08,
				BorderSizePixel = 0,
				ZIndex = 51,
				Parent = TextButton,
			})

			fn3(Frame9, 14)
			fn4(Frame9, tbl4.Stroke, 1)

			tbl5.glassText(fn8(Frame9, {
				Position = UDim2.new(0, 18, 0, 16),
				Size = UDim2.new(1, -36, 0, 20),
				Text = "Close Fantom Hub?",
				Font = Enum.Font.GothamBold,
				TextSize = 14,
				ZIndex = 52,
			}), true)

			fn8(Frame9, {
				Position = UDim2.new(0, 18, 0, 40),
				Size = UDim2.new(1, -36, 0, 32),
				Text = "Your settings are saved. You will have to run the script again to open it.",
				TextSize = 11,
				TextColor3 = tbl4.Sub,
				TextWrapped = true,
				TextYAlignment = Enum.TextYAlignment.Top,
				ZIndex = 52,
			})

			local function fn37(arg)
				fn5(TextButton, 0.15, { BackgroundTransparency = 1 })
				fn5(Frame9, 0.15, { Position = UDim2.new(0.5, 0, 0.5, 10) })

				task.delay(0.16, function()
					TextButton:Destroy()
					flag5 = false

					if arg then
						arg()
					end
				end)
			end

			local function getTextButton2(Text, arg, BackgroundColor3, TextColor3, arg2)
				local TextButton2 = fn2("TextButton", {
					Position = UDim2.new(0, arg, 1, -44),
					Size = UDim2.new(0, 122, 0, 30),
					BackgroundColor3 = BackgroundColor3,
					Text = Text,
					Font = Enum.Font.GothamBold,
					TextSize = 12,
					TextColor3 = TextColor3,
					AutoButtonColor = false,
					ZIndex = 52,
					Parent = Frame9,
				})

				fn3(TextButton2, 8)
				fn(TextButton2.Activated, arg2)
			end

			local function fn38()
				fn37()
			end

			getTextButton2("Stay", 18, tbl4.Btn, tbl4.Text, fn38)

			local function fn39()
				fn37(function()
					if not flag then
						return
					end

					flag3 = true
					local position3 = instance2.Position

					fn5(instance2, 0.28, {
						GroupTransparency = 1,
						Position = UDim2.new(
							position3.X.Scale,
							position3.X.Offset,
							position3.Y.Scale,
							position3.Y.Offset + 14
						),
					}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

					fn5(v2, 0.28, { Scale = scale * 0.86 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
					task.delay(0.3, destroy)
				end)
			end

			getTextButton2("Close", 160, tbl4.Accent, tbl4.Text, fn39)
			fn5(TextButton, 0.18, { BackgroundTransparency = 0.45 })
			fn5(Frame9, 0.22, { Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Back)
		end

		fn19("x", 18, fn17, 533590667)

		fn19("minus", 50, function()
			if tbl2.ToggleWindow then
				tbl2.ToggleWindow()
				return
			end
			flag2 = not flag2

			if flag2 then
				Frame.Visible = false
				fn5(instance2, 0.25, { Size = UDim2.fromOffset(700, 64) }, Enum.EasingStyle.Quint)
				return
			end

			local v10 = n
			local v11 = n2
			fn5(instance2, 0.25, { Size = UDim2.fromOffset(700, 460) }, Enum.EasingStyle.Quint)
			local delay = task.delay

			if (v10 <= v11) then
				LPH_CRASH()
			end

			delay(0.1, function()
				if flag and not flag2 then
					Frame.Visible = true
				end
			end)

			return
		end, 533590667)

		fn19(settings, 82, function()
			fn16("Settings")
		end, 533590667)

		fn19(search, 114, function()
			if tbl2.OpenSearch then
				tbl2.OpenSearch()
			end
		end, 533590667)

		flag6 = false
		position = nil
		position2 = nil

		fn(Frame6.InputBegan, function(arg)
			if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			flag6 = true
			position = arg.Position
			position2 = instance2.Position
			local connection

			connection = arg.Changed:Connect(function()
				if arg.UserInputState ~= Enum.UserInputState.End then
					return
				end
				flag6 = false
				connection:Disconnect()
			end)
		end)

		fn(UserInputService.InputChanged, function(arg)
			if flag6 and (arg.UserInputType == Enum.UserInputType.MouseMovement or arg.UserInputType == Enum.UserInputType.Touch) then
				local v10 = (arg.Position - position) / v2.Scale

				instance2.Position = UDim2.new(
					position2.X.Scale,
					position2.X.Offset + v10.X,
					position2.Y.Scale,
					position2.Y.Offset + v10.Y
				)
			end
		end)

		Frame7 = fn2("Frame", {
			Position = UDim2.new(0, 12, 0, 4),
			Size = UDim2.new(0, 160, 0, 380),
			BackgroundTransparency = 1,
			ZIndex = 2,
			Parent = Frame,
		})

		Frame2 = fn2("Frame", {
			Position = UDim2.new(0, 184, 0, 4),
			Size = UDim2.new(0, 504, 0, 380),
			BackgroundColor3 = tbl4.Panel,
			BackgroundTransparency = 0.56,
			BorderSizePixel = 0,
			ZIndex = 2,
			Parent = Frame,
		})

		fn3(Frame2, 14)
		fn4(Frame2, tbl4.Stroke, 1)
		text19 = text2
		tbl2.Theme = { Url = "", Dark = 0.22, RandomScare = false, Zoom = 1, Fit = "Fill", Rotation = 0 }
		tbl2.WelcomeOn = true

		pcall(function()
			local text = "fantom_welcome.txt"

			if tbl.isfile and tbl.readfile and tbl.isfile(text) and tostring(tbl.readfile(text)):find("0") then
				tbl2.WelcomeOn = false
			end
		end)

		tbl10 = { Fast = 256, HD = 384, Ultra = 512 }

		tbl2.Gif = {
			Quality = "Ultra",
			CELL_W = 512,
			SHEET_MAX = 1024,
			MAX_SHEETS = 12,
			FPS = 20,
			BLEND_HZ = 30,
			MAX_BYTES = 10485760,
			MAX_WORK = 80000000,
			BUDGET = 0.002,
			SMOOTH = false,
			GIPHY_FILE = text3,
		}

		gif = tbl2.Gif
		byte = string.byte
		sub = string.sub
		char = string.char
		floor = math.floor
		min = math.min
		max = math.max
		band = bit32.band
		bxor = bit32.bxor
		lshift = bit32.lshift
		rshift = bit32.rshift
		str = "\0\0\0"
		now = os.clock()

		fn20 = function()
			if gif.BUDGET <= os.clock() - now then
				RunService.Heartbeat:Wait()
				now = os.clock()
			end
		end

		tbl15 = {}
		tbl16 = {}
		tbl17 = {}

		fn21 = function(arg, arg2, arg3, arg4)
			if arg2 < 1 then
				return 0
			end

			if arg2 > 8 then
				return 0
			end
			local v10 = lshift(1, arg2)
			local v11 = v10 + 1

			for i = 0, v10 - 1 do
				tbl16[i] = i
			end

			local v12 = v10 + 2
			local v13 = arg2 + 1
			local v14 = lshift(1, v13) - 1
			local n9 = #arg
			local index = 0
			local count = 0
			local n10 = 0
			local n11 = 1
			local n12 = 0
			local n13 = -1
			local n14 = 0
			if not (index < arg3) then
				return index
			end

			while true do
				count += 1
				local v16

				if count % 384 ~= 0 then
					v16 = n12

					if n10 < v13 then
						if n9 < n11 then
							return index
						end

						while true do
							v16 += lshift(byte(arg, n11), n10)
							n11 += 1
							n10 += 8

							if n10 < v13 then
								if n9 < n11 then
									return index
								end
							else
								break
							end
						end
					end
				else
					fn20()
					v16 = n12

					if n10 < v13 then
						if n9 < n11 then
							return index
						end

						while true do
							v16 += lshift(byte(arg, n11), n10)
							n11 += 1
							n10 += 8

							if n10 < v13 then
								if n9 < n11 then
									return index
								end
							else
								break
							end
						end
					end
				end

				local v15 = band(v16, v14)
				n12 = rshift(v16, v13)
				n10 -= v13

				if v15 == v10 then
					v13 = arg2 + 1
					v14 = lshift(1, v13) - 1
					v12 = v10 + 2
					n13 = -1
					if index < arg3 then
						continue
					end
					return index
				end

				if v15 ~= v11 then
					if n13 ~= (-1) then
						local index2 = 0
						local v17

						if v12 <= v15 then
							tbl17[1] = n14
							index2 = 1
							v17 = n13

							if v10 <= n13 then
								repeat
									index2 += 1
									tbl17[index2] = tbl16[v17]
									v17 = tbl15[v17]
								until not (v10 <= v17)
							end
						else
							v17 = v15

							if v10 <= v15 then
								repeat
									index2 += 1
									tbl17[index2] = tbl16[v17]
									v17 = tbl15[v17]
								until not (v10 <= v17)
							end
						end

						n14 = tbl16[v17]
						local index3 = index2 + 1
						tbl17[index3] = n14

						if v12 < 4096 then
							tbl15[v12] = n13
							tbl16[v12] = n14
							v12 += 1

							if v14 < v12 and v13 < 12 then
								v13 += 1
								v14 = lshift(1, v13) - 1
							end
						end

						for i = index3, 1, -1 do
							index += 1
							arg4[index] = tbl17[i]
						end

						n13 = v15
						if not (index < arg3) then
							return index
						end
					else
						n14 = tbl16[v15] or 0
						index += 1
						arg4[index] = n14
						n13 = v15
						if not (index < arg3) then
							return index
						end
					end

					continue
				end

				break
			end

			return index
		end

		fn22 = function(arg)
			local result = {}
			local index = 0

			for _, v10 in ipairs({ { 0, 8 }, { 4, 8 }, { 2, 4 }, { 1, 2 } }) do
				local v11 = v10[1]

				if v11 < arg then
					repeat
						result[index] = v11
						index += 1
						v11 += v10[2]
					until not (v11 < arg)
				end
			end

			return result
		end

		fn23 = function(arg)
			if #arg < 20 then
				return nil, "That file is not a GIF"
			end

			if sub(arg, 1, 3) ~= "GIF" then
				return nil, "That file is not a GIF"
			end
			local v10 = byte(arg, 7) + byte(arg, 8) * 256
			local v11 = byte(arg, 9)
			local v12 = byte(arg, 10) * 256

			if not (v12 > (-1)) then
				LPH_CRASH()
			end

			local v13 = v11 + v12
			if v10 < 1 then
				return nil, "Broken GIF"
			end

			if v13 < 1 then
				return nil, "Broken GIF"
			end
			local v14 = byte(arg, 11)
			local n9 = 14
			local gct

			if v14 >= 128 then
				local v15 = lshift(1, v14 % 8 + 1)
				gct = { pos = 14, n = v15 }
				n9 = 14 + v15 * 3
			end

			local frames = {}
			local tbl23 = { disp = 0, delay = 0 }
			local n10 = #arg
			local count = 0

			if n9 <= n10 then
				while true do
					count += 1

					if count % 8 == 0 then
						fn20()
					end

					local v15 = byte(arg, n9)

					if v15 ~= 33 then
						if v15 == 44 then
							local frame = {
								x = byte(arg, n9 + 1) + byte(arg, n9 + 2) * 256,
								y = byte(arg, n9 + 3) + byte(arg, n9 + 4) * 256,
								w = byte(arg, n9 + 5) + byte(arg, n9 + 6) * 256,
								h = byte(arg, n9 + 7) + byte(arg, n9 + 8) * 256,
								disp = tbl23.disp,
								delay = tbl23.delay,
								trans = tbl23.trans,
							}

							local v16 = byte(arg, n9 + 9)
							frame.inter = band(v16, 64) ~= 0
							local pos = n9 + 10

							if v16 >= 128 then
								local v17 = lshift(1, v16 % 8 + 1)
								frame.lct = { pos = pos, n = v17 }
								pos += v17 * 3
							end

							frame.min = byte(arg, pos)
							local data = pos + 1
							frame.data = data
							local v17 = byte(arg, data)

							if v17 then
								while v17 > 0 do
									data = data + v17 + 1
									v17 = byte(arg, data)
									if not v17 then
										break
									end
								end
							end

							n9 = data + 1

							if frame.min then
								frames[#frames + 1] = frame
								tbl23 = { disp = 0, delay = 0 }
								if n9 <= n10 then
									continue
								end
							end
						end
					else
						if byte(arg, n9 + 1) == 249 then
							local v16 = byte(arg, n9 + 3)

							tbl23 = {
								disp = band(rshift(v16, 2), 7),
								delay = byte(arg, n9 + 4) + byte(arg, n9 + 5) * 256,
								trans = band(v16, 1) == 1 and byte(arg, n9 + 6) or nil,
							}
						end

						local v16 = n9 + 2
						local v17 = byte(arg, v16)

						if v17 then
							while v17 > 0 do
								v16 = v16 + v17 + 1
								v17 = byte(arg, v16)
								if not v17 then
									break
								end
							end
						end

						n9 = v16 + 1
						if n9 <= n10 then
							continue
						end
					end

					break
				end
			end

			if #frames ~= 0 then
				return { w = v10, h = v13, gct = gct, frames = frames }
			end
			return nil, "No frames found in that GIF"
		end

		tbl18 = nil

		fn24 = function(arg)
			if not tbl18 then
				tbl18 = {}

				for i = 0, 255 do
					local i3 = i

					for i2 = 1, 8 do
						if i3 % 2 ~= 1 then
							i3 = rshift(i3, 1)
						else
							i3 = bxor(rshift(i3, 1), 3988292384)
						end
					end

					tbl18[i] = i3
				end
			end

			local n9 = #arg
			local n10 = 1
			local n11 = 4294967295

			if n10 <= n9 then
				repeat
					local v10 = min(n10 + 2047, n9)

					for i = n10, v10 do
						n11 = bxor(tbl18[band(bxor(n11, byte(arg, i)), 255)], rshift(n11, 8))
					end

					n10 = v10 + 1
					fn20()
				until not (n10 <= n9)
			end

			return bxor(n11, 4294967295)
		end

		fn25 = function(arg)
			local n9 = #arg
			local n10 = 1
			local n11 = 1
			local n12 = 0

			if n10 <= n9 then
				repeat
					local v10 = min(n10 + 2047, n9)

					for i = n10, v10 do
						n11 += byte(arg, i)
						n12 += n11
					end

					n11 %= 65521
					n12 %= 65521
					n10 = v10 + 1
					fn20()
				until not (n10 <= n9)
			end

			return n12 * 65536 + n11
		end

		fn26 = function(arg)
			return char(
				floor(arg / 16777216) % 256,
				floor(arg / 65536) % 256,
				floor(arg / 256) % 256,
				arg % 256
			)
		end

		fn27 = function(arg, arg2)
			local v10 = fn26(#arg2)
			return v10 .. arg .. arg2 .. fn26(fn24(arg .. arg2))
		end


		fn28 = function(arg, arg2, arg3)
			local tbl22 = { "x\1" }
			local n9 = #arg3
			local n10 = 1

			if n10 <= n9 then
				repeat
					local v10 = min(65535, n9 - n10 + 1)
					local v11 = 65535 - v10

					tbl22[#tbl22 + 1] = char(
						n10 + v10 > n9 and 1 or 0,
						v10 % 256,
						floor(v10 / 256),
						v11 % 256,
						floor(v11 / 256)
					)

					tbl22[#tbl22 + 1] = sub(arg3, n10, n10 + v10 - 1)
					n10 += v10
					fn20()
				until not (n10 <= n9)
			end

			tbl22[#tbl22 + 1] = fn26(fn25(arg3))

			return "\x89PNG\r\n\26\n" .. fn27(
				"IHDR",
				fn26(arg) .. fn26(arg2) .. "\8\2\0\0\0"
			) .. fn27("IDAT", table.concat(tbl22)) .. fn27("IEND", "")
		end

		fn29 = function(arg, arg2, arg3, arg4)
			local n9 = #arg
			local v10 = min(arg4, n9)
			local v11 = v10 * arg2
			local v12 = math.ceil(n9 / arg4) * arg3
			local str2 = string.rep("\0", arg2 * 3)
			local v13 = table.create(v12)
			local v14 = table.create(v10)

			for i = 0, v12 - 1 do
				local v15 = floor(i / arg3)
				local index = i % arg3 + 1

				for i2 = 0, v10 - 1 do
					local v16 = arg[v15 * arg4 + i2 + 1]
					v14[i2 + 1] = v16 and v16[index] or str2
				end

				v13[i + 1] = "\0" .. table.concat(v14, "", 1, v10)

				if i % 8 == 0 then
					fn20()
				end
			end

			fn20()
			return fn28(v11, v12, table.concat(v13))
		end

		convert = function(arg)
			now = os.clock()
			local v10, v11 = fn23(arg)
			if not v10 then
				return nil, v11
			end
			local frames = v10.frames
			local w = v10.w
			local h = v10.h
			local n9 = #frames
			if gif.MAX_WORK < w * h * n9 then
				return nil, "That GIF is too big or too long. Try a smaller one"
			end
			local t = 0

			for i = 1, n9 do
				local delay = frames[i].delay

				if delay < 2 then
					delay = 10
				end

				frames[i].t = t
				t += delay
			end

			local v12 = min(gif.CELL_W, w)
			local v13 = max(1, floor(v12 * h / w + 0.5))
			local sheetMax2, cw

			if gif.SHEET_MAX < v13 then
				local sheetMax = gif.SHEET_MAX
				sheetMax2 = sheetMax
				cw = max(1, floor(sheetMax * w / h))
			else
				cw = v12
				sheetMax2 = v13
			end

			local cols = floor(gif.SHEET_MAX / cw)
			local v14 = cols * floor(gif.SHEET_MAX / sheetMax2)
			local v15 = v14 * gif.MAX_SHEETS
			local v16 = max(100 / gif.FPS, t / v15)
			local v17 = table.create(cw)
			local v18 = table.create(sheetMax2)

			for i = 1, cw do
				v17[i] = floor((i - 0.5) * w / cw) + 1
			end

			for i = 1, sheetMax2 do
				v18[i] = floor((i - 0.5) * h / sheetMax2) * w
			end

			local v19 = w * h
			local v28 = table.create(v19, "\0\0\0")
			local tbl22 = {}
			local tbl23 = {}
			local idx = {}
			local t2 = t
			local tbl25 = {}
			local v20 = table.create(cw)
			local frame2
			local v21
			local n10 = 0

			local function fn37()
				for i = 1, n9 do
					fn20()
					local frame = frames[i]

					if frame2 then
						if frame2.disp ~= 2 then
							if frame2.disp == 3 and v21 then
								v28 = v21
								v21 = nil
							end
						else
							for i2 = frame2.y, min(frame2.y + frame2.h, h) - 1 do
								local v22 = i2 * w + 1

								for i3 = frame2.x, min(frame2.x + frame2.w, w) - 1 do
									v28[v22 + i3] = str
								end

								if i2 % 8 == 0 then
									fn20()
								end
							end
						end
					end

					if frame.disp == 3 then
						v21 = table.move(v28, 1, v19, 1, table.create(v19))
					end

					local lct = frame.lct or v10.gct
					local tbl26 = {}

					if lct then
						for i2 = 0, lct.n - 1 do
							local str2 = sub(arg, lct.pos + i2 * 3, lct.pos + i2 * 3 + 2)

							if #str2 ~= 3 then
								str2 = "\0\0\0"
							end

							tbl26[i2] = str2
						end
					end

					local tbl27 = {}
					local data = frame.data
					local v22 = byte(arg, data)

					if v22 then
						while v22 > 0 do
							tbl27[#tbl27 + 1] = sub(arg, data + 1, data + v22)
							data = data + v22 + 1
							v22 = byte(arg, data)
							if not v22 then
								break
							end
						end
					end

					local w2 = frame.w
					local h2 = frame.h
					local v23 = w2 * h2

					for i2 = fn21(table.concat(tbl27), frame.min, v23, tbl25) + 1, v23 do
						tbl25[i2] = 0
					end

					fn20()
					local inter = frame.inter and fn22(h2) or nil
					local trans = frame.trans
					local v24 = min(w2, w - frame.x)
					local n11 = 1

					for i2 = 0, h2 - 1 do
						local v25 = frame.y + (inter and inter[i2] or i2)

						if v25 < h and v24 > 0 then
							local v26 = v25 * w + frame.x + 1

							for i3 = 0, v24 - 1 do
								local v27 = tbl25[n11 + i3]

								if v27 ~= trans then
									v28[v26 + i3] = tbl26[v27] or "\0\0\0"
								end
							end
						end

						n11 += w2
						fn20()
					end

					if i == 1 or frame.t >= n10 then
						if v15 <= #tbl22 then
							t2 = frame.t
							return
						end
						local v25 = table.create(sheetMax2)

						if cw == w and sheetMax2 == h then
							for i2 = 1, sheetMax2 do
								local v26 = (i2 - 1) * w + 1
								v25[i2] = table.concat(v28, "", v26, v26 + w - 1)

								if i2 % 16 == 0 then
									fn20()
								end
							end
						else
							for i2 = 1, sheetMax2 do
								local v26 = v18[i2]

								for i3 = 1, cw do
									v20[i3] = v28[v26 + v17[i3]]
								end

								v25[i2] = table.concat(v20, "", 1, cw)

								if i2 % 16 == 0 then
									fn20()
								end
							end
						end

						tbl22[#tbl22 + 1] = v25
						tbl23[#tbl22] = frame.t
						idx[#tbl22] = i
						n10 = frame.t + v16
					end

					frame2 = frame
				end
			end

			local ok, result = pcall(fn37)

			if ok then
				if #tbl22 ~= 0 then
					local delays = table.create(#tbl22)

					for i = 1, #tbl22 do
						delays[i] = max(0.04, ((tbl23[i + 1] or t2) - tbl23[i]) / 100)
					end

					local v22 = math.ceil(#tbl22 / v14)
					local sheets = table.create(v22)
					local counts = table.create(v22)

					for i = 1, v22 do
						local tbl26 = {}

						for i2 = (i - 1) * v14 + 1, min(i * v14, #tbl22) do
							tbl26[#tbl26 + 1] = tbl22[i2]
						end

						counts[i] = #tbl26
						sheets[i] = fn29(tbl26, cw, sheetMax2, cols)
						fn20()
					end

					return {
						sheets = sheets,
						counts = counts,
						delays = delays,
						cw = cw,
						ch = sheetMax2,
						cols = cols,
						w = w,
						h = h,
						idx = idx,
					}
				end

				return nil, "Could not read that GIF"
			end

			return nil, "Could not read that GIF (" .. tostring(result):sub(1, 40) .. ")"
		end

		gif.convert = convert
		tbl12 = {}
		tbl19 = {}
		v30 = nil
		Frame8 = nil

		fn30 = function(arg)
			flag4 = arg

			if arg then
				instance2.BackgroundTransparency = 1
				Frame2.BackgroundTransparency = 0.4
				v5.TextStrokeTransparency = 0.65
				v6.TextColor3 = Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261)
				v6.TextStrokeTransparency = 0.7
				Frame8.BackgroundTransparency = 0.3

				for _, v10 in ipairs(tbl14) do
					v10.Button.BackgroundTransparency = 1
					v10.Icon.SetColor(Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261))
				end

				for k, v10 in pairs(tbl12) do
					local flag7 = k == v30

					v10.Label.TextColor3 = flag7 and tbl4.Text or Color3.new(
						0.87843137979507446,
						0.80784314870834351,
						0.82352942228317261
					)

					v10.Label.TextStrokeTransparency = 0.65
					v10.Icon.SetColor(flag7 and tbl4.Text or Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261))
					v10.Button.BackgroundTransparency = 1
				end

				return
			end

			instance2.BackgroundTransparency = 0.14
			Frame2.BackgroundTransparency = 0.56
			v5.TextStrokeTransparency = 1
			v6.TextColor3 = tbl4.Sub
			v6.TextStrokeTransparency = 1
			Frame8.BackgroundTransparency = 0.3

			for _, v10 in ipairs(tbl14) do
				v10.Button.BackgroundTransparency = 1
				v10.Icon.SetColor(tbl4.Sub)
			end

			for k, v10 in pairs(tbl12) do
				local flag7 = k == v30
				v10.Label.TextColor3 = flag7 and tbl4.Text or tbl4.Sub
				v10.Label.TextStrokeTransparency = 1
				v10.Icon.SetColor(flag7 and tbl4.Text or tbl4.Sub)
				v10.Button.BackgroundTransparency = 1
			end
		end

		tbl20 = {}

		fn31 = function()
			tbl2.GifToken = (tbl2.GifToken or 0) + 1

			for _, instance in ipairs(tbl20) do
				pcall(function()
					instance:Destroy()
				end)
			end

			tbl20 = {}
			fn30(false)
		end

		tbl21 = { Fill = Enum.ScaleType.Crop, Fit = Enum.ScaleType.Fit, Stretch = Enum.ScaleType.Stretch }

		fn32 = function()
			local imageLabel = tbl20[1]
			if not (imageLabel and imageLabel.Parent) then
				return
			end

			local zoom = tbl2.Theme.Zoom
			local Rotation = tbl2.Theme.Rotation or 0
			imageLabel.Size = UDim2.fromScale(zoom, zoom)
			imageLabel.Rotation = Rotation
			local uiCorner = imageLabel:FindFirstChildOfClass("UICorner")

			if uiCorner then
				uiCorner:Destroy()
			end

			local crop = tbl21[tbl2.Theme.Fit] or Enum.ScaleType.Crop

			if imageLabel:IsA("ImageLabel") then
				imageLabel.ScaleType = crop
				imageLabel.ResampleMode = Enum.ResamplerMode.Default
				return
			end

			if imageLabel:IsA("Frame") then
				for _, child in ipairs(imageLabel:GetChildren()) do
					if child:IsA("ImageLabel") then
						child.ScaleType = crop
						child.ResampleMode = Enum.ResamplerMode.Default
					end
				end
			end
		end

		fn33 = function(arg, arg2)
			fn31()

			if arg ~= "video" then
				local ImageLabel = fn2("ImageLabel", {
					Name = "Fondo",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(0, 0, 0),
					BorderSizePixel = 0,
					Image = arg2,
					ScaleType = Enum.ScaleType.Crop,
					ResampleMode = Enum.ResamplerMode.Default,
					ZIndex = -2,
					Parent = instance2,
				})

				local Frame9 = fn2("Frame", {
					Name = "FondoSombra",
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundColor3 = Color3.new(0, 0, 0),
					BackgroundTransparency = 1 - tbl2.Theme.Dark,
					BorderSizePixel = 0,
					ZIndex = -1,
					Parent = instance2,
				})

				fn3(Frame9, 16)
				tbl20 = { ImageLabel, Frame9 }
				fn32()
				fn30(true)
				return
			end

			local VideoFrame = fn2("VideoFrame", {
				Name = "Fondo",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
				Video = arg2,
				Looped = true,
				Volume = 0,
				ZIndex = -2,
				Parent = instance2,
			})

			local Frame9 = fn2("Frame", {
				Name = "FondoSombra",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 1 - tbl2.Theme.Dark,
				BorderSizePixel = 0,
				ZIndex = -1,
				Parent = instance2,
			})

			fn3(Frame9, 16)
			tbl20 = { VideoFrame, Frame9 }
			fn32()
			fn30(true)

			local function fn37()
				VideoFrame:Play()
			end

			pcall(fn37)
		end

		n8 = 0

		fn(RunService.Heartbeat, function(arg)
			local instance = tbl20[1]
			if not (instance and instance.Parent and tbl2.Live()) then
				return
			end

			if instance:GetAttribute("Gif") then
				return
			end
			n8 += arg
			if n8 < 0.033333333333333333 then
				return
			end
			local v10 = n8
			n8 = 0
			local mouseLocation = UserInputService:GetMouseLocation()
			local absolutePosition = instance2.AbsolutePosition
			local absoluteSize = instance2.AbsoluteSize
			if absoluteSize.X <= 0 then
				return
			end

			if absoluteSize.Y <= 0 then
				return
			end

			local n9 = math.clamp(
				(mouseLocation.X - absolutePosition.X + absoluteSize.X / 2) / absoluteSize.X,
				-1,
				1
			)

			local n10 = math.clamp(
				(mouseLocation.Y - absolutePosition.Y + absoluteSize.Y / 2) / absoluteSize.Y,
				-1,
				1
			)

			local position3 = instance.Position
			local n11 = math.min(1, v10 * 6)
			local n12 = 0.5 - n9 * 0.015
			local n13 = 0.5 - n10 * 0.015
			if math.abs(n12 - position3.X.Scale) < 5e-05 and math.abs(n13 - position3.Y.Scale) < 5e-05 then
				return
			end

			instance.Position = UDim2.fromScale(
				position3.X.Scale + (n12 - position3.X.Scale) * n11,
				position3.Y.Scale + (n13 - position3.Y.Scale) * n11
			)
		end)

		fn34 = function(arg)
			if arg:sub(1, 8) ~= "\x89PNG\r\n\26\n" then
				if arg:sub(1, 3) ~= "\xFF\xD8\xFF" then
					if arg:sub(1, 4) ~= "\26Eߣ" then
						if arg:sub(1, 4) ~= "OggS" then
							if arg:sub(5, 8) ~= "ftyp" then
								if arg:sub(1, 3) ~= "GIF" then
									if arg:sub(1, 4) == "RIFF" and arg:sub(9, 12) == "WEBP" then
										return nil, "webp"
									end
									return nil, "unknown"
								end

								return nil, "gif"
							end

							return "video", "mp4"
						end

						return "video", "ogv"
					end

					return "video", "webm"
				end

				return "image", "jpg"
			end

			return "image", "png"
		end

		fn35 = function(arg)
			local str2 = (arg:match("^https?://([^/%?#]+)") or ""):lower()

			if str2 ~= "pin.it" then
				if not str2:match("^[%w%.]*pinterest%.[%a%.]+$") then
					return nil
				end

				if not arg:find("/pin/", 1, true) then
					return nil, "Open a single pin and copy its link"
				end
			end

			local v10 = fn12(arg, {
				["User-Agent"] = "Mozilla/5.0 (compatible; FantomHub/2.0)",
				["Accept-Language"] = "en-US,en;q=0.9",
			})

			if type(v10) ~= "string" then
				return nil, "Could not open that Pinterest link"
			end
			local str3 = v10:gsub("\\u002F", "/"):gsub("\\/", "/")
			local result = {}
			local match = str3:match("https://v1%.pinimg%.com/videos/[%w/_%-%.]+%.mp4")

			if match then
				result[#result + 1] = match
			end

			local match2 = str3:match("https://i%.pinimg%.com/originals/[%w/_%-%.]+%.gif")

			if match2 then
				result[#result + 1] = match2
			end

			local match3 = str3:match("<meta[^>]-property=[\"']og:image[\"'][^>]-content=[\"']([^\"']+)")

			if not match3 then
				match3 = str3:match("<meta[^>]-content=[\"']([^\"']+)[\"'][^>]-property=[\"']og:image[\"']")

				if not match3 then
					if #result > 0 then
						return result
					end
					return nil, "No picture found in that pin"
				end
			end

			local match4, v11 = match3:gsub("&amp;", "&"):match("^https://([^/]+)(/[^%?#]*)")

			if match4 then
				if match4 ~= "pinimg.com" and not match4:match("%.pinimg%.com$") then
					if #result > 0 then
						return result
					end
					return nil, "Unexpected picture link in that pin"
				end

				local str4 = "https://" .. match4 .. v11
				local str5 = str4:gsub("/%d+x%d*/", "/originals/", 1)
				local str6 = str5:gsub("%.%a+$", ".gif")

				if str6 ~= str5 then
					result[#result + 1] = str6

					if str5 ~= str4 then
						result[#result + 1] = str5
					end
				elseif str5 ~= str4 then
					result[#result + 1] = str5
					result[#result + 1] = str4
					return result
				end

				result[#result + 1] = str4
				return result
			end

			if #result > 0 then
				return result
			end
			return nil, "Unexpected picture link in that pin"
		end

		fn36 = function(arg)
			local str2 = (arg:match("^https?://([^/%?#]+)") or ""):lower()
			local match = arg:match("^https?://[^/%?#]+([^%?#]*)")
			local match78
			local text18 = "https://i.imgur.com/%s.gif"
			local text17 = "https://i.imgur.com/%s.png"
			local text16 = "https://i.imgur.com/%s.jpg"
			local text15 = "Could not read that Imgur link"
			local text14 = "Albums are not supported. Open the GIF and copy its image link"
			local text13 = "tenor.com"
			local text12 = "^/embed/([^/]+)"
			local text11 = "^/stickers/([^/]+)"
			local text10 = "Open the GIF on Giphy and copy its link"
			local text9 = "https://media.giphy.com/media/%s/%s"
			local text8 = "https://media.giphy.com/media/%s/480w.gif"
			local text7 = "https://media.giphy.com/media/%s/200w.gif"
			local text6 = "^/(%w+)%.%a+$"
			local text5 = "^(%w+)$"
			local text4 = "%-(%w+)$"
			local text3 = "^/gifs/([^/]+)"
			local text2 = "^/media/(%w+)/"
			local text = "^/media/v1[^/]*/(%w+)/"
			local match2, match3, fn37, v10, v11, fn38, image, tbl22, match4, match5
			local match79
			local match80
			local match81
			local match82
			local match83
			local match84
			local match85
			local match86
			local match87
			local match88
			local match89
			local match90
			local match91
			local match92
			local match93
			local match94
			local match95
			local match96
			local match97
			local match98
			local match99
			local match100
			local match101
			local match102
			local match103
			local match104
			local match105
			local match106
			local match107
			local match108
			local match109
			local match110
			local fn39
			local v12
			local fn40
			local image4
			local tbl57
			local match111
			local match112

			if match then
				if str2 ~= "giphy.com" then
					if str2:match("%.giphy%.com$") then
						match2 = match:match(text)

						if not match2 then
							match2 = match:match(text2)

							if not match2 then
								match3 = match:match(text3)

								if match3 then
									match79 = match3:match(text4)

									if not match79 then
										match79 = match3:match(text5)

										if not match79 then
											match80 = match:match(text6)

											if match80 then
												return {
													text9:format(match80, tbl2.Gif.GIPHY_FILE),
													text8:format(match80),
													text7:format(match80),
												}
											end

											return nil, text10
										end
									end

									return { text9:format(match79, tbl2.Gif.GIPHY_FILE), text8:format(match79), text7:format(match79) }
								else
									match100 = match:match(text11)

									if match100 then
										match81 = match100:match(text4)

										if not match81 then
											match81 = match100:match(text5)

											if not match81 then
												match81 = match:match(text6)
												if not match81 then
													return nil, text10
												end
											end
										end
									else
										match101 = match:match(text12)

										if not match101 then
											match82 = match:match(text6)

											if match82 then
												return {
													text9:format(match82, tbl2.Gif.GIPHY_FILE),
													text8:format(match82),
													text7:format(match82),
												}
											end

											return nil, text10
										end

										match81 = match101:match(text4)

										if not match81 then
											match81 = match101:match(text5)

											if not match81 then
												match81 = match:match(text6)
												if not match81 then
													return nil, text10
												end
											end
										end
									end
								end

								return { text9:format(match81, tbl2.Gif.GIPHY_FILE), text8:format(match81), text7:format(match81) }
							end
						end

						return { text9:format(match2, tbl2.Gif.GIPHY_FILE), text8:format(match2), text7:format(match2) }
					end

					if str2 ~= "imgur.com" and str2 ~= "i.imgur.com" and str2 ~= "m.imgur.com" then
						if str2 ~= text13 and not str2:match("%.tenor%.com$") then
							return nil
						end

						fn37 = function(arg2)
							local match6, v13 = arg2:match("^https://([^/%?#]+)(/[^%?#]*)")

							if match6 then
								if match6 ~= "c.tenor.com" and not match6:match("^media%d*%.tenor%.com$") then
									return nil
								end
								local result = {}
								local match7, v14 = v13:match("([%w_%-]+)/([^/]+)%.%a+$")

								if match7 and #match7 == 16 and match7:sub(12, 13) == "AA" then
									result[1] = ("https://media1.tenor.com/m/%sAAAAC/%s.gif"):format(match7:sub(1, 11), v14)
								end

								result[#result + 1] = "https://" .. match6 .. v13
								return result
							end

							return nil
						end

						if str2 ~= text13 and str2 ~= "www.tenor.com" then
							v10 = fn37(arg)
							if v10 then
								return v10
							end
							return nil, "Could not read that Tenor link"
						end

						v11 = fn12(arg, { ["User-Agent"] = "Mozilla/5.0 (compatible; FantomHub/2.0)" })
						if type(v11) ~= "string" then
							return nil, "Could not open that Tenor link"
						end

						fn38 = function()
							local match6 = v11:match("<meta[^>]-property=[\"']" .. "og:image[\"'][^>]-content=[\"']([^\"']+)") or v11:match("<meta[^>]-content=[\"']([^\"']+)[\"'][^>]-property=[\"']" .. "og:image[\"']")
							return match6
						end

						image = fn38()
						tbl22 = image and fn37(image) or {}
						match4 = v11:match("https://media%d*%.tenor%.com/m/[%w_%-]+/[^\"'%s]+%.gif")

						if match4 then
							if tbl22[1] then
								tbl22[#tbl22 + 1] = match4
							else
								tbl22[1] = match4
							end
						end

						if #tbl22 == 0 then
							return nil, "No GIF found on that Tenor page"
						end
						return tbl22
					end

					if match:find("^/a/") then
						return nil, text14
					end

					if match:find("^/gallery/") then
						return nil, text14
					end

					if match:find("^/t/") then
						return nil, text14
					end
					match5 = match:match("^/(%w+)%.?%a*$")

					if match5 then
						if #match5 < 5 then
							return nil, text15
						end
						return { text18:format(match5), text17:format(match5), text16:format(match5) }
					end

					return nil, text15
				else
					match83 = match:match(text)

					if not match83 then
						match83 = match:match(text2)

						if not match83 then
							match102 = match:match(text3)

							if match102 then
								match83 = match102:match(text4)

								if not match83 then
									match83 = match102:match(text5)

									if not match83 then
										match84 = match:match(text6)

										if match84 then
											return {
												text9:format(match84, tbl2.Gif.GIPHY_FILE),
												text8:format(match84),
												text7:format(match84),
											}
										end

										return nil, text10
									end
								end
							else
								match103 = match:match(text11)

								if match103 then
									match85 = match103:match(text4)

									if match85 then
										return {
											text9:format(match85, tbl2.Gif.GIPHY_FILE),
											text8:format(match85),
											text7:format(match85),
										}
									end

									match86 = match103:match(text5)

									if match86 then
										return {
											text9:format(match86, tbl2.Gif.GIPHY_FILE),
											text8:format(match86),
											text7:format(match86),
										}
									end

									match87 = match:match(text6)

									if match87 then
										return {
											text9:format(match87, tbl2.Gif.GIPHY_FILE),
											text8:format(match87),
											text7:format(match87),
										}
									end

									return nil, text10
								end

								match104 = match:match(text12)

								if match104 then
									match88 = match104:match(text4)

									if match88 then
										return {
											text9:format(match88, tbl2.Gif.GIPHY_FILE),
											text8:format(match88),
											text7:format(match88),
										}
									end

									match89 = match104:match(text5)

									if match89 then
										return {
											text9:format(match89, tbl2.Gif.GIPHY_FILE),
											text8:format(match89),
											text7:format(match89),
										}
									end

									match90 = match:match(text6)

									if match90 then
										return {
											text9:format(match90, tbl2.Gif.GIPHY_FILE),
											text8:format(match90),
											text7:format(match90),
										}
									end

									return nil, text10
								end

								match83 = match:match(text6)
								if not match83 then
									return nil, text10
								end
							end
						end
					end

					return { text9:format(match83, tbl2.Gif.GIPHY_FILE), text8:format(match83), text7:format(match83) }
				end
			else
				match78 = ""

				if str2 ~= "giphy.com" then
					if str2:match("%.giphy%.com$") then
						match91 = match78:match(text)

						if not match91 then
							match91 = match78:match(text2)

							if not match91 then
								match105 = match78:match(text3)

								if match105 then
									match91 = match105:match(text4)

									if not match91 then
										match91 = match105:match(text5)

										if not match91 then
											match92 = match78:match(text6)

											if match92 then
												return {
													text9:format(match92, tbl2.Gif.GIPHY_FILE),
													text8:format(match92),
													text7:format(match92),
												}
											end

											return nil, text10
										end
									end
								else
									match106 = match78:match(text11)

									if match106 then
										match93 = match106:match(text4)

										if match93 then
											return {
												text9:format(match93, tbl2.Gif.GIPHY_FILE),
												text8:format(match93),
												text7:format(match93),
											}
										end

										match94 = match106:match(text5)

										if match94 then
											return {
												text9:format(match94, tbl2.Gif.GIPHY_FILE),
												text8:format(match94),
												text7:format(match94),
											}
										end

										match95 = match78:match(text6)

										if match95 then
											return {
												text9:format(match95, tbl2.Gif.GIPHY_FILE),
												text8:format(match95),
												text7:format(match95),
											}
										end

										return nil, text10
									end

									match107 = match78:match(text12)

									if match107 then
										match96 = match107:match(text4)

										if match96 then
											return {
												text9:format(match96, tbl2.Gif.GIPHY_FILE),
												text8:format(match96),
												text7:format(match96),
											}
										end

										match97 = match107:match(text5)

										if match97 then
											return {
												text9:format(match97, tbl2.Gif.GIPHY_FILE),
												text8:format(match97),
												text7:format(match97),
											}
										end

										match98 = match78:match(text6)

										if match98 then
											return {
												text9:format(match98, tbl2.Gif.GIPHY_FILE),
												text8:format(match98),
												text7:format(match98),
											}
										end

										return nil, text10
									end

									match91 = match78:match(text6)
									if not match91 then
										return nil, text10
									end
								end
							end
						end

						return { text9:format(match91, tbl2.Gif.GIPHY_FILE), text8:format(match91), text7:format(match91) }
					end

					if str2 ~= "imgur.com" and str2 ~= "i.imgur.com" and str2 ~= "m.imgur.com" then
						if str2 ~= text13 and not str2:match("%.tenor%.com$") then
							return nil
						end

						fn39 = function(arg2)
							local match6, v13 = arg2:match("^https://([^/%?#]+)(/[^%?#]*)")

							if match6 then
								if match6 ~= "c.tenor.com" and not match6:match("^media%d*%.tenor%.com$") then
									return nil
								end
								local result = {}
								local match7, v14 = v13:match("([%w_%-]+)/([^/]+)%.%a+$")

								if match7 and #match7 == 16 and match7:sub(12, 13) == "AA" then
									result[1] = ("https://media1.tenor.com/m/%sAAAAC/%s.gif"):format(match7:sub(1, 11), v14)
								end

								result[#result + 1] = "https://" .. match6 .. v13
								return result
							end

							return nil
						end

						if str2 ~= text13 and str2 ~= "www.tenor.com" then
							v12 = fn39(arg)
							if v12 then
								return v12
							end
							return nil, "Could not read that Tenor link"
						end

						v11 = fn12(arg, { ["User-Agent"] = "Mozilla/5.0 (compatible; FantomHub/2.0)" })
						if type(v11) ~= "string" then
							return nil, "Could not open that Tenor link"
						end

						fn40 = function()
							local match6 = v11:match("<meta[^>]-property=[\"']" .. "og:image[\"'][^>]-content=[\"']([^\"']+)") or v11:match("<meta[^>]-content=[\"']([^\"']+)[\"'][^>]-property=[\"']" .. "og:image[\"']")
							return match6
						end

						image4 = fn40()
						tbl57 = image4 and fn39(image4) or {}
						match111 = v11:match("https://media%d*%.tenor%.com/m/[%w_%-]+/[^\"'%s]+%.gif")

						if match111 then
							if tbl57[1] then
								tbl57[#tbl57 + 1] = match111
							else
								tbl57[1] = match111
							end
						end

						if #tbl57 == 0 then
							return nil, "No GIF found on that Tenor page"
						end
						return tbl57
					end

					if match78:find("^/a/") then
						return nil, text14
					end

					if match78:find("^/gallery/") then
						return nil, text14
					end

					if match78:find("^/t/") then
						return nil, text14
					end
					match112 = match78:match("^/(%w+)%.?%a*$")

					if match112 then
						if #match112 < 5 then
							return nil, text15
						end
						return { text18:format(match112), text17:format(match112), text16:format(match112) }
					end

					return nil, text15
				end

				match99 = match78:match(text)

				if not match99 then
					match99 = match78:match(text2)

					if not match99 then
						match108 = match78:match(text3)

						if match108 then
							match99 = match108:match(text4)

							if not match99 then
								match99 = match108:match(text5)

								if not match99 then
									match99 = match78:match(text6)
									if not match99 then
										return nil, text10
									end
								end
							end
						else
							match109 = match78:match(text11)

							if match109 then
								match99 = match109:match(text4)

								if not match99 then
									match99 = match109:match(text5)

									if not match99 then
										match99 = match78:match(text6)
										if not match99 then
											return nil, text10
										end
									end
								end
							else
								match110 = match78:match(text12)

								if match110 then
									match99 = match110:match(text4)

									if not match99 then
										match99 = match110:match(text5)

										if not match99 then
											match99 = match78:match(text6)
											if not match99 then
												return nil, text10
											end
										end
									end
								else
									match99 = match78:match(text6)
									if not match99 then
										return nil, text10
									end
								end
							end
						end
					end
				end
			end

			return { text9:format(match99, tbl2.Gif.GIPHY_FILE), text8:format(match99), text7:format(match99) }
		end

		text20 = text4

		clean = function(arg)
			local tbl22 = arg or {}

			pcall(function()
				if tbl.listfiles and tbl.delfile then
					for _, v10 in ipairs(tbl.listfiles("")) do
						local match = tostring(v10):match("([^/\\]+)$")

						if match and match:sub(1, 11) == "fantom_gif_" and not tbl22[match] then
							pcall(tbl.delfile, v10)
						end
					end

					return
				end

				if tbl.writefile then
					tbl.writefile("fantom_gif_meta.json", "")
				end
			end)
		end

		tbl2.Gif.Clean = clean

		function tbl2.Gif.Show(arg)
			fn31()
			local gifToken = tbl2.GifToken
			local crop = tbl21[tbl2.Theme.Fit] or Enum.ScaleType.Crop
			local zoom = tbl2.Theme.Zoom

			local Frame9 = fn2("Frame", {
				Name = "Fondo",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.fromScale(zoom, zoom),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = -2,
				Parent = instance2,
			})

			Frame9:SetAttribute("Gif", true)
			local tbl22 = {}

			for i, asset in ipairs(arg.assets) do
				tbl22[i] = fn2("ImageLabel", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Image = asset,
					ImageRectOffset = Vector2.new(0, 0),
					ImageRectSize = Vector2.new(arg.cw, arg.ch),
					ScaleType = crop,
					ResampleMode = Enum.ResamplerMode.Default,
					Visible = i == 1,
					ZIndex = -2,
					Parent = Frame9,
				})
			end

			local tbl23 = {}

			for i, asset in ipairs(arg.assets) do
				tbl23[i] = fn2("ImageLabel", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Image = asset,
					ImageRectOffset = Vector2.new(0, 0),
					ImageRectSize = Vector2.new(arg.cw, arg.ch),
					ScaleType = crop,
					ResampleMode = Enum.ResamplerMode.Default,
					ImageTransparency = 1,
					Visible = false,
					ZIndex = -2,
					Parent = Frame9,
				})
			end

			local Frame10 = fn2("Frame", {
				Name = "FondoSombra",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 1 - tbl2.Theme.Dark,
				BorderSizePixel = 0,
				ZIndex = -1,
				Parent = instance2,
			})

			fn3(Frame10, 16)
			tbl20 = { Frame9, Frame10 }
			fn32()
			fn30(true)
			local tbl24 = {}
			local index = 0

			for i, count in ipairs(arg.counts) do
				for i2 = 1, count do
					index += 1

					tbl24[index] = {
						sheet = i,
						off = Vector2.new((i2 - 1) % arg.cols * arg.cw, math.floor((i2 - 1) / arg.cols) * arg.ch),
						delay = tonumber(arg.delays[index]) or 0.1,
					}
				end
			end

			local function fn37()
				local now2 = os.clock()
				local index2 = 1
				local n9 = 0
				local index3 = 1
				local index4 = 1
				local n10 = 0
				local v10
				local now4 = now2

				while flag and tbl2.GifToken == gifToken and Frame9.Parent do
					RunService.Heartbeat:Wait()

					if index > 1 and ScreenGui.Enabled and instance2.Visible then
						local now3 = os.clock()

						if now3 - now2 > 0.5 then
							now4 = now3
						end

						local n11 = math.max(tbl24[index2].delay, 0.02)

						while n11 <= now3 - now4 do
							now4 += n11
							index2 = index2 % index + 1
							n11 = math.max(tbl24[index2].delay, 0.02)
						end

						if index2 ~= n9 then
							local v11 = tbl24[index2]

							if v11.sheet ~= index3 then
								tbl22[index3].Visible = false
								tbl22[v11.sheet].Visible = true
								index3 = v11.sheet
							end

							tbl22[index3].ImageRectOffset = v11.off

							if tbl2.Gif.SMOOTH then
								local v12 = tbl24[index2 % index + 1]

								if v12.sheet ~= index4 then
									tbl23[index4].Visible = false
									index4 = v12.sheet
								end

								tbl23[index4].ImageRectOffset = v12.off
							end

							n10 = 0
							n9 = index2
						end

						if tbl2.Gif.SMOOTH and n11 > 0.07 then
							if now3 - n10 >= 1 / tbl2.Gif.BLEND_HZ or tbl23[index4] ~= v10 then
								v10 = tbl23[index4]
								v10.ImageTransparency = 1 - math.clamp((now3 - now4) / n11, 0, 1)
								n10 = now3
							end

							tbl23[index4].Visible = true
							now2 = now3
						elseif tbl23[index4].Visible then
							tbl23[index4].Visible = false
							now2 = now3
						else
							now2 = now3
						end
					else
						task.wait(0.25)
					end
				end
			end

			task.spawn(fn37)
		end

		function tbl2.Gif.FromCache(url2)
			if tbl.isfile then
				if tbl.readfile then
					if tbl.getcustomasset then
						local function fn37()
							if tbl.isfile("fantom_gif_meta.json") then
								return HttpService:JSONDecode(tbl.readfile("fantom_gif_meta.json"))
							end
						end

						local ok, result = pcall(fn37)

						if ok then
							if type(result) ~= "table" then
								return false
							end

							if result.v ~= 3 then
								return false
							end

							if result.url ~= url2 then
								return false
							end

							if result.quality ~= tbl2.Gif.Quality then
								return false
							end

							if type(result.sheets) ~= "table" then
								return false
							end

							if #result.sheets ~= 0 then
								local assets = {}

								for i, sheet in ipairs(result.sheets) do
									local function fn38()
										if tbl.isfile(sheet) then
											return tbl.getcustomasset(sheet)
										end
									end

									local ok2, result2 = pcall(fn38)

									if ok2 then
										if result2 then
											assets[i] = result2
											continue
										end
										return false
									end

									return false
								end

								tbl2.Gif.Show({
									assets = assets,
									counts = result.counts,
									delays = result.delays,
									cw = result.cw,
									ch = result.ch,
									cols = result.cols,
								})

								return true
							end

							return false
						end

						return false
					end

					return false
				end

				return false
			end

			return false
		end

		load = function(arg, url2, arg2)
			if tbl2.Gif.MAX_BYTES < #arg then
				return false, "That GIF is too big (max 10 MB)"
			end

			if not arg2 then
				fn15("Converting HD GIF, you can keep playing...")
			end

			local v10, v11 = tbl2.Gif.convert(arg)

			if flag then
				if v10 then
					local str2 = tostring(os.time()) .. math.random(100, 999)
					local sheets = {}
					local assets = {}
					local tbl24 = { [text20] = true }

					for i, sheet in ipairs(v10.sheets) do
						local sheet2 = ("fantom_gif_%s_%d.png"):format(str2, i)

						local function fn37()
							tbl.writefile(sheet2, sheet)
							return tbl.getcustomasset(sheet2)
						end

						local ok, result = pcall(fn37)

						if ok then
							if result then
								sheets[i] = sheet2
								assets[i] = result
								tbl24[sheet2] = true
								RunService.Heartbeat:Wait()
								continue
							end

							return false, "Could not load the converted GIF"
						end

						return false, "Could not load the converted GIF"
					end

					pcall(tbl.writefile, "fantom_gif_meta.json", HttpService:JSONEncode({
						v = 3,
						quality = tbl2.Gif.Quality,
						url = url2,
						sheets = sheets,
						counts = v10.counts,
						delays = v10.delays,
						cw = v10.cw,
						ch = v10.ch,
						cols = v10.cols,
					}))

					tbl2.Gif.Clean(tbl24)

					tbl2.Gif.Show({
						assets = assets,
						counts = v10.counts,
						delays = v10.delays,
						cw = v10.cw,
						ch = v10.ch,
						cols = v10.cols,
					})

					return true
				end

				return false, v11
			end

			return false, "Closed"
		end

		tbl2.Gif.Load = load

		saveTheme = function()
			if tbl.writefile then
				pcall(
					tbl.writefile,
					"fantom_tema.txt",
					tbl2.Theme.Url .. "\n" .. string.format(
						"%.2f",
						tbl2.Theme.Dark
					) .. "\n0\n" .. (tbl2.Theme.RandomScare and "1" or "0") .. "\n" .. string.format("%.2f", tbl2.Theme.Zoom) .. "\n" .. tbl2.Theme.Fit .. "\n" .. (tbl2.FX and "1" or "0") .. "\n" .. tostring(tbl2.Theme.Rotation or 0) .. "\n" .. tostring(tbl2.Gif.Quality or "Ultra") .. "\n" .. (tbl2.Gif.SMOOTH and "1" or "0")
				)
			end
		end

		tbl2.SaveTheme = saveTheme

		function tbl2.ApplyTheme(arg, arg2)
			local url2 = tostring(arg or ""):gsub("^%s+", ""):gsub("%s+$", "")
			local text5 = "Could not load the file"
			local text4 = "%s_%d_%d.%s"
			local text3 = "fantom_tema_cache"
			local text2 = "Could not download that link"
			local text = "string"

			if url2 ~= "" then
				if tbl.writefile then
					if tbl.getcustomasset then
						if url2:match("^https?://") then
							if tbl2.Gif.FromCache(url2) then
								tbl2.Theme.Url = url2
								saveTheme()
								return true
							end

							local v23
							local v10, v11 = fn36(url2)
							local v12
							if v11 then
								return false, v11
							end
							local flag7
							local v24, v25, v13, v14, v15, str2, fn37, ok, result, fn38
							local v26
							local v27
							local v16
							local v17
							local v18
							local fn39
							local fn40
							local ok12
							local ok13
							local result9
							local result10
							local fn41
							local fn42

							if v10 then
								v24 = nil
								v25 = nil

								for _, v19 in ipairs(v10) do
									v13 = fn12(v19)

									if type(v13) == text then
										if #v13 >= 16 then
											v14, v15 = fn34(v13)
											v24 = v14
											v25 = v15

											if v14 or v15 == "gif" then
												v23 = v13
												break
											else
												v24 = nil
												v25 = nil
											end
										else
											v24 = nil
											v25 = nil
										end
									else
										v24 = nil
										v25 = nil
									end
								end

								if not v23 then
									return false, text2
								end

								if v24 then
									str2 = string.format(text4, text3, os.time(), math.random(1000, 9999), v25)

									fn37 = function()
										tbl.writefile(str2, v23)
										return tbl.getcustomasset(str2)
									end

									ok, result = pcall(fn37)

									if ok then
										if result then
											fn33(v24, result)

											fn38 = function()
												if tbl.listfiles and tbl.delfile then
													for _, v19 in ipairs(tbl.listfiles("")) do
														local match = tostring(v19):match("([^/\\]+)$")

														if match and match:sub(1, #text19) == text19 and match ~= str2 then
															pcall(tbl.delfile, v19)
														end
													end
												end
											end

											pcall(fn38)
											tbl2.Gif.Clean({})
											tbl2.Theme.Url = url2
											saveTheme()
											return true
										end

										return false, text5
									end

									return false, text5
								end
							else
								local v19
								v12, v19 = fn35(url2)
								if v19 then
									return false, v19
								end
								flag7 = v12 ~= nil

								if v12 then
									v26 = nil
									v25 = nil

									for _, v20 in ipairs(v12) do
										v16 = fn12(v20)

										if type(v16) == text then
											if #v16 >= 16 then
												v17, v18 = fn34(v16)
												v26 = v17
												v25 = v18

												if v17 or v18 == "gif" then
													v23 = v16
													break
												else
													v26 = nil
													v25 = nil
												end
											else
												v26 = nil
												v25 = nil
											end
										else
											v26 = nil
											v25 = nil
										end
									end

									if not v23 then
										if flag7 then
											return false, "Could not get that pin's picture. Copy the image address instead"
										end
										return false, text2
									end

									if v26 then
										str2 = string.format(text4, text3, os.time(), math.random(1000, 9999), v25)

										fn39 = function()
											tbl.writefile(str2, v23)
											return tbl.getcustomasset(str2)
										end

										ok12, result9 = pcall(fn39)

										if ok12 then
											if result9 then
												fn33(v26, result9)

												fn41 = function()
													if tbl.listfiles and tbl.delfile then
														for _, v20 in ipairs(tbl.listfiles("")) do
															local match = tostring(v20):match("([^/\\]+)$")

															if match and match:sub(1, #text19) == text19 and match ~= str2 then
																pcall(tbl.delfile, v20)
															end
														end
													end
												end

												pcall(fn41)
												tbl2.Gif.Clean({})
												tbl2.Theme.Url = url2
												saveTheme()
												return true
											end

											return false, text5
										end

										return false, text5
									end
								else
									v23 = fn12(url2)
									if type(v23) ~= text then
										return false, text2
									end

									if #v23 < 16 then
										return false, text2
									end
									local v20, v21 = fn34(v23)
									v27 = v20
									v25 = v21

									if v20 then
										str2 = string.format(text4, text3, os.time(), math.random(1000, 9999), v25)

										fn40 = function()
											tbl.writefile(str2, v23)
											return tbl.getcustomasset(str2)
										end

										ok13, result10 = pcall(fn40)

										if ok13 then
											if result10 then
												fn33(v27, result10)

												fn42 = function()
													if tbl.listfiles and tbl.delfile then
														for _, v22 in ipairs(tbl.listfiles("")) do
															local match = tostring(v22):match("([^/\\]+)$")

															if match and match:sub(1, #text19) == text19 and match ~= str2 then
																pcall(tbl.delfile, v22)
															end
														end
													end
												end

												pcall(fn42)
												tbl2.Gif.Clean({})
												tbl2.Theme.Url = url2
												saveTheme()
												return true
											end

											return false, text5
										end

										return false, text5
									end
								end
							end

							if v25 ~= "gif" then
								if v25 ~= "webp" then
									return false, "That link is not an image, GIF, webm or mp4"
								end
								return false, ".webp is not supported. Use png, jpg or gif"
							end

							local v19, v20 = tbl2.Gif.Load(v23, url2, arg2)

							if v19 then
								tbl2.Theme.Url = url2
								saveTheme()
								return true
							end

							return false, v20
						end

						return false, "The link must start with http"
					end

					return false, "This executor can't load custom files"
				end

				return false, "This executor can't load custom files"
			end

			return false, "Paste a link first"
		end

		function tbl2.ResetTheme()
			fn31()
			tbl2.Gif.Clean({})
			tbl2.Theme.Url = ""
			saveTheme()
		end

		function tbl2.SetThemeLook(arg, fit)
			if arg then
				tbl2.Theme.Zoom = math.clamp(arg, 0.5, 3)

				if fit and tbl21[fit] then
					tbl2.Theme.Fit = fit
				end
			elseif fit then
				if tbl21[fit] then
					tbl2.Theme.Fit = fit
				end
			end

			fn32()
			saveTheme()
		end

		function tbl2.SetThemeRotation(arg)
			local rotation = (math.floor((tonumber(arg) or 0) + 0.5) % 360 + 360) % 360
			tbl2.Theme.Rotation = rotation
			fn32()
			saveTheme()
			return rotation
		end

		function tbl2.SetThemeDark(arg)
			tbl2.Theme.Dark = math.clamp(arg, 0, 0.9)

			if tbl20[2] then
				tbl20[2].BackgroundTransparency = 1 - tbl2.Theme.Dark
			end

			saveTheme()
		end

		url = ""

		pcall(function()
			local text = "fantom_tema.txt"
			if not (tbl.isfile and tbl.readfile and tbl.isfile(text)) then
				return
			end

			local tbl22 = {}

			for match in (tostring(tbl.readfile(text)) .. "\n"):gmatch("([^\n\r]*)\r?\n") do
				tbl22[#tbl22 + 1] = match
			end

			url = tbl22[1] or ""
			tbl2.Theme.Url = url
			local num = tonumber(tbl22[2])

			if num then
				tbl2.Theme.Dark = math.clamp(num, 0, 0.9)
			end

			if tbl22[4] == "1" then
				tbl2.Theme.RandomScare = true
			end

			local num2 = tonumber(tbl22[5])

			if num2 then
				tbl2.Theme.Zoom = math.clamp(num2, 0.5, 3)
			end

			if tbl22[6] and tbl21[tbl22[6]] then
				tbl2.Theme.Fit = tbl22[6]
			end

			if tbl22[7] == "0" then
				tbl2.FX = false
			end

			local num3 = tonumber(tbl22[8])

			if num3 then
				tbl2.Theme.Rotation = (math.floor(num3 + 0.5) % 360 + 360) % 360
			end

			if tbl22[9] and tbl10[tbl22[9]] then
				tbl2.Gif.Quality = tbl22[9]
				tbl2.Gif.CELL_W = tbl10[tbl22[9]]
			end

			if tbl22[10] == "1" then
				tbl2.Gif.SMOOTH = true
			end
		end)

		task.spawn(function()
			pcall(function()
				if url ~= "" then
					tbl2.ApplyTheme(url, true)
					return
				end

				if tbl.isfile and tbl.getcustomasset and tbl.isfile("fantom_fondo.webm") then
					fn33("video", tbl.getcustomasset("fantom_fondo.webm"))
				end
			end)
		end)

		tbl9 = {
			{ "Info", "info" },
			{ text5, target },
			{ movement, "wind" },
			{ macros, "zap" },
			{ visuals, "map" },
			{ settings2, settings },
		}

		n4 = 0
		n3 = 56
		n5 = 28
		tbl11 = {}

		Frame8 = fn2("Frame", {
			Size = UDim2.new(0, 160, 0, 44),
			Position = UDim2.new(0, 0, 0, 28),
			BackgroundColor3 = tbl4.Active,
			BackgroundTransparency = 0.3,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = Frame7,
		})

		fn3(Frame8, 11)
		fn4(Frame8, tbl4.Stroke, 1, 0.35)

		fn3(fn2("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 4, 0.5, 0),
			Size = UDim2.new(0, 3, 0, 26),
			BackgroundColor3 = tbl4.Accent,
			BorderSizePixel = 0,
			ZIndex = 4,
			Parent = Frame8,
		}), 2)

		fn16 = function(arg, arg2)
			v30 = arg

			for k, v10 in pairs(tbl11) do
				v10.Visible = k == arg
			end

			if not arg2 and tbl11[arg] then
				local v10 = tbl11[arg]
				v10.Position = UDim2.new(0, 0, 0, 14)
				fn5(v10, 0.3, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint)
			end

			local v10 = n5 + (tbl19[arg] - 1) * n3

			if arg2 then
				Frame8.Position = UDim2.fromOffset(0, v10)
			else
				fn5(Frame8, 0.3, { Position = UDim2.fromOffset(0, v10) }, Enum.EasingStyle.Quint)
			end

			local color

			if flag4 then
				color = Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261)
			else
				color = tbl4.Sub
			end

			for k, v11 in pairs(tbl12) do
				local flag7 = k == arg
				v11.Icon.SetColor(flag7 and tbl4.Text or color)
				fn5(v11.Label, 0.15, { TextColor3 = flag7 and tbl4.Text or color })
				fn5(v11.Button, 0.12, { BackgroundTransparency = 1 })
			end
		end

		v7, v8, v9 = ipairs(tbl9)
		R_1 = geniter(v7, v8, v9)
	end

	while true do
		local packed = table.pack(R_1())

		if packed[1] then
			local v10 = packed[2]
			local v11 = packed[3]
			local text = v11[1]
			local v12 = v11[2]
			tbl19[text] = v10

			local TextButton = fn2("TextButton", {
				Position = UDim2.fromOffset(0, n5 + (v10 - 1) * n3),
				Size = UDim2.new(0, 160, 0, 44),
				BackgroundColor3 = tbl4.Active,
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 4,
				Parent = Frame7,
			})

			fn3(TextButton, 11)
			local icon = fn10(TextButton, v12, 20, tbl4.Sub)
			icon.Instance.AnchorPoint = Vector2.new(0, 0.5)
			icon.Instance.Position = UDim2.new(0, 14, 0.5, 0)
			icon.Instance.ZIndex = 5
			local v13, v14, v15 = ipairs(icon.Instance:GetDescendants())
			R_2 = geniter(v13, v14, v15)

			while true do
				local packed2 = table.pack(R_2())

				if packed2[1] then
					local guiObject = packed2[3]

					if guiObject:IsA("GuiObject") then
						guiObject.ZIndex = 5
					end
				else
					break
				end
			end

			tbl12[text] = {
				Button = TextButton,
				Icon = icon,
				Label = fn8(TextButton, {
					Position = UDim2.new(0, 44, 0, 0),
					Size = UDim2.new(1, -50, 1, 0),
					Text = text,
					Font = Enum.Font.GothamBold,
					TextSize = 14,
					TextColor3 = tbl4.Sub,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 5,
				}),
			}

			fn(TextButton.MouseEnter, function()
				if v30 ~= text then
					fn5(TextButton, 0.12, { BackgroundTransparency = 0.65 })
					icon.SetColor(tbl4.Text)
				end
			end)

			fn(TextButton.MouseLeave, function()
				if v30 == text then
					return
				end

				fn5(TextButton, 0.12, { BackgroundTransparency = 1 })
				local setColor = icon.SetColor
				local color

				if flag4 then
					color = Color3.new(0.87843137979507446, 0.80784314870834351, 0.82352942228317261)
				else
					color = tbl4.Sub
				end

				setColor(color)
			end)

			fn(TextButton.MouseButton1Click, function()
				fn16(text)
			end)

			if text ~= "Info" and text ~= macros and text ~= text5 and text ~= movement and text ~= visuals and text ~= settings2 then
				local Frame9 = fn2("Frame", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					Visible = false,
					Parent = Frame2,
				})

				fn8(Frame9, {
					Size = UDim2.new(1, 0, 1, 0),
					Text = text .. " is coming soon",
					TextColor3 = tbl4.Dim,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Center,
				})

				tbl11[text] = Frame9
			end
		else
			break
		end
	end

	ScrollingFrame = fn2("ScrollingFrame", {
		Name = "Info",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Color3.new(0.32156863808631897, 0.28235295414924622, 0.29803922772407532),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Parent = Frame2,
	})

	tbl11.Info = ScrollingFrame

	fn2(uIPadding, {
		PaddingTop = UDim.new(0, 12),
		PaddingBottom = UDim.new(0, 12),
		PaddingLeft = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 12),
		Parent = ScrollingFrame,
	})

	uIListLayout = "UIListLayout"

	fn2(
		uIListLayout,
		{ Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = ScrollingFrame }
	)

	tbl13 = {}

	parent4 = fn2(canvasGroup, {
		Size = UDim2.new(1, 0, 0, 92),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		GroupTransparency = 0,
		LayoutOrder = 1,
		Parent = ScrollingFrame,
	})

	tbl13[#tbl13 + 1] = parent4
	fn3(parent4, 12)
	fn4(parent4, Color3.new(0.28235295414924622, 0.11764705926179886, 0.12941177189350128), 1)

	local Frame9 = fn2("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = parent4,
	})

	fn3(Frame9, 12)

	fn2(uIGradient, {
		Color = ColorSequence.new(
			Color3.new(0.38431373238563538, 0.10588235408067703, 0.12156862765550613),
			Color3.new(0.094117648899555206, 0.054901961237192154, 0.058823529630899429)
		),
		Rotation = 20,
		Parent = Frame9,
	})
end

local Frame3 = fn2("Frame", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundColor3 = Color3.new(1, 0.43137255311012268, 0.45098039507865906),
	BorderSizePixel = 0,
	Parent = parent4,
})

fn3(Frame3, 12)

local v3 = fn2(uIGradient, {
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5, 0.9),
		NumberSequenceKeypoint.new(1, 1),
	}),
	Rotation = 20,
	Offset = Vector2.new(-1, 0),
	Parent = Frame3,
})

task.spawn(function()
	while flag do
		if tbl2.Live() and ScrollingFrame.Visible then
			v3.Offset = Vector2.new(-1, 0)
			fn5(v3, 2.6, { Offset = Vector2.new(1, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		end

		task.wait(6)
	end
end)

local ImageLabel = fn2("ImageLabel", {
	Position = UDim2.new(0, 4, 0, 0),
	Size = UDim2.new(0, 100, 0, 100),
	BackgroundTransparency = 1,
	Image = "",
	ImageTransparency = 1,
	ResampleMode = Enum.ResamplerMode.Default,
	Parent = parent4,
})

task.spawn(function()
	local ok, Image = pcall(
		Players.GetUserThumbnailAsync,
		Players,
		localPlayer.UserId,
		Enum.ThumbnailType.AvatarBust,
		Enum.ThumbnailSize.Size150x150
	)

	if ok and flag then
		ImageLabel.Image = Image
		fn5(ImageLabel, 0.4, { ImageTransparency = 0 })
	end
end)

local function fn19()
	local num = tonumber(os.date("%H"))

	if num then
		if num >= 5 and num < 12 then
			return "Good morning"
		end
	else
		num = 0
	end

	if num >= 12 then
		if num < 18 then
			return "Good afternoon"
		end

		if num >= 18 and num < 22 then
			return "Good evening"
		end
	end

	return "Good night"
end

fn8(parent4, {
	Position = UDim2.new(0, 112, 0, 26),
	Size = UDim2.new(0, 240, 0, 20),
	Text = ("%s, %s"):format(fn19(), localPlayer.DisplayName),
	Font = Enum.Font.GothamBold,
	TextSize = 15,
})

fn8(parent4, {
	Position = UDim2.new(0, 112, 0, 47),
	Size = UDim2.new(0, 260, 0, 14),
	Text = ("@%s · %s %s · %s"):format(localPlayer.Name, tbl2.Name, tbl2.Version, tbl2.Mode),
	TextSize = 10,
	TextColor3 = Color3.new(0.7607843279838562, 0.68235296010971069, 0.69019609689712524),
})

local Frame4 = fn2("Frame", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -12, 0, 10),
	Size = UDim2.new(0, 76, 0, 22),
	BackgroundColor3 = Color3.new(0.078431375324726105, 0.039215687662363052, 0.043137256056070328),
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Parent = parent4,
})

fn3(Frame4, 11)
local v4 = fn9(Frame4, 12, 8, 6, tbl4.Accent)

local v5 = fn8(Frame4, {
	Position = UDim2.new(0, 26, 0, 0),
	Size = UDim2.new(1, -30, 1, 0),
	Text = "...",
	Font = Enum.Font.GothamBold,
	TextSize = 11,
})

local function fn20(text, BackgroundColor3)
	v5.Text = text
	v4.BackgroundColor3 = BackgroundColor3

	local ok, result = pcall(
		TextService.GetTextSize,
		TextService,
		text,
		11,
		Enum.Font.GothamBold,
		Vector2.new(220, 20)
	)

	fn5(
		Frame4,
		0.25,
		{ Size = UDim2.fromOffset((ok and result.X or 40) + 42, 22) },
		Enum.EasingStyle.Quint
	)
end

tbl7[#tbl7 + 1] = TweenService:Create(
	v4,
	TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
	{ BackgroundTransparency = 0.7 }
)

tbl7[#tbl7]:Play()

local v6 = fn8(parent4, {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -16, 0, 36),
	Size = UDim2.new(0, 100, 0, 22),
	Text = "00:00",
	Font = Enum.Font.GothamBold,
	TextSize = 17,
	TextXAlignment = Enum.TextXAlignment.Right,
})

local now = os.time()

task.spawn(function()
	while flag do
		local n6 = os.time() - now
		local n7 = math.floor(n6 / 3600)
		local n8 = math.floor(n6 / 60) % 60
		local n9 = n6 % 60
		v6.Text = n7 > 0 and ("%d:%02d:%02d"):format(n7, n8, n9) or ("%02d:%02d"):format(n8, n9)
		task.wait(1)
	end
end)

local Frame5 = fn2("Frame", {
	Position = UDim2.new(0, 112, 0, 62),
	Size = UDim2.new(0, 330, 0, 26),
	BackgroundTransparency = 1,
	Parent = parent4,
})

local tbl14 = {
	{ 0, 0 },
	{ 30, 0 },
	{ 36, -3 },
	{ 42, 0 },
	{ 52, 0 },
	{ 58, 5 },
	{ 66, -11 },
	{ 74, 8 },
	{ 80, 0 },
	{ 92, 0 },
	{ 99, -4 },
	{ 108, 0 },
	{ 110, 0 },
}

local tbl15 = {}

for i = 0, 2 do
	local v7, v8, v9 = ipairs(tbl14)
	R_2 = geniter(v7, v8, v9)

	while true do
		local packed = table.pack(R_2())

		if packed[1] then
			local v10 = packed[3]
			tbl15[#tbl15 + 1] = { i * 110 + v10[1], 13 + v10[2] }
		else
			break
		end
	end
end

local tbl16 = {}

for i = 1, #tbl15 - 1 do
	local v7 = tbl15[i]
	local v8 = tbl15[i + 1]
	local v9 = v8[1] - v7[1]
	local v10 = v8[2] - v7[2]
	local v11 = math.sqrt(v9 * v9 + v10 * v10)

	if v11 > 0 then
		tbl16[#tbl16 + 1] = {
			frame = fn2("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset((v7[1] + v8[1]) / 2, (v7[2] + v8[2]) / 2),
				Size = UDim2.fromOffset(v11 + 1, 1.5),
				Rotation = math.deg(math.atan2(v10, v9)),
				BackgroundColor3 = tbl4.Accent,
				BackgroundTransparency = 0.5,
				BorderSizePixel = 0,
				Parent = Frame5,
			}),
			x = (v7[1] + v8[1]) / 2,
		}
	end
end

local n6 = 0

fn(RunService.Heartbeat, function(arg)
	if not (tbl2.Live() and ScrollingFrame.Visible) then
		return
	end

	n6 += arg
	if n6 < 0.05 then
		return
	end
	n6 = 0
	local n7 = 430
	local n8 = os.clock() * 90 % n7 - 50

	for _, v7 in ipairs(tbl16) do
		v7.frame.BackgroundTransparency = 0.1 + 0.72 * math.clamp(math.abs(v7.x - n8) / 70, 0, 1)
	end
end)

local Frame6 = fn2("Frame", {
	Size = UDim2.new(1, 0, 0, 98),
	BackgroundColor3 = tbl4.Card,
	BorderSizePixel = 0,
	LayoutOrder = 2,
	Parent = ScrollingFrame,
})

tbl13[#tbl13 + 1] = Frame6
fn3(Frame6, 12)
fn4(Frame6, tbl4.Stroke, 1)

fn3(fn2("ImageLabel", {
	Position = UDim2.new(0, 12, 0, 21),
	Size = UDim2.new(0, 56, 0, 56),
	BackgroundColor3 = tbl4.Btn,
	BorderSizePixel = 0,
	Image = ("rbxthumb://type=GameIcon&id=%d&w=150&h=150"):format(game.GameId),
	ResampleMode = Enum.ResamplerMode.Default,
	Parent = Frame6,
}), 10)

local Frame7 = fn2("Frame", {
	Position = UDim2.new(0, 80, 0, 0),
	Size = UDim2.new(0, 166, 0, 98),
	BackgroundTransparency = 1,
	Parent = Frame6,
})

fn2(uIListLayout, {
	Padding = UDim.new(0, 3),
	SortOrder = Enum.SortOrder.LayoutOrder,
	VerticalAlignment = Enum.VerticalAlignment.Center,
	Parent = Frame7,
})

local v7 = fn8(Frame7, {
	Size = UDim2.new(0, 125, 0, 0),
	AutomaticSize = Enum.AutomaticSize.Y,
	Text = "Loading...",
	Font = Enum.Font.GothamBold,
	TextSize = 12,
	TextWrapped = true,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextTruncate = Enum.TextTruncate.AtEnd,
	LayoutOrder = 1,
})

fn2("UISizeConstraint", { MaxSize = Vector2.new(125, 30), Parent = v7 })

local v8 = fn8(Frame7, {
	Size = UDim2.new(0, 166, 0, 13),
	Text = "",
	TextSize = 10,
	TextColor3 = tbl4.Sub,
	TextTruncate = Enum.TextTruncate.AtEnd,
	LayoutOrder = 2,
})

local v9 = fn8(Frame7, {
	Size = UDim2.new(0, 166, 0, 13),
	Text = "",
	Font = Enum.Font.GothamBold,
	TextSize = 10,
	TextColor3 = tbl4.Accent,
	LayoutOrder = 3,
})

local v10 = fn8(
	Frame7,
	{ Size = UDim2.new(0, 166, 0, 12), Text = "", TextSize = 9, TextColor3 = tbl4.Dim, LayoutOrder = 4 }
)

task.spawn(function()
	local ok, result = pcall(MarketplaceService.GetProductInfo, MarketplaceService, game.PlaceId)

	if flag then
		if ok and type(result) == "table" then
			v7.Text = result.Name or "Unknown game"
			v8.Text = "by " .. tostring(result.Creator and result.Creator.Name or "Unknown")
			return
		end

		v7.Text = game.Name ~= "" and game.Name or "Unknown game"
		v8.Text = ""
	end
end)

local function fn21(jobId)
	if jobId ~= "" then
		if #jobId <= 12 then
			return "Job " .. jobId
		end
		local str = jobId:sub(1, 6) .. ".." .. jobId:sub(-4)
		return "Job " .. str
	end

	return "Job n/a"
end


local function fn22()
	v9.Text = ("%d/%d players"):format(#Players:GetPlayers(), Players.MaxPlayers)
	v10.Text = fn21(game.JobId)
end

fn22()

local Frame8 = fn2("Frame", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -12, 0.5, 0),
	Size = UDim2.new(0, 180, 0, 80),
	BackgroundTransparency = 1,
	Parent = Frame6,
})

local function fn23(arg, arg2, arg3, arg4)
	local TextButton = fn2("TextButton", {
		Position = UDim2.fromOffset(arg3 * 94, arg4 * 44),
		Size = UDim2.new(0, 86, 0, 36),
		BackgroundColor3 = tbl4.Btn,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = "",
		Parent = Frame8,
	})

	fn3(TextButton, 10)
	fn4(TextButton, tbl4.Stroke, 1)
	local UIScale = fn2("UIScale", { Parent = TextButton })
	local v11 = fn10(TextButton, arg2, 15, tbl4.Sub)
	v11.Instance.Position = UDim2.new(0, 12, 0, 10)

	local Label = fn8(TextButton, {
		Position = UDim2.new(0, 30, 0, 0),
		Size = UDim2.new(1, -34, 1, 0),
		Text = arg,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = Color3.new(0.88235294818878174, 0.88235294818878174, 0.90196079015731812),
		TextXAlignment = Enum.TextXAlignment.Center,
	})

	local function fn24()
		fn5(TextButton, 0.12, { BackgroundColor3 = tbl4.BtnHover })
		v11.SetColor(tbl4.Text)
	end

	fn(TextButton.MouseEnter, fn24)

	local function fn25()
		fn5(TextButton, 0.12, { BackgroundColor3 = tbl4.Btn })
		fn5(UIScale, 0.1, { Scale = 1 })
		v11.SetColor(tbl4.Sub)
	end

	fn(TextButton.MouseLeave, fn25)

	local function fn26()
		fn5(UIScale, 0.08, { Scale = 0.95 })
	end

	fn(TextButton.MouseButton1Down, fn26)

	local function fn27()
		fn5(UIScale, 0.15, { Scale = 1 }, Enum.EasingStyle.Back)
	end

	fn(TextButton.MouseButton1Up, fn27)
	return { Button = TextButton, Label = Label, Default = arg }
end

local flag4 = false

local function fn24(arg, arg2)
	if flag4 then
		return
	end
	flag4 = true
	arg.Label.Text = "..."

	task.spawn(function()
		local ok, result = pcall(arg2)

		if not ok then
			fn15("Failed: " .. tostring(result):sub(1, 40))
		end

		if flag then
			arg.Label.Text = arg.Default
		end

		flag4 = false
	end)
end

local function fn25(arg)
	local ok, result = pcall(
		TeleportService.TeleportToPlaceInstance,
		TeleportService,
		game.PlaceId,
		arg,
		localPlayer
	)

	if not ok then
		error(result)
	end

	return
end

local Rejoin = fn23("Rejoin", "rotate-cw", 0, 0)
local Hop = fn23("Hop", "shuffle", 1, 0)
local Lowest = fn23("Lowest", "lowest", 0, 1)
local jobId = fn23("Job ID", "copy", 1, 1)

fn(Rejoin.Button.MouseButton1Click, function()
	fn24(Rejoin, function()
		fn15("Rejoining...")
		if #Players:GetPlayers() <= 1 or game.JobId == "" then
			TeleportService:Teleport(game.PlaceId, localPlayer)
			return
		end
		fn25(game.JobId)
	end)
end)

fn(Hop.Button.MouseButton1Click, function()
	fn24(Hop, function()
		fn15("Searching for a server...")
		local v11 = fn14(fn13("Desc", 2))

		if #v11 ~= 0 then
			local v12 = v11[math.random(1, #v11)]
			fn15(("Hopping (%d/%d)"):format(v12.playing, v12.maxPlayers))
			fn25(v12.id)
			return
		end

		fn15("No other server found")
	end)
end)

fn(Lowest.Button.MouseButton1Click, function()
	fn24(Lowest, function()
		fn15("Finding the emptiest server...")
		local v11 = fn14(fn13("Asc", 1))

		if #v11 ~= 0 then
			table.sort(v11, function(arg, arg2)
				return arg.playing < arg2.playing
			end)

			fn15(("Joining (%d/%d)"):format(v11[1].playing, v11[1].maxPlayers))
			fn25(v11[1].id)
			return
		end

		fn15("No other server found")
	end)
end)

fn(jobId.Button.MouseButton1Click, function()
	if game.JobId ~= "" then
		local setclipboard = tbl.setclipboard or tbl.toclipboard
		if type(setclipboard) ~= "function" then
			fn15("Clipboard not supported here")
			return
		end

		if pcall(setclipboard, game.JobId) then
			jobId.Label.Text = "Copied"
			fn15("Job ID copied")

			task.delay(1.4, function()
				if flag then
					jobId.Label.Text = jobId.Default
				end
			end)

			return
		end

		fn15("Couldn't copy")
		return
	end

	fn15("No Job ID in this session")
end)

fn(TeleportService.TeleportInitFailed, function(arg)
	if arg ~= localPlayer then
		return
	end
	fn15("Teleport failed")
	flag4 = false
end)

local function getTbl17(LayoutOrder, Text, arg, arg2)
	local result = { Open = false, BodyH = 0 }

	local Frame9 = fn2("Frame", {
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundColor3 = tbl4.Card,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = LayoutOrder,
		Parent = ScrollingFrame,
	})

	tbl13[#tbl13 + 1] = Frame9
	fn3(Frame9, 10)
	fn4(Frame9, tbl4.Stroke, 1)

	local TextButton = fn2("TextButton", {
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Parent = Frame9,
	})

	local v11 = fn10(TextButton, arg, 16, tbl4.Text)
	v11.Instance.Position = UDim2.new(0, 12, 0, 11)

	fn8(TextButton, {
		Position = UDim2.new(0, 38, 0, 0),
		Size = UDim2.fromOffset(120, 38),
		Text = Text,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
	})

	local v12 = fn10(TextButton, "chevron-right", 14, tbl4.Sub)
	v12.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
	v12.Instance.Position = UDim2.new(1, -20, 0, 19)

	result.Meta = fn8(TextButton, {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -(arg2 or 38), 0, 19),
		Size = UDim2.new(0, 220, 0, 16),
		Text = "",
		TextSize = 11,
		TextColor3 = tbl4.Sub,
		TextXAlignment = Enum.TextXAlignment.Right,
	})

	fn2("Frame", {
		Position = UDim2.fromOffset(10, 38),
		Size = UDim2.new(1, -20, 0, 1),
		BackgroundColor3 = tbl4.Stroke,
		BorderSizePixel = 0,
		Parent = Frame9,
	})

	result.Body = fn2("Frame", {
		Position = UDim2.fromOffset(0, 39),
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		Parent = Frame9,
	})

	result.Frame = Frame9
	result.Header = TextButton

	local function SetBodyHeight(bodyH)
		result.BodyH = bodyH
		result.Body.Size = UDim2.new(1, 0, 0, bodyH)

		if result.Open then
			fn5(Frame9, 0.25, { Size = UDim2.new(1, 0, 0, 39 + bodyH) }, Enum.EasingStyle.Quint)
		end
	end

	result.SetBodyHeight = SetBodyHeight

	local function toggleOpen()
		result.Open = not result.Open
		v12.SetColor(result.Open and tbl4.Text or tbl4.Sub)
		fn5(v12.Instance, 0.25, { Rotation = result.Open and 90 or 0 }, Enum.EasingStyle.Quint)

		fn5(
			Frame9,
			0.28,
			{ Size = UDim2.new(1, 0, 0, result.Open and 39 + result.BodyH or 38) },
			Enum.EasingStyle.Quint
		)

		if result.Open and result.OnOpen then
			task.spawn(result.OnOpen)
		end
	end

	result.Toggle = toggleOpen

	local function fn26()
		fn5(Frame9, 0.12, { BackgroundColor3 = tbl4.CardHover })
	end

	fn(TextButton.MouseEnter, fn26)

	local function fn27()
		fn5(Frame9, 0.12, { BackgroundColor3 = tbl4.Card })
	end

	fn(TextButton.MouseLeave, fn27)
	fn(TextButton.MouseButton1Click, result.Toggle)
	return result
end

local executor = getTbl17(3, "Executor", "cpu", 70)

local v11 = fn8(executor.Body, {
	Position = UDim2.new(0, 14, 0, 8),
	Size = UDim2.new(1, -28, 0, 14),
	Text = "",
	TextSize = 11,
	TextColor3 = tbl4.Sub,
})

local tbl17 = {}
local tbl18 = {}
local v12, v13, v14 = ipairs(tbl3)
R_1 = geniter(v12, v13, v14)

while true do
	local packed = table.pack(R_1())

	if packed[1] then
		local v15 = packed[2]
		local Text = packed[3]
		local n7 = 14 + (v15 - 1) % 2 * 214
		local n8 = 30 + math.floor((v15 - 1) / 2) * 18
		tbl18[v15] = fn9(executor.Body, n7, n8 + 5, 6, tbl4.Dim)

		tbl17[v15] = fn8(executor.Body, {
			Position = UDim2.fromOffset(n7 + 14, n8),
			Size = UDim2.new(0, 186, 0, 16),
			Text = Text,
			TextSize = 11,
		})
	else
		break
	end
end

executor.SetBodyHeight(130)

local TextButton = fn2("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -36, 0, 19),
	Size = UDim2.new(0, 24, 0, 24),
	BackgroundColor3 = Color3.new(0.15686275064945221, 0.062745101749897, 0.070588238537311554),
	BorderSizePixel = 0,
	Text = "",
	AutoButtonColor = false,
	Parent = executor.Header,
})

fn3(TextButton, 12)
local v15 = fn4(TextButton, tbl4.Accent, 1, 0.45)

local Frame9 = fn2("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	Size = UDim2.new(0, 8, 0, 8),
	BackgroundColor3 = tbl4.Accent,
	BorderSizePixel = 0,
	Parent = TextButton,
})

fn3(Frame9, 4)

local function fn26()
	local v16 = fn11()
	executor.Meta.Text = ("%s · %d/%d"):format(v16.name, v16.passed, v16.total)
	fn20(v16.name, v16.color)
	Frame9.BackgroundColor3 = v16.color
	v15.Color = v16.color
	v11.Text = v16.version ~= "" and ("%s %s"):format(v16.name, v16.version) or v16.name

	for i, result in ipairs(v16.results) do
		local v17 = tbl17[i]
		local color

		if result.ok then
			color = Color3.new(0.86274510622024536, 0.86274510622024536, 0.88627451658248901)
		else
			color = tbl4.Dim
		end

		v17.TextColor3 = color
		fn5(tbl18[i], 0.2, { BackgroundColor3 = result.ok and v16.color or tbl4.Dim })
	end
end

fn26()

fn(TextButton.MouseButton1Click, function()
	fn5(Frame9, 0.1, { Size = UDim2.new(0, 4, 0, 4) })

	task.delay(0.1, function()
		if flag then
			fn5(Frame9, 0.2, { Size = UDim2.new(0, 8, 0, 8) }, Enum.EasingStyle.Back)
		end
	end)

	fn26()
	fn15("Executor re-checked")
end)

local friends = getTbl17(4, "Friends", "friends")
friends.Meta.Text = "0 in server · 0 online"
local tbl19 = {}
local flag5 = false

local function fn27(player)
	if player ~= localPlayer then
		local v16 = tbl19[player.UserId]
		if v16 ~= nil then
			return v16
		end

		local ok, result = pcall(function()
			return localPlayer:IsFriendsWith(player.UserId)
		end)

		local ok14 = ok and result == true
		tbl19[player.UserId] = ok14
		return ok14
	end

	return false
end

local function fn28(arg)
	for _, child in ipairs(friends.Body:GetChildren()) do
		child:Destroy()
	end

	if #arg ~= 0 then
		local n7 = math.min(#arg, 6)

		for i = 1, n7 do
			local v16 = arg[i]
			fn9(friends.Body, 14, 8 + (i - 1) * 20 + 5, 6, v16.inServer and tbl4.Accent or tbl4.Dim)

			fn8(friends.Body, {
				Position = UDim2.fromOffset(28, 8 + (i - 1) * 20),
				Size = UDim2.new(0.5, -28, 0, 16),
				Text = v16.name,
				TextSize = 11,
				TextTruncate = Enum.TextTruncate.AtEnd,
			})

			fn8(friends.Body, {
				Position = UDim2.new(0.5, 0, 0, 8 + (i - 1) * 20),
				Size = UDim2.new(0.5, -14, 0, 16),
				Text = v16.status,
				TextSize = 10,
				TextColor3 = v16.inServer and tbl4.Accent or tbl4.Sub,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextTruncate = Enum.TextTruncate.AtEnd,
			})
		end

		local n8 = 16 + n7 * 20

		if n7 < #arg then
			fn8(friends.Body, {
				Position = UDim2.fromOffset(14, 8 + n7 * 20),
				Size = UDim2.new(1, -28, 0, 16),
				Text = ("+%d more"):format(#arg - n7),
				TextColor3 = tbl4.Dim,
				TextSize = 10,
			})

			n8 += 20
		end

		friends.SetBodyHeight(n8)
		return
	end

	fn8(friends.Body, {
		Position = UDim2.new(0, 14, 0, 8),
		Size = UDim2.new(1, -28, 0, 16),
		Text = "No friends in this server or online",
		TextColor3 = tbl4.Dim,
		TextSize = 11,
	})

	friends.SetBodyHeight(34)
end

local function onOpen()
	if flag5 then
		return
	end
	flag5 = true

	task.spawn(function()
		local tbl20 = {}
		local tbl21 = {}
		local count = 0

		for _, player in ipairs(Players:GetPlayers()) do
			if fn27(player) then
				count += 1
				tbl21[player.UserId] = true
				tbl20[#tbl20 + 1] = { name = player.DisplayName, status = "In server", inServer = true }
			end
		end

		local function fn29()
			return localPlayer:GetFriendsOnline(200)
		end

		local ok, result = pcall(fn29)
		local count2 = 0

		if ok and type(result) == "table" then
			for _, player in ipairs(result) do
				count2 += 1

				if not tbl21[player.VisitorId] then
					tbl20[#tbl20 + 1] = {
						name = player.DisplayName or player.UserName or "Unknown",
						status = player.LastLocation and player.LastLocation ~= "" and player.LastLocation or "Online",
						inServer = false,
					}
				end
			end
		end

		if flag then
			friends.Meta.Text = ("%d in server · %d online"):format(count, math.max(count2, count))
			fn28(tbl20)
		end

		flag5 = false
	end)
end

friends.OnOpen = onOpen
fn28({})
onOpen()

fn(Players.PlayerAdded, function()
	fn22()
	onOpen()
end)

fn(Players.PlayerRemoving, function()
	task.defer(function()
		if flag then
			fn22()
			onOpen()
		end
	end)
end)

task.spawn(function()
	while flag do
		task.wait(45)

		if flag then
			onOpen()
		end
	end
end)

local changelog = getTbl17(5, "Changelog", "scroll-text")
changelog.Meta.Text = tbl2.Version
local v16, v17, v18 = ipairs(tbl2.Changelog)
local n7 = 10
R_1 = geniter(v16, v17, v18)

while true do
	local packed = table.pack(R_1())

	if packed[1] then
		local v19 = packed[3]

		fn8(changelog.Body, {
			Position = UDim2.fromOffset(14, n7),
			Size = UDim2.new(1, -28, 0, 16),
			Text = v19.version,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextColor3 = tbl4.Accent,
		})

		local n8 = n7 + 20
		local v20, v21, v22 = ipairs(v19.notes)
		R_2 = geniter(v20, v21, v22)

		while true do
			local packed2 = table.pack(R_2())

			if packed2[1] then
				local Text = packed2[3]
				fn9(changelog.Body, 16, n8 + 5, 5, tbl4.Dim)

				fn8(changelog.Body, {
					Position = UDim2.fromOffset(30, n8),
					Size = UDim2.new(1, -44, 0, 16),
					Text = Text,
					TextSize = 11,
					TextColor3 = Color3.new(0.80392158031463623, 0.80392158031463623, 0.83137255907058716),
				})

				n8 += 18
			else
				break
			end
		end

		n7 = n8 + 6
	else
		break
	end
end

changelog.SetBodyHeight(n7 + 4)

local function fn29()
	local Workspace = game:GetService("Workspace")
	local clamp = math.clamp
	local exp = math.exp
	local cos = math.cos
	local max = math.max
	local round = math.round
	local n8 = 0.2
	local val2 = 2.5

	local tbl20 = {
		{ name = "Solitude", izq = -500, der = 172 },
		{ name = "Twinnie", izq = 399, der = 0 },
		{ name = "Oreo", izq = -399, der = 0 },
	}

	local n9 = 1
	local izq = tbl20[1].izq
	local der = tbl20[1].der

	local function fn30(arg)
		local index = clamp(math.floor((tonumber(arg) or 1) + 0.5), 1, #tbl20)
		n9 = index
		izq = tbl20[index].izq
		der = tbl20[index].der
	end

	local n10 = 0.09
	local n11 = 0.18
	local n12 = 1.2
	local n13 = 0.01
	local flag7 = false
	local flag8 = false
	local flag9 = false
	local flag10 = false
	local enabled = true
	local n14 = 74891470
	local flag11 = false
	local val3 = 40
	local index = 1
	local val4 = 1
	local meshId = "rbxassetid://101851696"
	local textureId = "rbxassetid://101851254"
	local tbl21 = { ["rbxassetid://10503381238"] = true, ["rbxassetid://13379003796"] = true }
	local flag12 = false
	local flag13 = false
	local count = 0
	local n15 = 0
	local humanoidRootPart2
	local humanoid2

	local function fn31()
	end

	local function fn32(arg)
		fn15(arg)
	end

	local UserGameSettings

	pcall(function()
		UserGameSettings = UserSettings():GetService("UserGameSettings")
	end)

	local mousemoverel = tbl.mousemoverel or tbl.mouse_moverel

	local function fn33(arg)
		if mousemoverel then
			pcall(mousemoverel, arg, 0)
		end
	end

	local function fn34()
		local mouseSensitivity

		if UserGameSettings then
			pcall(function()
				mouseSensitivity = UserGameSettings.MouseSensitivity
			end)
		end

		if type(mouseSensitivity) ~= "number" or mouseSensitivity <= 0.001 then
			pcall(function()
				mouseSensitivity = UserInputService.MouseDeltaSensitivity
			end)
		end

		if type(mouseSensitivity) ~= "number" or mouseSensitivity <= 0.001 then
			return 1
		end
		return mouseSensitivity
	end

	local function fn35(character, humanoid)
		local flag14 = flag

		if flag then
			flag14 = flag12

			if flag12 then
				flag14 = character ~= nil

				if flag14 then
					flag14 = localPlayer.Character == character

					if flag14 then
						flag14 = humanoid ~= nil

						if flag14 then
							flag14 = humanoid.Parent ~= nil

							if flag14 then
								flag14 = humanoid.Health > 0

								if flag14 then
									flag14 = humanoidRootPart2 ~= nil
									if flag14 then
										return humanoidRootPart2.Parent == character
									end
								end
							end
						end
					end
				end
			end
		end

		return flag14
	end

	local tbl22 = { { "UpperTorso", "Torso" }, { "LeftUpperArm", "Left Arm" }, { "RightUpperArm", "Right Arm" } }

	local function fn36(instance)
		local v19 = tbl22[index] or tbl22[1]

		for _, v20 in ipairs(v19) do
			local basePart = instance:FindFirstChild(v20)
			if basePart and basePart:IsA("BasePart") then
				return basePart
			end
		end

		local upperTorso = instance:FindFirstChild("UpperTorso")
		if upperTorso then
			return upperTorso
		end
		return (instance:FindFirstChild("Torso"))
	end

	local function fn37()
		if humanoidRootPart2 then
			local magnitude2
			local v20

			for _, player in ipairs(Players:GetPlayers()) do
				local character

				if player ~= localPlayer then
					character = player.Character
					if not character then
						continue
					end
				else
					continue
				end

				local humanoid = character:FindFirstChildOfClass("Humanoid")
				local v19 = fn36(character)

				if humanoid and humanoid.Health > 0 and v19 then
					local magnitude = (v19.Position - humanoidRootPart2.Position).Magnitude

					if magnitude <= val3 then
						if magnitude2 then
							if magnitude < magnitude2 then
								magnitude2 = magnitude
								v20 = v19
							end
						else
							magnitude2 = magnitude
							v20 = v19
						end
					end
				end
			end

			return v20
		end

		return nil
	end

	local function fn38()
		local v19 = fn37()

		if v19 and humanoidRootPart2 then
			local position = v19.Position

			humanoidRootPart2.CFrame = CFrame.lookAt(
				humanoidRootPart2.Position,
				Vector3.new(position.X, humanoidRootPart2.Position.Y, position.Z)
			)
		end
	end

	local function fn39(instance)
		local communicate = instance:FindFirstChild("Communicate")
		if not communicate then
			return
		end
		local currentCamera = Workspace.CurrentCamera
		local cFrame = currentCamera and currentCamera.CFrame or CFrame.new()
		local MousePos

		if flag11 then
			if currentCamera then
				if val4 ~= 1 and val4 ~= 3 then
					MousePos = cFrame
				else
					local v19 = fn37()

					if v19 then
						MousePos = CFrame.lookAt(currentCamera.CFrame.Position, v19.Position)
					else
						MousePos = cFrame
					end
				end
			else
				MousePos = cFrame
			end
		else
			MousePos = cFrame
		end

		pcall(function()
			communicate:FireServer({ Key = Enum.KeyCode.Q, MousePos = MousePos, Dash = Enum.KeyCode.W, Goal = "KeyPress", Tick = 1 })
		end)
	end

	local function fn40(arg)
		return 0.5 - 0.5 * cos(math.pi * clamp(arg, 0, 1))
	end

	local function fn41(character, humanoid, count2)
		local v19 = n11 * max(n12, 0.1)
		local n16 = max(n13, 0.001)
		local n17 = clamp(n10 / n11, 0.01, 0.99)
		local v20 = izq + der
		local now2 = os.clock()
		local v21 = 1 / fn34()
		local n18 = max(3, v19 * 2.2)
		local n19 = 0
		local n20 = 0
		local n21 = 0
		local exitTo

		while true do
			local result = RunService.RenderStepped:Wait()

			if fn35(character, humanoid) then
				if count ~= count2 then
					exitTo = 1
					break
				else
					local n22 = clamp((os.clock() - now2) / v19, 0, 1)
					local v22

					if n22 < n17 then
						v22 = izq * fn40(n22 / n17)
					else
						v22 = izq + der * fn40((n22 - n17) / (1 - n17))
					end

					n19 += (v22 - n19) * (1 - exp(-result / n16))

					if n22 >= 1 then
						n19 = v20
					end

					local v23 = (n19 - n20) * v21 + n21
					local n23 = round(v23)
					n21 = v23 - n23

					if n23 ~= 0 then
						fn33(n23)
						n20 += n23 / v21
						if n22 >= 1 or n18 < os.clock() - now2 then
							exitTo = 2
							break
						end
					elseif n22 >= 1 or n18 < os.clock() - now2 then
						exitTo = 2
						break
					end
				end
			else
				break
			end
		end

		if exitTo == 1 then
			return false
		end

		if exitTo == 2 then
			local v22 = fn35(character, humanoid)
			if v22 then
				return count == count2
			end
			return v22
		end

		return false
	end

	local function fn42(arg)
		if not (flag and flag12) then
			return
		end

		if flag13 then
			return
		end
		local now2 = os.clock()
		if now2 < n15 then
			return
		end
		n15 = now2 + val2
		local character = localPlayer.Character
		local humanoid = humanoid2
		if not fn35(character, humanoid) then
			return
		end

		flag13 = true
		count += 1
		local count2 = count

		task.spawn(function()
			local function isAlive()
				local v19 = fn35(character, humanoid)
				if v19 then
					return count == count2
				end
				return v19
			end

			local function fn43()
				if count == count2 then
					flag13 = false
				end
			end

			if arg then
				local currentCamera = Workspace.CurrentCamera

				local vector = currentCamera and Vector3.new(
					currentCamera.CFrame.LookVector.X,
					0,
					currentCamera.CFrame.LookVector.Z
				) or Vector3.zero

				if not tbl2.WaitAndVerifyCombat({
					delay = n8,
					radius = tbl2.Combat.Radius,
					blockDetect = tbl2.Combat.BlockDetect,
					requireHit = tbl2.Combat.RequireHit,
					requireTarget = true,
					preferLook = vector.Magnitude > 0.0001 and vector.Unit or nil,
					isAlive = isAlive,
				}) then
					n15 = 0
					fn43()
					return
				end
			elseif n8 > 0 then
				task.wait(n8)
			end

			if isAlive() then
				local assemblyLinearVelocity = humanoidRootPart2.AssemblyLinearVelocity

				humanoidRootPart2.AssemblyLinearVelocity = Vector3.new(
					assemblyLinearVelocity.X,
					60,
					assemblyLinearVelocity.Z
				)

				task.wait(0.1)

				if isAlive() then
					if flag11 and (val4 == 2 or val4 == 3) then
						pcall(fn38)
						RunService.Heartbeat:Wait()
						if not isAlive() then
							fn43()
							return
						end
					end

					fn39(character)
					task.wait(0.19)

					if isAlive() then
						if fn41(character, humanoid, count2) then
							task.wait(0.5)
							fn43()
							return
						end

						fn43()
						return
					end

					fn43()
					return
				end

				fn43()
				return
			end

			fn43()
		end)
	end

	local tbl23

	local function fn43(arg)
		pcall(function()
			local effectAffects = "EffectAffects"
			local noDashCooldown = "NoDashCooldown"

			if arg then
				if not tbl23 then
					tbl23 = { Workspace:GetAttribute(effectAffects), Workspace:GetAttribute(noDashCooldown) }
				end

				Workspace:SetAttribute(effectAffects, 1)
				Workspace:SetAttribute(noDashCooldown, true)
				return
			end

			if tbl23 then
				Workspace:SetAttribute(effectAffects, tbl23[1])
				Workspace:SetAttribute(noDashCooldown, tbl23[2])
				tbl23 = nil
			end
		end)
	end

	local obj = setmetatable({}, { __mode = "k" })
	local obj2 = setmetatable({}, { __mode = "k" })
	local Name = "KorbloxPierna"

	local function fn44(arg)
		local character = localPlayer.Character
		local rightFoot = "RightFoot"
		if not character then
			return
		end

		local rightLeg = character:FindFirstChild("Right Leg")

		if rightLeg then
			local korbloxMesh = rightLeg:FindFirstChild("KorbloxMesh")

			if arg then
				if not korbloxMesh then
					korbloxMesh = Instance.new("SpecialMesh")
					korbloxMesh.Name = "KorbloxMesh"
					korbloxMesh.Parent = rightLeg
				end

				korbloxMesh.MeshType = Enum.MeshType.FileMesh
				korbloxMesh.MeshId = meshId
				korbloxMesh.TextureId = textureId
				korbloxMesh.Scale = Vector3.one
				return
			end

			if korbloxMesh then
				korbloxMesh:Destroy()
				return
			end
			return
		end

		local korbloxPierna = character:FindFirstChild("KorbloxPierna")
		local basePart = character:FindFirstChild(rightFoot)

		if arg then
			if not korbloxPierna and basePart and basePart:IsA("BasePart") then
				local part = Instance.new("Part")
				part.Name = Name
				part.Size = Vector3.new(1, 2, 1)
				part.CanCollide = false
				part.CanTouch = false
				part.CanQuery = false
				part.Massless = true
				part.CFrame = basePart.CFrame * CFrame.new(0, 0.85, 0)
				local specialMesh = Instance.new("SpecialMesh")
				specialMesh.MeshType = Enum.MeshType.FileMesh
				specialMesh.MeshId = meshId
				specialMesh.TextureId = textureId
				specialMesh.Scale = Vector3.one
				specialMesh.Parent = part
				local weld = Instance.new("Weld")
				weld.Part0 = basePart
				weld.Part1 = part
				weld.C0 = CFrame.new(0, 0.85, 0)
				weld.Parent = part
				part.Parent = character
			end
		elseif korbloxPierna then
			korbloxPierna:Destroy()
		end

		for _, v19 in ipairs({ "RightUpperLeg", "RightLowerLeg", rightFoot }) do
			local basePart2 = character:FindFirstChild(v19)

			if basePart2 and basePart2:IsA("BasePart") then
				if arg then
					if obj[basePart2] == nil then
						obj[basePart2] = basePart2.Transparency
					end

					basePart2.Transparency = 1
				else
					basePart2.Transparency = obj[basePart2] or 0
				end
			end
		end
	end

	local function fn45(arg)
		local character = localPlayer.Character
		if not character then
			return
		end

		local head = character:FindFirstChild("Head")
		if not head then
			return
		end

		if arg then
			if obj2[head] == nil then
				obj2[head] = head.Transparency
			end

			head.Transparency = 1
		else
			head.Transparency = obj2[head] or 0
		end

		for _, child in ipairs(head:GetChildren()) do
			if child:IsA("Decal") then
				if arg then
					if obj2[child] == nil then
						obj2[child] = child.Transparency
					end

					child.Transparency = 1
				else
					child.Transparency = obj2[child] or 0
				end
			end
		end
	end

	local name = "EscarchaExtra"
	local v60
	local instance3

	local function getInstance()
		if v60 then
			return v60
		end

		local function fn46(arg)
			for _, accoutrement in ipairs(arg) do
				local accoutrement2
				if accoutrement:IsA("Accoutrement") then
					accoutrement2 = accoutrement
					return accoutrement2
				end
				local accoutrement3 = accoutrement:FindFirstChildWhichIsA("Accoutrement", true)
				if accoutrement3 then
					return accoutrement3
				end
			end

			return nil
		end

		local ok, result = pcall(function()
			return game:GetObjects("rbxassetid://" .. n14)
		end)

		if ok and result then
			local v19 = fn46(result)
			v60 = v19
		end

		if not v60 then
			local ok2, result2 = pcall(function()
				return game:GetService("InsertService"):LoadAsset(74891470)
			end)

			if ok2 and result2 then
				local v19 = fn46({ result2 })
				v60 = v19
			end
		end

		return v60
	end

	local function fn46()
		if not instance3 then
			return
		end

		local flag14 = false

		for _, descendant in ipairs(instance3:GetDescendants()) do
			if descendant.Name ~= name and (descendant:IsA("ParticleEmitter") or descendant:IsA("Sparkles") or descendant:IsA("Fire") or descendant:IsA("Smoke") or descendant:IsA("Trail")) then
				descendant.Enabled = enabled
				flag14 = true
			end
		end

		local escarchaExtra = instance3:FindFirstChild("EscarchaExtra", true)

		if flag14 then
			if escarchaExtra then
				escarchaExtra:Destroy()
				return
			end
			return
		end

		local handle = instance3:FindFirstChild("Handle")
		if not handle then
			return
		end

		if not escarchaExtra then
			escarchaExtra = Instance.new("ParticleEmitter")
			escarchaExtra.Name = name

			escarchaExtra.Color = ColorSequence.new(
				Color3.new(0.7450980544090271, 0.92156863212585449, 1),
				Color3.new(0.35294118523597717, 0.66666668653488159, 1)
			)

			escarchaExtra.LightEmission = 0.6
			escarchaExtra.Rate = 12
			escarchaExtra.Lifetime = NumberRange.new(0.8, 1.4)
			escarchaExtra.Speed = NumberRange.new(0.3, 1.2)
			escarchaExtra.SpreadAngle = Vector2.new(180, 180)
			escarchaExtra.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 0) })
			escarchaExtra.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
			escarchaExtra.Parent = handle
		end

		escarchaExtra.Enabled = enabled
	end

	local function fn47()
		if instance3 then
			pcall(function()
				instance3:Destroy()
			end)

			instance3 = nil
		end
	end

	local function fn48(arg)
		fn47()
		if not arg then
			return
		end

		local character = localPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			return
		end
		local instance = getInstance()
		if not flag10 then
			return
		end

		if localPlayer.Character ~= character then
			return
		end

		if instance then
			fn47()
			local clone = instance:Clone()

			local function fn49()
				humanoid:AddAccessory(clone)
			end

			if not pcall(fn49) then
				clone.Parent = character
			end

			task.wait(0.1)
			local handle = clone:FindFirstChild("Handle")
			local head = character:FindFirstChild("Head")

			if handle and head then
				local flag14 = false

				for _, child in ipairs(handle:GetChildren()) do
					if child:IsA("Weld") or child:IsA("WeldConstraint") or child:IsA("Motor6D") then
						flag14 = true
					end
				end

				if not flag14 then
					local weld = Instance.new("Weld")
					weld.Name = "AccessoryWeld"
					weld.Part0 = head
					weld.Part1 = handle
					weld.C0 = CFrame.new(0, head.Size.Y / 2, 0)

					local function fn50()
						weld.C1 = clone.AttachmentPoint
					end

					pcall(fn50)
					weld.Parent = handle
				end
			end

			instance3 = clone
			fn46()
			return
		end

		warn("[Fantom Hub] could not load the horns (does your executor support game:GetObjects?)")
		fn32("Could not load the horns")
	end

	local function fn49()
		fn43(false)
		pcall(fn44, false)
		pcall(fn45, false)
		fn47()
	end

	local tbl24 = { tiempoIzq = n10, total = n11, escala = n12, suave = n13 }

	local function fn50()
		return n8
	end

	local function fn51(arg)
		n8 = arg
	end

	local function fn52()
		return val4
	end

	local function fn53(arg)
		val4 = arg
	end

	local tbl25 = {
		{
			"enfriamiento",
			function()
				return val2
			end,
			function(arg)
				val2 = arg
			end,
			"n",
		},
		{ "retraso", fn50, fn51, "n" },
		{
			"preset",
			function()
				return n9
			end,
			function(arg)
				fn30(arg)
			end,
			"n",
		},
		{
			"tiempoizq",
			function()
				return n10
			end,
			function(arg)
				n10 = arg
			end,
			"n",
		},
		{
			"total",
			function()
				return n11
			end,
			function(arg)
				n11 = arg
			end,
			"n",
		},
		{
			"escala",
			function()
				return n12
			end,
			function(arg)
				n12 = arg
			end,
			"n",
		},
		{
			"suave",
			function()
				return n13
			end,
			function(arg)
				n13 = arg
			end,
			"n",
		},
		{
			"dashobjetivo",
			function()
				return flag11
			end,
			function(arg)
				flag11 = arg
			end,
			"b",
		},
		{
			"objetivorango",
			function()
				return val3
			end,
			function(arg)
				val3 = arg
			end,
			"n",
		},
		{ "dashmodo", fn52, fn53, "n" },
		{
			"objetivoparte",
			function()
				return index
			end,
			function(arg)
				index = arg
			end,
			"n",
		},
		{
			"sindash",
			function()
				return flag7
			end,
			function(arg)
				flag7 = arg
			end,
			"b",
		},
		{
			"korblox",
			function()
				return flag8
			end,
			function(arg)
				flag8 = arg
			end,
			"b",
		},
		{
			"sincabeza",
			function()
				return flag9
			end,
			function(arg)
				flag9 = arg
			end,
			"b",
		},
		{
			"cuernos",
			function()
				return flag10
			end,
			function(arg)
				flag10 = arg
			end,
			"b",
		},
		{
			"cuernosefecto",
			function()
				return enabled
			end,
			function(arg)
				enabled = arg
			end,
			"b",
		},
		{
			"combatblock",
			function()
				return tbl2.Combat.BlockDetect
			end,
			function(BlockDetect)
				tbl2.Combat.BlockDetect = BlockDetect
			end,
			"b",
		},
		{
			"combathit",
			function()
				return tbl2.Combat.RequireHit
			end,
			function(RequireHit)
				tbl2.Combat.RequireHit = RequireHit
			end,
			"b",
		},
		{
			"combatradius",
			function()
				return tbl2.Combat.Radius
			end,
			function(arg)
				tbl2.Combat.Radius = math.clamp(arg, 5, 65)
			end,
			"n",
		},
	}

	local function fn54()
		local tbl26 = {}

		for _, v19 in ipairs(tbl25) do
			local v20 = v19[2]()

			if v19[4] ~= "b" then
				tbl26[#tbl26 + 1] = v19[1] .. "=" .. string.format("%.6g", v20)
			else
				tbl26[#tbl26 + 1] = v19[1] .. "=" .. (v20 and "1" or "0")
			end
		end

		return table.concat(tbl26, "\n")
	end

	local function fn55()
		local readfile = tbl.readfile
		local isfile = tbl.isfile
		if not (readfile and isfile) then
			return
		end

		local function fn56()
			if isfile("PatronDash_Config.txt") then
				return readfile("PatronDash_Config.txt")
			end
		end

		local ok, result = pcall(fn56)
		if not ok then
			return
		end

		if type(result) ~= "string" then
			return
		end
		local tbl26 = {}

		for match, match2 in result:gmatch("([%w_]+)=([^\n\r]+)") do
			tbl26[match] = match2
		end

		for _, v19 in ipairs(tbl25) do
			local v20 = tbl26[v19[1]]

			if v20 then
				if v19[4] ~= "b" then
					local num = tonumber(v20)

					if num then
						v19[3](num)
					end
				else
					v19[3](v20 == "1")
				end
			end
		end
	end

	fn55()
	val2 = clamp(val2, 0, 5)
	n8 = clamp(n8, 0, 1)
	val3 = clamp(val3, 5, 100)
	val4 = clamp(math.floor(val4 + 0.5), 1, 3)
	index = clamp(math.floor(index + 0.5), 1, 3)
	local v61 = fn54()

	local function fn56()
		local writefile = tbl.writefile

		if writefile then
			local v19 = fn54()

			if v19 ~= v61 and pcall(writefile, "PatronDash_Config.txt", v19) then
				v61 = v19
			end
		end
	end

	function tbl2.SaveMain()
		local writefile = tbl.writefile

		if writefile then
			local v19 = fn54()
			if pcall(writefile, "PatronDash_Config.txt", v19) then
				v61 = v19
				return true
			end
			return false
		end

		return false
	end

	task.spawn(function()
		while flag do
			task.wait(3)
			fn56()
		end
	end)

	fn(Players.PlayerRemoving, function(arg)
		if arg ~= localPlayer then
			return
		end
		pcall(fn56)
	end)

	local tbl26 = {}

	local function fn57()
		for _, connection in ipairs(tbl26) do
			pcall(function()
				connection:Disconnect()
			end)
		end

		tbl26 = {}
	end

	local function fn58(instance)
		fn57()
		count += 1
		flag13 = false
		humanoidRootPart2 = nil
		humanoid2 = nil
		local humanoidRootPart = instance:WaitForChild("HumanoidRootPart")
		local humanoid = instance:WaitForChild("Humanoid")
		if not flag then
			return
		end

		if localPlayer.Character ~= instance then
			return
		end
		humanoidRootPart2 = humanoidRootPart
		humanoid2 = humanoid

		local function onDied()
			if humanoid2 ~= humanoid then
				return
			end
			count += 1
			flag13 = false
			humanoidRootPart2 = nil
		end

		table.insert(tbl26, humanoid.Died:Connect(onDied))

		local function fn59()
			local function getFlag14()
				local flag14 = flag and localPlayer.Character == instance and humanoid.Health > 0
				return flag14
			end

			local v19 = getFlag14()
			if not v19 then
				return
			end

			if flag8 then
				fn44(true)
			end

			if flag9 then
				fn45(true)
			end

			if flag10 then
				task.spawn(fn48, true)
			end

			for _, v20 in ipairs({ 0.25, 0.75 }) do
				task.wait(v20)
				local v21 = getFlag14()

				if v21 then
					if flag8 then
						fn44(true)
					end

					if flag9 then
						fn45(true)
					end

					continue
				end

				return
			end
		end

		task.spawn(fn59)
		local animator = humanoid:FindFirstChildOfClass("Animator") or humanoid:WaitForChild("Animator")
		if not flag then
			return
		end

		if localPlayer.Character ~= instance then
			return
		end

		if humanoid.Health <= 0 then
			return
		end

		local function onAnimationPlayed(arg)
			if flag and arg then
				local animation = arg.Animation

				if animation and flag12 and not flag13 and tbl21[animation.AnimationId] then
					fn42(true)
				end
			end
		end

		table.insert(tbl26, animator.AnimationPlayed:Connect(onAnimationPlayed))
	end


	fn(localPlayer.CharacterAdded, function(arg)
		if flag then
			fn58(arg)
		end
	end)

	if localPlayer.Character then
		task.spawn(fn58, localPlayer.Character)
	end

	tbl8[#tbl8 + 1] = function()
		pcall(fn56)
		flag12 = false
		count += 1
		fn57()
		fn49()
	end

	local ScrollingFrame2 = fn2("ScrollingFrame", {
		Name = "Macros",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Color3.new(0.32156863808631897, 0.28235295414924622, 0.29803922772407532),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Visible = false,
		Parent = Frame2,
	})

	tbl11.Macros = ScrollingFrame2

	fn2("UIPadding", {
		PaddingTop = UDim.new(0, 12),
		PaddingBottom = UDim.new(0, 12),
		PaddingLeft = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 12),
		Parent = ScrollingFrame2,
	})

	fn2(
		"UIListLayout",
		{ Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = ScrollingFrame2 }
	)

	local layoutOrder = 0

	local function fn59(Text)
		layoutOrder += 1

		fn8(ScrollingFrame2, {
			Size = UDim2.new(1, 0, 0, 18),
			Text = Text,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = tbl4.Dim,
			LayoutOrder = layoutOrder,
		})
	end

	local tbl27 = {}

	function tbl2.KeyUser(arg, arg2)
		for k, v19 in pairs(tbl27) do
			if k ~= arg2 and v19.key == arg then
				return v19.label
			end
		end
	end

	function tbl2.KeyClaim(arg, label, key)
		if key ~= nil then
			if key ~= "" then
				if key ~= "None" then
					local v19 = tbl2.KeyUser(key, arg)
					if v19 then
						return false, v19
					end
					tbl27[arg] = { label = label, key = key }
					return true
				end

				tbl27[arg] = nil
				return true
			end

			tbl27[arg] = nil
			return true
		end

		tbl27[arg] = nil
		return true
	end

	tbl2.KeyClaim("builtin_e", "Pattern Dash (E)", "E")

	if tbl2.HideKey then
		tbl2.KeyClaim("settings_hide_key", "Hide Key", tbl2.HideKey.Name)
	end

	function tbl2.MakeKeyRow(Parent, LayoutOrder, Text, text, arg, arg2, arg3, arg4, arg5)
		local v19 = fn7(text, 116, 480)

		local Frame10 = fn2("Frame", {
			Size = UDim2.new(1, 0, 0, v19),
			BackgroundColor3 = tbl4.Card,
			BorderSizePixel = 0,
			LayoutOrder = LayoutOrder,
			Parent = Parent,
		})

		fn3(Frame10, 10)
		local v20 = fn4(Frame10, tbl4.Stroke, 1)

		fn8(Frame10, {
			Position = UDim2.new(0, 12, 0, 8),
			Size = UDim2.new(1, -116, 0, 16),
			Text = Text,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextTruncate = Enum.TextTruncate.AtEnd,
		})

		fn8(Frame10, {
			Position = UDim2.new(0, 12, 0, 26),
			Size = UDim2.new(1, -116, 0, math.max(20, v19 - 32)),
			Text = text,
			TextSize = 10,
			TextColor3 = tbl4.Sub,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
		})

		local function fn60()
			fn5(v20, 0.15, { Color = tbl4.Accent, Transparency = 0.45 })
		end

		fn(Frame10.MouseEnter, fn60)

		local function fn61()
			fn5(v20, 0.15, { Color = tbl4.Stroke, Transparency = 0.42 })
		end

		fn(Frame10.MouseLeave, fn61)

		local TextButton2 = fn2("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0, 86, 0, 26),
			BackgroundColor3 = tbl4.Btn,
			Text = "None",
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = tbl4.Sub,
			AutoButtonColor = false,
			Parent = Frame10,
		})

		fn3(TextButton2, 7)
		fn4(TextButton2, tbl4.Stroke, 1)

		local function fn62(arg6)
			local function fn63()
				return Enum.KeyCode[arg6]
			end

			local ok, result = pcall(fn63)

			if not (ok and result) then
				result = nil
			end

			return result
		end

		local store = tbl2.Store and tbl2.Store.Get(arg)

		if type(store) == "string" then
			if store ~= "None" and store then
				arg3 = store
			else
				arg3 = nil
			end
		end

		local keyCode, name2

		if arg3 then
			local v21 = fn62(arg3)
			local v22

			if v21 then
				v22 = nil

				if tbl2.KeyClaim(arg, arg2, arg3) then
					v22 = v21
				end
			end

			keyCode = v22

			if keyCode then
				name2 = keyCode.Name or "None"
			else
				name2 = "None"
			end
		else
			keyCode = nil

			name2 = "None"
		end

		TextButton2.Text = name2
		local flag14, fn63

		if tbl2.Store then
			tbl2.Store.Bind(arg, function()
				return keyCode and keyCode.Name or "None"
			end)

			if arg5 then
				pcall(arg5, keyCode)
			end
		elseif arg5 then
			pcall(arg5, keyCode)
			flag14 = false

			fn63 = function()
				flag14 = true
				TextButton2.Text = "..."
			end

			fn(TextButton2.Activated, fn63)

			fn(UserInputService.InputBegan, function(arg6, arg7)
				if arg6.UserInputType ~= Enum.UserInputType.Keyboard then
					return
				end

				if flag14 then
					flag14 = false

					if arg6.KeyCode ~= Enum.KeyCode.Escape then
						local v21, v22 = tbl2.KeyClaim(arg, arg2, arg6.KeyCode.Name)

						if v21 then
							keyCode = arg6.KeyCode

							if tbl2.Store then
								tbl2.Store.Set(arg, keyCode.Name)
							end

							if arg5 then
								pcall(arg5, keyCode)
							end
						else
							fn15(arg6.KeyCode.Name .. " is already used by " .. tostring(v22))
						end
					else
						tbl2.KeyClaim(arg, arg2, nil)
						keyCode = nil

						if tbl2.Store then
							tbl2.Store.Set(arg, "None")
						end

						if arg5 then
							pcall(arg5, nil)
						end
					end

					TextButton2.Text = keyCode and keyCode.Name or "None"
					return
				end

				if keyCode and not arg7 and arg6.KeyCode == keyCode then
					arg4()
				end
			end)

			return Frame10
		end

		flag14 = false

		local function fn64()
			flag14 = true
			TextButton2.Text = "..."
		end

		fn(TextButton2.Activated, fn64)

		fn(UserInputService.InputBegan, function(arg6, arg7)
			if arg6.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end

			if flag14 then
				flag14 = false

				if arg6.KeyCode ~= Enum.KeyCode.Escape then
					local v21, v22 = tbl2.KeyClaim(arg, arg2, arg6.KeyCode.Name)

					if v21 then
						keyCode = arg6.KeyCode

						if tbl2.Store then
							tbl2.Store.Set(arg, keyCode.Name)
						end

						if arg5 then
							pcall(arg5, keyCode)
						end
					else
						fn15(arg6.KeyCode.Name .. " is already used by " .. tostring(v22))
					end
				else
					tbl2.KeyClaim(arg, arg2, nil)
					keyCode = nil

					if tbl2.Store then
						tbl2.Store.Set(arg, "None")
					end

					if arg5 then
						pcall(arg5, nil)
					end
				end

				TextButton2.Text = keyCode and keyCode.Name or "None"
				return
			end

			if keyCode and not arg7 and arg6.KeyCode == keyCode then
				arg4()
			end
		end)

		return Frame10
	end

	local function getFrame10(Text, text, arg)
		layoutOrder += 1
		local v19 = 12 + arg + 8 + 10
		local v20 = fn7(text, v19, 480)

		local Frame10 = fn2("Frame", {
			Size = UDim2.new(1, 0, 0, v20),
			BackgroundColor3 = tbl4.Card,
			BorderSizePixel = 0,
			LayoutOrder = layoutOrder,
			Parent = ScrollingFrame2,
		})

		fn3(Frame10, 10)
		local v21 = fn4(Frame10, tbl4.Stroke, 1)

		fn8(Frame10, {
			Position = UDim2.new(0, 12, 0, 8),
			Size = UDim2.new(1, -v19, 0, 16),
			Text = Text,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextTruncate = Enum.TextTruncate.AtEnd,
		})

		fn8(Frame10, {
			Position = UDim2.new(0, 12, 0, 26),
			Size = UDim2.new(1, -v19, 0, math.max(20, v20 - 32)),
			Text = text,
			TextSize = 10,
			TextColor3 = tbl4.Sub,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
		})

		local function fn61()
			local tbl28 = {}
			tbl28.Color = tbl4.Accent
			tbl28.Transparency = 0.45
			fn5(v21, 0.15, tbl28)
		end

		fn(Frame10.MouseEnter, fn61)

		local function fn62()
			local tbl28 = {}
			local v22 = tbl4
			tbl28.Color = v22.Stroke
			tbl28.Transparency = 0.42
			fn5(v21, 0.15, tbl28)
		end

		fn(Frame10.MouseLeave, fn62)
		return Frame10
	end

	local function fn61(arg, arg2, arg3, arg4)
		local Parent = getFrame10(arg, arg2, 44)

		local TextButton2 = fn2("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0, 44, 0, 24),
			BackgroundColor3 = tbl4.Btn,
			Text = "",
			AutoButtonColor = false,
			Parent = Parent,
		})

		fn3(TextButton2, 12)
		fn4(TextButton2, tbl4.Stroke, 1)
		fn6(TextButton2)

		local tbl28 = {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 3, 0.5, 0),
			Size = UDim2.new(0, 18, 0, 18),
			BackgroundColor3 = tbl4.Sub,
			BorderSizePixel = 0,
			Parent = TextButton2,
		}

		local v20 = fn2
		local str = "Frame"

		local v19 = v20(str, tbl28)
		fn3(v19, 9)
		str = false

		local function fn62(arg5)
			str = arg5 and true or false
			fn5(TextButton2, 0.18, { BackgroundColor3 = str and tbl4.Accent or tbl4.Btn })
			local tbl29 = {}
			local udim2

			if str then
				udim2 = UDim2.new(1, -21, 0.5, 0)
			else
				udim2 = UDim2.new(0, 3, 0.5, 0)
			end

			tbl29.Position = udim2
			tbl29.BackgroundColor3 = str and tbl4.Text or tbl4.Sub
			fn5(v19, 0.2, tbl29, Enum.EasingStyle.Back)
		end

		fn62(arg3)

		local function fn63()
			fn62(not str)
			arg4(str)
		end

		fn(TextButton2.Activated, fn63)
		return fn62
	end

	local function log(arg, arg2, Text, arg3)
		local Parent = getFrame10(arg, arg2, 58)

		local TextButton2 = fn2("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0, 58, 0, 26),
			BackgroundColor3 = tbl4.Btn,
			Text = Text,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = Color3.new(0.88235294818878174, 0.88235294818878174, 0.90196079015731812),
			AutoButtonColor = false,
			Parent = Parent,
		})

		fn3(TextButton2, 7)
		fn4(TextButton2, tbl4.Stroke, 1)
		fn6(TextButton2)

		local function fn62()
			fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.BtnHover })
		end

		fn(TextButton2.MouseEnter, fn62)

		local function fn63()
			fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.Btn })
		end

		fn(TextButton2.MouseLeave, fn63)
		fn(TextButton2.Activated, arg3)
		return TextButton2
	end

	local function fn62(arg, arg2, arg3)
		local Parent = getFrame10(arg, arg2, 114)

		local Frame10 = fn2("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0, 114, 0, 26),
			BackgroundTransparency = 1,
			Parent = Parent,
		})

		local function getTextButton2(Text, arg4)
			local TextButton2 = fn2("TextButton", {
				Position = UDim2.fromOffset(arg4, 0),
				Size = UDim2.new(0, 27, 0, 26),
				BackgroundColor3 = tbl4.Btn,
				Text = Text,
				Font = Enum.Font.GothamBold,
				TextSize = 15,
				TextColor3 = tbl4.Text,
				AutoButtonColor = false,
				Parent = Frame10,
			})

			fn3(TextButton2, 7)
			fn4(TextButton2, tbl4.Stroke, 1)
			fn6(TextButton2)
			return TextButton2
		end

		local textButton = getTextButton2("-", 0)
		local textButton2 = getTextButton2("+", 87)

		local TextBox = fn2("TextBox", {
			Position = UDim2.new(0, 31, 0, 0),
			Size = UDim2.new(0, 52, 0, 26),
			BackgroundTransparency = 1,
			Text = "",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = tbl4.Text,
			ClearTextOnFocus = false,
			Parent = Frame10,
		})

		local prec = arg3.prec or 100
		local val = arg3.val

		local function fn64()
			TextBox.Text = arg3.fmt(val)
		end

		local function set(arg4)
			val = math.clamp(
				math.floor(clamp(math.floor(arg4 / arg3.step + 0.5) * arg3.step, arg3.min, arg3.max) * prec + 0.5) / prec,
				arg3.min,
				arg3.max
			)

			fn64()
			arg3.set(val)
		end

		local function fn65(arg4, arg5)
			local count2 = 0

			local function fn66()
				count2 += 1
				local count3 = count2
				set(val + arg5)

				task.delay(0.4, function()
					while count2 == count3 and arg4.Parent and flag do
						set(val + arg5)
						task.wait(0.07)
					end
				end)
			end

			fn(arg4.MouseButton1Down, fn66)

			local function fn67()
				count2 += 1
			end

			fn(arg4.MouseButton1Up, fn67)

			local function fn68()
				count2 += 1
				fn5(arg4, 0.12, { BackgroundColor3 = tbl4.Btn })
			end

			fn(arg4.MouseLeave, fn68)

			local function fn69()
				fn5(arg4, 0.12, { BackgroundColor3 = tbl4.BtnHover })
			end

			fn(arg4.MouseEnter, fn69)
		end

		fn65(textButton, -arg3.step)
		fn65(textButton2, arg3.step)

		local function fn66()
			local num = tonumber(string.match(TextBox.Text or "", "%-?%d+%.?%d*"))
			if num then
				set(num)
				return
			end
			fn64()
		end

		fn(TextBox.FocusLost, fn66)
		fn64()
		return { Set = set }
	end

	local function debugLog(arg, arg2, arg3, arg4, arg5)
		local n16 = #arg3 * 62 + (#arg3 - 1) * 4
		local Parent = getFrame10(arg, arg2, n16)

		local Frame10 = fn2("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(n16, 26),
			BackgroundTransparency = 1,
			Parent = Parent,
		})

		local tbl28 = {}

		local function fn63(arg6, arg7)
			for i, v19 in ipairs(tbl28) do
				local flag14 = i == arg6

				fn5(
					v19,
					0.15,
					{ BackgroundColor3 = flag14 and tbl4.Accent or tbl4.Btn, TextColor3 = flag14 and tbl4.Text or tbl4.Sub }
				)
			end

			if arg7 then
				arg5(arg6)
			end
		end

		for i, v19 in ipairs(arg3) do
			local TextButton2 = fn2("TextButton", {
				Position = UDim2.fromOffset((i - 1) * 66, 0),
				Size = UDim2.new(0, 62, 0, 26),
				BackgroundColor3 = tbl4.Btn,
				Text = v19.name,
				Font = Enum.Font.GothamBold,
				TextSize = 11,
				TextColor3 = tbl4.Sub,
				AutoButtonColor = false,
				Parent = Frame10,
			})

			fn3(TextButton2, 7)
			fn4(TextButton2, tbl4.Stroke, 1)
			fn6(TextButton2)
			tbl28[i] = TextButton2

			local function fn64()
				fn63(i, true)
			end

			fn(TextButton2.Activated, fn64)
		end

		fn63(arg4, false)

		local function fn64(arg6)
			fn63(arg6, false)
		end

		return fn64
	end

	local tbl28 = { on = true, setOn = nil, run = nil }

	local function fn63()
		local ScrollingFrame3 = ScrollingFrame2
		local clamp2 = math.clamp
		local floor = math.floor
		local sqrt = math.sqrt
		local atan2 = math.atan2
		local deg = math.deg
		local pi = math.pi
		pcall(game.GetService, game, "VirtualInputManager")

		local tbl29 = {
			AutoDetect = true,
			LethalOnly = true,
			Jump = true,
			JumpFirst = true,
			JumpDashDelay = 1,
			DashDelay = 0.25,
			DashSpeed = 1,
			LethalDelay = 1.7,
			StopMode = "Off",
			FollowCam = true,
			CamSmooth = 0.1,
			EndHome = true,
			Magnet = true,
			TrackFrame = true,
			RawKey = "",
			HomeStart = 0.6,
			RequireTarget = true,
			MissRange = 40,
			BlockDetect = true,
			RequireHit = true,
			PerformRadius = 16,
			Smooth = 0.25,
			Cooldown = 1.5,
			TrinityOn = false,
			TrinityDelay = 4.1,
			TrinityId = "",
			GraveOn = false,
			GraveDelay = 0.18,
			GraveId = "",
		}

		local tbl30 = {
			JUMP = 55,
			LETHAL_JUMP = 55,
			CD_MIN = 0,
			CD_MAX = 10,
			W = 235,
			H = 225,
			LINE_W = 5,
			STUDS = 65,
			NORMAL = 0.36,
			MIN = 0.25,
			MAX = 0.44,
			MAX_SPEED = 95,
			LOOK = 0.016666666666666666,
			GAIN = 28,
			MAXCORR = 90,
			MAXVEL = 190,
			END_TOL = 1.5,
			SETTLE = 0.15,
			VS_MAX = 90,
			VS_MIN = 40,
			LA_EXTRA = 0.035,
			PASSES = 80,
			LAG_SLACK = 2,
			LAG_RANGE = 10,
			MIN_RATE = 0.45,
			MAX_STRETCH = 3,
			STOP_DIST = 3.2,
			BACK_OFF = 3,
			TORSO_OFF = 2.2,
			LOCK_RANGE = 65,
			BACK_DIST = 0,
			SNAP = 2.2,
			PRED = 0.04,
			BAV_TORQUE = Vector3.new(0, 1000000, 0),
			BAV_P = 15000,
			BAV_GAIN = 32,
			BV_FORCE = Vector3.new(10000000, 0, 10000000),
			BV_P = 55000,
			TRACK_MAX = 0.69813170079773179,
			TRACK_RATE = 5.2359877559829888,
			SEGS = 140,
			PATH_SEGS = 360,
			MAX_RAW = 1600,
			MIN_PT = 0.009,
			FILL = 0.022,
			CAM_SMOOTH = 90,
		}

		tbl30.STUDS_Y = tbl30.STUDS
		tbl30.STUDS_X = tbl30.STUDS * tbl30.W / tbl30.H
		local vector2 = Vector2.new(0.5, 0.5)
		local vector22 = Vector2.new(0.5, 0.62999999523162842)
		local n16 = 0.18
		local tbl31 = { ["10503381238"] = "Dash", ["13379003796"] = "Dash", ["12296113986"] = "Lethal" }
		local tbl32 = {}
		local tbl33 = {}
		local flag14 = false

		local function fn64()
			local function fn65(arg, instance, arg2)
				if not instance then
					return 181036968
				end

				local function fn66()
					local descendants = instance:GetDescendants()

					for i, descendant in ipairs(descendants) do
						if descendant:IsA("Animation") then
							local v19 = string.match(descendant.AnimationId or "", "%d+")

							if v19 then
								local str = (descendant.Name .. " " .. (descendant.Parent and descendant.Parent.Name or "")):lower()

								if str:find("trinity", 1, true) then
									tbl32[v19] = true
								end

								if str:find("grave", 1, true) then
									tbl33[v19] = true
								end
							end
						end

						if arg2 and i % arg2 == 0 then
							RunService.Heartbeat:Wait()
						end
					end
				end

				pcall(fn66)
				return 181036968
			end

			if not flag14 then
				flag14 = true
				fn65(19234237, ReplicatedStorage, 350)
			end

			fn65(
				fn65(19234237, localPlayer:FindFirstChild("Backpack")),
				localPlayer.Character
			)
		end

		task.spawn(fn64)

		local tbl34 = {
			Default = {
				Vector2.new(0.5, 0.62999999523162842),
				Vector2.new(0.5899999737739563, 0.57999998331069946),
				Vector2.new(0.62000000476837158, 0.50999999046325684),
				Vector2.new(0.56000000238418579, 0.46000000834465027),
				Vector2.new(0.5, 0.4699999988079071),
			},
			Line = { Vector2.new(0.5, 0.62999999523162842), Vector2.new(0.5, 0.5) },
			Zigzag = {
				Vector2.new(0.5, 0.62999999523162842),
				Vector2.new(0.63999998569488525, 0.57999998331069946),
				Vector2.new(0.37999999523162842, 0.54000002145767212),
				Vector2.new(0.62000000476837158, 0.5),
				Vector2.new(0.5, 0.4699999988079071),
			},
		}

		local tbl35 = {
			locked = false,
			drawing = false,
			dashing = false,
			waiting = false,
			waitToken = 0,
			jumpReq = -1000000000,
			lastFire = -1000000000,
			stop = nil,
			animConn = nil,
			diedConn = nil,
			charConns = {},
			done = false,
			camBound = false,
			camFinishing = false,
			statusId = 0,
			statusUntil = 0,
			learningMove = nil,
		}

		local function fn65()
			return math.max(0, tbl29.Cooldown - (os.clock() - tbl35.lastFire))
		end

		local function fn66(arg)
			return Vector3.new(arg.X, 0, arg.Z)
		end

		local function fn67(arg)
			return atan2(-arg.X, -arg.Z)
		end

		local function fn68(arg)
			return (arg + pi) % (2 * pi) - pi
		end

		local function fn69(arg)
			local vector = Vector3.new(-arg.Z, 0, arg.X)
			return vector.Magnitude > 0.0001 and vector.Unit or Vector3.new(1, 0, 0)
		end

		local function fn70(instance)
			local torso = instance:FindFirstChild("Torso")

			if not torso then
				torso = instance:FindFirstChild("UpperTorso")
				if not torso then
					return (instance:FindFirstChild("HumanoidRootPart"))
				end
			end

			return torso
		end

		local function fn71()
			local character = localPlayer.Character

			if character then
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoidRootPart and humanoid and humanoid.Health > 0 then
					return humanoidRootPart, humanoid
				end
			end
		end

		local function fn72(arg, position, position2)
			local n17 = position2.X - position.X
			local n18 = position2.Z - position.Z
			local n19 = arg.X - position.X
			local n20 = arg.Z - position.Z
			local n21 = n17 * n17 + n18 * n18
			local n22

			if n21 > 1e-06 then
				n22 = clamp2((n19 * n17 + n20 * n18) / n21, 0, 1)
			else
				n22 = 0
			end

			local n23 = n19 - n17 * n22
			local n24 = n20 - n18 * n22
			return sqrt(n23 * n23 + n24 * n24)
		end

		local writefile = tbl.writefile
		local readfile = tbl.readfile
		local isfile = tbl.isfile
		local text = "function"
		local flag15 = type(writefile) == text and type(readfile) == text and type(isfile) == text
		local tbl36 = {}
		local tbl37 = {}
		local index2 = 0
		local tbl38 = {}
		local tbl39 = {}
		local index3 = 0
		local tbl40 = {}
		local tbl41 = {}
		local tbl42 = {}
		local tbl43 = {}
		local tbl44 = {}
		local n17 = 0

		local function fn73(arg, arg2, arg3, arg4, arg5)
			local v19 = arg5 * arg5
			return 0.5 * (2 * arg2 + (-arg + arg3) * arg5 + (2 * arg - 5 * arg2 + 4 * arg3 - arg4) * v19 + (-arg + 3 * arg2 - 3 * arg3 + arg4) * v19 * arg5)
		end

		local function fn74()
			local n18 = floor(tbl29.Smooth * tbl30.PASSES + 0.5)
			if n18 <= 0 then
				return
			end

			if index3 < 5 then
				return
			end

			local function fn75(arg)
				for i = 2, index3 - 1 do
					tbl43[i] = tbl38[i] + arg * ((tbl38[i - 1] + tbl38[i + 1]) * 0.5 - tbl38[i])
					tbl44[i] = tbl39[i] + arg * ((tbl39[i - 1] + tbl39[i + 1]) * 0.5 - tbl39[i])
				end

				for i = 2, index3 - 1 do
					local v21 = tbl39
					local v19 = tbl43[i]
					local v20 = tbl44[i]
					tbl38[i] = v19
					v21[i] = v20
				end
			end

			for i = 1, math.ceil(n18 / 2) do
				fn75(0.5)
				fn75(-0.53)
			end

			tbl42[1] = 0

			for i = 2, index3 do
				local v19 = tbl38[i] - tbl38[i - 1]
				local v20 = tbl39[i] - tbl39[i - 1]
				tbl42[i] = tbl42[i - 1] + sqrt(v19 * v19 + v20 * v20)
			end

			local v19 = tbl42[index3]
			n17 = v19
			if v19 < 0.0001 then
				return
			end
			local index4 = 1

			for i = 0, tbl30.PATH_SEGS do
				local v20 = i / tbl30.PATH_SEGS * v19

				while index4 < index3 - 1 and tbl42[index4 + 1] < v20 do
					index4 += 1
				end

				local v21 = tbl42[index4 + 1] - tbl42[index4]
				local n19 = v21 > 1e-06 and (v20 - tbl42[index4]) / v21 or 0
				local index5 = i + 1
				tbl43[index5] = tbl38[index4] + (tbl38[index4 + 1] - tbl38[index4]) * n19
				tbl44[index5] = tbl39[index4] + (tbl39[index4 + 1] - tbl39[index4]) * n19
			end

			for i = 1, index3 do
				local v22 = tbl39
				local v20 = tbl43[i]
				local v21 = tbl44[i]
				tbl38[i] = v20
				v22[i] = v21
			end
		end

		local function fn75()
			if index2 < 2 then
				return false
			end
			local v19 = sqrt((tbl36[1] - vector22.X) ^ 2 + (tbl37[1] - vector22.Y) ^ 2)
			local v20 = sqrt((tbl36[index2] - vector2.X) ^ 2 + (tbl37[index2] - vector2.Y) ^ 2)
			if v19 <= n16 and v20 <= n16 then
				return true
			end
			local v21 = sqrt((tbl36[1] - vector2.X) ^ 2 + (tbl37[1] - vector2.Y) ^ 2)
			local v22 = sqrt((tbl36[index2] - vector22.X) ^ 2 + (tbl37[index2] - vector22.Y) ^ 2)
			local flag16 = v21 <= n16
			if flag16 then
				return v22 <= n16
			end
			return flag16
		end

		local function fn76()
			local index8 = index2

			if index8 < 2 then
				local v19 = tbl39
				local v20 = tbl38
				local v21 = tbl39
				local x = vector22.X
				local y = vector22.Y
				local x2 = vector2.X
				local y2 = vector2.Y
				tbl38[1] = x
				v19[1] = y
				v20[2] = x2
				v21[2] = y2
				index3 = 2
				n17 = (vector2 - vector22).Magnitude
				return
			end

			local n18

			if index8 > 700 then
				n18 = math.max(1, floor(index8 / 500))
			else
				n18 = 1
			end

			local index4 = 0

			for i = 1, index8 - 1, n18 do
				local index5 = math.min(index8, i + n18)
				local index6 = math.max(1, i - n18)
				local index7 = math.min(index8, index5 + n18)
				local v19 = tbl36[index5] - tbl36[i]
				local v20 = tbl37[index5] - tbl37[i]
				local n19 = clamp2(math.ceil(sqrt(v19 * v19 + v20 * v20) / 0.012), 1, 14)

				for i2 = 0, n19 - 1 do
					local n20 = i2 / n19
					index4 += 1
					tbl40[index4] = fn73(tbl36[index6], tbl36[i], tbl36[index5], tbl36[index7], n20)
					tbl41[index4] = fn73(tbl37[index6], tbl37[i], tbl37[index5], tbl37[index7], n20)
				end
			end

			local index5 = index4 + 1
			local v25 = tbl41
			local v19 = tbl36[index8]
			local v20 = tbl37[index8]
			tbl40[index5] = v19
			v25[index5] = v20
			tbl42[1] = 0
			local n19 = 0

			for i = 2, index5 do
				local v21 = tbl40[i] - tbl40[i - 1]
				local v22 = tbl41[i] - tbl41[i - 1]
				n19 += sqrt(v21 * v21 + v22 * v22)
				tbl42[i] = n19
			end

			n17 = n19

			if n19 < 0.0001 then
				local v26 = tbl39
				local v27 = tbl38
				local v28 = tbl39
				local v21 = tbl36[1]
				local v22 = tbl37[1]
				local v23 = tbl36[index8]
				local v24 = tbl37[index8]
				tbl38[1] = v21
				v26[1] = v22
				v27[2] = v23
				v28[2] = v24
				index3 = 2
				return
			end

			local index6 = 1

			for i = 0, tbl30.PATH_SEGS do
				local v21 = i / tbl30.PATH_SEGS * n19

				while index6 < index5 - 1 and tbl42[index6 + 1] < v21 do
					index6 += 1
				end

				local v22 = tbl42[index6 + 1] - tbl42[index6]
				local n20 = v22 > 1e-06 and (v21 - tbl42[index6]) / v22 or 0
				local index7 = i + 1
				tbl38[index7] = tbl40[index6] + (tbl40[index6 + 1] - tbl40[index6]) * n20
				tbl39[index7] = tbl41[index6] + (tbl41[index6 + 1] - tbl41[index6]) * n20
			end

			index3 = tbl30.PATH_SEGS + 1
			fn74()
		end

		local function fn77(arg)
			local v19 = index3 - 1
			local v20 = clamp2(arg, 0, 1) * v19
			local n18 = floor(v20)
			local v21 = v20 - n18
			local index4 = n18 + 1
			if index3 <= index4 then
				return tbl38[index3], tbl39[index3]
			end
			return tbl38[index4] + (tbl38[index4 + 1] - tbl38[index4]) * v21, tbl39[index4] + (tbl39[index4 + 1] - tbl39[index4]) * v21
		end

		local function fn78(arg)
			index2 = 0

			for _, v19 in ipairs(arg) do
				index2 += 1
				local v20 = tbl37
				local index4 = index2
				local x = v19.X
				local y = v19.Y
				tbl36[index2] = x
				v20[index4] = y
			end
		end

		local function fn79(pattern)
			if type(pattern) ~= "table" then
				return false
			end

			if #pattern < 2 then
				return false
			end
			local tbl45 = {}
			local tbl46 = {}
			local index4 = 0

			for _, v19 in ipairs(pattern) do
				if not (tbl30.MAX_RAW <= index4) then
					if type(v19) == "table" and type(v19[1]) == "number" and type(v19[2]) == "number" then
						index4 += 1
						local n18 = clamp2(v19[1], 0.03, 0.97)
						local n19 = clamp2(v19[2], 0.03, 0.97)
						tbl45[index4] = n18
						tbl46[index4] = n19
					end

					continue
				end

				break
			end

			if index4 < 2 then
				return false
			end
			index2 = index4

			for i = 1, index4 do
				local v21 = tbl37
				local v19 = tbl45[i]
				local v20 = tbl46[i]
				tbl36[i] = v19
				v21[i] = v20
			end

			return true
		end

		local custom = {}
		local tbl46 = {}

		local function fn80(arg)
			local tbl47 = {}
			local tbl48 = {}

			for _, v19 in ipairs(arg) do
				if not (#tbl47 >= 30) then
					if type(v19) == "table" then
						local id = string.match(tostring(v19.id or ""), "%d+")
						local num = tonumber(v19.delay)

						if id and not tbl48[id] then
							local tbl49 = { name = string.sub(tostring(v19.name or "Custom"), 1, 24), id = id }
							local delay

							if num then
								delay = clamp2(floor(num * 100 + 0.5) / 100, 0, 3)
							else
								delay = 0.25
							end

							tbl49.delay = delay
							tbl47[#tbl47 + 1] = tbl49
							tbl48[id] = tbl49
						end
					end

					continue
				end

				break
			end

			custom = tbl47
			tbl46 = tbl48

			if tbl35.refreshCustom then
				tbl35.refreshCustom()
			end
		end

		local function fn81(arg, arg2)
			if type(arg) ~= "table" then
				return
			end
			local boolean = "boolean"

			if type(arg.Jump) == boolean then
				tbl29.Jump = arg.Jump
			end

			if type(arg.JumpFirst) == boolean and arg.V3 then
				tbl29.JumpFirst = arg.JumpFirst
			end

			if type(arg.LethalOnly) ~= boolean then
				if arg2 and type(arg.Enabled) == boolean then
					tbl28.on = arg.Enabled
				end
			else
				tbl29.LethalOnly = arg.LethalOnly

				if arg2 and type(arg.Enabled) == boolean then
					tbl28.on = arg.Enabled
				end
			end

			if type(arg.Custom) == "table" then
				fn80(arg.Custom)
			end

			local function fn82(arg3, arg4, arg5, arg6)
				if type(arg3) ~= "number" or arg3 ~= arg3 then
					return
				end
				return clamp2(floor(arg3 / arg6 + 0.5) * arg6, arg4, arg5)
			end

			if arg.V3 then
				local v19 = tbl29
				local jumpDashDelay = fn82(arg.JumpDashDelay, 0.02, 1.5, 0.01)
				v19.JumpDashDelay = jumpDashDelay or tbl29.JumpDashDelay
			end

			if type(arg.AutoDetect) == boolean then
				tbl29.AutoDetect = arg.AutoDetect
			end

			if type(arg.FollowCam) == boolean then
				tbl29.FollowCam = arg.FollowCam
			end

			if type(arg.EndHome) == boolean and arg.V5 then
				tbl29.EndHome = arg.EndHome
			end

			if type(arg.Magnet) == boolean and arg.V5 then
				tbl29.Magnet = arg.Magnet
			end

			if type(arg.TrackFrame) == boolean and arg.V5 then
				tbl29.TrackFrame = arg.TrackFrame
			end

			local text = "string"

			if type(arg.RawKey) == text then
				tbl29.RawKey = arg.RawKey
			end

			if type(arg.RequireTarget) == boolean then
				tbl29.RequireTarget = arg.RequireTarget
			end

			if type(arg.BlockDetect) == boolean then
				tbl29.BlockDetect = arg.BlockDetect
			end

			if type(arg.RequireHit) == boolean then
				tbl29.RequireHit = arg.RequireHit
			end

			if type(arg.TrinityOn) == boolean then
				tbl29.TrinityOn = arg.TrinityOn
			end

			if type(arg.GraveOn) == boolean then
				tbl29.GraveOn = arg.GraveOn
			end

			if type(arg.TrinityId) == text then
				tbl29.TrinityId = string.match(arg.TrinityId, "%d+") or ""
			end

			if type(arg.GraveId) == text then
				tbl29.GraveId = string.match(arg.GraveId, "%d+") or ""
			end

			if type(arg.Locked) == boolean then
				tbl35.locked = arg.Locked
			end

			if arg.StopMode ~= "Torso" then
				if arg.StopMode ~= "Back" then
					if arg.StopMode == "Off" then
						tbl29.StopMode = arg.StopMode
					end
				else
					tbl29.StopMode = arg.StopMode
				end
			else
				tbl29.StopMode = arg.StopMode
			end

			local v19 = tbl29
			local dashDelay = fn82(arg.DashDelay, 0.05, 1, 0.01)
			v19.DashDelay = dashDelay or tbl29.DashDelay
			local v20 = tbl29
			local dashSpeed = fn82(arg.DashSpeed, 0.5, 2, 0.05)
			v20.DashSpeed = dashSpeed or tbl29.DashSpeed
			local v21 = tbl29
			local lethalDelay = fn82(arg.LethalDelay, 0, 3, 0.01)
			v21.LethalDelay = lethalDelay or tbl29.LethalDelay
			local v22 = tbl29
			local homeStart = fn82(arg.HomeStart, 0.5, 0.95, 0.01)
			v22.HomeStart = homeStart or tbl29.HomeStart
			local v23 = tbl29
			local missRange = fn82(arg.MissRange, 10, 65, 1)
			v23.MissRange = missRange or tbl29.MissRange
			local v24 = tbl29
			local performRadius = fn82(arg.PerformRadius, 5, 65, 1)
			v24.PerformRadius = performRadius or tbl29.PerformRadius

			if arg.V5 then
				local v25 = tbl29
				local smooth = fn82(arg.Smooth, 0, 1, 0.01)
				v25.Smooth = smooth or tbl29.Smooth
			end

			local v25 = tbl29
			local camSmooth = fn82(arg.CamSmooth, 0, 1, 0.05)
			v25.CamSmooth = camSmooth or tbl29.CamSmooth
			local v26 = tbl29
			local cooldown = fn82(arg.Cooldown, tbl30.CD_MIN, tbl30.CD_MAX, 0.01)
			v26.Cooldown = cooldown or tbl29.Cooldown
			local v27 = tbl29
			local trinityDelay = fn82(arg.TrinityDelay, 0, 6, 0.01)
			v27.TrinityDelay = trinityDelay or tbl29.TrinityDelay
			local v28 = tbl29
			local graveDelay = fn82(arg.GraveDelay, 0, 3, 0.01)
			v28.GraveDelay = graveDelay or tbl29.GraveDelay
		end

		local result2

		if flag15 then
			local ok, result = pcall(function()
				if isfile("FantomHub_DrawPath.json") then
					return HttpService:JSONDecode(readfile("FantomHub_DrawPath.json"))
				end
			end)

			result2 = nil

			if ok then
				result2 = nil

				if type(result) == "table" then
					result2 = result
				end
			end
		end

		fn81(result2 or {}, true)

		if result2 then
			if not fn79(result2.Pattern) then
				fn78(tbl34.Default)
			end
		else
			fn78(tbl34.Default)
		end

		fn76()

		local function fn82()
			local pattern = table.create(index2)

			for i = 1, index2 do
				pattern[i] = { floor(tbl36[i] * 10000 + 0.5) / 10000, floor(tbl37[i] * 10000 + 0.5) / 10000 }
			end

			return {
				Version = 1,
				V3 = true,
				V5 = true,
				Magnet = tbl29.Magnet,
				AutoDetect = tbl29.AutoDetect,
				DashDelay = tbl29.DashDelay,
				DashSpeed = tbl29.DashSpeed,
				LethalDelay = tbl29.LethalDelay,
				StopMode = tbl29.StopMode,
				FollowCam = tbl29.FollowCam,
				EndHome = tbl29.EndHome,
				TrackFrame = tbl29.TrackFrame,
				RawKey = tbl29.RawKey,
				HomeStart = tbl29.HomeStart,
				RequireTarget = tbl29.RequireTarget,
				MissRange = tbl29.MissRange,
				BlockDetect = tbl29.BlockDetect,
				RequireHit = tbl29.RequireHit,
				PerformRadius = tbl29.PerformRadius,
				Smooth = tbl29.Smooth,
				Cooldown = tbl29.Cooldown,
				Locked = tbl35.locked,
				Pattern = pattern,
				Jump = tbl29.Jump,
				JumpFirst = tbl29.JumpFirst,
				JumpDashDelay = tbl29.JumpDashDelay,
				CamSmooth = tbl29.CamSmooth,
				LethalOnly = tbl29.LethalOnly,
				Enabled = tbl28.on,
				Custom = custom,
				TrinityOn = tbl29.TrinityOn,
				TrinityDelay = tbl29.TrinityDelay,
				TrinityId = tbl29.TrinityId,
				GraveOn = tbl29.GraveOn,
				GraveDelay = tbl29.GraveDelay,
				GraveId = tbl29.GraveId,
			}
		end

		local function saveDrawPath()
			if flag15 then
				pcall(function()
					writefile("FantomHub_DrawPath.json", HttpService:JSONEncode(fn82()))
				end)
			end
		end

		tbl2.SaveDrawPath = saveDrawPath
		local flag16 = false

		local function fn83()
			if not flag15 then
				return
			end

			if tbl35.done then
				return
			end

			if flag16 then
				return
			end
			flag16 = true

			task.delay(0.5, function()
				flag16 = false
				if tbl35.done then
					return
				end
				saveDrawPath()
			end)
		end

		local function fn84(arg, arg2, arg3)
			local huge = math.huge
			local character = localPlayer.Character
			local x = arg2.X
			local z = arg2.Z
			local x2 = arg.X
			local z2 = arg.Z
			local lockRange = arg3 or tbl30.LOCK_RANGE
			local v22

			local function fn85(model)
				if model ~= character then
					if model:IsA("Model") then
						local humanoid = model:FindFirstChildOfClass("Humanoid")

						if humanoid then
							if humanoid.Health <= 0 then
								return
							end

							if tbl29.BlockDetect and tbl2.IsTargetBlocked(model) then
								return
							end
							local v19 = fn70(model)

							if v19 then
								local position = v19.Position
								local n18 = position.X - x2
								local n19 = position.Z - z2
								local v20 = sqrt(n18 * n18 + n19 * n19)
								if lockRange < v20 then
									return
								end

								if v20 <= 0.5 then
									return
								end
								local v21 = v20 + (1 - (x * n18 + z * n19) / v20) * 14

								if v21 < huge then
									v22 = v19
									huge = v21
									return
								end

								return
							end

							return
						end

						return
					end

					return
				end
			end

			local live = Workspace:FindFirstChild("Live")

			if live then
				for _, child in ipairs(live:GetChildren()) do
					fn85(child)
				end
			end

			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= localPlayer then
					local character2 = player.Character

					if character2 and character2.Parent ~= live then
						fn85(character2)
					end
				end
			end

			return v22
		end

		local function fn85(position2, fwd2, arg, arg2, tbl51)
			if not (arg and arg.Parent) then
				return
			end

			local position = arg.Position
			local assemblyLinearVelocity = arg.AssemblyLinearVelocity

			if tbl51.lastRawPos and arg2 > 0.0001 then
				assemblyLinearVelocity = assemblyLinearVelocity * 0.5 + (position - tbl51.lastRawPos) / arg2 * 0.5
			end

			tbl51.lastRawPos = position
			local vector = fn66(assemblyLinearVelocity)

			if vector.Magnitude > 90 then
				vector = vector.Unit * 90
			end

			tbl51.smoothVel = tbl51.smoothVel:Lerp(vector, clamp2(arg2 * 18, 0, 1))
			local v19 = position + tbl51.smoothVel * tbl30.PRED
			local lookVector = fn66(arg.CFrame.LookVector)
			local vector3

			if lookVector.Magnitude > 0.0001 then
				vector3 = -lookVector.Unit or fwd2
			else
				vector3 = fwd2
			end

			local vector4 = fn66(v19 - position2)

			if vector4.Magnitude > 0.0001 then
				fwd2 = vector4.Unit or fwd2
			end

			if tbl29.StopMode ~= "Back" then
				return v19, v19 - fwd2 * tbl30.TORSO_OFF * 0.5, vector3
			end
			return v19, v19 + vector3 * tbl30.BACK_OFF, vector3
		end

		local function fn86(tbl48, arg, arg2)
			local v19, v20 = fn77(arg)
			local v21 = tbl48.start + tbl48.fwd * (tbl48.sy - v20) * tbl30.STUDS_Y + tbl48.right * (v19 - tbl48.sx) * tbl30.STUDS_X

			if arg2 and tbl29.EndHome and (tbl48.nearRed or tbl29.Magnet) then
				local homeStart = tbl29.HomeStart

				if homeStart < arg then
					local n18 = arg2.X - tbl48.endWorld.X
					local n19 = arg2.Z - tbl48.endWorld.Z

					if n18 * n18 + n19 * n19 <= tbl30.LOCK_RANGE * tbl30.LOCK_RANGE then
						local n20 = clamp2((arg - homeStart) / math.max(1 - homeStart, 0.01), 0, 1)
						v21 += Vector3.new(n18, 0, n19) * n20 * n20 * (3 - 2 * n20)
					end
				end
			end

			return Vector3.new(v21.X, tbl48.start.Y, v21.Z)
		end

		local function fn87()
			if tbl35.camBound then
				local v19 = tbl35
				tbl35.camBound = false
				v19.camFinishing = false

				pcall(function()
					RunService:UnbindFromRenderStep("FantomDrawPathCam")
				end)
			end
		end

		local function fn88()
			if tbl35.camBound then
				tbl35.camFinishing = true
			end
		end

		local function fn89(arg)
			fn87()
			if tbl2.IsConsoleLocked() then
				return
			end
			local v19 = tbl35
			tbl35.camBound = true
			v19.camFinishing = false
			local rx, ry = arg.CFrame:ToOrientation()
			local n18 = 0

			RunService:BindToRenderStep("FantomDrawPathCam", Enum.RenderPriority.Camera.Value + 1, function(arg2)
				local currentCamera = Workspace.CurrentCamera

				if currentCamera and not tbl2.IsConsoleLocked() then
					if arg.Parent then
						if flag then
							if tbl35.camFinishing then
								ry = nil
							elseif tbl29.FollowCam then
								local rx2, ry2 = arg.CFrame:ToOrientation()

								if ry then
									n18 += (ry2 - ry + pi) % (2 * pi) - pi
								end

								ry = ry2
							else
								ry = nil
							end

							if n18 ~= 0 then
								local n19 = n18 * (1 - math.exp(-(120 * 0.05 ^ tbl29.CamSmooth) * arg2))
								n18 -= n19

								if math.abs(n18) < 0.001 then
									n19 += n18
									n18 = 0
								end

								local position = arg.Position

								currentCamera.CFrame = CFrame.new(position) * CFrame.Angles(
									0,
									n19,
									0
								) * CFrame.new(-position) * currentCamera.CFrame
							end

							if tbl35.camFinishing and n18 == 0 then
								fn87()
								return
							end
							return
						end

						fn87()
						return
					end

					fn87()
					return
				end

				if tbl2.IsConsoleLocked() then
					fn87()
				end
			end)
		end

		local tbl47 = { LoopDashBAV = true, ReplicaBodyVelocity = true, ReplicaBodyPosition = true }

		local function fn90(instance, arg)
			if not (instance and instance.Parent) then
				return
			end

			for _, child in ipairs(instance:GetChildren()) do
				if tbl47[child.Name] then
					child:Destroy()
				elseif arg and child:IsA("BodyVelocity") then
					child.Velocity = Vector3.zero
					child.MaxForce = Vector3.zero
				end
			end

			if arg then
				instance.AssemblyLinearVelocity = Vector3.new(0, instance.AssemblyLinearVelocity.Y, 0)
			end
		end

		local function fn91(instance)
			fn90(instance, false)

			return fn2("BodyAngularVelocity", {
				Name = "LoopDashBAV",
				MaxTorque = tbl30.BAV_TORQUE,
				P = tbl30.BAV_P,
				AngularVelocity = Vector3.zero,
				Parent = instance,
			}), (fn2("BodyVelocity", {
				Name = "ReplicaBodyVelocity",
				MaxForce = tbl30.BV_FORCE,
				P = tbl30.BV_P,
				Velocity = Vector3.zero,
				Parent = instance,
			}))
		end

		local function fn92(humanoid, instance, arg, fwd2, arg2)
			if index3 < 2 then
				fn76()
			end

			local right2 = fn69(fwd2)
			local position = instance.Position
			local sx = tbl38[1]
			local sy = tbl39[1]
			local v19 = tbl38[index3]
			local v20 = tbl39[index3]

			local tbl48 = {
				start = position,
				fwd = fwd2,
				right = right2,
				sx = sx,
				sy = sy,
				endWorld = position + fwd2 * (sy - v20) * tbl30.STUDS_Y + right2 * (v19 - sx) * tbl30.STUDS_X,
				nearRed = (Vector2.new(v19, v20) - vector2).Magnitude <= 0.35,
			}

			local n18 = 0

			for i = 2, index3 do
				local v21 = (tbl38[i] - tbl38[i - 1]) * tbl30.STUDS_X
				local v22 = (tbl39[i] - tbl39[i - 1]) * tbl30.STUDS_Y
				n18 += sqrt(v21 * v21 + v22 * v22)
			end

			local n19 = math.max(n18, 3)
			local n20 = clamp2(tbl30.NORMAL * clamp2(0.75 + n17 * 0.45, 0.72, 1.15), tbl30.MIN, tbl30.MAX)
			local n21 = clamp2(tbl29.DashSpeed, 0.5, 2)
			local n22 = math.max(n20, n19 / tbl30.MAX_SPEED) / n21
			local v21 = tbl30.MAXCORR * math.max(1, n21)
			local v22 = tbl30.MAXVEL * math.max(1, n21)
			local v23 = tbl30.VS_MAX + (tbl30.VS_MIN - tbl30.VS_MAX) * tbl29.Smooth
			local v24 = tbl30.LOOK + tbl29.Smooth * tbl30.LA_EXTRA
			local v25, part = fn91(instance)
			instance.AssemblyLinearVelocity = Vector3.new(0, instance.AssemblyLinearVelocity.Y, 0)
			local tbl49 = {}

			local function onChildAdded(child)
				if child ~= part then
					if child:IsA("BodyVelocity") then
						tbl49[#tbl49 + 1] = child
						return
					end

					if child:IsA("LinearVelocity") then
						tbl49[#tbl49 + 1] = child
					end
				end
			end

			for _, child in ipairs(instance:GetChildren()) do
				onChildAdded(child)
			end

			local connection = instance.ChildAdded:Connect(onChildAdded)
			local parent = humanoid.Parent
			local tbl50 = {}

			local function onStepped()
				if not parent then
					return
				end

				for _, child in ipairs(parent:GetChildren()) do
					if child:IsA("BasePart") then
						if tbl50[child] == nil then
							tbl50[child] = child.CanCollide
						end

						child.CanCollide = false
					end
				end
			end

			onStepped()
			local connection2 = RunService.Stepped:Connect(onStepped)
			local fwd3 = fwd2
			local n23 = 0
			local tbl51 = { lastRawPos = arg and arg.Position, smoothVel = Vector3.zero }
			local now2 = os.clock()
			local n24 = 0
			local flag17 = false
			local flag18 = false
			local velocity
			local n25 = 0
			local connection3

			local function fn93(arg3, arg4)
				if not connection3 then
					return
				end

				connection3:Disconnect()
				connection3 = nil
				connection2:Disconnect()
				connection:Disconnect()
				tbl35.stop = nil

				for k, CanCollide in pairs(tbl50) do
					if k and k.Parent then
						k.CanCollide = CanCollide
					end
				end

				fn90(instance, arg3)

				if instance.Parent then
					if arg3 then
						if arg4 then
							local position2 = instance.Position
							local vector = fn66(arg4 - position2)

							if vector.Magnitude > 0.1 then
								instance.CFrame = CFrame.lookAt(position2, position2 + vector.Unit)
							end
						end
					elseif humanoid.Parent and humanoid.Health > 0 then
						local assemblyLinearVelocity = instance.AssemblyLinearVelocity

						instance.AssemblyLinearVelocity = Vector3.new(
							assemblyLinearVelocity.X * 0.3,
							assemblyLinearVelocity.Y,
							assemblyLinearVelocity.Z * 0.3
						)
					end
				end

				if humanoid.Parent then
					humanoid.AutoRotate = true
				end

				tbl35.dashing = false
				tbl35.lastFire = os.clock()
				fn88()
			end

			function tbl35.stop()
				fn93(false)
			end

			local function onHeartbeat(deltaTime)
				if tbl35.done then
					fn93(false)
					return
				end

				if flag then
					if instance.Parent then
						if humanoid.Parent then
							if humanoid.Health <= 0 then
								fn93(false)
								return
							end
							humanoid.AutoRotate = false
							local n26 = clamp2(deltaTime, 0.001, 0.1)
							local now3 = os.clock()
							local n27 = now3 - now2
							local position2 = instance.Position
							local stopMode = tbl29.StopMode

							if not (arg2 or arg and arg.Parent) and n24 <= now3 then
								n24 = now3 + 0.15
								arg = fn84(position2, fwd2)
								local v26 = tbl51
								tbl51.lastRawPos = nil
								v26.smoothVel = Vector3.zero
							end

							local v26, v27, v28 = fn85(position2, fwd2, arg, n26, tbl51)
							local v34 = v26
							local v35 = v27

							if tbl29.TrackFrame and v26 then
								local vector = fn66(v26 - tbl48.start)

								if vector.Magnitude > 2 then
									local n28 = clamp2(fn68(fn67(vector) - fn67(fwd3)), -tbl30.TRACK_MAX, tbl30.TRACK_MAX)
									local v29 = tbl30.TRACK_RATE * n26
									n23 += clamp2(n28 - n23, -v29, v29)
									local fwd = CFrame.Angles(0, n23, 0) * fwd3
									local v30 = tbl48
									local v31 = tbl48
									local right = fn69(fwd)
									v30.fwd = fwd
									v31.right = right
									tbl48.endWorld = tbl48.start + fwd * (sy - v20) * tbl30.STUDS_Y + tbl48.right * (v19 - sx) * tbl30.STUDS_X
								end
							end

							local v29 = fn86(tbl48, n25, v27)
							local n28 = v29.X - position2.X
							local n29 = v29.Z - position2.Z
							local v30 = sqrt(n28 * n28 + n29 * n29)
							local n30 = 1

							if tbl30.LAG_SLACK < v30 then
								n30 = clamp2(1 - (v30 - tbl30.LAG_SLACK) / tbl30.LAG_RANGE, tbl30.MIN_RATE, 1)
							end

							n25 = math.min(n25 + n26 / n22 * n30, 1)

							if stopMode ~= "Off" then
								if not flag17 and v26 and n25 >= 0.35 then
									local v31

									if stopMode ~= "Back" then
										v31 = v26
									else
										v31 = v26 + v28 * tbl30.BACK_OFF or v26
									end

									if fn72(v31, position, position2) <= tbl30.STOP_DIST then
										flag17 = true
										flag18 = true
									end
								end

								if not flag17 and v27 and n25 >= 0.6 and fn72(v27, position, position2) <= tbl30.SNAP then
									flag17 = true
									flag18 = true
								end
							end

							if not flag17 and n25 >= 1 then
								local v31 = fn86(tbl48, 1, v27)
								local n31 = v31.X - position2.X
								local n32 = v31.Z - position2.Z

								if n31 * n31 + n32 * n32 <= tbl30.END_TOL * tbl30.END_TOL or n22 * tbl30.MAX_STRETCH + tbl30.SETTLE <= n27 then
									flag17 = true
								end
							end

							position = position2

							if flag17 then
								if not (flag18 and v26) then
									v34 = nil
								end

								fn93(true, v34)
								return
							end

							local n31 = math.min(n25 + v24 / n22, 1)
							local v31 = fn86(tbl48, n25, v27)
							local n32 = (n31 - n25) * n22
							local vector = Vector3.zero

							if n32 > 0.0001 then
								local v32 = fn86(tbl48, n31, v27)
								vector = Vector3.new(v32.X - v31.X, 0, v32.Z - v31.Z) / n32 * n30
							end

							local vector3 = Vector3.new(v31.X - position2.X, 0, v31.Z - position2.Z) * tbl30.GAIN

							if v21 < vector3.Magnitude then
								vector3 = vector3.Unit * v21
							end

							local vector4 = vector + vector3

							if v22 < vector4.Magnitude then
								vector4 = vector4.Unit * v22
							end

							if v23 > 0 then
								if velocity then
									velocity = velocity:Lerp(vector4, 1 - math.exp(-v23 * n26))
								else
									velocity = vector4
								end
							else
								velocity = vector4
							end

							local jump = tbl29.Jump
							local flag19 = not jump

							if jump then
								flag19 = os.clock() - tbl35.jumpReq < 0.8
							end

							part.Velocity = velocity

							for i = #tbl49, 1, -1 do
								local bodyVelocity = tbl49[i]

								if bodyVelocity.Parent then
									if bodyVelocity:IsA("BodyVelocity") then
										bodyVelocity.Velocity = flag19 and Vector3.new(
											velocity.X,
											bodyVelocity.Velocity.Y,
											velocity.Z
										) or velocity
									elseif bodyVelocity:IsA("LinearVelocity") then
										bodyVelocity.VectorVelocity = flag19 and Vector3.new(
											velocity.X,
											bodyVelocity.VectorVelocity.Y,
											velocity.Z
										) or velocity
									end
								else
									table.remove(tbl49, i)
								end
							end

							local unit = vector.Magnitude > 0.001 and vector.Unit or fwd2

							if v27 and v26 then
								if n25 < 0.72 then
									if stopMode ~= "Back" then
										v35 = v26
									end

									local vector5 = fn66(v35 - position2)

									if vector5.Magnitude > 0.15 then
										local vector6 = unit:Lerp(vector5.Unit, clamp2((n25 - 0.2) / 0.52, 0, 0.75))

										if vector6.Magnitude > 0.0001 then
											unit = vector6.Unit
										end
									end
								else
									local vector5 = fn66(v26 - position2)

									if vector5.Magnitude > 0.15 then
										local vector6 = unit:Lerp(vector5.Unit, clamp2((n25 - 0.72) / 0.28, 0, 1))

										if vector6.Magnitude > 0.0001 then
											unit = vector6.Unit
										end
									end
								end
							end

							local v32, v33 = (instance.CFrame:Inverse() * CFrame.lookAt(position2, position2 + unit)):ToEulerAnglesXYZ()
							v25.AngularVelocity = Vector3.new(0, v33 * tbl30.BAV_GAIN, 0)
							return
						end

						fn93(false)
						return
					end

					fn93(false)
					return
				end

				fn93(false)
			end

			connection3 = RunService.Heartbeat:Connect(onHeartbeat)
		end

		local function fn93()
			local character = localPlayer.Character

			if character then
				local communicate = character:FindFirstChild("Communicate")

				if communicate then
					pcall(
						communicate.FireServer,
						communicate,
						{ Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" }
					)
				end
			end
		end

		local function fn94(arg, arg2, arg3)
			if arg2 then
				if arg2.Parent then
					local position = arg2.Position
					local position2 = arg.Position
					local vector = Vector3.new(position.X - position2.X, 0, position.Z - position2.Z)

					if vector.Magnitude > 0.5 then
						arg3 = vector.Unit
					end

					local lookVector = fn66(arg2.CFrame.LookVector)
					local vector3

					if lookVector.Magnitude > 0.0001 then
						vector3 = -lookVector.Unit or arg3
					else
						vector3 = arg3
					end

					local v19 = position + vector3 * (tbl29.StopMode == "Back" and tbl30.BACK_OFF or tbl30.BACK_DIST)
					local vector4 = Vector3.new(v19.X, position2.Y, v19.Z)
					if (vector4 - position2).Magnitude > 0.05 then
						arg.CFrame = CFrame.lookAt(position2, vector4)
						return arg3
					end
					return arg3
				end

				return arg3
			end

			return arg3
		end

		local v19

		local function fn95(Text, arg)
			tbl35.statusId = tbl35.statusId + 1
			local statusId = tbl35.statusId
			tbl35.statusUntil = os.clock() + 4
			if not v19 then
				return
			end

			v19.Text = Text
			local v20 = v19
			local color

			if arg then
				color = Color3.new(0.47058823704719543, 0.86274510622024536, 0.54901963472366333)
			else
				color = Color3.new(0.92156863212585449, 0.47058823704719543, 0.47058823704719543)
			end

			v20.TextColor3 = color

			task.delay(4, function()
				if tbl35.statusId ~= statusId or not v19 or not v19.Parent then
					return
				end
				v19.Text = ""
			end)
		end

		local function fn96(arg, arg2, arg3)
			local tbl48 = arg3 or {}
			local flag17 = tbl48.auto == true
			local isLethal = tbl48.isLethal == true
			local flag19 = tbl48.raw == true
			local track = tbl48.track
			if tbl35.dashing then
				return
			end

			if tbl35.waiting then
				return
			end

			if tbl35.done then
				return
			end

			if not flag then
				return
			end

			if fn65() > 0 then
				return
			end
			local v20
			v20, v20 = fn71()
			if not v20 then
				return
			end
			tbl35.waitToken = tbl35.waitToken + 1
			local waitToken = tbl35.waitToken
			tbl35.waiting = true

			task.spawn(function()
				local n18 = math.max(0.02, tbl29.JumpDashDelay or 0.2)
				local n19 = math.max(0, (arg or 0) - 0.03)
				local n20
				local text4 = "Missed — skipped"
				local out_of_range = "out_of_range"
				local no_target = "no_target"
				local missed = "missed"
				local finisher = "finisher"
				local blocked = "blocked"
				local text3 = "Blocked — skipped"
				local text2 = "Finisher — skipped"
				local text = "No target in radius"
				local instance = "Instance"
				local v21, flag20, v22, humanoid, currentCamera, lookVector, unit, performRadius, v23, isFinisherActive, parent, triggerRealJump, lethalJump, v24, v25, applyJump, jump, done, parent2, parent3, v62, currentCamera2, lookVector2, now2, waitAndVerifyCombat, tbl49, isAlive, v26, v27
				local v28
				local v29
				local flag22
				local flag23
				local v30
				local v31
				local v32
				local v33
				local v34
				local humanoid4
				local humanoid5
				local humanoid6
				local humanoid7
				local humanoid8
				local currentCamera4
				local currentCamera5
				local currentCamera6
				local currentCamera7
				local currentCamera8
				local lookVector4
				local lookVector5
				local lookVector6
				local lookVector7
				local lookVector8
				local unit3
				local unit4
				local unit5
				local unit6
				local unit7
				local performRadius3
				local performRadius4
				local performRadius5
				local performRadius6
				local performRadius7
				local performRadius8
				local performRadius9
				local performRadius10
				local performRadius11
				local performRadius12
				local performRadius13
				local v35
				local v36
				local v37
				local v38
				local v39
				local v40
				local v41
				local v42
				local v43
				local v44
				local v45
				local isFinisherActive2
				local isFinisherActive3
				local isFinisherActive4
				local isFinisherActive5
				local isFinisherActive6
				local isFinisherActive7
				local isFinisherActive8
				local isFinisherActive9
				local parent5
				local parent6
				local parent7
				local parent8
				local parent9
				local parent10
				local parent11
				local parent12
				local triggerRealJump2
				local triggerRealJump3
				local triggerRealJump4
				local triggerRealJump5
				local triggerRealJump6
				local triggerRealJump7
				local triggerRealJump8
				local triggerRealJump9
				local lethalJump2
				local lethalJump3
				local lethalJump4
				local lethalJump5
				local lethalJump6
				local lethalJump7
				local lethalJump8
				local lethalJump9
				local v46
				local v47
				local v48
				local v49
				local v50
				local v51
				local v52
				local v53
				local v54
				local v55
				local v56

				if isLethal and tbl29.JumpFirst then
					local n21 = arg or 0
					local n22 = n18 + 0.45
					local performRadius2, n23

					if n21 > n22 then
						local max2 = math.max
						local v57 = (arg or 0) - n18

						if n22 ~= n22 then
							LPH_CRASH()
						else
							n20 = max2(0, v57 - 0.03)

							if flag17 then
								local currentCamera3 = Workspace.CurrentCamera
								local lookVector3 = currentCamera3 and fn66(currentCamera3.CFrame.LookVector) or Vector3.zero
								local now3 = os.clock()
								local waitAndVerifyCombat2 = tbl2.WaitAndVerifyCombat

								local tbl50 = {
									delay = n20,
									radius = tbl29.PerformRadius,
									blockDetect = tbl29.BlockDetect,
									requireHit = tbl29.RequireHit,
									requireTarget = tbl29.RequireTarget,
									isLethal = isLethal,
									preferLook = lookVector3.Magnitude > 0.0001 and lookVector3.Unit or nil,
								}

								local function isAlive2()
									if tbl35.done then
										return false
									end

									if flag then
										if tbl35.waitToken ~= waitToken then
											return false
										end

										if isLethal and track and os.clock() - now3 < 0.38 and not track.IsPlaying then
											local character = localPlayer.Character

											if character and character:FindFirstChild("Lethal") == nil then
												if character:GetAttribute("Lethal") ~= true then
													return false
												end
												return true
											end
										end

										return true
									end

									return false
								end

								tbl50.isAlive = isAlive2
								local v58, v59
								v58, v21, v59 = waitAndVerifyCombat2(tbl50)

								if tbl35.waitToken == waitToken then
									if v58 then
										if typeof(v21) ~= instance then
											v21 = nil
										end

										flag20 = v59 == true
										tbl35.waiting = false

										if tbl35.done or tbl35.dashing then
											return
										elseif flag then
											v22, humanoid = fn71()

											if v22 then
												if humanoid ~= v20 then
													return
												else
													currentCamera = Workspace.CurrentCamera
													lookVector = currentCamera and fn66(currentCamera.CFrame.LookVector) or Vector3.zero

													if lookVector.Magnitude < 0.0001 then
														lookVector = fn66(v22.CFrame.LookVector)
													end

													unit = lookVector.Unit

													if tbl29.RequireTarget then
														if flag17 then
															performRadius2 = tbl29.PerformRadius
															n23 = isLethal and 12 or 8
															performRadius = performRadius2 + n23

															if performRadius then
																if flag19 then
																	v23 = nil

																	if v21 and v21.Parent then
																		v23 = fn70(v21)
																	end
																else
																	v23 = fn84(v22.Position, unit, performRadius)

																	if not v23 then
																		v23 = nil

																		if v21 and v21.Parent then
																			v23 = fn70(v21)
																		end
																	end
																end

																if tbl29.RequireTarget and not v23 and not flag19 then
																	fn95(text, false)
																	return
																else
																	if isLethal then
																		isFinisherActive = tbl2.IsFinisherActive
																		parent = v23 and v23.Parent
																		if isFinisherActive(parent, humanoid.Parent) then
																			fn95(text2, false)
																			return
																		end
																	end

																	if tbl29.BlockDetect and v23 and (tbl2.IsTargetCountering(v23.Parent) or not flag20 and tbl2.IsTargetBlocked(v23.Parent)) then
																		fn95(text3, false)
																		return
																	end
																	tbl35.dashing = true

																	if tbl29.JumpFirst then
																		tbl35.jumpReq = os.clock()
																		triggerRealJump = tbl35.triggerRealJump
																		lethalJump = arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
																		triggerRealJump(v22, humanoid, lethalJump)
																		task.wait(n18)

																		if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v22.Parent then
																			tbl35.dashing = false
																			return
																		elseif humanoid.Parent then
																			if humanoid.Health <= 0 then
																				tbl35.dashing = false
																				return
																			else
																				humanoid.AutoRotate = false
																				fn89(v22)

																				if flag19 then
																					v22.CFrame = CFrame.lookAt(v22.Position, v22.Position + unit)
																				end

																				v24 = fn94(v22, v23, unit)
																				fn93()
																				fn92(humanoid, v22, v23, v24, flag19)
																				return
																			end
																		else
																			tbl35.dashing = false
																			return
																		end
																	else
																		humanoid.AutoRotate = false
																		fn89(v22)

																		if flag19 then
																			v22.CFrame = CFrame.lookAt(v22.Position, v22.Position + unit)
																		end

																		v25 = fn94(v22, v23, unit)

																		if tbl29.Jump then
																			tbl35.jumpReq = os.clock()
																			applyJump = tbl35.applyJump
																			jump = arg2 or tbl30.JUMP
																			applyJump(v22, humanoid, jump)
																			task.wait(0.03)
																			done = tbl35.done

																			if done then
																				if done then
																					tbl35.dashing = false
																					tbl35.lastFire = os.clock()
																					fn88()

																					if humanoid.Parent then
																						humanoid.AutoRotate = true
																						return
																					else
																						return
																					end
																				end
																			else
																				done = not flag

																				if flag then
																					done = tbl35.waitToken ~= waitToken

																					if done then
																						tbl35.dashing = false
																						tbl35.lastFire = os.clock()
																						fn88()

																						if humanoid.Parent then
																							humanoid.AutoRotate = true
																							return
																						else
																							return
																						end
																					else
																						parent2 = v22.Parent
																						done = not parent2

																						if parent2 then
																							parent3 = humanoid.Parent
																							done = not parent3

																							if parent3 then
																								if humanoid.Health <= 0 then
																									tbl35.dashing = false
																									tbl35.lastFire = os.clock()
																									fn88()

																									if humanoid.Parent then
																										humanoid.AutoRotate = true
																										return
																									else
																										return
																									end
																								end
																							elseif done then
																								tbl35.dashing = false
																								tbl35.lastFire = os.clock()
																								fn88()

																								if humanoid.Parent then
																									humanoid.AutoRotate = true
																									return
																								else
																									return
																								end
																							end
																						elseif done then
																							tbl35.dashing = false
																							tbl35.lastFire = os.clock()
																							fn88()

																							if humanoid.Parent then
																								humanoid.AutoRotate = true
																								return
																							else
																								return
																							end
																						end
																					end
																				elseif done then
																					tbl35.dashing = false
																					tbl35.lastFire = os.clock()
																					fn88()

																					if humanoid.Parent then
																						humanoid.AutoRotate = true
																						return
																					else
																						return
																					end
																				end
																			end

																			v62 = fn94(v22, v23, v25)
																			fn93()
																			fn92(humanoid, v22, v23, v62, flag19)
																			return
																		else
																			v62 = v25
																			fn93()
																			fn92(humanoid, v22, v23, v62, flag19)
																			return
																		end
																	end
																end
															end
														end

														performRadius3 = tbl29.PerformRadius or nil
													else
														performRadius3 = nil
													end

													if flag19 then
														v35 = nil

														if v21 and v21.Parent then
															v35 = fn70(v21)
														end
													else
														v35 = fn84(v22.Position, unit, performRadius3)

														if not v35 then
															v35 = nil

															if v21 and v21.Parent then
																v35 = fn70(v21)
															end
														end
													end

													if tbl29.RequireTarget and not v35 and not flag19 then
														fn95(text, false)
													else
														if isLethal then
															isFinisherActive2 = tbl2.IsFinisherActive
															parent5 = v35 and v35.Parent
															if isFinisherActive2(parent5, humanoid.Parent) then
																fn95(text2, false)
																return
															end
														end

														if tbl29.BlockDetect and v35 and (tbl2.IsTargetCountering(v35.Parent) or not flag20 and tbl2.IsTargetBlocked(v35.Parent)) then
															fn95(text3, false)
															return
														end
														tbl35.dashing = true

														if tbl29.JumpFirst then
															tbl35.jumpReq = os.clock()
															triggerRealJump2 = tbl35.triggerRealJump
															lethalJump2 = arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
															triggerRealJump2(v22, humanoid, lethalJump2)
															task.wait(n18)

															if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v22.Parent then
																tbl35.dashing = false
															elseif humanoid.Parent then
																if humanoid.Health <= 0 then
																	tbl35.dashing = false
																else
																	humanoid.AutoRotate = false
																	fn89(v22)

																	if flag19 then
																		v22.CFrame = CFrame.lookAt(v22.Position, v22.Position + unit)
																	end

																	v46 = fn94(v22, v35, unit)
																	fn93()
																	fn92(humanoid, v22, v35, v46, flag19)
																end
															else
																tbl35.dashing = false
															end
														else
															humanoid.AutoRotate = false
															fn89(v22)

															if flag19 then
																v22.CFrame = CFrame.lookAt(v22.Position, v22.Position + unit)
															end

															v25 = fn94(v22, v35, unit)

															if tbl29.Jump then
																tbl35.jumpReq = os.clock()
																applyJump = tbl35.applyJump
																jump = arg2 or tbl30.JUMP
																applyJump(v22, humanoid, jump)
																task.wait(0.03)
																done = tbl35.done

																if done then
																	if done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid.Parent then
																			humanoid.AutoRotate = true
																			return
																		else
																			return
																		end
																	end
																else
																	done = not flag

																	if flag then
																		done = tbl35.waitToken ~= waitToken

																		if done then
																			tbl35.dashing = false
																			tbl35.lastFire = os.clock()
																			fn88()

																			if humanoid.Parent then
																				humanoid.AutoRotate = true
																				return
																			else
																				return
																			end
																		else
																			parent2 = v22.Parent
																			done = not parent2

																			if parent2 then
																				parent3 = humanoid.Parent
																				done = not parent3

																				if parent3 then
																					if humanoid.Health <= 0 then
																						tbl35.dashing = false
																						tbl35.lastFire = os.clock()
																						fn88()

																						if humanoid.Parent then
																							humanoid.AutoRotate = true
																							return
																						else
																							return
																						end
																					end
																				elseif done then
																					tbl35.dashing = false
																					tbl35.lastFire = os.clock()
																					fn88()

																					if humanoid.Parent then
																						humanoid.AutoRotate = true
																						return
																					else
																						return
																					end
																				end
																			elseif done then
																				tbl35.dashing = false
																				tbl35.lastFire = os.clock()
																				fn88()

																				if humanoid.Parent then
																					humanoid.AutoRotate = true
																					return
																				else
																					return
																				end
																			end
																		end
																	elseif done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid.Parent then
																			humanoid.AutoRotate = true
																			return
																		else
																			return
																		end
																	end
																end

																v62 = fn94(v22, v35, v25)
																fn93()
																fn92(humanoid, v22, v35, v62, flag19)
															else
																v62 = v25
																fn93()
																fn92(humanoid, v22, v35, v62, flag19)
															end
														end
													end
												end
											else
												return
											end
										else
											return
										end
									else
										tbl35.waiting = false

										if v21 ~= blocked then
											if v21 ~= finisher then
												if v21 ~= missed then
													if v21 ~= no_target then
														if v21 ~= out_of_range then
															return
														else
															fn95(text, false)
														end
													else
														fn95(text, false)
													end
												else
													fn95(text4, false)
												end
											else
												fn95(text2, false)
											end
										else
											fn95(text3, false)
										end
									end
								end
							else
								if n20 > 0 then
									task.wait(n20)
								end

								if tbl35.waitToken ~= waitToken then
									return
								else
									tbl35.waiting = false

									if tbl35.done or tbl35.dashing then
										return
									elseif flag then
										v30, humanoid4 = fn71()

										if v30 then
											if humanoid4 ~= v20 then
												return
											else
												currentCamera4 = Workspace.CurrentCamera
												lookVector4 = currentCamera4 and fn66(currentCamera4.CFrame.LookVector) or Vector3.zero

												if lookVector4.Magnitude < 0.0001 then
													lookVector4 = fn66(v30.CFrame.LookVector)
												end

												unit3 = lookVector4.Unit

												if tbl29.RequireTarget then
													if flag17 then
														performRadius2 = tbl29.PerformRadius
														n23 = isLethal and 12 or 8
														performRadius4 = performRadius2 + n23

														if performRadius4 then
															if flag19 then
																v36 = nil
															else
																v36 = fn84(v30.Position, unit3, performRadius4)

																if not v36 then
																	v36 = nil
																end
															end

															if tbl29.RequireTarget and not v36 and not flag19 then
																fn95(text, false)
																return
															else
																if isLethal then
																	isFinisherActive3 = tbl2.IsFinisherActive
																	parent6 = v36 and v36.Parent
																	if isFinisherActive3(parent6, humanoid4.Parent) then
																		fn95(text2, false)
																		return
																	end
																end

																if tbl29.BlockDetect and v36 and (tbl2.IsTargetCountering(v36.Parent) or true and tbl2.IsTargetBlocked(v36.Parent)) then
																	fn95(text3, false)
																	return
																end
																tbl35.dashing = true

																if tbl29.JumpFirst then
																	tbl35.jumpReq = os.clock()
																	triggerRealJump3 = tbl35.triggerRealJump
																	lethalJump3 = arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
																	triggerRealJump3(v30, humanoid4, lethalJump3)
																	task.wait(n18)

																	if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v30.Parent then
																		tbl35.dashing = false
																		return
																	elseif humanoid4.Parent then
																		if humanoid4.Health <= 0 then
																			tbl35.dashing = false
																			return
																		else
																			humanoid4.AutoRotate = false
																			fn89(v30)

																			if flag19 then
																				v30.CFrame = CFrame.lookAt(v30.Position, v30.Position + unit3)
																			end

																			v47 = fn94(v30, v36, unit3)
																			fn93()
																			fn92(humanoid4, v30, v36, v47, flag19)
																			return
																		end
																	else
																		tbl35.dashing = false
																		return
																	end
																else
																	humanoid4.AutoRotate = false
																	fn89(v30)

																	if flag19 then
																		v30.CFrame = CFrame.lookAt(v30.Position, v30.Position + unit3)
																	end

																	v25 = fn94(v30, v36, unit3)

																	if tbl29.Jump then
																		tbl35.jumpReq = os.clock()
																		applyJump = tbl35.applyJump
																		jump = arg2 or tbl30.JUMP
																		applyJump(v30, humanoid4, jump)
																		task.wait(0.03)
																		done = tbl35.done

																		if done then
																			if done then
																				tbl35.dashing = false
																				tbl35.lastFire = os.clock()
																				fn88()

																				if humanoid4.Parent then
																					humanoid4.AutoRotate = true
																					return
																				else
																					return
																				end
																			end
																		else
																			done = not flag

																			if flag then
																				done = tbl35.waitToken ~= waitToken

																				if done then
																					tbl35.dashing = false
																					tbl35.lastFire = os.clock()
																					fn88()

																					if humanoid4.Parent then
																						humanoid4.AutoRotate = true
																						return
																					else
																						return
																					end
																				else
																					parent2 = v30.Parent
																					done = not parent2

																					if parent2 then
																						parent3 = humanoid4.Parent
																						done = not parent3

																						if parent3 then
																							if humanoid4.Health <= 0 then
																								tbl35.dashing = false
																								tbl35.lastFire = os.clock()
																								fn88()

																								if humanoid4.Parent then
																									humanoid4.AutoRotate = true
																									return
																								else
																									return
																								end
																							end
																						elseif done then
																							tbl35.dashing = false
																							tbl35.lastFire = os.clock()
																							fn88()

																							if humanoid4.Parent then
																								humanoid4.AutoRotate = true
																								return
																							else
																								return
																							end
																						end
																					elseif done then
																						tbl35.dashing = false
																						tbl35.lastFire = os.clock()
																						fn88()

																						if humanoid4.Parent then
																							humanoid4.AutoRotate = true
																							return
																						else
																							return
																						end
																					end
																				end
																			elseif done then
																				tbl35.dashing = false
																				tbl35.lastFire = os.clock()
																				fn88()

																				if humanoid4.Parent then
																					humanoid4.AutoRotate = true
																					return
																				else
																					return
																				end
																			end
																		end

																		v62 = fn94(v30, v36, v25)
																		fn93()
																		fn92(humanoid4, v30, v36, v62, flag19)
																		return
																	else
																		v62 = v25
																		fn93()
																		fn92(humanoid4, v30, v36, v62, flag19)
																		return
																	end
																end
															end
														end
													end

													performRadius5 = tbl29.PerformRadius or nil
												else
													performRadius5 = nil
												end

												if flag19 then
													v37 = nil
												else
													v37 = fn84(v30.Position, unit3, performRadius5)

													if not v37 then
														v37 = nil
													end
												end

												if tbl29.RequireTarget and not v37 and not flag19 then
													fn95(text, false)
												else
													if isLethal then
														isFinisherActive4 = tbl2.IsFinisherActive
														parent7 = v37 and v37.Parent
														if isFinisherActive4(parent7, humanoid4.Parent) then
															fn95(text2, false)
															return
														end
													end

													if tbl29.BlockDetect and v37 and (tbl2.IsTargetCountering(v37.Parent) or true and tbl2.IsTargetBlocked(v37.Parent)) then
														fn95(text3, false)
														return
													end
													tbl35.dashing = true

													if tbl29.JumpFirst then
														tbl35.jumpReq = os.clock()
														triggerRealJump4 = tbl35.triggerRealJump
														lethalJump4 = arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
														triggerRealJump4(v30, humanoid4, lethalJump4)
														task.wait(n18)

														if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v30.Parent then
															tbl35.dashing = false
														elseif humanoid4.Parent then
															if humanoid4.Health <= 0 then
																tbl35.dashing = false
															else
																humanoid4.AutoRotate = false
																fn89(v30)

																if flag19 then
																	v30.CFrame = CFrame.lookAt(v30.Position, v30.Position + unit3)
																end

																v48 = fn94(v30, v37, unit3)
																fn93()
																fn92(humanoid4, v30, v37, v48, flag19)
															end
														else
															tbl35.dashing = false
														end
													else
														humanoid4.AutoRotate = false
														fn89(v30)

														if flag19 then
															v30.CFrame = CFrame.lookAt(v30.Position, v30.Position + unit3)
														end

														v25 = fn94(v30, v37, unit3)

														if tbl29.Jump then
															tbl35.jumpReq = os.clock()
															applyJump = tbl35.applyJump
															jump = arg2 or tbl30.JUMP
															applyJump(v30, humanoid4, jump)
															task.wait(0.03)
															done = tbl35.done

															if done then
																if done then
																	tbl35.dashing = false
																	tbl35.lastFire = os.clock()
																	fn88()

																	if humanoid4.Parent then
																		humanoid4.AutoRotate = true
																		return
																	else
																		return
																	end
																end
															else
																done = not flag

																if flag then
																	done = tbl35.waitToken ~= waitToken

																	if done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid4.Parent then
																			humanoid4.AutoRotate = true
																			return
																		else
																			return
																		end
																	else
																		parent2 = v30.Parent
																		done = not parent2

																		if parent2 then
																			parent3 = humanoid4.Parent
																			done = not parent3

																			if parent3 then
																				if humanoid4.Health <= 0 then
																					tbl35.dashing = false
																					tbl35.lastFire = os.clock()
																					fn88()

																					if humanoid4.Parent then
																						humanoid4.AutoRotate = true
																						return
																					else
																						return
																					end
																				end
																			elseif done then
																				tbl35.dashing = false
																				tbl35.lastFire = os.clock()
																				fn88()

																				if humanoid4.Parent then
																					humanoid4.AutoRotate = true
																					return
																				else
																					return
																				end
																			end
																		elseif done then
																			tbl35.dashing = false
																			tbl35.lastFire = os.clock()
																			fn88()

																			if humanoid4.Parent then
																				humanoid4.AutoRotate = true
																				return
																			else
																				return
																			end
																		end
																	end
																elseif done then
																	tbl35.dashing = false
																	tbl35.lastFire = os.clock()
																	fn88()

																	if humanoid4.Parent then
																		humanoid4.AutoRotate = true
																		return
																	else
																		return
																	end
																end
															end

															v62 = fn94(v30, v37, v25)
															fn93()
															fn92(humanoid4, v30, v37, v62, flag19)
														else
															v62 = v25
															fn93()
															fn92(humanoid4, v30, v37, v62, flag19)
														end
													end
												end
											end
										else
											return
										end
									else
										return
									end
								end
							end
						end
					elseif flag17 then
						currentCamera2 = Workspace.CurrentCamera
						lookVector2 = currentCamera2 and fn66(currentCamera2.CFrame.LookVector) or Vector3.zero
						now2 = os.clock()
						waitAndVerifyCombat = tbl2.WaitAndVerifyCombat

						tbl49 = {
							delay = n19,
							radius = tbl29.PerformRadius,
							blockDetect = tbl29.BlockDetect,
							requireHit = tbl29.RequireHit,
							requireTarget = tbl29.RequireTarget,
							isLethal = isLethal,
							preferLook = lookVector2.Magnitude > 0.0001 and lookVector2.Unit or nil,
						}

						isAlive = function()
							if tbl35.done then
								return false
							end

							if flag then
								if tbl35.waitToken ~= waitToken then
									return false
								end

								if isLethal and track and os.clock() - now2 < 0.38 and not track.IsPlaying then
									local character = localPlayer.Character

									if character and character:FindFirstChild("Lethal") == nil then
										if character:GetAttribute("Lethal") ~= true then
											return false
										end
										return true
									end
								end

								return true
							end

							return false
						end

						tbl49.isAlive = isAlive
						v26, v28, v27 = waitAndVerifyCombat(tbl49)

						if tbl35.waitToken == waitToken then
							if v26 then
								if typeof(v28) ~= instance then
									v28 = nil
								end

								flag22 = v27 == true
								tbl35.waiting = false

								if tbl35.done or tbl35.dashing then
									return
								elseif flag then
									v31, humanoid5 = fn71()

									if v31 then
										if humanoid5 ~= v20 then
											return
										else
											currentCamera5 = Workspace.CurrentCamera
											lookVector5 = currentCamera5 and fn66(currentCamera5.CFrame.LookVector) or Vector3.zero

											if lookVector5.Magnitude < 0.0001 then
												lookVector5 = fn66(v31.CFrame.LookVector)
											end

											unit4 = lookVector5.Unit

											if tbl29.RequireTarget then
												if flag17 then
													performRadius2 = tbl29.PerformRadius
													n23 = isLethal and 12 or 8
													performRadius6 = performRadius2 + n23

													if performRadius6 then
														if flag19 then
															v38 = nil

															if v28 and v28.Parent then
																v38 = fn70(v28)
															end
														else
															v38 = fn84(v31.Position, unit4, performRadius6)

															if not v38 then
																v38 = nil

																if v28 and v28.Parent then
																	v38 = fn70(v28)
																end
															end
														end

														if tbl29.RequireTarget and not v38 and not flag19 then
															fn95(text, false)
															return
														else
															if isLethal then
																isFinisherActive5 = tbl2.IsFinisherActive
																parent8 = v38 and v38.Parent
																if isFinisherActive5(parent8, humanoid5.Parent) then
																	fn95(text2, false)
																	return
																end
															end

															if tbl29.BlockDetect and v38 and (tbl2.IsTargetCountering(v38.Parent) or not flag22 and tbl2.IsTargetBlocked(v38.Parent)) then
																fn95(text3, false)
																return
															end
															tbl35.dashing = true

															if tbl29.JumpFirst then
																tbl35.jumpReq = os.clock()
																triggerRealJump5 = tbl35.triggerRealJump
																lethalJump5 = arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
																triggerRealJump5(v31, humanoid5, lethalJump5)
																task.wait(n18)

																if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v31.Parent then
																	tbl35.dashing = false
																	return
																elseif humanoid5.Parent then
																	if humanoid5.Health <= 0 then
																		tbl35.dashing = false
																		return
																	else
																		humanoid5.AutoRotate = false
																		fn89(v31)

																		if flag19 then
																			v31.CFrame = CFrame.lookAt(v31.Position, v31.Position + unit4)
																		end

																		v49 = fn94(v31, v38, unit4)
																		fn93()
																		fn92(humanoid5, v31, v38, v49, flag19)
																		return
																	end
																else
																	tbl35.dashing = false
																	return
																end
															else
																humanoid5.AutoRotate = false
																fn89(v31)

																if flag19 then
																	v31.CFrame = CFrame.lookAt(v31.Position, v31.Position + unit4)
																end

																v25 = fn94(v31, v38, unit4)

																if tbl29.Jump then
																	tbl35.jumpReq = os.clock()
																	applyJump = tbl35.applyJump
																	jump = arg2 or tbl30.JUMP
																	applyJump(v31, humanoid5, jump)
																	task.wait(0.03)
																	done = tbl35.done

																	if done then
																		if done then
																			tbl35.dashing = false
																			tbl35.lastFire = os.clock()
																			fn88()

																			if humanoid5.Parent then
																				humanoid5.AutoRotate = true
																				return
																			else
																				return
																			end
																		end
																	else
																		done = not flag

																		if flag then
																			done = tbl35.waitToken ~= waitToken

																			if done then
																				tbl35.dashing = false
																				tbl35.lastFire = os.clock()
																				fn88()

																				if humanoid5.Parent then
																					humanoid5.AutoRotate = true
																					return
																				else
																					return
																				end
																			else
																				parent2 = v31.Parent
																				done = not parent2

																				if parent2 then
																					parent3 = humanoid5.Parent
																					done = not parent3

																					if parent3 then
																						if humanoid5.Health <= 0 then
																							tbl35.dashing = false
																							tbl35.lastFire = os.clock()
																							fn88()

																							if humanoid5.Parent then
																								humanoid5.AutoRotate = true
																								return
																							else
																								return
																							end
																						end
																					elseif done then
																						tbl35.dashing = false
																						tbl35.lastFire = os.clock()
																						fn88()

																						if humanoid5.Parent then
																							humanoid5.AutoRotate = true
																							return
																						else
																							return
																						end
																					end
																				elseif done then
																					tbl35.dashing = false
																					tbl35.lastFire = os.clock()
																					fn88()

																					if humanoid5.Parent then
																						humanoid5.AutoRotate = true
																						return
																					else
																						return
																					end
																				end
																			end
																		elseif done then
																			tbl35.dashing = false
																			tbl35.lastFire = os.clock()
																			fn88()

																			if humanoid5.Parent then
																				humanoid5.AutoRotate = true
																				return
																			else
																				return
																			end
																		end
																	end

																	v62 = fn94(v31, v38, v25)
																	fn93()
																	fn92(humanoid5, v31, v38, v62, flag19)
																	return
																else
																	v62 = v25
																	fn93()
																	fn92(humanoid5, v31, v38, v62, flag19)
																	return
																end
															end
														end
													end
												end

												performRadius7 = tbl29.PerformRadius or nil
											else
												performRadius7 = nil
											end

											if flag19 then
												v39 = nil

												if v28 and v28.Parent then
													v39 = fn70(v28)
												end
											else
												v39 = fn84(v31.Position, unit4, performRadius7)

												if not v39 then
													v39 = nil

													if v28 and v28.Parent then
														v39 = fn70(v28)
													end
												end
											end

											if tbl29.RequireTarget and not v39 and not flag19 then
												fn95(text, false)
											else
												if isLethal then
													isFinisherActive6 = tbl2.IsFinisherActive
													parent9 = v39 and v39.Parent
													if isFinisherActive6(parent9, humanoid5.Parent) then
														fn95(text2, false)
														return
													end
												end

												if tbl29.BlockDetect and v39 and (tbl2.IsTargetCountering(v39.Parent) or not flag22 and tbl2.IsTargetBlocked(v39.Parent)) then
													fn95(text3, false)
													return
												end
												tbl35.dashing = true

												if tbl29.JumpFirst then
													tbl35.jumpReq = os.clock()
													triggerRealJump6 = tbl35.triggerRealJump
													lethalJump6 = arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
													triggerRealJump6(v31, humanoid5, lethalJump6)
													task.wait(n18)

													if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v31.Parent then
														tbl35.dashing = false
													elseif humanoid5.Parent then
														if humanoid5.Health <= 0 then
															tbl35.dashing = false
														else
															humanoid5.AutoRotate = false
															fn89(v31)

															if flag19 then
																v31.CFrame = CFrame.lookAt(v31.Position, v31.Position + unit4)
															end

															v50 = fn94(v31, v39, unit4)
															fn93()
															fn92(humanoid5, v31, v39, v50, flag19)
														end
													else
														tbl35.dashing = false
													end
												else
													humanoid5.AutoRotate = false
													fn89(v31)

													if flag19 then
														v31.CFrame = CFrame.lookAt(v31.Position, v31.Position + unit4)
													end

													v25 = fn94(v31, v39, unit4)

													if tbl29.Jump then
														tbl35.jumpReq = os.clock()
														applyJump = tbl35.applyJump
														jump = arg2 or tbl30.JUMP
														applyJump(v31, humanoid5, jump)
														task.wait(0.03)
														done = tbl35.done

														if done then
															if done then
																tbl35.dashing = false
																tbl35.lastFire = os.clock()
																fn88()

																if humanoid5.Parent then
																	humanoid5.AutoRotate = true
																	return
																else
																	return
																end
															end
														else
															done = not flag

															if flag then
																done = tbl35.waitToken ~= waitToken

																if done then
																	tbl35.dashing = false
																	tbl35.lastFire = os.clock()
																	fn88()

																	if humanoid5.Parent then
																		humanoid5.AutoRotate = true
																		return
																	else
																		return
																	end
																else
																	parent2 = v31.Parent
																	done = not parent2

																	if parent2 then
																		parent3 = humanoid5.Parent
																		done = not parent3

																		if parent3 then
																			if humanoid5.Health <= 0 then
																				tbl35.dashing = false
																				tbl35.lastFire = os.clock()
																				fn88()

																				if humanoid5.Parent then
																					humanoid5.AutoRotate = true
																					return
																				else
																					return
																				end
																			end
																		elseif done then
																			tbl35.dashing = false
																			tbl35.lastFire = os.clock()
																			fn88()

																			if humanoid5.Parent then
																				humanoid5.AutoRotate = true
																				return
																			else
																				return
																			end
																		end
																	elseif done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid5.Parent then
																			humanoid5.AutoRotate = true
																			return
																		else
																			return
																		end
																	end
																end
															elseif done then
																tbl35.dashing = false
																tbl35.lastFire = os.clock()
																fn88()

																if humanoid5.Parent then
																	humanoid5.AutoRotate = true
																	return
																else
																	return
																end
															end
														end

														v62 = fn94(v31, v39, v25)
														fn93()
														fn92(humanoid5, v31, v39, v62, flag19)
													else
														v62 = v25
														fn93()
														fn92(humanoid5, v31, v39, v62, flag19)
													end
												end
											end
										end
									else
										return
									end
								else
									return
								end
							else
								tbl35.waiting = false

								if v28 ~= blocked then
									if v28 ~= finisher then
										if v28 ~= missed then
											if v28 ~= no_target then
												if v28 ~= out_of_range then
													return
												else
													fn95(text, false)
												end
											else
												fn95(text, false)
											end
										else
											fn95(text4, false)
										end
									else
										fn95(text2, false)
									end
								else
									fn95(text3, false)
								end
							end
						end
					else
						if n19 > 0 then
							task.wait(n19)
						end

						if tbl35.waitToken ~= waitToken then
							return
						else
							tbl35.waiting = false

							if tbl35.done or tbl35.dashing then
								return
							elseif flag then
								v32, humanoid6 = fn71()

								if v32 then
									if humanoid6 ~= v20 then
										return
									else
										currentCamera6 = Workspace.CurrentCamera
										lookVector6 = currentCamera6 and fn66(currentCamera6.CFrame.LookVector) or Vector3.zero

										if lookVector6.Magnitude < 0.0001 then
											lookVector6 = fn66(v32.CFrame.LookVector)
										end

										unit5 = lookVector6.Unit

										if tbl29.RequireTarget then
											if flag17 then
												performRadius8 = tbl29.PerformRadius + (isLethal and 12 or 8)

												if performRadius8 then
													if flag19 then
														v40 = nil
													else
														v40 = fn84(v32.Position, unit5, performRadius8)

														if not v40 then
															v40 = nil
														end
													end

													if tbl29.RequireTarget and not v40 and not flag19 then
														fn95(text, false)
														return
													else
														if isLethal then
															isFinisherActive7 = tbl2.IsFinisherActive
															parent10 = v40 and v40.Parent
															if isFinisherActive7(parent10, humanoid6.Parent) then
																fn95(text2, false)
																return
															end
														end

														if tbl29.BlockDetect and v40 and (tbl2.IsTargetCountering(v40.Parent) or true and tbl2.IsTargetBlocked(v40.Parent)) then
															fn95(text3, false)
															return
														end
														tbl35.dashing = true

														if tbl29.JumpFirst then
															tbl35.jumpReq = os.clock()
															triggerRealJump7 = tbl35.triggerRealJump
															lethalJump7 = arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
															triggerRealJump7(v32, humanoid6, lethalJump7)
															task.wait(n18)

															if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v32.Parent then
																tbl35.dashing = false
																return
															elseif humanoid6.Parent then
																if humanoid6.Health <= 0 then
																	tbl35.dashing = false
																	return
																else
																	humanoid6.AutoRotate = false
																	fn89(v32)

																	if flag19 then
																		v32.CFrame = CFrame.lookAt(v32.Position, v32.Position + unit5)
																	end

																	v51 = fn94(v32, v40, unit5)
																	fn93()
																	fn92(humanoid6, v32, v40, v51, flag19)
																	return
																end
															else
																tbl35.dashing = false
																return
															end
														else
															humanoid6.AutoRotate = false
															fn89(v32)

															if flag19 then
																v32.CFrame = CFrame.lookAt(v32.Position, v32.Position + unit5)
															end

															v25 = fn94(v32, v40, unit5)

															if tbl29.Jump then
																tbl35.jumpReq = os.clock()
																applyJump = tbl35.applyJump
																jump = arg2 or tbl30.JUMP
																applyJump(v32, humanoid6, jump)
																task.wait(0.03)
																done = tbl35.done

																if done then
																	if done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid6.Parent then
																			humanoid6.AutoRotate = true
																			return
																		else
																			return
																		end
																	end
																else
																	done = not flag

																	if flag then
																		done = tbl35.waitToken ~= waitToken

																		if done then
																			tbl35.dashing = false
																			tbl35.lastFire = os.clock()
																			fn88()

																			if humanoid6.Parent then
																				humanoid6.AutoRotate = true
																				return
																			else
																				return
																			end
																		else
																			parent2 = v32.Parent
																			done = not parent2

																			if parent2 then
																				parent3 = humanoid6.Parent
																				done = not parent3

																				if parent3 then
																					if humanoid6.Health <= 0 then
																						tbl35.dashing = false
																						tbl35.lastFire = os.clock()
																						fn88()

																						if humanoid6.Parent then
																							humanoid6.AutoRotate = true
																							return
																						else
																							return
																						end
																					end
																				elseif done then
																					tbl35.dashing = false
																					tbl35.lastFire = os.clock()
																					fn88()

																					if humanoid6.Parent then
																						humanoid6.AutoRotate = true
																						return
																					else
																						return
																					end
																				end
																			elseif done then
																				tbl35.dashing = false
																				tbl35.lastFire = os.clock()
																				fn88()

																				if humanoid6.Parent then
																					humanoid6.AutoRotate = true
																					return
																				else
																					return
																				end
																			end
																		end
																	elseif done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid6.Parent then
																			humanoid6.AutoRotate = true
																			return
																		else
																			return
																		end
																	end
																end

																v62 = fn94(v32, v40, v25)
																fn93()
																fn92(humanoid6, v32, v40, v62, flag19)
																return
															else
																v62 = v25
																fn93()
																fn92(humanoid6, v32, v40, v62, flag19)
																return
															end
														end
													end
												end
											end

											performRadius9 = tbl29.PerformRadius or nil
										else
											performRadius9 = nil
										end

										if flag19 then
											v41 = nil
										else
											v41 = fn84(v32.Position, unit5, performRadius9)

											if not v41 then
												v41 = nil
											end
										end

										if tbl29.RequireTarget and not v41 and not flag19 then
											fn95(text, false)
										else
											if isLethal then
												isFinisherActive8 = tbl2.IsFinisherActive
												parent11 = v41 and v41.Parent
												if isFinisherActive8(parent11, humanoid6.Parent) then
													fn95(text2, false)
													return
												end
											end

											if tbl29.BlockDetect and v41 and (tbl2.IsTargetCountering(v41.Parent) or true and tbl2.IsTargetBlocked(v41.Parent)) then
												fn95(text3, false)
												return
											end
											tbl35.dashing = true

											if tbl29.JumpFirst then
												tbl35.jumpReq = os.clock()
												triggerRealJump8 = tbl35.triggerRealJump
												lethalJump8 = arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
												triggerRealJump8(v32, humanoid6, lethalJump8)
												task.wait(n18)

												if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v32.Parent then
													tbl35.dashing = false
												elseif humanoid6.Parent then
													if humanoid6.Health <= 0 then
														tbl35.dashing = false
													else
														humanoid6.AutoRotate = false
														fn89(v32)

														if flag19 then
															v32.CFrame = CFrame.lookAt(v32.Position, v32.Position + unit5)
														end

														v52 = fn94(v32, v41, unit5)
														fn93()
														fn92(humanoid6, v32, v41, v52, flag19)
													end
												else
													tbl35.dashing = false
												end
											else
												humanoid6.AutoRotate = false
												fn89(v32)

												if flag19 then
													v32.CFrame = CFrame.lookAt(v32.Position, v32.Position + unit5)
												end

												v25 = fn94(v32, v41, unit5)

												if tbl29.Jump then
													tbl35.jumpReq = os.clock()
													applyJump = tbl35.applyJump
													jump = arg2 or tbl30.JUMP
													applyJump(v32, humanoid6, jump)
													task.wait(0.03)
													done = tbl35.done

													if done then
														if done then
															tbl35.dashing = false
															tbl35.lastFire = os.clock()
															fn88()

															if humanoid6.Parent then
																humanoid6.AutoRotate = true
																return
															else
																return
															end
														end
													else
														done = not flag

														if flag then
															done = tbl35.waitToken ~= waitToken

															if done then
																tbl35.dashing = false
																tbl35.lastFire = os.clock()
																fn88()

																if humanoid6.Parent then
																	humanoid6.AutoRotate = true
																	return
																else
																	return
																end
															else
																parent2 = v32.Parent
																done = not parent2

																if parent2 then
																	parent3 = humanoid6.Parent
																	done = not parent3

																	if parent3 then
																		if humanoid6.Health <= 0 then
																			tbl35.dashing = false
																			tbl35.lastFire = os.clock()
																			fn88()

																			if humanoid6.Parent then
																				humanoid6.AutoRotate = true
																				return
																			else
																				return
																			end
																		end
																	elseif done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid6.Parent then
																			humanoid6.AutoRotate = true
																			return
																		else
																			return
																		end
																	end
																elseif done then
																	tbl35.dashing = false
																	tbl35.lastFire = os.clock()
																	fn88()

																	if humanoid6.Parent then
																		humanoid6.AutoRotate = true
																		return
																	else
																		return
																	end
																end
															end
														elseif done then
															tbl35.dashing = false
															tbl35.lastFire = os.clock()
															fn88()

															if humanoid6.Parent then
																humanoid6.AutoRotate = true
																return
															else
																return
															end
														end
													end

													v62 = fn94(v32, v41, v25)
													fn93()
													fn92(humanoid6, v32, v41, v62, flag19)
												else
													v62 = v25
													fn93()
													fn92(humanoid6, v32, v41, v62, flag19)
												end
											end
										end
									end
								else
									return
								end
							else
								return
							end
						end
					end
				elseif flag17 then
					currentCamera2 = Workspace.CurrentCamera
					lookVector2 = currentCamera2 and fn66(currentCamera2.CFrame.LookVector) or Vector3.zero
					now2 = os.clock()
					waitAndVerifyCombat = tbl2.WaitAndVerifyCombat

					tbl49 = {
						delay = n19,
						radius = tbl29.PerformRadius,
						blockDetect = tbl29.BlockDetect,
						requireHit = tbl29.RequireHit,
						requireTarget = tbl29.RequireTarget,
						isLethal = isLethal,
						preferLook = lookVector2.Magnitude > 0.0001 and lookVector2.Unit or nil,
					}

					isAlive = function()
						if tbl35.done then
							return false
						end

						if flag then
							if tbl35.waitToken ~= waitToken then
								return false
							end

							if isLethal and track and os.clock() - now2 < 0.38 and not track.IsPlaying then
								local character = localPlayer.Character

								if character and character:FindFirstChild("Lethal") == nil then
									if character:GetAttribute("Lethal") ~= true then
										return false
									end
									return true
								end
							end

							return true
						end

						return false
					end

					tbl49.isAlive = isAlive
					v26, v29, v27 = waitAndVerifyCombat(tbl49)

					if tbl35.waitToken == waitToken then
						if v26 then
							if typeof(v29) ~= instance then
								v29 = nil
							end

							flag23 = v27 == true
							tbl35.waiting = false

							if tbl35.done or tbl35.dashing then
								return
							elseif flag then
								v33, humanoid7 = fn71()

								if v33 then
									if humanoid7 ~= v20 then
										return
									else
										currentCamera7 = Workspace.CurrentCamera
										lookVector7 = currentCamera7 and fn66(currentCamera7.CFrame.LookVector) or Vector3.zero

										if lookVector7.Magnitude < 0.0001 then
											lookVector7 = fn66(v33.CFrame.LookVector)
										end

										unit6 = lookVector7.Unit

										if tbl29.RequireTarget then
											if flag17 then
												performRadius10 = tbl29.PerformRadius + (isLethal and 12 or 8)

												if performRadius10 then
													if flag19 then
														v42 = nil

														if v29 and v29.Parent then
															v42 = fn70(v29)
														end
													else
														v42 = fn84(v33.Position, unit6, performRadius10)

														if not v42 then
															v42 = nil

															if v29 and v29.Parent then
																v42 = fn70(v29)
															end
														end
													end

													if tbl29.RequireTarget and not v42 and not flag19 then
														fn95(text, false)
														return
													else
														if isLethal then
															isFinisherActive9 = tbl2.IsFinisherActive
															parent12 = v42 and v42.Parent
															if isFinisherActive9(parent12, humanoid7.Parent) then
																fn95(text2, false)
																return
															end
														end

														if tbl29.BlockDetect and v42 and (tbl2.IsTargetCountering(v42.Parent) or not flag23 and tbl2.IsTargetBlocked(v42.Parent)) then
															fn95(text3, false)
															return
														end
														tbl35.dashing = true

														if tbl29.JumpFirst then
															tbl35.jumpReq = os.clock()
															triggerRealJump9 = tbl35.triggerRealJump
															lethalJump9 = arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
															triggerRealJump9(v33, humanoid7, lethalJump9)
															task.wait(n18)

															if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v33.Parent then
																tbl35.dashing = false
																return
															elseif humanoid7.Parent then
																if humanoid7.Health <= 0 then
																	tbl35.dashing = false
																	return
																else
																	humanoid7.AutoRotate = false
																	fn89(v33)

																	if flag19 then
																		v33.CFrame = CFrame.lookAt(v33.Position, v33.Position + unit6)
																	end

																	v53 = fn94(v33, v42, unit6)
																	fn93()
																	fn92(humanoid7, v33, v42, v53, flag19)
																	return
																end
															else
																tbl35.dashing = false
																return
															end
														else
															humanoid7.AutoRotate = false
															fn89(v33)

															if flag19 then
																v33.CFrame = CFrame.lookAt(v33.Position, v33.Position + unit6)
															end

															v25 = fn94(v33, v42, unit6)

															if tbl29.Jump then
																tbl35.jumpReq = os.clock()
																applyJump = tbl35.applyJump
																jump = arg2 or tbl30.JUMP
																applyJump(v33, humanoid7, jump)
																task.wait(0.03)
																done = tbl35.done

																if done then
																	if done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid7.Parent then
																			humanoid7.AutoRotate = true
																			return
																		else
																			return
																		end
																	end
																else
																	done = not flag

																	if flag then
																		done = tbl35.waitToken ~= waitToken

																		if done then
																			tbl35.dashing = false
																			tbl35.lastFire = os.clock()
																			fn88()

																			if humanoid7.Parent then
																				humanoid7.AutoRotate = true
																				return
																			else
																				return
																			end
																		else
																			parent2 = v33.Parent
																			done = not parent2

																			if parent2 then
																				parent3 = humanoid7.Parent
																				done = not parent3

																				if parent3 then
																					if humanoid7.Health <= 0 then
																						tbl35.dashing = false
																						tbl35.lastFire = os.clock()
																						fn88()

																						if humanoid7.Parent then
																							humanoid7.AutoRotate = true
																							return
																						else
																							return
																						end
																					end
																				elseif done then
																					tbl35.dashing = false
																					tbl35.lastFire = os.clock()
																					fn88()

																					if humanoid7.Parent then
																						humanoid7.AutoRotate = true
																						return
																					else
																						return
																					end
																				end
																			elseif done then
																				tbl35.dashing = false
																				tbl35.lastFire = os.clock()
																				fn88()

																				if humanoid7.Parent then
																					humanoid7.AutoRotate = true
																					return
																				else
																					return
																				end
																			end
																		end
																	elseif done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid7.Parent then
																			humanoid7.AutoRotate = true
																			return
																		else
																			return
																		end
																	end
																end

																v62 = fn94(v33, v42, v25)
																fn93()
																fn92(humanoid7, v33, v42, v62, flag19)
																return
															else
																v62 = v25
																fn93()
																fn92(humanoid7, v33, v42, v62, flag19)
																return
															end
														end
													end
												end
											end

											performRadius11 = tbl29.PerformRadius or nil
										else
											performRadius11 = nil
										end

										if flag19 then
											v43 = nil

											if v29 and v29.Parent then
												v43 = fn70(v29)
											end
										else
											v43 = fn84(v33.Position, unit6, performRadius11)

											if not v43 then
												v43 = nil

												if v29 and v29.Parent then
													v43 = fn70(v29)
												end
											end
										end

										if tbl29.RequireTarget and not v43 and not flag19 then
											fn95(text, false)
										else
											if isLethal and tbl2.IsFinisherActive(v43 and v43.Parent, humanoid7.Parent) then
												fn95(text2, false)
												return
											end

											if tbl29.BlockDetect and v43 and (tbl2.IsTargetCountering(v43.Parent) or not flag23 and tbl2.IsTargetBlocked(v43.Parent)) then
												fn95(text3, false)
												return
											end
											tbl35.dashing = true

											if tbl29.JumpFirst then
												tbl35.jumpReq = os.clock()

												tbl35.triggerRealJump(
													v33,
													humanoid7,
													arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
												)

												task.wait(n18)

												if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v33.Parent then
													tbl35.dashing = false
												elseif humanoid7.Parent then
													if humanoid7.Health <= 0 then
														tbl35.dashing = false
													else
														humanoid7.AutoRotate = false
														fn89(v33)

														if flag19 then
															v33.CFrame = CFrame.lookAt(v33.Position, v33.Position + unit6)
														end

														v54 = fn94(v33, v43, unit6)
														fn93()
														fn92(humanoid7, v33, v43, v54, flag19)
													end
												else
													tbl35.dashing = false
												end
											else
												humanoid7.AutoRotate = false
												fn89(v33)

												if flag19 then
													v33.CFrame = CFrame.lookAt(v33.Position, v33.Position + unit6)
												end

												v25 = fn94(v33, v43, unit6)

												if tbl29.Jump then
													tbl35.jumpReq = os.clock()
													tbl35.applyJump(v33, humanoid7, arg2 or tbl30.JUMP)
													task.wait(0.03)
													done = tbl35.done

													if done then
														if done then
															tbl35.dashing = false
															tbl35.lastFire = os.clock()
															fn88()

															if humanoid7.Parent then
																humanoid7.AutoRotate = true
																return
															else
																return
															end
														end
													else
														done = not flag

														if flag then
															done = tbl35.waitToken ~= waitToken

															if done then
																tbl35.dashing = false
																tbl35.lastFire = os.clock()
																fn88()

																if humanoid7.Parent then
																	humanoid7.AutoRotate = true
																	return
																else
																	return
																end
															else
																parent2 = v33.Parent
																done = not parent2

																if parent2 then
																	parent3 = humanoid7.Parent
																	done = not parent3

																	if parent3 then
																		if humanoid7.Health <= 0 then
																			tbl35.dashing = false
																			tbl35.lastFire = os.clock()
																			fn88()

																			if humanoid7.Parent then
																				humanoid7.AutoRotate = true
																				return
																			else
																				return
																			end
																		end
																	elseif done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid7.Parent then
																			humanoid7.AutoRotate = true
																			return
																		else
																			return
																		end
																	end
																elseif done then
																	tbl35.dashing = false
																	tbl35.lastFire = os.clock()
																	fn88()

																	if humanoid7.Parent then
																		humanoid7.AutoRotate = true
																		return
																	else
																		return
																	end
																end
															end
														elseif done then
															tbl35.dashing = false
															tbl35.lastFire = os.clock()
															fn88()

															if humanoid7.Parent then
																humanoid7.AutoRotate = true
																return
															else
																return
															end
														end
													end

													v62 = fn94(v33, v43, v25)
													fn93()
													fn92(humanoid7, v33, v43, v62, flag19)
												else
													v62 = v25
													fn93()
													fn92(humanoid7, v33, v43, v62, flag19)
												end
											end
										end
									end
								else
									return
								end
							else
								return
							end
						else
							tbl35.waiting = false

							if v29 ~= blocked then
								if v29 ~= finisher then
									if v29 ~= missed then
										if v29 ~= no_target then
											if v29 ~= out_of_range then
												return
											else
												fn95(text, false)
											end
										else
											fn95(text, false)
										end
									else
										fn95(text4, false)
									end
								else
									fn95(text2, false)
								end
							else
								fn95(text3, false)
							end
						end
					end
				else
					if n19 > 0 then
						task.wait(n19)
					end

					if tbl35.waitToken ~= waitToken then
						return
					else
						tbl35.waiting = false

						if tbl35.done or tbl35.dashing then
							return
						elseif flag then
							v34, humanoid8 = fn71()

							if v34 then
								if humanoid8 ~= v20 then
									return
								else
									currentCamera8 = Workspace.CurrentCamera
									lookVector8 = currentCamera8 and fn66(currentCamera8.CFrame.LookVector) or Vector3.zero

									if lookVector8.Magnitude < 0.0001 then
										lookVector8 = fn66(v34.CFrame.LookVector)
									end

									unit7 = lookVector8.Unit

									if tbl29.RequireTarget then
										if flag17 then
											performRadius12 = tbl29.PerformRadius + (isLethal and 12 or 8)

											if performRadius12 then
												if flag19 then
													v44 = nil
												else
													v44 = fn84(v34.Position, unit7, performRadius12)

													if not v44 then
														v44 = nil
													end
												end

												if tbl29.RequireTarget and not v44 and not flag19 then
													fn95(text, false)
													return
												else
													if isLethal and tbl2.IsFinisherActive(v44 and v44.Parent, humanoid8.Parent) then
														fn95(text2, false)
														return
													end

													if tbl29.BlockDetect and v44 and (tbl2.IsTargetCountering(v44.Parent) or true and tbl2.IsTargetBlocked(v44.Parent)) then
														fn95(text3, false)
														return
													end
													tbl35.dashing = true

													if tbl29.JumpFirst then
														tbl35.jumpReq = os.clock()

														tbl35.triggerRealJump(
															v34,
															humanoid8,
															arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
														)

														task.wait(n18)

														if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v34.Parent then
															tbl35.dashing = false
															return
														elseif humanoid8.Parent then
															if humanoid8.Health <= 0 then
																tbl35.dashing = false
																return
															else
																humanoid8.AutoRotate = false
																fn89(v34)

																if flag19 then
																	v34.CFrame = CFrame.lookAt(v34.Position, v34.Position + unit7)
																end

																v55 = fn94(v34, v44, unit7)
																fn93()
																fn92(humanoid8, v34, v44, v55, flag19)
																return
															end
														else
															tbl35.dashing = false
															return
														end
													else
														humanoid8.AutoRotate = false
														fn89(v34)

														if flag19 then
															v34.CFrame = CFrame.lookAt(v34.Position, v34.Position + unit7)
														end

														v25 = fn94(v34, v44, unit7)

														if tbl29.Jump then
															tbl35.jumpReq = os.clock()
															tbl35.applyJump(v34, humanoid8, arg2 or tbl30.JUMP)
															task.wait(0.03)
															done = tbl35.done

															if done then
																if done then
																	tbl35.dashing = false
																	tbl35.lastFire = os.clock()
																	fn88()

																	if humanoid8.Parent then
																		humanoid8.AutoRotate = true
																		return
																	else
																		return
																	end
																end
															else
																done = not flag

																if flag then
																	done = tbl35.waitToken ~= waitToken

																	if done then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid8.Parent then
																			humanoid8.AutoRotate = true
																			return
																		else
																			return
																		end
																	else
																		parent2 = v34.Parent
																		done = not parent2

																		if parent2 then
																			parent3 = humanoid8.Parent
																			done = not parent3

																			if parent3 then
																				if humanoid8.Health <= 0 then
																					tbl35.dashing = false
																					tbl35.lastFire = os.clock()
																					fn88()

																					if humanoid8.Parent then
																						humanoid8.AutoRotate = true
																						return
																					else
																						return
																					end
																				end
																			elseif done then
																				tbl35.dashing = false
																				tbl35.lastFire = os.clock()
																				fn88()

																				if humanoid8.Parent then
																					humanoid8.AutoRotate = true
																					return
																				else
																					return
																				end
																			end
																		elseif done then
																			tbl35.dashing = false
																			tbl35.lastFire = os.clock()
																			fn88()

																			if humanoid8.Parent then
																				humanoid8.AutoRotate = true
																				return
																			else
																				return
																			end
																		end
																	end
																elseif done then
																	tbl35.dashing = false
																	tbl35.lastFire = os.clock()
																	fn88()

																	if humanoid8.Parent then
																		humanoid8.AutoRotate = true
																		return
																	else
																		return
																	end
																end
															end

															v62 = fn94(v34, v44, v25)
															fn93()
															fn92(humanoid8, v34, v44, v62, flag19)
															return
														else
															v62 = v25
															fn93()
															fn92(humanoid8, v34, v44, v62, flag19)
															return
														end
													end
												end
											end
										end

										performRadius13 = tbl29.PerformRadius or nil
									else
										performRadius13 = nil
									end

									if flag19 then
										v45 = nil
									else
										v45 = fn84(v34.Position, unit7, performRadius13)

										if not v45 then
											v45 = nil
										end
									end

									if tbl29.RequireTarget and not v45 and not flag19 then
										fn95(text, false)
									else
										if isLethal and tbl2.IsFinisherActive(v45 and v45.Parent, humanoid8.Parent) then
											fn95(text2, false)
											return
										end

										if tbl29.BlockDetect and v45 and (tbl2.IsTargetCountering(v45.Parent) or true and tbl2.IsTargetBlocked(v45.Parent)) then
											fn95(text3, false)
											return
										end
										tbl35.dashing = true

										if tbl29.JumpFirst then
											tbl35.jumpReq = os.clock()

											tbl35.triggerRealJump(
												v34,
												humanoid8,
												arg2 or isLethal and tbl30.LETHAL_JUMP or tbl30.JUMP
											)

											task.wait(n18)

											if tbl35.done or not flag or tbl35.waitToken ~= waitToken or not v34.Parent then
												tbl35.dashing = false
											elseif humanoid8.Parent then
												if humanoid8.Health <= 0 then
													tbl35.dashing = false
												else
													humanoid8.AutoRotate = false
													fn89(v34)

													if flag19 then
														v34.CFrame = CFrame.lookAt(v34.Position, v34.Position + unit7)
													end

													v56 = fn94(v34, v45, unit7)
													fn93()
													fn92(humanoid8, v34, v45, v56, flag19)
												end
											else
												tbl35.dashing = false
											end
										else
											humanoid8.AutoRotate = false
											fn89(v34)

											if flag19 then
												v34.CFrame = CFrame.lookAt(v34.Position, v34.Position + unit7)
											end

											v25 = fn94(v34, v45, unit7)

											if tbl29.Jump then
												tbl35.jumpReq = os.clock()
												tbl35.applyJump(v34, humanoid8, arg2 or tbl30.JUMP)
												task.wait(0.03)
												done = tbl35.done

												if done then
													if done then
														tbl35.dashing = false
														tbl35.lastFire = os.clock()
														fn88()

														if humanoid8.Parent then
															humanoid8.AutoRotate = true
															return
														else
															return
														end
													end
												else
													done = not flag

													if flag then
														done = tbl35.waitToken ~= waitToken

														if done then
															tbl35.dashing = false
															tbl35.lastFire = os.clock()
															fn88()

															if humanoid8.Parent then
																humanoid8.AutoRotate = true
																return
															else
																return
															end
														else
															parent2 = v34.Parent
															done = not parent2

															if parent2 then
																parent3 = humanoid8.Parent
																done = not parent3

																if parent3 then
																	if humanoid8.Health <= 0 then
																		tbl35.dashing = false
																		tbl35.lastFire = os.clock()
																		fn88()

																		if humanoid8.Parent then
																			humanoid8.AutoRotate = true
																			return
																		else
																			return
																		end
																	end
																elseif done then
																	tbl35.dashing = false
																	tbl35.lastFire = os.clock()
																	fn88()

																	if humanoid8.Parent then
																		humanoid8.AutoRotate = true
																		return
																	else
																		return
																	end
																end
															elseif done then
																tbl35.dashing = false
																tbl35.lastFire = os.clock()
																fn88()

																if humanoid8.Parent then
																	humanoid8.AutoRotate = true
																	return
																else
																	return
																end
															end
														end
													elseif done then
														tbl35.dashing = false
														tbl35.lastFire = os.clock()
														fn88()

														if humanoid8.Parent then
															humanoid8.AutoRotate = true
															return
														else
															return
														end
													end
												end

												v62 = fn94(v34, v45, v25)
												fn93()
												fn92(humanoid8, v34, v45, v62, flag19)
											else
												v62 = v25
												fn93()
												fn92(humanoid8, v34, v45, v62, flag19)
											end
										end
									end
								end
							else
								return
							end
						else
							return
						end
					end
				end
			end)
		end

		local function fn97(trinityIdSet, arg)
			if trinityIdSet then
				if tbl32[trinityIdSet] then
					return true
				end

				if tbl29.TrinityId ~= "" and trinityIdSet == tbl29.TrinityId then
					return true
				end
			end

			return arg:find("trinity", 1, true) ~= nil
		end

		local function fn98(trinityIdSet, arg)
			if trinityIdSet then
				if tbl33[trinityIdSet] then
					return true
				end

				if tbl29.GraveId ~= "" and trinityIdSet == tbl29.GraveId then
					return true
				end
			end

			return arg:find("grave", 1, true) ~= nil
		end

		local v30
		local n18 = 0

		local function onAnimationPlayed(track)
			if tbl35.done then
				return
			end
			local lethal = "Lethal"
			if not (flag and track) then
				return
			end

			local animation = track.Animation
			local trinityIdSet, name2
			local trinityIdSet2

			if animation then
				trinityIdSet = string.match(animation.AnimationId, "%d+")
				name2 = animation.Name or ""
			else
				trinityIdSet = animation
				name2 = ""
			end

			local str = (name2 .. " " .. (track.Name or "")):lower()
			local now2 = os.clock()
			local str2 = (trinityIdSet or "") .. "|" .. str
			if str2 == v30 and now2 - n18 < 0.12 then
				return
			end

			v30 = str2
			n18 = now2

			if tbl35.learningMove and trinityIdSet and not track.Looped then
				local learningMove = tbl35.learningMove
				tbl35.learningMove = nil

				if learningMove == "Trinity" then
					tbl29.TrinityId = trinityIdSet
					tbl32[trinityIdSet] = true
					fn83()
					fn15("Trinity ID set: " .. trinityIdSet)
					return
				end

				if learningMove ~= "Grave" then
					return
				end
				tbl29.GraveId = trinityIdSet
				tbl33[trinityIdSet] = true
				fn83()
				fn15("Grave Dash ID set: " .. trinityIdSet)
				return
			end

			if tbl35.learning and trinityIdSet and not track.Looped and tbl35.learnFill then
				tbl35.learning = false
				tbl35.learnFill(trinityIdSet)
				return
			end

			if not (tbl28.on and tbl29.AutoDetect) then
				return
			end

			if tbl35.dashing then
				return
			end

			if tbl35.waiting then
				return
			end

			if fn71() then
				if trinityIdSet then
					local v20 = tbl46[trinityIdSet]

					if v20 then
						if fn65() <= 0 then
							fn96(v20.delay, tbl30.JUMP, { auto = true, track = track })
							return
						end
						return
					end
				end

				if tbl29.TrinityOn and fn97(trinityIdSet, str) then
					if fn65() <= 0 then
						fn96(tbl29.TrinityDelay, tbl30.JUMP, { auto = true, track = track })
						return
					end
					return
				end

				if tbl29.GraveOn and fn98(trinityIdSet, str) then
					if fn65() <= 0 then
						fn96(tbl29.GraveDelay, tbl30.JUMP, { auto = true, track = track })
						return
					end
					return
				end

				if trinityIdSet then
					trinityIdSet2 = tbl31[trinityIdSet]

					if trinityIdSet2 then
						if fn65() > 0 then
							return
						end

						if tbl29.LethalOnly and trinityIdSet2 ~= lethal then
							return
						end

						if trinityIdSet2 ~= lethal then
							fn96(tbl29.DashDelay, tbl30.JUMP, { auto = true, track = track })
							return
						end

						if tbl2.LethalConfirmed(track) and fn71() and tbl28.on and not tbl35.dashing and not tbl35.waiting and fn65() <= 0 then
							fn96(tbl29.LethalDelay, tbl30.LETHAL_JUMP, { auto = true, isLethal = true, track = track })
							return
						end
						return
					end

					if track.Looped then
						return
					end

					if str:find("lethal", 1, true) then
						if fn65() > 0 then
							return
						end

						if tbl29.LethalOnly and false then
							return
						end

						if tbl2.LethalConfirmed(track) and fn71() and tbl28.on and not tbl35.dashing and not tbl35.waiting and fn65() <= 0 then
							fn96(tbl29.LethalDelay, tbl30.LETHAL_JUMP, { auto = true, isLethal = true, track = track })
							return
						end
						return
					end

					if str:find("whirlwind", 1, true) then
						if fn65() > 0 then
							return
						end

						if tbl29.LethalOnly and false then
							return
						end

						if tbl2.LethalConfirmed(track) and fn71() and tbl28.on and not tbl35.dashing and not tbl35.waiting and fn65() <= 0 then
							fn96(tbl29.LethalDelay, tbl30.LETHAL_JUMP, { auto = true, isLethal = true, track = track })
							return
						end
						return
					end
				else
					if track.Looped then
						return
					end

					if str:find("lethal", 1, true) then
						if fn65() > 0 then
							return
						end

						if tbl29.LethalOnly and false then
							return
						end

						if tbl2.LethalConfirmed(track) and fn71() and tbl28.on and not tbl35.dashing and not tbl35.waiting and fn65() <= 0 then
							fn96(tbl29.LethalDelay, tbl30.LETHAL_JUMP, { auto = true, isLethal = true, track = track })
							return
						end
						return
					end

					if str:find("whirlwind", 1, true) then
						if fn65() > 0 then
							return
						end

						if tbl29.LethalOnly and false then
							return
						end

						if tbl2.LethalConfirmed(track) and fn71() and tbl28.on and not tbl35.dashing and not tbl35.waiting and fn65() <= 0 then
							fn96(tbl29.LethalDelay, tbl30.LETHAL_JUMP, { auto = true, isLethal = true, track = track })
							return
						end
						return
					end
				end
			end
		end

		local function fn99(arg)
			if tbl35.done then
				return
			end

			if not (flag and tbl28.on and tbl29.AutoDetect) then
				return
			end

			if tbl35.dashing then
				return
			end

			if tbl35.waiting then
				return
			end

			if fn65() > 0 then
				return
			end

			if not fn71() then
				return
			end

			if arg ~= "trinity" or not tbl29.TrinityOn then
				if arg ~= "grave" or not tbl29.GraveOn then
					return
				end
				fn96(tbl29.GraveDelay, tbl30.JUMP, { auto = true })
				return
			end

			fn96(tbl29.TrinityDelay, tbl30.JUMP, { auto = true })
		end

		local function onDied()
			tbl35.waitToken = tbl35.waitToken + 1
			tbl35.waiting = false

			if tbl35.stop then
				pcall(tbl35.stop)
			end
		end

		local function fn100()
			for _, charConn in ipairs(tbl35.charConns) do
				pcall(function()
					charConn:Disconnect()
				end)
			end

			table.clear(tbl35.charConns)
		end

		local function fn101()
			local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
			if not playerGui then
				return
			end

			local hotbar = playerGui:FindFirstChild("Hotbar", true)
			if not hotbar then
				return
			end

			local tbl48 = {}

			local function fn102(instance)
				local cooldown = instance:FindFirstChild("Cooldown", true)
				local base = instance:FindFirstChild("Base", true)
				local visible = "Visible"
				local textLabel = "TextLabel"
				local guiObject = "GuiObject"
				local toolName = "ToolName"
				local tool, fn103, charConns, index4, fn104
				local charConns3
				local charConns4
				local index9
				local index10
				local fn105
				local fn106

				if base then
					local tool2 = base:FindFirstChild(toolName, true)

					if tool2 then
						tool = tool2

						if cooldown and cooldown:IsA(guiObject) then
							if tool then
								if tool:IsA(textLabel) then
									fn103 = function()
										if not cooldown.Visible then
											return
										end

										local now2 = os.clock()
										if now2 - (tbl48[instance] or 0) < 0.8 then
											return
										end
										local str = (tool.Text or ""):lower()

										if str:find("trinity", 1, true) then
											tbl48[instance] = now2
											fn99("trinity")
											return
										end

										if str:find("grave", 1, true) then
											tbl48[instance] = now2
											fn99("grave")
										end
									end

									local charConns2 = tbl35.charConns
									local index5 = #tbl35.charConns + 1
									charConns2[index5] = cooldown:GetPropertyChangedSignal(visible):Connect(fn103)
									charConns = tbl35.charConns
									index4 = #tbl35.charConns + 1

									fn104 = function()
										if cooldown.Visible and cooldown.Size.Y.Scale > 0.85 then
											fn103()
										end
									end

									charConns[index4] = cooldown:GetPropertyChangedSignal("Size"):Connect(fn104)
									return
								end

								return
							end

							return
						end
					else
						tool = instance:FindFirstChild(toolName, true)

						if cooldown and cooldown:IsA(guiObject) then
							if tool then
								if tool:IsA(textLabel) then
									fn103 = function()
										if not cooldown.Visible then
											return
										end

										local now2 = os.clock()
										if now2 - (tbl48[instance] or 0) < 0.8 then
											return
										end
										local str = (tool.Text or ""):lower()

										if str:find("trinity", 1, true) then
											tbl48[instance] = now2
											fn99("trinity")
											return
										end

										if str:find("grave", 1, true) then
											tbl48[instance] = now2
											fn99("grave")
										end
									end

									tbl35.charConns[#tbl35.charConns + 1] = cooldown:GetPropertyChangedSignal(visible):Connect(fn103)
									charConns3 = tbl35.charConns
									index9 = #tbl35.charConns + 1

									fn105 = function()
										if cooldown.Visible and cooldown.Size.Y.Scale > 0.85 then
											fn103()
										end
									end

									charConns3[index9] = cooldown:GetPropertyChangedSignal("Size"):Connect(fn105)
									return
								end

								return
							end

							return
						end
					end
				else
					tool = instance:FindFirstChild(toolName, true)

					if cooldown and cooldown:IsA(guiObject) then
						if tool then
							if tool:IsA(textLabel) then
								fn103 = function()
									if not cooldown.Visible then
										return
									end

									local now2 = os.clock()
									if now2 - (tbl48[instance] or 0) < 0.8 then
										return
									end
									local str = (tool.Text or ""):lower()

									if str:find("trinity", 1, true) then
										tbl48[instance] = now2
										fn99("trinity")
										return
									end

									if str:find("grave", 1, true) then
										tbl48[instance] = now2
										fn99("grave")
									end
								end

								tbl35.charConns[#tbl35.charConns + 1] = cooldown:GetPropertyChangedSignal(visible):Connect(fn103)
								charConns4 = tbl35.charConns
								index10 = #tbl35.charConns + 1

								fn106 = function()
									if cooldown.Visible and cooldown.Size.Y.Scale > 0.85 then
										fn103()
									end
								end

								charConns4[index10] = cooldown:GetPropertyChangedSignal("Size"):Connect(fn106)
								return
							end

							return
						end

						return
					end
				end
			end

			for _, descendant in ipairs(hotbar:GetDescendants()) do
				if descendant:IsA("GuiObject") then
					if descendant.Name ~= "1" then
						if descendant.Name ~= "2" then
							if descendant.Name ~= "3" then
								if descendant.Name == "4" then
									fn102(descendant)
								end
							else
								fn102(descendant)
							end
						else
							fn102(descendant)
						end
					else
						fn102(descendant)
					end
				end
			end
		end

		local function fn102(instance)
			if tbl35.done then
				return
			end

			if not flag then
				return
			end

			if not instance then
				return
			end
			fn100()

			if tbl35.animConn then
				tbl35.animConn:Disconnect()
				tbl35.animConn = nil
			end

			if tbl35.diedConn then
				tbl35.diedConn:Disconnect()
				tbl35.diedConn = nil
			end

			local humanoid = instance:WaitForChild("Humanoid", 5)
			if not humanoid then
				return
			end

			if tbl35.done then
				return
			end

			if not flag then
				return
			end

			tbl35.animConn = humanoid.AnimationPlayed:Connect(onAnimationPlayed)
			local animator = humanoid:FindFirstChildOfClass("Animator")

			if animator then
				tbl35.charConns[#tbl35.charConns + 1] = animator.AnimationPlayed:Connect(onAnimationPlayed)
			else
				local charConns = tbl35.charConns
				local index4 = #tbl35.charConns + 1

				local function onChildAdded(child)
					if child:IsA("Animator") then
						tbl35.charConns[#tbl35.charConns + 1] = child.AnimationPlayed:Connect(onAnimationPlayed)
					end
				end

				charConns[index4] = humanoid.ChildAdded:Connect(onChildAdded)
			end

			tbl35.diedConn = humanoid.Died:Connect(onDied)
			local charConns = tbl35.charConns
			local index4 = #tbl35.charConns + 1

			local function onChildAdded(child)
				local str = child.Name:lower()
				if str:find("trinity", 1, true) then
					fn99("trinity")
					return
				end

				if str:find("grave", 1, true) then
					fn99("grave")
				end
			end

			charConns[index4] = instance.ChildAdded:Connect(onChildAdded)
			local charConns2 = tbl35.charConns
			local index5 = #tbl35.charConns + 1

			local function onAttributeChanged(attribute)
				if instance:GetAttribute(attribute) then
					local str = tostring(attribute):lower()
					if str:find("trinity", 1, true) then
						fn99("trinity")
						return
					end

					if str:find("grave", 1, true) then
						fn99("grave")
					end
				end
			end

			charConns2[index5] = instance.AttributeChanged:Connect(onAttributeChanged)
			task.spawn(fn64)
			task.defer(fn101)
		end

		if localPlayer.Character then
			task.spawn(fn102, localPlayer.Character)
		end

		fn(localPlayer.CharacterAdded, fn102)

		function tbl28.runRaw()
			local v20 = fn65()
			if v20 > 0 then
				fn95(string.format("On cooldown: %.1fs", v20), false)
				return
			end
			fn96(0.03, tbl30.JUMP, { raw = true })
		end

		function tbl28.run()
			local v20 = fn65()
			if v20 > 0 then
				fn95(string.format("On cooldown: %.1fs", v20), false)
				return
			end
			fn96(0.03, tbl30.JUMP)
		end

		local function applyJump(arg, arg2, arg3)
			if arg2 then
				arg2.Jump = true
				pcall(arg2.ChangeState, arg2, Enum.HumanoidStateType.Jumping)
			end

			local assemblyLinearVelocity = arg.AssemblyLinearVelocity

			arg.AssemblyLinearVelocity = Vector3.new(
				assemblyLinearVelocity.X,
				arg3,
				assemblyLinearVelocity.Z
			)
		end

		tbl35.applyJump = applyJump

		function tbl35.triggerRealJump(arg, humanoid, arg2)
			tbl2.TriggerRealJumpFirst(arg, humanoid, arg2 or tbl30.JUMP)
		end

		local function fn103()
			local now2 = os.clock()
			if now2 - tbl35.jumpReq < 0.12 then
				return
			end
			tbl35.jumpReq = now2
		end

		fn(UserInputService.JumpRequest, fn103)

		fn(UserInputService.InputBegan, function(arg)
			if arg.KeyCode ~= Enum.KeyCode.Space or UserInputService:GetFocusedTextBox() then
				return
			end
			fn103()
		end)

		tbl8[#tbl8 + 1] = function()
			saveDrawPath()
			tbl35.done = true
			tbl35.waitToken = tbl35.waitToken + 1
			local v22 = tbl35
			tbl35.dashing = false
			v22.waiting = false

			if tbl35.stop then
				pcall(tbl35.stop)
			end

			fn87()
			fn100()

			if tbl35.animConn then
				tbl35.animConn:Disconnect()
			end

			if tbl35.diedConn then
				tbl35.diedConn:Disconnect()
			end

			local v20, v21 = fn71()
			fn90(v20, false)

			if v21 then
				v21.AutoRotate = true
			end
		end

		local tbl48 = {}
		fn59("DRAW PATH")
		local v31 = tbl28

		local setOn = fn61("Enable", "Runs on uppercut and Lethal. Turns the old Pattern Dash off", tbl28.on, function(on)
			tbl28.on = on
			local str
			local str8

			if on and flag12 then
				flag12 = false
				fn31(false)
				str8 = "Draw Path ON"
			elseif on then
				str = "Draw Path ON"
				fn15(str)
				fn83()
				return
			else
				str8 = "Draw Path OFF"
			end

			fn15(str8)
			fn83()
		end)

		v31.setOn = setOn

		log("Perform Dash", "Runs the dash once and turns Enable on", "RUN", function()
			if not tbl28.on then
				tbl28.on = true
				tbl28.setOn(true)
				fn83()

				if flag12 then
					flag12 = false
					fn31(false)
				end
			end

			tbl28.run()
		end)

		layoutOrder += 1

		tbl2.MakeKeyRow(ScrollingFrame2, layoutOrder, "Draw Path On/Off Key", "Press a key to turn Draw Path on or off. Esc clears it", "dp_togglekey", "Draw Path On/Off Key", nil, function()
			local on = tbl28.on
			local on2 = not on
			tbl28.on = on2
			tbl28.setOn(on2)
			local str
			local str9

			if on or not flag12 then
				str9 = on and "Draw Path OFF" or "Draw Path ON"
			else
				flag12 = false
				fn31(false)
				str = "Draw Path ON"
				fn15(str)
				fn83()
				return
			end

			fn15(str9)
			fn83()
		end)

		layoutOrder += 1

		local Frame10 = fn2("Frame", {
			Size = UDim2.new(1, 0, 0, tbl30.H + 148),
			BackgroundColor3 = tbl4.Card,
			BorderSizePixel = 0,
			LayoutOrder = layoutOrder,
			Parent = ScrollingFrame2,
		})

		fn3(Frame10, 10)
		fn4(Frame10, tbl4.Stroke, 1)

		fn8(Frame10, {
			Position = UDim2.new(0, 12, 0, 8),
			Size = UDim2.new(1, -24, 0, 16),
			Text = "Dash pattern",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
		})

		fn8(Frame10, {
			Position = UDim2.new(0, 12, 0, 24),
			Size = UDim2.new(1, -24, 0, 14),
			Text = "Draw the path your dash follows. Blue = you, red = the enemy",
			TextSize = 10,
			TextColor3 = tbl4.Sub,
		})

		local Frame11 = fn2("Frame", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 46),
			Size = UDim2.fromOffset(tbl30.W, tbl30.H),
			BackgroundColor3 = tbl4.Bg,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Active = true,
			Parent = Frame10,
		})

		fn3(Frame11, 8)
		fn4(Frame11, tbl4.Stroke, 1)

		fn2("Frame", {
			Size = UDim2.new(0, 1, 1, 0),
			Position = UDim2.new(0.5, 0, 0, 0),
			BackgroundColor3 = tbl4.Stroke,
			BorderSizePixel = 0,
			ZIndex = 1,
			Parent = Frame11,
		})

		fn2("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			Position = UDim2.new(0, 0, 0.5, 0),
			BackgroundColor3 = tbl4.Stroke,
			BorderSizePixel = 0,
			ZIndex = 1,
			Parent = Frame11,
		})

		local Folder = fn2("Folder", { Name = "Lines", Parent = Frame11 })
		local v20 = table.create(tbl30.SEGS * 2)

		local function fn104(arg)
			local v21 = v20[arg]
			if v21 then
				return v21
			end

			local Frame12 = fn2("Frame", {
				Size = UDim2.fromOffset(2, tbl30.LINE_W),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = tbl4.Text,
				BorderSizePixel = 0,
				Visible = false,
				ZIndex = 3,
				Parent = Folder,
			})

			fn2("UICorner", { CornerRadius = UDim.new(0, math.ceil(tbl30.LINE_W * 0.5)), Parent = Frame12 })
			v20[arg] = Frame12
			return Frame12
		end

		for i = 1, tbl30.SEGS * 2 do
			fn104(i)
		end

		local function fn105(arg, arg2, BackgroundColor3, ZIndex)
			fn3(fn2("Frame", {
				Size = UDim2.fromOffset(arg2, arg2),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(arg.X, arg.Y),
				BackgroundColor3 = BackgroundColor3,
				BorderSizePixel = 0,
				ZIndex = ZIndex,
				Parent = Frame11,
			}), arg2)
		end

		fn105(Vector2.new(0.5, 0.5), 14, tbl4.Accent, 4)

		fn105(
			Vector2.new(0.5, 0.62999999523162842),
			11,
			Color3.new(0.27450981736183167, 0.58823531866073608, 1),
			5
		)

		local n19 = 0

		local function fn106(arg, arg2, arg3, backgroundColor3, arg4)
			if arg3 < 1 then
				return
			end
			local w = tbl30.W
			local h = tbl30.H
			arg4 = arg4 or 1
			local v28 = arg[1] * w
			local v29 = arg2[1] * h
			local index4 = 1 + arg4
			local n20 = 0

			if index4 <= arg3 then
				while true do
					local v21 = arg[index4] * w
					local v22 = arg2[index4] * h
					local v23 = v21 - v28
					local v24 = v22 - v29
					local v25 = sqrt(v23 * v23 + v24 * v24)
					local flag17 = v25 >= 1.5
					local flag24
					local v26
					local v27

					if not flag17 then
						flag24 = index4 == arg3

						if flag24 then
							if v25 > 0.05 then
								n20 += 1
								v26 = fn104(n20)
								v26.Size = UDim2.fromOffset(v25 + tbl30.LINE_W * 0.6, tbl30.LINE_W)
								v26.Position = UDim2.fromOffset((v28 + v21) * 0.5, (v29 + v22) * 0.5)
								v26.Rotation = deg(atan2(v24, v23))
								v26.BackgroundColor3 = backgroundColor3
								v26.Visible = true
								v28 = v21
								v29 = v22

								if index4 ~= arg3 then
									index4 = math.min(arg3, index4 + arg4)
									if index4 <= arg3 then
										continue
									end
								end
							elseif index4 ~= arg3 then
								index4 = math.min(arg3, index4 + arg4)

								if index4 <= arg3 then
									continue
								else
									break
								end
							end
						elseif index4 ~= arg3 then
							index4 = math.min(arg3, index4 + arg4)

							if index4 <= arg3 then
								continue
							else
								break
							end
						else
							break
						end

						break
					end

					if flag17 then
						n20 += 1
						v27 = fn104(n20)
						v27.Size = UDim2.fromOffset(v25 + tbl30.LINE_W * 0.6, tbl30.LINE_W)
						v27.Position = UDim2.fromOffset((v28 + v21) * 0.5, (v29 + v22) * 0.5)
						v27.Rotation = deg(atan2(v24, v23))
						v27.BackgroundColor3 = backgroundColor3
						v27.Visible = true
						v28 = v21
						v29 = v22

						if index4 ~= arg3 then
							index4 = math.min(arg3, index4 + arg4)
							if not (index4 <= arg3) then
								break
							end
						else
							break
						end
					elseif index4 ~= arg3 then
						index4 = math.min(arg3, index4 + arg4)
						if not (index4 <= arg3) then
							break
						end
					else
						break
					end
				end
			end

			if n20 == 0 then
				local v21 = fn104(1)
				v21.Size = UDim2.fromOffset(tbl30.LINE_W, tbl30.LINE_W)
				v21.Position = UDim2.fromOffset(v28, v29)
				v21.Rotation = 0
				v21.BackgroundColor3 = backgroundColor3
				v21.Visible = true
				n20 = 1
			end

			for i = n20 + 1, n19 do
				v20[i].Visible = false
			end

			n19 = n20
		end

		local function fn107()
			if index3 < 2 then
				return
			end
			local w = tbl30.W
			local h = tbl30.H
			local text2 = (index2 < 2 or fn75()) and tbl4.Text or tbl4.Warn
			local v28 = tbl38[1] * w
			local v29 = tbl39[1] * h
			local v21 = index3 - 1
			local n20 = 0

			for i = 1, v21 do
				local index4 = math.max(1, i - 1)
				local index5 = math.min(index3, i + 2)

				for i2 = 1, 2 do
					local v22, v23

					if i2 ~= 1 then
						v22 = tbl38[i + 1] * w
						v23 = tbl39[i + 1] * h
					else
						v22 = fn73(tbl38[index4], tbl38[i], tbl38[i + 1], tbl38[index5], 0.5) * w
						v23 = fn73(tbl39[index4], tbl39[i], tbl39[i + 1], tbl39[index5], 0.5) * h
					end

					local v24 = v22 - v28
					local v25 = v23 - v29
					local v26 = sqrt(v24 * v24 + v25 * v25)

					if v26 >= 1.5 or i == v21 and i2 == 2 and v26 > 0.05 then
						n20 += 1
						local v27 = fn104(n20)
						v27.Size = UDim2.fromOffset(v26 + tbl30.LINE_W * 0.6, tbl30.LINE_W)
						v27.Position = UDim2.fromOffset((v28 + v22) * 0.5, (v29 + v23) * 0.5)
						v27.Rotation = deg(atan2(v25, v24))
						v27.BackgroundColor3 = text2
						v27.Visible = true
						v28 = v22
						v29 = v23
					end
				end
			end

			if n20 == 0 then
				local v22 = fn104(1)
				v22.Size = UDim2.fromOffset(tbl30.LINE_W, tbl30.LINE_W)
				v22.Position = UDim2.fromOffset(v28, v29)
				v22.Rotation = 0
				v22.BackgroundColor3 = text2
				v22.Visible = true
				n20 = 1
			end

			for i = n20 + 1, n19 do
				v20[i].Visible = false
			end

			n19 = n20
		end

		local flag17 = false

		local function fn108()
			if flag17 then
				return
			end
			flag17 = true

			task.defer(function()
				flag17 = false
				if tbl35.done then
					return
				end

				if flag then
					if tbl35.drawing then
						return
					end
					fn76()
					fn107()
				end
			end)
		end

		fn108()
		fn(Frame11:GetPropertyChangedSignal("AbsoluteSize"), fn108)

		local function fn109(arg, arg2, arg3)
			local Frame12 = fn2("Frame", {
				Position = UDim2.fromOffset(12, arg),
				Size = UDim2.new(1, -24, 0, 26),
				BackgroundTransparency = 1,
				Parent = Frame10,
			})

			local n20 = #arg2

			fn2("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = UDim.new(0, 6),
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = Frame12,
			})

			local result = {}

			for i, text2 in ipairs(arg2) do
				local TextButton2 = fn2("TextButton", {
					Size = UDim2.new(1 / n20, (-6) * (n20 - 1) / n20, 1, 0),
					LayoutOrder = i,
					BackgroundColor3 = tbl4.Btn,
					Text = text2,
					Font = Enum.Font.GothamBold,
					TextSize = 11,
					TextColor3 = tbl4.Sub,
					AutoButtonColor = false,
					Parent = Frame12,
				})

				fn3(TextButton2, 7)
				fn4(TextButton2, tbl4.Stroke, 1)
				result[text2] = TextButton2

				local function fn110()
					if TextButton2:GetAttribute("on") ~= true then
						fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.BtnHover })
					end
				end

				fn(TextButton2.MouseEnter, fn110)

				local function fn111()
					if TextButton2:GetAttribute("on") ~= true then
						fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.Btn })
					end
				end

				fn(TextButton2.MouseLeave, fn111)

				local function fn112()
					arg3(text2)
				end

				fn(TextButton2.Activated, fn112)
			end

			return result
		end

		local v21
		local v22 = tbl30.H + 56

		v21 = fn109(v22, { "Lock", "Unlock" }, function(arg)
			tbl35.locked = arg == "Lock"

			if tbl35.locked then
				tbl35.drawing = false
				ScrollingFrame3.ScrollingEnabled = true
			end

			for k, instance in pairs(v21) do
				local flag18 = k == "Lock" == tbl35.locked
				instance:SetAttribute("on", flag18)

				fn5(
					instance,
					0.15,
					{ BackgroundColor3 = flag18 and tbl4.Accent or tbl4.Btn, TextColor3 = flag18 and tbl4.Text or tbl4.Sub }
				)
			end

			fn83()
		end)

		local function fn110()
			for k, instance in pairs(v21) do
				local flag18 = k == "Lock" == tbl35.locked
				instance:SetAttribute("on", flag18)
				instance.BackgroundColor3 = flag18 and tbl4.Accent or tbl4.Btn
				instance.TextColor3 = flag18 and tbl4.Text or tbl4.Sub
			end
		end

		fn110()
		tbl48[#tbl48 + 1] = fn110
		local v23 = tbl30.H + 88

		fn109(v23, { "Default", "Line", "Zigzag", "Mirror" }, function(arg)
			if tbl35.locked then
				return
			end

			if tbl35.dashing then
				return
			end

			if arg == "Mirror" then
				for i = 1, index2 do
					tbl36[i] = 1 - tbl36[i]
				end
			else
				fn78(tbl34[arg])
			end

			fn76()
			fn107()

			if fn75() then
				if arg ~= "Mirror" then
					fn95(arg .. " pattern loaded", true)
				else
					fn95("Pattern mirrored", true)
				end
			else
				fn95("Line too far from blue/red dot", false)
			end

			fn83()
		end)

		v19 = fn8(Frame10, {
			Position = UDim2.fromOffset(12, tbl30.H + 120),
			Size = UDim2.new(1, -24, 0, 16),
			Text = "",
			TextSize = 10,
			TextColor3 = tbl4.Sub,
		})

		task.spawn(function()
			while flag and not tbl35.done and v19.Parent do
				if ScrollingFrame3.Visible and tbl35.statusUntil <= os.clock() then
					local v24 = fn65()

					if v24 > 0 then
						v19.Text = string.format("Cooldown: %.1fs", v24)
						v19.TextColor3 = tbl4.Warn
					elseif string.sub(v19.Text, 1, 8) == "Cooldown" then
						v19.Text = ""
					end
				end

				task.wait(0.1)
			end
		end)

		local function fn111()
			if index2 < 6 then
				return
			end
			local index4 = 1

			for i = 2, index2 - 1, 2 do
				index4 += 1
				local v26 = tbl37
				local v24 = tbl36[i]
				local v25 = tbl37[i]
				tbl36[index4] = v24
				v26[index4] = v25
			end

			local index5 = index4 + 1
			local v26 = tbl37
			local v24 = tbl36[index2]
			local v25 = tbl37[index2]
			tbl36[index5] = v24
			v26[index5] = v25
			index2 = index5
		end

		local function fn112(arg, arg2)
			local absolutePosition = Frame11.AbsolutePosition
			local absoluteSize = Frame11.AbsoluteSize
			local n20 = clamp2((arg.X - absolutePosition.X) / math.max(absoluteSize.X, 1), 0.03, 0.97)
			local n21 = clamp2((arg.Y - absolutePosition.Y) / math.max(absoluteSize.Y, 1), 0.03, 0.97)

			if index2 > 0 then
				local v24 = tbl36[index2]
				local v25 = tbl37[index2]
				local v26 = n20 - v24
				local v27 = n21 - v25
				local v28 = sqrt(v26 * v26 + v27 * v27)
				if v28 < 0.0001 then
					return
				end

				if v28 < tbl30.MIN_PT and not arg2 then
					return
				end

				if tbl30.FILL * 1.5 < v28 then
					local n22 = floor(v28 / tbl30.FILL)

					for i = 1, n22 do
						if tbl30.MAX_RAW - 2 <= index2 then
							fn111()
						end

						local n23 = i / (n22 + 1)
						index2 += 1
						local v29 = tbl37
						local index4 = index2
						tbl36[index2] = v24 + v26 * n23
						v29[index4] = v25 + v27 * n23
					end
				end
			end

			if tbl30.MAX_RAW - 1 <= index2 then
				fn111()
			end

			index2 += 1
			local v24 = tbl37
			local index4 = index2
			tbl36[index2] = n20
			v24[index4] = n21

			if tbl35.drawing then
				if index2 >= 2 then
					local n22

					if index2 > 260 then
						n22 = math.max(1, math.ceil((index2 - 1) / 240))
					else
						n22 = 1
					end

					fn106(tbl36, tbl37, index2, tbl4.Text, n22)
					return
				end

				return
			end

			fn108()
		end

		local function fn113()
			if index2 < 2 then
				return
			end
			local v32 = sqrt((tbl36[1] - vector22.X) ^ 2 + (tbl37[1] - vector22.Y) ^ 2)
			local v33 = sqrt((tbl36[index2] - vector2.X) ^ 2 + (tbl37[index2] - vector2.Y) ^ 2)
			local v24 = sqrt((tbl36[1] - vector2.X) ^ 2 + (tbl37[1] - vector2.Y) ^ 2)
			local v25 = sqrt((tbl36[index2] - vector22.X) ^ 2 + (tbl37[index2] - vector22.Y) ^ 2)

			if (v32 > n16 or v33 > n16) and v24 <= n16 and v25 <= n16 then
				local index4 = 1
				local index5 = index2

				if index5 > 1 then
					repeat
						local v34 = tbl36
						local v26 = tbl36[index5]
						local v27 = tbl36[index4]
						tbl36[index4] = v26
						v34[index5] = v27
						local v35 = tbl37
						local v28 = tbl37[index5]
						local v29 = tbl37[index4]
						tbl37[index4] = v28
						v35[index5] = v29
						index4 += 1
						index5 -= 1
					until not (index4 < index5)
				end

				v32 = v25
				v33 = v24
			end

			local flag18 = v32 <= n16
			local flag19 = v33 <= n16

			if flag18 then
				if v32 > 0.008 and index2 < tbl30.MAX_RAW then
					table.insert(tbl36, 1, vector22.X)
					table.insert(tbl37, 1, vector22.Y)
					index2 += 1
				else
					local v26 = tbl37
					local x = vector22.X
					local y = vector22.Y
					tbl36[1] = x
					v26[1] = y
				end
			end

			if flag19 then
				if v33 > 0.008 and index2 < tbl30.MAX_RAW then
					index2 += 1
					local v26 = tbl37
					local index4 = index2
					local x = vector2.X
					local y = vector2.Y
					tbl36[index2] = x
					v26[index4] = y
				else
					local v26 = tbl37
					local index4 = index2
					local x = vector2.X
					local y = vector2.Y
					tbl36[index2] = x
					v26[index4] = y
				end
			end

			if flag18 then
				if flag19 then
					fn95("Connected (ready)", true)
					return
				end
				fn95("Too far from red dot", false)
				fn15("Line end is too far from the red dot")
				return
			end

			if flag19 then
				fn95("Too far from blue dot", false)
				fn15("Line start is too far from the blue dot")
				return
			end

			fn95("Too far from blue & red dots", false)
			fn15("Line is too far from the blue and red dots")
		end

		local tbl49 = {}
		local tbl50 = {}
		local n20 = 0

		local function fn114()
			n20 = index2

			for i = 1, index2 do
				local v26 = tbl50
				local v24 = tbl36[i]
				local v25 = tbl37[i]
				tbl49[i] = v24
				v26[i] = v25
			end
		end

		local function fn115()
			if n20 < 2 then
				return
			end
			index2 = n20

			for i = 1, index2 do
				local v26 = tbl37
				local v24 = tbl49[i]
				local v25 = tbl50[i]
				tbl36[i] = v24
				v26[i] = v25
			end
		end

		local function fn116(arg)
			if not tbl35.drawing then
				return
			end

			tbl35.drawing = false
			ScrollingFrame3.ScrollingEnabled = true

			if arg then
				local absolutePosition = Frame11.AbsolutePosition
				local absoluteSize = Frame11.AbsoluteSize

				if absolutePosition.X - 16 <= arg.X and arg.X <= absolutePosition.X + absoluteSize.X + 16 and absolutePosition.Y - 16 <= arg.Y and arg.Y <= absolutePosition.Y + absoluteSize.Y + 16 then
					fn112(arg, true)
				end
			end

			if index2 < 2 then
				fn115()
			else
				fn113()
			end

			fn76()
			fn107()
			fn83()
		end

		fn(Frame11.InputBegan, function(arg)
			if tbl35.locked then
				return
			end

			if tbl35.dashing then
				return
			end

			if tbl35.drawing then
				return
			end
			local userInputType = arg.UserInputType
			if userInputType ~= Enum.UserInputType.MouseButton1 and userInputType ~= Enum.UserInputType.Touch then
				return
			end
			fn114()
			tbl35.drawing = true
			ScrollingFrame3.ScrollingEnabled = false
			index2 = 0
			fn112(arg.Position)
		end)

		fn(UserInputService.InputChanged, function(arg)
			local userInputType = arg.UserInputType
			if userInputType ~= Enum.UserInputType.MouseMovement and userInputType ~= Enum.UserInputType.Touch or not tbl35.drawing or tbl35.locked then
				return
			end
			fn112(arg.Position)
		end)

		fn(UserInputService.InputEnded, function(arg)
			local userInputType = arg.UserInputType

			if userInputType ~= Enum.UserInputType.MouseButton1 then
				if userInputType ~= Enum.UserInputType.Touch then
					return
				end
				fn116(arg.Position)
				return
			end

			fn116(arg.Position)
		end)

		fn(UserInputService.WindowFocusReleased, function()
			fn116(nil)
		end)

		local function fn117(arg, arg2, arg3)
			local function fn118(arg4)
				tbl29[arg3] = arg4
				fn83()
			end

			local v24 = fn61(arg, arg2, tbl29[arg3], fn118)
			local index4 = #tbl48 + 1

			local function fn119()
				v24(tbl29[arg3])
			end

			tbl48[index4] = fn119
		end

		local function fn118(arg, arg2, arg3, min, max2, step, prec, fmt, arg4)
			local function set(arg5)
				tbl29[arg3] = arg5

				if arg4 then
					arg4()
				end

				fn83()
			end

			local v24 = fn62(
				arg,
				arg2,
				{ val = tbl29[arg3], min = min, max = max2, step = step, prec = prec, fmt = fmt, set = set }
			)

			local index4 = #tbl48 + 1

			local function fn119()
				v24.Set(tbl29[arg3])
			end

			tbl48[index4] = fn119
		end

		local function fn119(arg)
			return string.format("%.2f s", arg)
		end

		fn117(
			"Lethal Only",
			"Only the Lethal animation starts the pattern (ignores dash / uppercut / water)",
			"LethalOnly"
		)

		fn117(
			"Auto Detect",
			"Starts the dash when the uppercut, Lethal or a custom animation plays",
			"AutoDetect"
		)

		fn117(
			"Jump",
			"Auto jump when the dash starts. Off = ground dash (unless Spacebar pressed manually)",
			"Jump"
		)

		fn117(
			"Real Jump First",
			"Presses Spacebar to jump first, waits Jump-Dash Delay, then dashes (works even if Jump is OFF)",
			"JumpFirst"
		)

		fn118(
			"Jump-Dash Delay",
			"Seconds after the real Spacebar jump before firing the dash (default 1.00 = about a second later)",
			"JumpDashDelay",
			0.02,
			1.5,
			0.01,
			100,
			fn119
		)

		local flag18 = false

		local function fn120()
			return tbl29.RawKey ~= "" and tbl29.RawKey or "None"
		end

		if tbl29.RawKey ~= "" and not tbl2.KeyClaim("dp_rawkey", "Raw Pattern Key", tbl29.RawKey) then
			tbl29.RawKey = ""
		end

		local rawPatternKey

		rawPatternKey = log("Raw Pattern Key", "Click, then press a key. It runs the pattern straight ahead with no target. Esc clears", fn120(), function()
			flag18 = true
			rawPatternKey.Text = "..."
		end)

		fn(UserInputService.InputBegan, function(arg, arg2)
			if arg.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end

			if flag18 then
				flag18 = false

				if arg.KeyCode ~= Enum.KeyCode.Escape then
					local dpRawkey, v24 = tbl2.KeyClaim("dp_rawkey", "Raw Pattern Key", arg.KeyCode.Name)

					if dpRawkey then
						tbl29.RawKey = arg.KeyCode.Name
					else
						fn15(arg.KeyCode.Name .. " is already used by " .. tostring(v24))
					end
				else
					tbl2.KeyClaim("dp_rawkey", "Raw Pattern Key", nil)
					tbl29.RawKey = ""
				end

				rawPatternKey.Text = fn120()
				fn83()
				return
			end

			if not arg2 then
				if tbl29.RawKey == "" then
					return
				end

				if arg.KeyCode.Name == tbl29.RawKey and tbl28.on then
					tbl28.runRaw()
				end
			end
		end)

		tbl48[#tbl48 + 1] = function()
			rawPatternKey.Text = fn120()
		end

		fn118(
			"Dash Delay",
			"Seconds after the uppercut before the dash starts",
			"DashDelay",
			0.05,
			1,
			0.01,
			100,
			fn119
		)

		fn118(
			"Lethal Delay",
			"Seconds after Lethal starts before the pattern runs",
			"LethalDelay",
			0,
			3,
			0.05,
			100,
			fn119
		)

		fn117("Trinity Dash", "Runs the pattern when Trinity Tear Skill 3 plays", "TrinityOn")

		fn118(
			"Trinity Delay",
			"Seconds after Trinity starts before the pattern runs",
			"TrinityDelay",
			0,
			6,
			0.05,
			100,
			fn119
		)

		log("Learn Trinity ID", "Optional: press LEARN then use Trinity Tear to bind its animation ID", "LEARN", function()
			tbl35.learningMove = "Trinity"
			fn15("Use Trinity Tear Skill 3 now...")

			task.delay(20, function()
				if flag and tbl35.learningMove == "Trinity" then
					tbl35.learningMove = nil
					fn15("Trinity learn timed out")
				end
			end)
		end)

		fn117("Grave Dash", "Runs the pattern when Grave Dash plays", "GraveOn")

		fn118(
			"Grave Delay",
			"Seconds after Grave Dash starts before the pattern runs",
			"GraveDelay",
			0,
			3,
			0.01,
			100,
			fn119
		)

		log("Learn Grave ID", "Optional: press LEARN then use Grave Dash to bind its animation ID", "LEARN", function()
			tbl35.learningMove = "Grave"
			fn15("Use Grave Dash now...")

			task.delay(20, function()
				if flag and tbl35.learningMove == "Grave" then
					tbl35.learningMove = nil
					fn15("Grave learn timed out")
				end
			end)
		end)

		local tbl51 = { { name = "Off" }, { name = "Torso" }, { name = "Back" } }

		local function fn121()
			for i, v24 in ipairs(tbl51) do
				if v24.name == tbl29.StopMode then
					return i
				end
			end

			return 1
		end

		local stopEarly = debugLog("Stop Early", "Off = full exact path, Torso / Back stop at the enemy", tbl51, fn121(), function(arg)
			tbl29.StopMode = tbl51[arg].name
			fn83()
		end)

		tbl48[#tbl48 + 1] = function()
			stopEarly(fn121())
		end

		local function fn122(arg)
			return string.format("x%.2f", arg)
		end

		fn118(
			"Dash Speed",
			"How fast the path is travelled. 1.00 = normal, 2.00 = twice as fast, 0.50 = half speed",
			"DashSpeed",
			0.5,
			2,
			0.05,
			100,
			fn122
		)

		fn117("Follow Cam", "The camera turns with your character during the dash", "FollowCam")

		fn118("Camera Smoothness", "0 = the camera snaps with you, 1 = slow and floaty follow", "CamSmooth", 0, 1, 0.05, 100, function(arg)
			return string.format("%.2f", arg)
		end)

		local function fn123(arg)
			return string.format("%.2f", arg)
		end

		fn118(
			"Curve Smoothness",
			"0 = exact corners, 1 = smoothest curves",
			"Smooth",
			0,
			1,
			0.05,
			100,
			fn123,
			fn108
		)

		fn117(
			"Home",
			"ON (default): the end of the path eases onto the enemy so the dash lands the hit. OFF: runs your drawn pattern as drawn",
			"EndHome"
		)

		fn117("Magnet", "Home onto the enemy even if your drawing does not end on the red dot", "Magnet")

		fn117(
			"Track Enemy",
			"Turns the whole path toward the enemy if they move, so it keeps lining up for the hit",
			"TrackFrame"
		)

		fn118("Home Start", "Where the homing begins along the path (lower = pulls onto the enemy sooner)", "HomeStart", 0.5, 0.95, 0.05, 100, function(arg)
			return string.format("%.2f", arg)
		end)

		fn117("Skip If Miss", "Does nothing when no enemy is in range", "RequireTarget")

		fn117(
			"Block / Autoblock",
			"Skips dash path if the enemy blocks or triggers autoblock",
			"BlockDetect"
		)

		fn117(
			"Require Hit (No Miss)",
			"Only performs dash path if your uppercut or move actually hits",
			"RequireHit"
		)

		fn118("Perform Radius", "Max distance in studs to detect target and run dash path", "PerformRadius", 5, 65, 1, 1, function(arg)
			return string.format("%d st", arg)
		end)

		fn118("Cooldown", "Seconds after a dash ends before the next one", "Cooldown", tbl30.CD_MIN, tbl30.CD_MAX, 0.5, 10, function(arg)
			return string.format("%.1f s", arg)
		end)

		layoutOrder += 1

		local Frame12 = fn2("Frame", {
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = tbl4.Card,
			BorderSizePixel = 0,
			LayoutOrder = layoutOrder,
			Parent = ScrollingFrame2,
		})

		fn3(Frame12, 10)
		fn4(Frame12, tbl4.Stroke, 1)

		local TextBox = fn2("TextBox", {
			Position = UDim2.new(0, 12, 0, 0),
			Size = UDim2.new(1, -24, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			PlaceholderText = "Paste a config here, then press IMPORT",
			PlaceholderColor3 = tbl4.Dim,
			TextColor3 = tbl4.Text,
			Font = Enum.Font.Code,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			ClearTextOnFocus = false,
			ClipsDescendants = true,
			Parent = Frame12,
		})

		log("Copy Config", "Copies your settings and pattern to share or back up", "COPY", function()
			local ok, text2 = pcall(function()
				return HttpService:JSONEncode(fn82())
			end)

			if ok then
				TextBox.Text = text2
				print("[DrawPathDash] Config:\n" .. text2)
				local setclipboard = tbl.setclipboard or tbl.toclipboard
				if type(setclipboard) ~= "function" then
					fn15("No clipboard: copy the text from the box")
					return
				end

				if pcall(setclipboard, text2) then
					fn15("Config copied")
					return
				end
				fn15("No clipboard: copy the text from the box")
				return
			end

			fn15("Could not build the config")
		end)

		local function fn124(arg, arg2)
			fn81(arg)
			fn79(arg.Pattern)
			tbl35.drawing = false
			ScrollingFrame3.ScrollingEnabled = true
			fn108()

			for _, v24 in ipairs(tbl48) do
				pcall(v24)
			end

			fn83()
			fn15(arg2)
		end

		log("Import Config", "Paste the config in the box above first", "IMPORT", function()
			if tbl35.dashing then
				fn15("Can't import while dashing")
				return
			end
			local text2 = TextBox.Text
			local text = "Not a valid Draw Path config"

			if text2 ~= "" then
				local ok, result = pcall(function()
					return HttpService:JSONDecode(text2)
				end)

				if ok then
					if type(result) ~= "table" then
						fn15(text)
						return
					end

					if result.Pattern ~= nil or result.DashDelay ~= nil then
						fn124(result, "Config imported")
						return
					end
					fn15(text)
					return
				end

				fn15(text)
				return
			end

			fn15("Paste a config in the box first")
		end)

		local tbl52 = {
			{
				name = "R Pattern",
				desc = "Built-in: draws an R. Dash 0.31, Lethal 1.7, home at 0.6, follow camera",
				json = '{"Pattern":[[0.5051,0.6278],[0.5179,0.6233],[0.5264,0.6189],[0.5391,0.6144],[0.5477,0.61],[0.5562,0.6056],[0.5604,0.5967],[0.5689,0.5922],[0.5774,0.5833],[0.586,0.5789],[0.5945,0.57],[0.603,0.5656],[0.6115,0.5567],[0.62,0.5522],[0.6243,0.5433],[0.6328,0.5389],[0.637,0.53],[0.637,0.5211],[0.6413,0.5122],[0.6413,0.5033],[0.6413,0.4944],[0.6455,0.4856],[0.6498,0.4722],[0.6498,0.4633],[0.654,0.4544],[0.654,0.4456],[0.654,0.4367],[0.654,0.4278],[0.6455,0.4233],[0.6413,0.4144],[0.6328,0.4056],[0.62,0.4011],[0.6115,0.4011],[0.603,0.3967],[0.5945,0.3967],[0.586,0.3967],[0.5774,0.4011],[0.5689,0.4056],[0.5604,0.41],[0.5604,0.4189],[0.5604,0.4278],[0.5604,0.4367],[0.5604,0.4544],[0.5604,0.4678],[0.5647,0.4767],[0.5689,0.49],[0.5689,0.4989],[0.5604,0.5033],[0.5519,0.5078],[0.5434,0.5078],[0.5349,0.5078],[0.5264,0.5078],[0.5179,0.5078],[0.5094,0.5078],[0.5009,0.5078],[0.4923,0.5078],[0.4838,0.5078]],"StopMode":"Off","FollowCam":true,"HomeStart":0.6,"LethalDelay":1.7,"Version":2,"Window":{"ys":0.25,"xs":0.03999999910593033,"xo":1306,"yo":-72},"EndHome":true,"Locked":false,"AutoDetect":true,"DashDelay":0.31}',
			},
		}

		local function getFrame13()
			layoutOrder += 1

			local Frame13 = fn2("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				LayoutOrder = layoutOrder,
				Parent = ScrollingFrame3,
			})

			fn2(
				"UIListLayout",
				{ Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = Frame13 }
			)

			return Frame13
		end

		local function fn125(Parent, LayoutOrder, Text, text2, arg)
			local Frame13 = fn2("Frame", {
				Size = UDim2.new(1, 0, 0, 50),
				BackgroundColor3 = tbl4.Card,
				BorderSizePixel = 0,
				LayoutOrder = LayoutOrder,
				Parent = Parent,
			})

			fn3(Frame13, 10)
			fn4(Frame13, tbl4.Stroke, 1)
			local n21 = 12 + #arg * 62 + 10

			fn8(Frame13, {
				Position = UDim2.new(0, 12, 0, 7),
				Size = UDim2.new(1, -n21, 0, 16),
				Text = Text,
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				TextTruncate = Enum.TextTruncate.AtEnd,
			})

			fn8(Frame13, {
				Position = UDim2.new(0, 12, 0, 24),
				Size = UDim2.new(1, -n21, 0, 22),
				Text = text2,
				TextSize = 10,
				TextColor3 = tbl4.Sub,
				TextWrapped = true,
				TextYAlignment = Enum.TextYAlignment.Top,
			})

			for i, v24 in ipairs(arg) do
				local TextButton2 = fn2("TextButton", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, (-10) - (#arg - i) * 62, 0.5, 0),
					Size = UDim2.new(0, 56, 0, 26),
					BackgroundColor3 = v24.color or tbl4.Btn,
					Text = v24.text,
					Font = Enum.Font.GothamBold,
					TextSize = 10,
					TextColor3 = tbl4.Text,
					AutoButtonColor = false,
					Parent = Frame13,
				})

				fn3(TextButton2, 7)
				fn4(TextButton2, tbl4.Stroke, 1)
				fn(TextButton2.Activated, v24.fn)
			end
		end

		local function getTextBox2(Parent, arg, arg2, PlaceholderText)
			local TextBox2 = fn2("TextBox", {
				Position = UDim2.new(arg, 0, 0, 6),
				Size = UDim2.new(arg2, -6, 1, -12),
				BackgroundColor3 = tbl4.Btn,
				Text = "",
				PlaceholderText = PlaceholderText,
				PlaceholderColor3 = tbl4.Dim,
				TextColor3 = tbl4.Text,
				Font = Enum.Font.GothamMedium,
				TextSize = 11,
				ClearTextOnFocus = false,
				ClipsDescendants = true,
				Parent = Parent,
			})

			fn3(TextBox2, 8)

			fn2(
				"UIPadding",
				{ PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = TextBox2 }
			)

			return TextBox2
		end

		fn59("CUSTOM ANIMATIONS")
		layoutOrder += 1

		local Frame13 = fn2("Frame", {
			Size = UDim2.new(1, 0, 0, 44),
			BackgroundColor3 = tbl4.Card,
			BorderSizePixel = 0,
			LayoutOrder = layoutOrder,
			Parent = ScrollingFrame3,
		})

		fn3(Frame13, 10)
		fn4(Frame13, tbl4.Stroke, 1)
		local textBox = getTextBox2(Frame13, 0.015, 0.36, "Name (Grave Dash)")
		local animationId = getTextBox2(Frame13, 0.375, 0.4, "Animation ID")
		local delayS = getTextBox2(Frame13, 0.785, 0.215, "Delay s")
		local count2 = 0

		function tbl35.learnFill(text2)
			animationId.Text = text2
			fn15("Got animation " .. text2 .. ". Name it and press ADD")
		end

		log("Learn Animation ID", "Press LEARN, then use the move (Grave Dash, Trinity Dash...). Its ID fills the box", "LEARN", function()
			tbl35.learning = true
			count2 += 1
			local count3 = count2
			fn15("Now use the move in game...")

			task.delay(20, function()
				if flag and tbl35.learning and count2 == count3 then
					tbl35.learning = false
					fn15("Learn timed out")
				end
			end)
		end)

		log("Add Animation", "The pattern runs when this animation plays. Delay = seconds after it starts", "ADD", function()
			local id = string.match(animationId.Text, "%d+")

			if id then
				if #custom >= 30 then
					fn15("Max 30 custom animations")
					return
				end
				local tbl53 = {}

				for _, v24 in ipairs(custom) do
					if v24.id ~= id then
						tbl53[#tbl53 + 1] = v24
					end
				end

				local name2 = string.gsub(string.gsub(textBox.Text, "^%s+", ""), "%s+$", "")
				local index4 = #tbl53 + 1
				local tbl54 = {}

				if name2 == "" then
					name2 = "Anim " .. id
				end

				tbl54.name = name2
				tbl54.id = id
				tbl54.delay = tonumber(delayS.Text) or 0.25
				tbl53[index4] = tbl54
				fn80(tbl53)
				local animationId2 = animationId
				local delayS2 = delayS
				textBox.Text = ""
				animationId2.Text = ""
				delayS2.Text = ""
				fn83()
				fn15("Animation added")
				return
			end

			fn15("Put an animation ID first (or press LEARN)")
		end)

		local instance = getFrame13()

		function tbl35.refreshCustom()
			for _, child in ipairs(instance:GetChildren()) do
				if child:IsA("Frame") then
					child:Destroy()
				end
			end

			for i, v24 in ipairs(custom) do
				fn125(instance, i, v24.name, string.format("ID %s  |  delay %.2f s", v24.id, v24.delay), {
					{
						text = "REMOVE",
						fn = function()
							local tbl53 = {}

							for _, v25 in ipairs(custom) do
								if v25 ~= v24 then
									tbl53[#tbl53 + 1] = v25
								end
							end

							fn80(tbl53)
							fn83()
						end,
					},
				})
			end
		end

		tbl35.refreshCustom()

		tbl48[#tbl48 + 1] = function()
			tbl35.refreshCustom()
		end

		local tbl53 = {}

		if flag15 then
			pcall(function()
				if not isfile("FantomHub_DrawPathProfiles.json") then
					return
				end

				local data = HttpService:JSONDecode(readfile("FantomHub_DrawPathProfiles.json"))

				if type(data) == "table" then
					for k, v24 in pairs(data) do
						if type(k) == "string" and type(v24) == "table" then
							tbl53[k] = v24
						end
					end
				end
			end)
		end

		local function fn126()
			if flag15 then
				pcall(function()
					writefile("FantomHub_DrawPathProfiles.json", HttpService:JSONEncode(tbl53))
				end)
			end
		end

		fn59("PROFILES")
		layoutOrder += 1

		local Frame14 = fn2("Frame", {
			Size = UDim2.new(1, 0, 0, 44),
			BackgroundColor3 = tbl4.Card,
			BorderSizePixel = 0,
			LayoutOrder = layoutOrder,
			Parent = ScrollingFrame3,
		})

		fn3(Frame14, 10)
		fn4(Frame14, tbl4.Stroke, 1)
		local n21 = 80185028
		local textBox2 = getTextBox2(Frame14, 0.015, 0.97, "Profile name (Grave Dash setup)")
		local instance4

		local function fn127(arg, arg2)
			if tbl35.dashing then
				fn15("Can't load while dashing")
				return
			end
			fn124(arg, arg2 .. " loaded")
		end

		n21 = function()
			for _, child in ipairs(instance4:GetChildren()) do
				if child:IsA("Frame") then
					child:Destroy()
				end
			end

			local count3 = 0

			for _, v24 in ipairs(tbl52) do
				count3 += 1

				local function fn128()
					local ok, result = pcall(function()
						return HttpService:JSONDecode(v24.json)
					end)

					if ok then
						if type(result) ~= "table" then
							fn15("That built-in profile is broken")
							return
						end
						fn127(result, v24.name)
						return
					end

					fn15("That built-in profile is broken")
				end

				fn125(instance4, count3, v24.name, v24.desc, { { text = "LOAD", fn = fn128 } })
			end

			local tbl54 = {}

			for k in pairs(tbl53) do
				tbl54[#tbl54 + 1] = k
			end

			table.sort(tbl54)

			for _, v24 in ipairs(tbl54) do
				count3 += 1
				local v25 = tbl53[v24]
				local instance5 = instance4

				local str = string.format(
					"Saved profile  |  dash %.2f, lethal %.2f",
					tonumber(v25.DashDelay) or 0,
					tonumber(v25.LethalDelay) or 0
				)

				local function fn128()
					fn127(v25, v24)
				end


				local function fn129()
					tbl53[v24] = nil
					fn126()
					n21()
					local v26 = v24
					fn15("Deleted " .. v26)
				end

				fn125(instance5, count3, v24, str, {
					{ text = "LOAD", fn = fn128 },
					{
						text = "DELETE",
						color = Color3.new(0.43137255311012268, 0.10980392247438431, 0.13333334028720856),
						fn = fn129,
					},
				})
			end
		end

		log("Save Profile", "Saves everything (pattern, delays, animations) under the name above", "SAVE", function()
			local profileSaved = string.sub(
				string.gsub(string.gsub(textBox2.Text, "^%s+", ""), "%s+$", ""),
				1,
				24
			)

			if profileSaved ~= "" then
				local v24 = fn82()
				v24.Enabled = nil
				tbl53[profileSaved] = HttpService:JSONDecode(HttpService:JSONEncode(v24))
				fn126()
				n21()
				fn15("Profile saved: " .. profileSaved)
				return
			end

			fn15("Type a profile name first")
		end)

		instance4 = getFrame13()
		n21()
	end

	local ScrollingFrame3 = fn2("ScrollingFrame", {
		Name = "Dash Path",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Color3.new(0.32156863808631897, 0.28235295414924622, 0.29803922772407532),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Visible = false,
		Parent = Frame2,
	})

	tbl11["Dash Path"] = ScrollingFrame3

	fn2("UIPadding", {
		PaddingTop = UDim.new(0, 12),
		PaddingBottom = UDim.new(0, 12),
		PaddingLeft = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 12),
		Parent = ScrollingFrame3,
	})

	fn2(
		"UIListLayout",
		{ Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = ScrollingFrame3 }
	)

	local ScrollingFrame4 = ScrollingFrame2
	local layoutOrder2 = layoutOrder
	ScrollingFrame2 = ScrollingFrame3
	layoutOrder = 0
	fn63()
	ScrollingFrame2 = ScrollingFrame4
	layoutOrder = layoutOrder2
	fn59("PATTERN DASH")

	local function fn64(arg)
		flag12 = arg
		local text = "Pattern Dash ON"
		local str
		local str10
		local str11

		if arg and tbl28.on then
			tbl28.on = false
			tbl28.setOn(false)

			if tbl2.SaveDrawPath then
				tbl2.SaveDrawPath()
				str11 = text
			elseif arg then
				str = text
				fn32(str)
				return
			else
				str11 = "Pattern Dash OFF"
			end
		elseif arg then
			str10 = text
			fn32(str10)
			return
		else
			str11 = "Pattern Dash OFF"
		end

		fn32(str11)
	end

	fn31 = fn61("Enable", "Same as pressing E", flag12, fn64)
	layoutOrder += 1

	tbl2.MakeKeyRow(ScrollingFrame2, layoutOrder, "Pattern Dash On/Off Key", "Press a key to turn the Pattern Dash macro on or off. Esc clears it", "pd_togglekey", "Pattern Dash On/Off Key", nil, function()
		local v19 = flag12
		local flag14 = not v19
		flag12 = flag14
		fn31(flag14)
		local text = "Pattern Dash ON"
		local str
		local str12
		local str13

		if v19 or not tbl28.on then
			str13 = v19 and "Pattern Dash OFF" or text
		else
			tbl28.on = false
			tbl28.setOn(false)

			if tbl2.SaveDrawPath then
				tbl2.SaveDrawPath()
				str = text
				fn32(str)
				return
			elseif v19 then
				str13 = "Pattern Dash OFF"
			else
				str12 = text
				fn32(str12)
				return
			end
		end

		fn32(str13)
	end)

	log("Perform Dash", "Runs the dash once and turns Enable on", "RUN", function()
		if not flag12 then
			flag12 = true
			fn31(true)

			if tbl28.on then
				tbl28.on = false
				tbl28.setOn(false)

				if tbl2.SaveDrawPath then
					tbl2.SaveDrawPath()
				end
			end
		end

		fn42()
	end)


	fn62("Cooldown", "Seconds before the next dash can run", {
		val = val2,
		min = 0,
		max = 5,
		step = 0.1,
		prec = 10,
		fmt = function(arg)
			return string.format("%.1f s", arg)
		end,
		set = function(arg)
			val2 = arg
		end,
	})

	fn62("Dash Delay", "Seconds after the uppercut before the dash starts", {
		val = n8,
		min = 0,
		max = 1,
		step = 0.01,
		prec = 100,
		fmt = function(arg)
			return string.format("%.2f s", arg)
		end,
		set = function(arg)
			n8 = arg
		end,
	})

	fn59("SWEEP")

	debugLog("Sweep Preset", "Pick a built-in sweep", tbl20, n9, function(arg)
		fn30(arg)
		fn32(tbl20[arg].name .. " sweep selected")
	end)

	local leftTime = fn62("Left Time", "Seconds of the first turn", {
		val = n10,
		min = 0.02,
		max = 0.5,
		step = 0.005,
		prec = 1000,
		fmt = function(arg)
			return string.format("%.3f s", arg)
		end,
		set = function(arg)
			n10 = arg
		end,
	})

	local Total = fn62("Total", "Seconds of the whole motion, left plus right", {
		val = n11,
		min = 0.05,
		max = 1,
		step = 0.005,
		prec = 1000,
		fmt = function(arg)
			return string.format("%.3f s", arg)
		end,
		set = function(arg)
			n11 = arg
		end,
	})

	local timeScale = fn62("Time Scale", "Multiplies the total time. Higher is slower", {
		val = n12,
		min = 0.3,
		max = 3,
		step = 0.05,
		prec = 100,
		fmt = function(arg)
			return string.format("%.2f", arg)
		end,
		set = function(arg)
			n12 = arg
		end,
	})

	local Smoothing = fn62("Smoothing", "Higher is smoother, lower is sharper", {
		val = n13,
		min = 0.001,
		max = 0.05,
		step = 0.001,
		prec = 1000,
		fmt = function(arg)
			return string.format("%.3f", arg)
		end,
		set = function(arg)
			n13 = arg
		end,
	})

	log("Reset Values", "Sets the four timing values back to the starting numbers", "RESET", function()
		leftTime.Set(tbl24.tiempoIzq)
		Total.Set(tbl24.total)
		timeScale.Set(tbl24.escala)
		Smoothing.Set(tbl24.suave)
		fn32("Timing values reset")
	end)

	fn59("TARGETING")

	fn61("Dash Target", "Dash (Q) aims at the nearest player", flag11, function(arg)
		flag11 = arg
	end)

	fn62("Target Range", "Max distance in studs to pick a target", {
		val = val3,
		min = 5,
		max = 100,
		step = 5,
		prec = 1,
		fmt = function(arg)
			return string.format("%d st", arg)
		end,
		set = function(arg)
			val3 = arg
		end,
	})


	fn62("Target Mode", "Aim = Q direction, Turn = face target, Both", {
		val = val4,
		min = 1,
		max = 3,
		step = 1,
		prec = 1,
		fmt = function(arg)
			local v19 = ({ "Aim", "Turn", "Both" })[arg]
			if v19 then
				return v19
			end
			return (tostring(arg))
		end,
		set = function(arg)
			val4 = arg
		end,
	})

	fn62("Target Part", "Which body part the dash aims at", {
		val = index,
		min = 1,
		max = 3,
		step = 1,
		prec = 1,
		fmt = function(arg)
			local v19 = ({ "Torso", "L Arm", "R Arm" })[arg]
			if v19 then
				return v19
			end
			return (tostring(arg))
		end,
		set = function(arg)
			index = arg
		end,
	})

	fn59("EXTRAS")

	fn61("No Dash Cooldown", "Removes the dash cooldown", flag7, function(arg)
		flag7 = arg
		fn43(arg)
	end)

	fn61("Korblox (local)", "Korblox right leg, only you see it", flag8, function(arg)
		flag8 = arg
		fn44(arg)
	end)

	fn61("Headless (local)", "Hides your head, only you see it", flag9, function(arg)
		flag9 = arg
		fn45(arg)
	end)

	fn61("Frozen Horns (local)", "Frozen Horns of the Frigid Planes, only you see it", flag10, function(arg)
		flag10 = arg
		task.spawn(fn48, arg)
	end)

	fn61("Horns Effect", "The frost effect on the horns", enabled, function(arg)
		enabled = arg
		fn46()
	end)

	fn(UserInputService.InputBegan, function(arg, arg2)
		if arg2 then
			return
		end

		if not flag then
			return
		end

		if arg.KeyCode ~= Enum.KeyCode.E then
			if tbl2.HideKey and arg.KeyCode == tbl2.HideKey then
				if tbl2.ToggleWindow then
					tbl2.ToggleWindow()
					return
				end
				ScreenGui.Enabled = not ScreenGui.Enabled
				return
			end

			return
		end

		if tbl28.on and tbl28.run then
			tbl28.run()
			return
		end

		flag12 = not flag12
		fn31(flag12)
		fn32(flag12 and "Pattern Dash ON" or "Pattern Dash OFF")
	end)

	fn43(flag7)

	if not mousemoverel then
		warn("[Fantom Hub] this executor has no mousemoverel, the sweep will not move the camera")

		clamp(1.5, function()
			if flag then
				fn15("No mousemoverel: the sweep won't move the camera")
			end
		end)
	end
end

fn29()

local function fn30()
	local player = localPlayer
	local flag6 = true

	local function fn31(arg, arg2)
		fn15(arg .. ": " .. arg2)
	end

	local tbl20 = { ["rbxassetid://10503381238"] = true, ["rbxassetid://13379003796"] = true }
	local n8 = 12296113986
	local flag7
	local touchEnabled = UserInputService.TouchEnabled

	if touchEnabled then
		flag7 = not UserInputService.KeyboardEnabled
	else
		flag7 = touchEnabled
	end

	local tbl21 = {}
	local tbl22 = {}
	local tbl23 = {}
	local tbl24 = {}
	local tbl25 = {}
	local tbl26 = {}
	local tbl27 = {}
	local flag8 = false
	local flag9 = false
	local n9 = 3

	local function fn32(characterAdded, arg2)
		local connection = characterAdded:Connect(arg2)
		table.insert(tbl21, connection)
	end

	local function getCurrentCamera()
		return workspace.CurrentCamera
	end

	local function fn33()
		local n10 = 60

		pcall(function()
			n10 = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
		end)

		return math.max(0, n10)
	end

	local function fn34(arg)
		if arg <= 50 then
			return "🟢"
		end

		if arg <= 100 then
			return "🟩"
		end

		if arg <= 180 then
			return "🟡"
		end

		if arg <= 260 then
			return "🟠"
		end
		return "🔴"
	end

	local function fn35()
		if flag6 then
			local character = player.Character

			if character then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				local flag10 = humanoid ~= nil
				if flag10 then
					return humanoid.Health > 0
				end
				return false
			end

			return false
		end

		return false
	end

	local fn36, fn37, fn38, fn39, fn40, fn41, fn42, fn43, fn44, fn45
	local fn46, fn47, fn48, fn49, fn50, fn51, fn52, fn53, fn54, fn55
	local cooldown

	do
		local function fn56(arg)
			if arg then
				if arg.Parent then
					local humanoid = arg:FindFirstChildOfClass("Humanoid")
					local flag10 = humanoid ~= nil
					if flag10 then
						return humanoid.Health > 0
					end
					return false
				end

				return false
			end

			return false
		end

		local function fn57(instance)
			if instance then
				local humanoidRootPart = instance:FindFirstChild("HumanoidRootPart")

				if not humanoidRootPart then
					humanoidRootPart = instance:FindFirstChild("UpperTorso")

					if not humanoidRootPart then
						humanoidRootPart = instance:FindFirstChild("LowerTorso")
						if not humanoidRootPart then
							return (instance:FindFirstChild("Torso"))
						end
					end
				end

				return humanoidRootPart
			end

			return nil
		end

		local function fn58(instance)
			if instance then
				local upperTorso = instance:FindFirstChild("UpperTorso")

				if not upperTorso then
					upperTorso = instance:FindFirstChild("Torso")
					if not upperTorso then
						return (fn57(instance))
					end
				end

				return upperTorso
			end

			return nil
		end

		local function getCharacter(humanoidRootPart, arg)
			local radius = arg or tbl2.Combat.Radius
			local blockDetect = tbl2.Combat.BlockDetect
			local character

			for _, player2 in ipairs(Players:GetPlayers()) do
				if player2 ~= player and player2.Character then
					local character2 = fn57(player2.Character)
					local humanoid = player2.Character:FindFirstChildOfClass("Humanoid")
					local flag10
					local flag25
					local flag26

					if character2 then
						flag26 = humanoid

						if humanoid then
							flag10 = humanoid.Health > 0

							if flag10 then
								flag25 = not blockDetect

								if blockDetect then
									if tbl2.IsTargetBlocked(player2.Character) then
										continue
									end
								elseif not flag25 then
									continue
								end
							else
								continue
							end
						elseif not flag26 then
							continue
						end
					else
						continue
					end

					local magnitude = (humanoidRootPart.Position - character2.Position).Magnitude

					if magnitude <= radius then
						character = player2.Character
						radius = magnitude
					end
				end
			end

			for _, v19 in ipairs({ "Live", "Dummies", "NPCs", "Enemies", "Training" }) do
				local instance = workspace:FindFirstChild(v19)

				if instance then
					for _, child in ipairs(instance:GetChildren()) do
						if child:IsA("Model") and child ~= player.Character then
							local v20 = fn57(child)
							local humanoid = child:FindFirstChildOfClass("Humanoid")
							local flag10
							local flag27
							local flag28

							if v20 then
								flag28 = humanoid

								if humanoid then
									flag10 = humanoid.Health > 0

									if flag10 then
										flag27 = not blockDetect

										if blockDetect then
											if tbl2.IsTargetBlocked(child) then
												continue
											end
										elseif not flag27 then
											continue
										end
									else
										continue
									end
								elseif not flag28 then
									continue
								end
							else
								continue
							end

							local magnitude = (humanoidRootPart.Position - v20.Position).Magnitude

							if magnitude <= radius then
								radius = magnitude
								character = child
							end
						end
					end
				end
			end

			return character
		end

		local function fn59(salto)
			local character = player.Character

			if character then
				local v19 = fn57(character)

				if v19 then
					pcall(function()
						local assemblyLinearVelocity = v19.AssemblyLinearVelocity

						v19.AssemblyLinearVelocity = Vector3.new(
							assemblyLinearVelocity.X,
							salto or 50,
							assemblyLinearVelocity.Z
						)
					end)
				end
			end
		end

		local communicate

		local function getCommunicate()
			if not communicate then
				pcall(function()
					communicate = ReplicatedStorage.Resources.Brother["#Friend"].Communicate
				end)
			end

			return communicate
		end

		getCommunicate()

		local function fn60(key, dash)
			local remote = getCommunicate()

			if remote then
				pcall(function()
					remote:FireServer({ { Dash = dash, Key = key, Goal = "KeyPress" } })
				end)
			end

			local character = player.Character

			if character then
				local communicate2 = character:FindFirstChild("Communicate")

				if communicate2 then
					local currentCamera = getCurrentCamera()

					pcall(function()
						communicate2:FireServer({ Key = key, MousePos = currentCamera and currentCamera.CFrame or CFrame.new(), Dash = dash, Goal = "KeyPress", Tick = 1 })
					end)
				end
			end
		end

		fn36 = function()
			fn60(Enum.KeyCode.Q, Enum.KeyCode.W)
		end

		fn37 = function(arg)
			if arg.conexionCamara then
				arg.conexionCamara:Disconnect()
				arg.conexionCamara = nil
			end

			if arg.bindCamara then
				pcall(function()
					RunService:UnbindFromRenderStep(arg.bindCamara)
				end)

				arg.bindCamara = nil
			end

			pcall(function()
				local currentCamera = getCurrentCamera()

				if currentCamera then
					currentCamera.CameraType = Enum.CameraType.Custom
				end
			end)
		end

		local function fn61(arg, arg2)
			fn37(arg)
			if not arg2 then
				return
			end

			local v19 = fn58(arg2)
			if not v19 or not v19.Parent then
				return
			end
			local currentCamera = getCurrentCamera()
			if not currentCamera then
				return
			end

			currentCamera.CameraType = Enum.CameraType.Scriptable
			local now2 = tick()

			arg.conexionCamara = RunService.RenderStepped:Connect(function()
				local currentCamera2 = getCurrentCamera()
				if not currentCamera2 then
					fn37(arg)
					return
				end

				if arg.activo then
					if v19.Parent then
						if 0.8 <= tick() - now2 then
							fn37(arg)
							return
						end

						if fn35() then
							if currentCamera2.CameraType ~= Enum.CameraType.Scriptable then
								currentCamera2.CameraType = Enum.CameraType.Scriptable
							end

							local position = currentCamera2.CFrame.Position
							local offset = v19.Position + Vector3.new(0, 0.8, 0) - position
							if offset.Magnitude < 0.1 then
								return
							end
							local lookVector = currentCamera2.CFrame.LookVector
							local vector = Vector3.new(offset.X, 0, offset.Z)
							local vector2 = Vector3.new(lookVector.X, 0, lookVector.Z)
							if vector.Magnitude < 0.1 then
								return
							end

							if vector2.Magnitude < 0.1 then
								return
							end
							local v20 = math.atan2(vector.Unit.Z, vector.Unit.X)
							local v21 = math.atan2(vector2.Unit.Z, vector2.Unit.X)
							local n10 = v20 - v21
							local n11, v22, fn62

							if n10 > math.pi then
								n10 -= 6.2831853071795862

								if n10 < (-3.141592653589793) then
									n10 += 6.2831853071795862
								end
							elseif n10 < (-3.141592653589793) then
								n10 += 6.2831853071795862
								n11 = v21 + n10 * 0.15
								v22 = math.asin(math.clamp(lookVector.Y, -1, 1))

								fn62 = function()
									currentCamera2.CFrame = CFrame.new(
										position,
										position + Vector3.new(
											math.cos(n11) * math.cos(v22),
											math.sin(v22),
											math.sin(n11) * math.cos(v22)
										)
									)
								end

								pcall(fn62)
								return
							end

							n11 = v21 + n10 * 0.15
							v22 = math.asin(math.clamp(lookVector.Y, -1, 1))

							local function fn63()
								currentCamera2.CFrame = CFrame.new(
									position,
									position + Vector3.new(
										math.cos(n11) * math.cos(v22),
										math.sin(v22),
										math.sin(n11) * math.cos(v22)
									)
								)
							end

							pcall(fn63)
							return
						end

						fn37(arg)
						return
					end

					fn37(arg)
					return
				end

				fn37(arg)
			end)
		end

		local function fn62(arg, arg2, arg3)
			fn37(arg)
			local character = fn57(player.Character)
			if not character then
				return
			end
			local bindCamara = "FantomSeguir_" .. arg.nombre
			local now2 = os.clock()
			local rx, ry = character.CFrame:ToOrientation()
			local n10 = 0
			local n11 = 120 * 0.05 ^ math.clamp(arg3, 0, 1)
			arg.bindCamara = bindCamara

			RunService:BindToRenderStep(bindCamara, Enum.RenderPriority.Camera.Value + 1, function(arg4)
				local currentCamera = getCurrentCamera()

				if currentCamera then
					if arg.activo then
						if character.Parent then
							if fn35() then
								local flag10 = os.clock() - now2 >= arg2

								if not flag10 then
									local rx2, ry2 = character.CFrame:ToOrientation()
									n10 += (ry2 - ry + math.pi) % 6.2831853071795862 - math.pi
									ry = ry2
								end

								if n10 ~= 0 then
									local n12 = n10 * (1 - math.exp(-n11 * arg4))
									n10 -= n12

									if math.abs(n10) < 0.001 then
										n12 += n10
										n10 = 0
									end

									local position = character.Position

									currentCamera.CFrame = CFrame.new(position) * CFrame.Angles(
										0,
										n12,
										0
									) * CFrame.new(-position) * currentCamera.CFrame

									if flag10 and n10 == 0 then
										fn37(arg)
										return
									end
								elseif flag10 then
									if n10 == 0 then
										fn37(arg)
										return
									end
								end

								return
							end

							fn37(arg)
							return
						end

						fn37(arg)
						return
					end

					fn37(arg)
					return
				end

				fn37(arg)
			end)
		end

		local function fn63(arg, arg2, arg3)
			if tbl25[arg2] ~= "Legit" then
				fn61(arg, arg3)
				return
			end
			local currentCamera = getCurrentCamera()

			if currentCamera then
				currentCamera.CameraType = Enum.CameraType.Custom
			end

			fn62(arg, tbl26[arg2] or 0.6, tbl27[arg2] or 0.2)
		end

		local function fn64(arg, arg2, arg3)
			if not arg.activo then
				return
			end

			local currentCamera = getCurrentCamera()
			if not currentCamera then
				return
			end
			currentCamera.CameraType = Enum.CameraType.Scriptable
			local v19, v20, v21 = currentCamera.CFrame:ToEulerAnglesYXZ()
			local now2 = os.clock()
			local v22 = math.rad(arg2)

			while true do
				local currentCamera2 = getCurrentCamera()

				if arg.activo and currentCamera2 then
					if currentCamera2.CameraType ~= Enum.CameraType.Scriptable then
						currentCamera2.CameraType = Enum.CameraType.Scriptable
					end

					local n10 = math.min((os.clock() - now2) / arg3, 1)
					local v23 = v20 + v22 * n10

					local function fn65()
						currentCamera2.CFrame = CFrame.new(currentCamera2.CFrame.Position) * CFrame.fromEulerAnglesYXZ(
							v19,
							v23,
							v21
						)
					end

					pcall(fn65)

					if n10 < 1 then
						RunService.Heartbeat:Wait()
					end

					local flag10 = n10 >= 1 or not arg.activo
					if not flag10 then
						continue
					end
					break
				else
					break
				end
			end
		end

		local function fn65(arg, arg2)
			for _, v19 in ipairs(arg2) do
				if arg.activo then
					fn64(arg, v19[1], v19[2])
					if arg.activo then
						task.wait(0.02)
						continue
					end
					return
				end

				return
			end
		end

		local function fn66(tbl28)
			tbl28.activo = false

			if tbl28.conexion then
				tbl28.conexion:Disconnect()
				tbl28.conexion = nil
			end

			if tbl28.diedConn then
				tbl28.diedConn:Disconnect()
				tbl28.diedConn = nil
			end

			if tbl28.humanoide then
				pcall(function()
					tbl28.humanoide.AutoRotate = true
				end)
			end
		end

		local function fn67(arg, instance)
			local tbl28 = { activo = true, conexion = nil, diedConn = nil, humanoide = nil }
			local humanoid = instance:FindFirstChild("Humanoid")
			local humanoidRootPart = instance:FindFirstChild("HumanoidRootPart")
			if not humanoid or not humanoidRootPart then
				return
			end
			tbl28.humanoide = humanoid
			local now2 = tick()
			local ladoArco = arg.ladoArco
			arg.ladoArco = -arg.ladoArco
			local character = getCharacter(humanoidRootPart, tbl2.Combat.Radius + 18)
			local n10 = 0

			tbl28.conexion = RunService.RenderStepped:Connect(function()
				if tbl28.activo then
					if arg.activo then
						if fn35() then
							if humanoidRootPart.Parent then
								if humanoid.Parent then
									humanoid.AutoRotate = false
									local now3 = os.clock()

									if not (character and character.Parent) or n10 <= now3 then
										character = getCharacter(humanoidRootPart, tbl2.Combat.Radius + 18)
										n10 = now3 + 0.1
									end

									local character2 = character

									if character2 then
										local v19 = fn57(character2)

										if v19 then
											if (humanoidRootPart.Position - v19.Position).Magnitude > 100 then
												return
											end
											local n11 = math.clamp((tick() - now2) / 0.6, 0, 1)
											local v20 = 1.5707963267948966 * n11 * n11 * (3 - 2 * n11) * ladoArco

											local vector = Vector3.new(
												v19.Position.X - humanoidRootPart.Position.X,
												0,
												v19.Position.Z - humanoidRootPart.Position.Z
											)

											if vector.Magnitude < 0.1 then
												return
											end
											local unit = vector.Unit
											local v21 = math.cos(v20)
											local v22 = math.sin(v20)

											humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(
												CFrame.lookAt(
													humanoidRootPart.Position,
													humanoidRootPart.Position + Vector3.new(
														unit.X * v21 - unit.Z * v22,
														0,
														unit.X * v22 + unit.Z * v21
													).Unit
												),
												0.5
											)

											return
										end

										return
									end

									return
								end

								fn66(tbl28)
								return
							end

							fn66(tbl28)
							return
						end

						fn66(tbl28)
						return
					end

					fn66(tbl28)
					return
				end

				fn66(tbl28)
			end)

			task.delay(0.6, function()
				fn66(tbl28)
			end)

			tbl28.diedConn = humanoid.Died:Connect(function()
				fn66(tbl28)
			end)
		end

		fn38 = function()
			if not flag7 then
				return
			end

			task.spawn(function()
				local character = player.Character
				if not (character and character:WaitForChild("Humanoid", 5) and character:WaitForChild("HumanoidRootPart", 5)) then
					return
				end

				for i = 1, 3 do
					task.wait(0.2 * i)

					if pcall(function()
						local playerScripts = player:WaitForChild("PlayerScripts", 3)
						if not playerScripts then
							return
						end

						local playerModule = playerScripts:WaitForChild("PlayerModule", 3)

						if playerModule then
							local controls = require(playerModule):GetControls()
							controls:Disable()
							task.wait(0.15)

							if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
								controls:Enable()
							end
						end
					end) then
						break
					end
				end
			end)
		end

		fn39 = function(nombre, arg, salto, arg2)
			local tbl28 = {
				nombre = nombre,
				activo = false,
				espera = arg,
				esperaBase = arg,
				salto = salto,
				enfriamiento = 2,
				ocupado = false,
				ultimoUso = 0,
				ladoArco = 1,
				ladoDash = -1,
				conexionAnim = nil,
				conexionCamara = nil,
				bindCamara = nil,
			}

			if arg2 then
				for k, v19 in pairs(arg2) do
					tbl28[k] = v19
				end
			end

			tbl22[nombre] = tbl28
			return tbl28
		end

		local function fn68(arg)
			return tonumber(arg:match("%d+")) == n8
		end

		fn40 = function(arg, arg2, arg3)
			local function fn69(instance)
				if arg.conexionAnim then
					arg.conexionAnim:Disconnect()
				end

				local humanoid = "Humanoid"

				arg.conexionAnim = instance:WaitForChild(humanoid):WaitForChild("Animator").AnimationPlayed:Connect(function(arg4)
					if not (arg.activo and fn35() and arg4) then
						return
					end

					local animation = arg4.Animation

					if animation and arg2(animation.AnimationId) then
						if arg2 ~= fn68 then
							arg3()
							return
						end

						if tbl2.LethalConfirmed(arg4) and arg.activo and fn35() then
							arg3()
						end
					end
				end)
			end

			return fn69
		end

		fn41 = function(arg)
			return tbl20[arg] == true
		end

		local function fn69(arg, delay, requireHit)
			local waitAndVerifyCombat = tbl2.WaitAndVerifyCombat
			local tbl28 = { delay = delay, radius = tbl2.Combat.Radius, blockDetect = tbl2.Combat.BlockDetect }

			requireHit = tbl2.Combat.RequireHit or nil

			tbl28.requireHit = requireHit
			tbl28.requireTarget = true
			tbl28.isLethal = false

			function tbl28.isAlive()
				local activo = flag6

				if flag6 then
					activo = arg.activo
					if activo then
						return (fn35())
					end
				end

				return activo
			end

			return waitAndVerifyCombat(tbl28)
		end

		local function fn70(arg, arg2, arg3)
			if arg.ocupado then
				return
			end

			if not fn35() then
				return
			end

			if tick() - arg.ultimoUso < arg.enfriamiento then
				return
			end
			arg.ultimoUso = tick()
			arg.ocupado = true

			task.spawn(function()
				local v19, v20 = fn69(arg, arg.espera)

				if v19 and arg.activo and fn35() and fn56(v20) then
					local character = player.Character
					local v21 = character and fn57(character)
					local v22 = fn57(v20)

					if v21 then
						if not v22 then
							arg.ocupado = false
							return
						end
						local humanoid = character:FindFirstChildOfClass("Humanoid")

						if humanoid then
							humanoid.AutoRotate = false
						end

						if v22.Parent then
							v21.CFrame = CFrame.lookAt(
								v21.Position,
								Vector3.new(v22.Position.X, v21.Position.Y, v22.Position.Z)
							)
						end

						fn36()
						fn59(arg.salto)

						do
							local n10

							local function fn71()
								task.wait(0.05)
								n10 = bit32.bxor(n10, 3642168357)
								if not arg.activo then
									return
								end

								local v24, currentCamera
								local v23
								local v25

								if type(arg3) ~= "function" then
									v24 = arg3

									if v24 and v22 and v22.Parent then
										currentCamera = getCurrentCamera()

										if currentCamera then
											currentCamera.CameraType = Enum.CameraType.Scriptable

											pcall(function()
												currentCamera.CFrame = CFrame.lookAt(currentCamera.CFrame.Position, v22.Position)
											end)
										end

										fn65(arg, v24)
									end
								else
									v23 = arg3()

									if v23 then
										if v22 and v22.Parent then
											currentCamera = getCurrentCamera()

											if currentCamera then
												currentCamera.CameraType = Enum.CameraType.Scriptable

												pcall(function()
													currentCamera.CFrame = CFrame.lookAt(currentCamera.CFrame.Position, v22.Position)
												end)
											end

											fn65(arg, v23)
										end
									else
										v25 = arg3

										if v25 and v22 and v22.Parent then
											currentCamera = getCurrentCamera()

											if currentCamera then
												currentCamera.CameraType = Enum.CameraType.Scriptable

												pcall(function()
													currentCamera.CFrame = CFrame.lookAt(currentCamera.CFrame.Position, v22.Position)
												end)
											end

											fn65(arg, v25)
										end
									end
								end

								if n10 == 251899591 and not arg.activo or not fn56(v20) then
									return
								end
								fn63(arg, arg2, v20)
							end

							n10 = 251899591
							task.spawn(fn71)
						end

						local function fn71()
							if arg.activo then
								local character2 = player.Character

								if character2 and fn35() then
									fn67(arg, character2)
								end
							end
						end

						task.delay(0.2, fn71)

						task.delay(1, function()
							if humanoid and humanoid.Parent then
								humanoid.AutoRotate = true
							end

							arg.ocupado = false
						end)

						return
					end

					arg.ocupado = false
					return
				end

				arg.ultimoUso = 0
				arg.ocupado = false
			end)
		end

		local macros = tbl11.Macros
		local n10 = 1000

		local function fn71()
			n10 += 1
			return n10
		end

		local fn72

		fn42 = function(Text)
			fn8(macros, {
				Size = UDim2.new(1, 0, 0, 18),
				Text = Text,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextColor3 = tbl4.Dim,
				LayoutOrder = fn71(),
			})

			local function AddCard(arg, arg2)
				return fn72(arg2)
			end

			return { AddCard = AddCard }
		end

		fn43 = function(parent, LayoutOrder, Text, arg, arg2)
			local v19 = 12 + arg2 + 8 + 10
			local v20 = fn7(arg, v19, parent ~= paginaAjustes and 480 or 476)

			local Frame10 = fn2("Frame", {
				Size = UDim2.new(1, 0, 0, v20),
				BackgroundColor3 = tbl4.Card,
				BorderSizePixel = 0,
				LayoutOrder = LayoutOrder,
				Parent = parent,
			})

			fn3(Frame10, 10)
			local v21 = fn4(Frame10, tbl4.Stroke, 1)

			fn8(Frame10, {
				Position = UDim2.new(0, 12, 0, 8),
				Size = UDim2.new(1, -v19, 0, 16),
				Text = Text,
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				TextTruncate = Enum.TextTruncate.AtEnd,
			})

			fn8(Frame10, {
				Position = UDim2.new(0, 12, 0, 26),
				Size = UDim2.new(1, -v19, 0, math.max(20, v20 - 32)),
				Text = arg or "",
				TextSize = 10,
				TextColor3 = tbl4.Sub,
				TextWrapped = true,
				TextYAlignment = Enum.TextYAlignment.Top,
			})

			local function fn73()
				fn5(v21, 0.15, { Color = tbl4.Accent, Transparency = 0.45 })
			end

			fn(Frame10.MouseEnter, fn73)

			local function fn74()
				fn5(v21, 0.15, { Color = tbl4.Stroke, Transparency = 0.42 })
			end

			fn(Frame10.MouseLeave, fn74)
			return Frame10
		end

		fn44 = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
			local parent = fn43(arg, arg2, arg3, arg4, 44 + (arg7 or 0))

			local TextButton2 = fn2("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.new(0, 44, 0, 24),
				BackgroundColor3 = tbl4.Btn,
				Text = "",
				AutoButtonColor = false,
				Parent = parent,
			})

			fn3(TextButton2, 12)
			fn4(TextButton2, tbl4.Stroke, 1)
			fn6(TextButton2)

			local Frame10 = fn2("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 3, 0.5, 0),
				Size = UDim2.new(0, 18, 0, 18),
				BackgroundColor3 = tbl4.Sub,
				BorderSizePixel = 0,
				Parent = TextButton2,
			})

			fn3(Frame10, 9)
			local flag10 = arg5 and true or false
			local store = arg8 and tbl2.Store and tbl2.Store.Get(arg8)
			local flag11 = type(store) == "boolean"
			local flag12 = false
			local flag13 = true

			local function fn73(arg9)
				flag12 = arg9 and true or false
				fn5(TextButton2, 0.18, { BackgroundColor3 = flag12 and tbl4.Accent or tbl4.Btn })
				local tbl28 = {}
				local udim2

				if flag12 then
					udim2 = UDim2.new(1, -21, 0.5, 0)
				else
					udim2 = UDim2.new(0, 3, 0.5, 0)
				end

				tbl28.Position = udim2
				tbl28.BackgroundColor3 = flag12 and tbl4.Text or tbl4.Sub
				fn5(Frame10, 0.2, tbl28, Enum.EasingStyle.Back)
				if flag13 or not arg8 or not tbl2.Store then
					return
				end
				tbl2.Store.Set(arg8, flag12)
			end

			local store2

			if flag11 then
				store2 = store or flag10
			else
				store2 = flag10
			end

			fn73(store2)
			flag13 = false

			if arg8 and tbl2.Store then
				local function fn74()
					return flag12
				end

				tbl2.Store.Bind(arg8, fn74)
			end

			if flag11 and store ~= flag10 then
				local function fn74()
					if flag and flag12 == store then
						pcall(arg6, store)
					end
				end

				task.defer(fn74)
			end

			local function fn74()
				fn73(not flag12)
				arg6(flag12)
			end

			fn(TextButton2.Activated, fn74)
			return fn73, parent
		end

		fn45 = function(arg, arg2, arg3, arg4, Text, arg5)
			local TextButton2 = fn2("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.new(0, 78, 0, 26),
				BackgroundColor3 = tbl4.Btn,
				Text = Text,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextColor3 = Color3.new(0.88235294818878174, 0.88235294818878174, 0.90196079015731812),
				AutoButtonColor = false,
				Parent = fn43(arg, arg2, arg3, arg4, 78),
			})

			fn3(TextButton2, 7)
			fn4(TextButton2, tbl4.Stroke, 1)
			fn6(TextButton2)

			local function fn73()
				fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.BtnHover })
			end

			fn(TextButton2.MouseEnter, fn73)

			local function fn74()
				fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.Btn })
			end

			fn(TextButton2.MouseLeave, fn74)
			fn(TextButton2.Activated, arg5)
		end

		fn46 = function(arg, arg2, arg3, arg4, arg5)
			local Frame10 = fn2("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.new(0, 114, 0, 26),
				BackgroundTransparency = 1,
				Parent = fn43(arg, arg2, arg3, arg4, 114),
			})

			local function getTextButton2(Text, arg6)
				local TextButton2 = fn2("TextButton", {
					Position = UDim2.fromOffset(arg6, 0),
					Size = UDim2.new(0, 27, 0, 26),
					BackgroundColor3 = tbl4.Btn,
					Text = Text,
					Font = Enum.Font.GothamBold,
					TextSize = 15,
					TextColor3 = tbl4.Text,
					AutoButtonColor = false,
					Parent = Frame10,
				})

				fn3(TextButton2, 7)
				fn4(TextButton2, tbl4.Stroke, 1)
				fn6(TextButton2)
				return TextButton2
			end

			local textButton = getTextButton2("-", 0)
			local textButton2 = getTextButton2("+", 87)

			local TextBox = fn2("TextBox", {
				Position = UDim2.new(0, 31, 0, 0),
				Size = UDim2.new(0, 52, 0, 26),
				BackgroundTransparency = 1,
				Text = "",
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				TextColor3 = tbl4.Text,
				ClearTextOnFocus = false,
				Parent = Frame10,
			})

			local val = arg5.val

			local function fn74()
				TextBox.Text = arg5.fmt and arg5.fmt(val) or tostring(val)
			end

			local n11 = 213965649

			local function setValue(arg6, arg7)
				local n12

				if arg5.wrap then
					local v21 = arg5.max - arg5.min + arg5.step
					n12 = (math.floor(arg6 / arg5.step + 0.5) * arg5.step - arg5.min) % v21 + arg5.min
				else
					n12 = math.clamp(math.floor(arg6 / arg5.step + 0.5) * arg5.step, arg5.min, arg5.max)
				end

				local n13 = math.floor(n12 * 1000 + 0.5)

				if 653396069 - n11 == 439430420 then
					val = n13 / 1000
					fn74()

					if arg7 then
						LPH_CRASH()
					end

					if arg5.saveKey and tbl2.Store then
						tbl2.Store.Set(arg5.saveKey, val)
					end
				else
					val = n13 / 1000
					fn74()

					if not arg7 and arg5.saveKey and tbl2.Store then
						tbl2.Store.Set(arg5.saveKey, val)
					end
				end

				arg5.set(val)
			end

			local store = arg5.saveKey and tbl2.Store and tbl2.Store.Get(arg5.saveKey)
			n11 = 1117097

			if type(store) == "number" then
				setValue(store, true)
			end

			if arg5.saveKey and tbl2.Store then
				local function fn75()
					return val
				end

				tbl2.Store.Bind(arg5.saveKey, fn75)
			end

			local function fn75(arg6, arg7)
				local count = 0

				local function fn76()
					count += 1
					local count2 = count
					setValue(val + arg7)

					task.delay(0.4, function()
						while count == count2 and arg6.Parent and flag do
							setValue(val + arg7)
							task.wait(0.07)
						end
					end)
				end

				fn(arg6.MouseButton1Down, fn76)

				local function fn77()
					count += 1
				end

				fn(arg6.MouseButton1Up, fn77)

				local function fn78()
					count += 1
					fn5(arg6, 0.12, { BackgroundColor3 = tbl4.Btn })
				end

				fn(arg6.MouseLeave, fn78)

				local function fn79()
					fn5(arg6, 0.12, { BackgroundColor3 = tbl4.BtnHover })
				end

				fn(arg6.MouseEnter, fn79)
			end

			fn75(textButton, -arg5.step)
			fn75(textButton2, arg5.step)

			local function fn76()
				local num = tonumber(string.match(TextBox.Text or "", "%-?%d+%.?%d*"))
				if num then
					setValue(num)
					return
				end
				fn74()
			end

			fn(TextBox.FocusLost, fn76)
			fn74()
			return { SetValue = setValue }
		end

		fn47 = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
			local n11 = 56

			for _, v19 in ipairs(arg5) do
				if #v19 >= 9 then
					n11 = 86
					break
				end
			end

			local n12 = #arg5 * n11 + (#arg5 - 1) * 4
			local Parent = fn43(arg, arg2, arg3, arg4, n12)

			local Frame10 = fn2("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.fromOffset(n12, 26),
				BackgroundTransparency = 1,
				Parent = Parent,
			})

			local tbl28 = {}
			local v19 = arg5[1]

			local function fn73(arg9, arg10)
				v19 = arg5[arg9]

				for i, v20 in ipairs(tbl28) do
					local flag10 = i == arg9

					fn5(
						v20,
						0.15,
						{ BackgroundColor3 = flag10 and tbl4.Accent or tbl4.Btn, TextColor3 = flag10 and tbl4.Text or tbl4.Sub }
					)
				end

				if arg10 then
					if arg8 and tbl2.Store then
						tbl2.Store.Set(arg8, v19)
					end

					arg7(v19)
				end
			end

			local store = arg8 and tbl2.Store and tbl2.Store.Get(arg8)
			local index = 1
			local flag10 = false

			for i, v20 in ipairs(arg5) do
				if type(store) == "string" and v20 == store then
					flag10 = true
					index = i
					break
				elseif v20 == arg6 then
					index = i
				end
			end

			for i, Text in ipairs(arg5) do
				local TextButton2 = fn2("TextButton", {
					Position = UDim2.fromOffset((i - 1) * (n11 + 4), 0),
					Size = UDim2.fromOffset(n11, 26),
					BackgroundColor3 = tbl4.Btn,
					Text = Text,
					Font = Enum.Font.GothamBold,
					TextSize = n11 > 64 and 9 or 10,
					TextColor3 = tbl4.Sub,
					AutoButtonColor = false,
					Parent = Frame10,
				})

				fn3(TextButton2, 7)
				fn4(TextButton2, tbl4.Stroke, 1)
				fn6(TextButton2)
				tbl28[i] = TextButton2

				local function fn74()
					fn73(i, true)
				end

				fn(TextButton2.Activated, fn74)
			end

			fn73(index, false)
			local fn74
			local fn75

			if flag10 then
				if arg5[index] ~= arg6 then
					pcall(arg7, arg5[index])
				end

				if arg8 and tbl2.Store then
					fn74 = function()
						return v19
					end

					tbl2.Store.Bind(arg8, fn74)
				end
			elseif arg8 then
				if tbl2.Store then
					fn75 = function()
						return v19
					end

					tbl2.Store.Bind(arg8, fn75)
				end
			end
		end

		fn48 = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
			local TextButton2 = fn2("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.new(0, 78, 0, 26),
				BackgroundColor3 = tbl4.Btn,
				Text = arg7 or "None",
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextColor3 = tbl4.Sub,
				AutoButtonColor = false,
				Parent = fn43(arg, arg2, arg3, arg4, 78),
			})

			fn3(TextButton2, 7)
			fn4(TextButton2, tbl4.Stroke, 1)
			local flag10 = false
			local text = "string"
			local str, v21, store, store2, keyCode, flag12, fn73, ok, result, result2
			local store3
			local fn74
			local fn75
			local fn76
			local fn77
			local fn78
			local fn79
			local fn80
			local ok15
			local ok16
			local ok17
			local ok18
			local ok19
			local ok20
			local ok21
			local result11
			local result12
			local result13
			local result14
			local result15
			local result16
			local result17
			local result18
			local result19
			local result20
			local result21
			local result22
			local result23
			local result24

			if arg8 then
				str = arg8

				if arg9 then
					v21 = arg9

					if arg8 then
						store = tbl2.Store

						if store then
							store2 = tbl2.Store.Get(arg8)

							if store2 ~= "None" then

								if type(store2) ~= text then
									keyCode = nil
									flag12 = false
								else
									if store2 ~= "" then
										fn73 = function()
											local keyCode2 = Enum.KeyCode
											return keyCode2[store2]
										end

										ok, result = pcall(fn73)
										result2 = nil

										if ok then
											result2 = nil

											if result then
												result2 = nil

												if tbl2.KeyClaim(str, v21, store2) then
													TextButton2.Text = result.Name

													if arg6 then
														pcall(arg6, result)
														result2 = result
													else
														result2 = result
													end
												end
											end
										end

										flag12 = false
										keyCode = result2
									else
										keyCode = nil
										flag12 = false
									end
								end
							else
								TextButton2.Text = "None"
								tbl2.KeyClaim(str, v21, nil)
								keyCode = nil
								flag12 = true

								if arg6 then
									pcall(arg6, nil)
									keyCode = nil
									flag12 = true
								end
							end
						else
							store2 = store


							if type(store2) ~= text then
								keyCode = nil
								flag12 = false
							else
								fn74 = function()
									local keyCode2 = Enum.KeyCode
									return keyCode2[store2]
								end

								ok15, result11 = pcall(fn74)
								result18 = nil

								if ok15 then
									result18 = nil

									if result11 then
										result18 = nil

										if tbl2.KeyClaim(str, v21, store2) then
											TextButton2.Text = result11.Name

											if arg6 then
												pcall(arg6, result11)
												result18 = result11
											else
												result18 = result11
											end
										end
									end
								end

								flag12 = false
								keyCode = result18
							end
						end
					else
						store2 = arg8


						if type(store2) ~= text then
							keyCode = nil
							flag12 = false
						else
							fn75 = function()
								local keyCode2 = Enum.KeyCode
								return keyCode2[store2]
							end

							ok16, result12 = pcall(fn75)
							result19 = nil

							if ok16 then
								result19 = nil

								if result12 then
									result19 = nil

									if tbl2.KeyClaim(str, v21, store2) then
										TextButton2.Text = result12.Name

										if arg6 then
											pcall(arg6, result12)
											result19 = result12
										else
											result19 = result12
										end
									end
								end
							end

							flag12 = false
							keyCode = result19
						end
					end
				else
					v21 = arg3

					if arg8 then
						store3 = tbl2.Store

						if store3 then
							store2 = tbl2.Store.Get(arg8)

							if store2 ~= "None" then

								if type(store2) ~= text then
									keyCode = nil
									flag12 = false
								else
									if store2 ~= "" then
										fn76 = function()
											local keyCode2 = Enum.KeyCode
											return keyCode2[store2]
										end

										ok17, result13 = pcall(fn76)
										result20 = nil

										if ok17 then
											result20 = nil

											if result13 then
												result20 = nil

												if tbl2.KeyClaim(str, v21, store2) then
													TextButton2.Text = result13.Name

													if arg6 then
														pcall(arg6, result13)
														result20 = result13
													else
														result20 = result13
													end
												end
											end
										end

										flag12 = false
										keyCode = result20
									else
										keyCode = nil
										flag12 = false
									end
								end
							else
								TextButton2.Text = "None"
								tbl2.KeyClaim(str, v21, nil)
								keyCode = nil
								flag12 = true

								if arg6 then
									pcall(arg6, nil)
									keyCode = nil
									flag12 = true
								end
							end
						else
							store2 = store3


							if type(store2) ~= text then
								keyCode = nil
								flag12 = false
							else
								fn77 = function()
									local keyCode2 = Enum.KeyCode
									return keyCode2[store2]
								end

								ok18, result14 = pcall(fn77)
								result21 = nil

								if ok18 then
									result21 = nil

									if result14 then
										result21 = nil

										if tbl2.KeyClaim(str, v21, store2) then
											TextButton2.Text = result14.Name

											if arg6 then
												pcall(arg6, result14)
												result21 = result14
											else
												result21 = result14
											end
										end
									end
								end

								flag12 = false
								keyCode = result21
							end
						end
					else
						store2 = arg8


						if type(store2) ~= text then
							keyCode = nil
							flag12 = false
						else
							fn78 = function()
								local keyCode2 = Enum.KeyCode
								return keyCode2[store2]
							end

							ok19, result15 = pcall(fn78)
							result22 = nil

							if ok19 then
								result22 = nil

								if result15 then
									result22 = nil

									if tbl2.KeyClaim(str, v21, store2) then
										TextButton2.Text = result15.Name

										if arg6 then
											pcall(arg6, result15)
											result22 = result15
										else
											result22 = result15
										end
									end
								end
							end

							flag12 = false
							keyCode = result22
						end
					end
				end
			else
				str = "tecla:" .. tostring(arg3)

				if arg9 then
					v21 = arg9

					store2 = arg8


					if type(store2) ~= text then
						keyCode = nil
						flag12 = false
					else
						fn79 = function()
							local keyCode2 = Enum.KeyCode
							return keyCode2[store2]
						end

						ok20, result16 = pcall(fn79)
						result23 = nil

						if ok20 then
							result23 = nil

							if result16 then
								result23 = nil

								if tbl2.KeyClaim(str, v21, store2) then
									TextButton2.Text = result16.Name

									if arg6 then
										pcall(arg6, result16)
										result23 = result16
									else
										result23 = result16
									end
								end
							end
						end

						flag12 = false
						keyCode = result23
					end
				else
					v21 = arg3

					store2 = arg8


					if type(store2) ~= text then
						keyCode = nil
						flag12 = false
					else
						fn80 = function()
							local keyCode2 = Enum.KeyCode
							return keyCode2[store2]
						end

						ok21, result17 = pcall(fn80)
						result24 = nil

						if ok21 then
							result24 = nil

							if result17 then
								result24 = nil

								if tbl2.KeyClaim(str, v21, store2) then
									TextButton2.Text = result17.Name

									if arg6 then
										pcall(arg6, result17)
										result24 = result17
									else
										result24 = result17
									end
								end
							end
						end

						flag12 = false
						keyCode = result24
					end
				end
			end

			if arg8 and tbl2.Store then
				local function fn81()
					if keyCode then
						return keyCode.Name
					end

					if flag12 then
						return "None"
					end

					if arg7 and arg7 ~= "" then
						local v19 = arg7
						if arg7 then
							return v19
						end
					end

					return "None"
				end

				tbl2.Store.Bind(arg8, fn81)
			end

			local function fn81()
				flag10 = true
				TextButton2.Text = "..."
			end

			fn(TextButton2.Activated, fn81)

			local function fn82(arg10, arg11)
				if flag10 and arg10.UserInputType == Enum.UserInputType.Keyboard then
					flag10 = false

					if arg10.KeyCode ~= Enum.KeyCode.Escape then
						local v19, v20 = tbl2.KeyClaim(str, v21, arg10.KeyCode.Name)

						if v19 then
							keyCode = arg10.KeyCode
							flag12 = false
							TextButton2.Text = keyCode.Name

							if arg8 and tbl2.Store then
								tbl2.Store.Set(arg8, keyCode.Name)
							end

							if arg6 then
								arg6(keyCode)
							end
						else
							TextButton2.Text = keyCode and keyCode.Name or "None"
							fn15(arg10.KeyCode.Name .. " is already used by " .. tostring(v20))
						end

						return
					end

					tbl2.KeyClaim(str, v21, nil)
					keyCode = nil
					flag12 = true
					TextButton2.Text = "None"

					if arg8 and tbl2.Store then
						tbl2.Store.Set(arg8, "None")
					end

					if arg6 then
						arg6(nil)
					end

					return
				end

				if keyCode and arg5 and not arg11 and arg10.KeyCode == keyCode then
					arg5()
				end
			end

			fn(UserInputService.InputBegan, fn82)
		end

		fn72 = function(arg)
			local v19 = fn71()
			local LayoutOrder = fn71()
			local visible = arg.DefaultExpanded and true or false
			local result = {}

			local Frame10 = fn2("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Visible = visible,
				LayoutOrder = LayoutOrder,
				Parent = macros,
			})

			fn2(
				"UIListLayout",
				{ Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = Frame10 }
			)

			fn2("UIPadding", { PaddingLeft = UDim.new(0, 10), Parent = Frame10 })
			local count = 0

			local function getCount()
				count += 1
				return count
			end

			local v20, Parent

			if arg.Toggle then
				local title = arg.Title
				local desc = arg.Desc or "Tap the arrow for settings"
				local default = arg.Default

				local function fn73(arg2)
					if arg.Callback then
						arg.Callback(arg2)
					end
				end

				v20, Parent = fn44(macros, v19, title, desc, default, fn73, 34, arg.Id and arg.Id .. "_on")
			else
				Parent = fn43(macros, v19, arg.Title, arg.Desc or "", 34)
				v20 = nil
			end

			local TextButton2 = fn2("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -62, 0.5, 0),
				Size = UDim2.new(0, 26, 0, 26),
				BackgroundColor3 = tbl4.Btn,
				Text = visible and "-" or "+",
				Font = Enum.Font.GothamBold,
				TextSize = 14,
				TextColor3 = tbl4.Text,
				AutoButtonColor = false,
				Parent = Parent,
			})

			if not arg.Toggle then
				TextButton2.Position = UDim2.new(1, -10, 0.5, 0)
			end

			fn3(TextButton2, 7)
			fn4(TextButton2, tbl4.Stroke, 1)

			fn(TextButton2.Activated, function()
				visible = not visible
				Frame10.Visible = visible
				TextButton2.Text = visible and "-" or "+"
			end)

			local function SetEnabled(arg2, arg3)
				if v20 then
					v20(arg3)
				end
			end

			result.SetEnabled = SetEnabled

			local function AddToggle(arg2, arg3)
				fn44(Frame10, getCount(), arg3.Title, arg3.Desc or "", arg3.Default, arg3.Callback or function()
				end, nil, arg3.Id or arg.Id and arg3.Title and arg.Id .. ":" .. arg3.Title)
			end

			result.AddToggle = AddToggle

			local function AddSlider(arg2, arg3)
				local suffix = arg3.Suffix or ""
				local count2 = getCount()
				local title = arg3.Title
				local str

				if suffix ~= "" then
					str = " (" .. suffix .. ")"
				else
					str = ""
				end

				return fn46(Frame10, count2, title .. str, arg3.Desc or "", {
					val = arg3.Default,
					min = arg3.Min,
					max = arg3.Max,
					step = arg3.Step or 1,
					fmt = arg3.fmt,
					set = arg3.Callback or function()
					end,
					saveKey = arg3.Id or arg.Id and arg3.Title and arg.Id .. ":" .. arg3.Title,
				})
			end

			result.AddSlider = AddSlider

			function result:AddDropdown(arg2)
				fn47(Frame10, getCount(), arg2.Title, arg2.Desc or "", arg2.Options, arg2.Default, arg2.Callback or function()
				end, arg2.Id or arg.Id and arg2.Title and arg.Id .. ":" .. arg2.Title)
			end

			local function AddButton(arg2, arg3)
				fn45(Frame10, getCount(), arg3.Title, arg3.Desc or "", "RUN", arg3.Callback or function()
				end)
			end

			result.AddButton = AddButton

			function result:AddKeybind(arg2)
				local count2 = getCount()
				local title = arg2.Title
				local desc = arg2.Desc or "Click, then press a key"

				local onPress = arg2.OnPress or function()
				end

				local id = arg2.Id or arg.Id and arg2.Title and arg.Id .. ":" .. arg2.Title
				local tostring = tostring
				local title2 = arg.Title or "Macro"
				local tostring_ = tostring

				fn48(
					Frame10,
					count2,
					title,
					desc,
					onPress,
					nil,
					nil,
					id,
					tostring(title2) .. " " .. tostring_(arg2.Title)
				)
			end

			return result
		end

		local function getId(title)
			local str = title:lower():gsub("[^%w]+", "-"):gsub("^-+", "")
			return (str:gsub("-+$", ""))
		end

		local function fn74(techs, title, arg, arg2)
			local id = getId(title)
			tbl23[title] = arg2
			tbl25[title] = "Legit"
			tbl26[title] = 0.6
			tbl27[title] = 0.2

			local function callback(activo)
				if arg.activo == activo then
					return
				end

				arg.activo = activo
				arg.ocupado = false
				arg.ultimoUso = 0

				if arg.conexionAnim then
					pcall(function()
						arg.conexionAnim:Disconnect()
					end)

					arg.conexionAnim = nil
				end

				if activo then
					if player.Character and flag6 then
						task.spawn(function()
							task.wait(0.15)

							if arg.activo and player.Character then
								arg2(player.Character)
							end
						end)
					end
				else
					fn37(arg)
					local character = player.Character

					if character then
						local humanoid = character:FindFirstChildOfClass("Humanoid")

						if humanoid then
							humanoid.AutoRotate = true
						end
					end

					if flag7 then
						fn38()
					end
				end
			end

			local v19 = techs:AddCard({
				Id = id,
				Title = title,
				Toggle = true,
				Default = false,
				Collapsible = true,
				DefaultExpanded = false,
				Callback = callback,
			})

			local function Callback(espera)
				local flag10 = math.abs(espera - arg.espera) < 0.0001
				if flag10 then
					return
				end
				arg.espera = espera
				arg.esperaBase = espera
			end

			tbl24[title] = v19:AddSlider({
				Id = id .. "-delay",
				Title = "Delay",
				Min = 0,
				Max = 3,
				Step = 0.05,
				Default = 0.3,
				Suffix = "s",
				Callback = Callback,
			})

			v19:AddSlider({
				Id = id .. "-jump",
				Title = "Jump",
				Min = 30,
				Max = 100,
				Step = 1,
				Default = 55,
				Callback = function(salto)
					arg.salto = salto
				end,
			})

			local function callback2(arg3)
				local v20 = tbl25
				local title2 = title
				v20[title2] = arg3
			end

			v19:AddDropdown({
				Id = id .. "-camera",
				Title = "Camera Mode",
				Options = { "Default", "Legit" },
				Default = "Legit",
				Callback = callback2,
			})

			v19:AddSlider({
				Id = id .. "-camtime",
				Title = "Cam Follow Time",
				Min = 0,
				Max = 2,
				Step = 0.05,
				Default = 0.6,
				Suffix = "s",
				Callback = function(arg3)
					tbl26[title] = arg3
				end,
			})

			local function callback3(arg3)
				tbl27[title] = arg3
			end

			v19:AddSlider({
				Id = id .. "-camsmooth",
				Title = "Cam Smoothness",
				Min = 0,
				Max = 1,
				Step = 0.05,
				Default = 0.2,
				Callback = callback3,
			})

			if not flag7 then
				local function OnPress()
					if flag6 then
						local flag10 = not arg.activo

						pcall(function()
							v19:SetEnabled(flag10)
						end)

						callback(flag10)
					end
				end

				v19:AddKeybind({ Id = id .. "-key", Title = "Keybind", Default = Enum.KeyCode.Unknown, OnPress = OnPress })
			end
		end

		local techs = fn42("TECHS")

		for _, v19 in ipairs({ { "Twinnie", nil } }) do
			local v20 = v19[1]
			local v21 = v19[2]
			local v22 = fn39(v20, 0.3, 55)

			fn74(techs, v20, v22, fn40(v22, fn41, function()
				fn70(v22, v20, v21)
			end))

		end

		local ok, result = pcall(game.GetService, game, "VirtualInputManager")
		local remote

		task.spawn(function()
			local ok2, result2 = pcall(function()
				local resources = "Resources"
				local brother = "Brother"

				return ReplicatedStorage:WaitForChild(
					resources,
					10
				):WaitForChild(brother, 10):WaitForChild("#Friend", 10):WaitForChild("Communicate", 10)
			end)

			if ok2 and result2 then
				remote = result2
			end
		end)

		fn49 = function(instance)
			if instance then
				local humanoidRootPart = instance:FindFirstChild("HumanoidRootPart")

				if not humanoidRootPart then
					humanoidRootPart = instance:FindFirstChild("UpperTorso")

					if not humanoidRootPart then
						humanoidRootPart = instance:FindFirstChild("LowerTorso")
						if not humanoidRootPart then
							return (instance:FindFirstChild("Torso"))
						end
					end
				end

				return humanoidRootPart
			end

			return nil
		end

		local function fn75(instance)
			if instance then
				local upperTorso = instance:FindFirstChild("UpperTorso")

				if not upperTorso then
					upperTorso = instance:FindFirstChild("Torso")
					if not upperTorso then
						return (fn49(instance))
					end
				end

				return upperTorso
			end

			return nil
		end

		fn50 = function(arg, arg2)
			local humanoid = "Humanoid"

			if arg then
				arg2 = arg2 or 100
				local blockDetect = tbl2.Combat.BlockDetect
				local character2

				for _, player2 in ipairs(Players:GetPlayers()) do
					if player2 ~= player and player2.Character then
						local character = fn49(player2.Character)
						local humanoid2 = player2.Character:FindFirstChildOfClass(humanoid)
						local flag10
						local flag29
						local flag30

						if character then
							flag30 = humanoid2

							if humanoid2 then
								flag10 = humanoid2.Health > 0

								if flag10 then
									flag29 = not blockDetect

									if blockDetect then
										if tbl2.IsTargetBlocked(player2.Character) then
											continue
										end
									elseif not flag29 then
										continue
									end
								else
									continue
								end
							elseif not flag30 then
								continue
							end
						else
							continue
						end

						local magnitude = (arg.Position - character.Position).Magnitude

						if magnitude < arg2 then
							arg2 = magnitude
							character2 = character
						end
					end
				end

				for _, v19 in ipairs({ "Live", "Dummies", "NPCs", "Enemies", "Training" }) do
					local instance = workspace:FindFirstChild(v19)

					if instance then
						for _, child in ipairs(instance:GetChildren()) do
							if child:IsA("Model") and child ~= player.Character then
								local humanoid2 = child:FindFirstChildOfClass(humanoid)
								local v20 = fn49(child)
								local flag10
								local flag31
								local flag32
								local flag33

								if humanoid2 then
									flag33 = v20

									if v20 then
										flag10 = humanoid2.Health > 0

										if flag10 then
											flag31 = not Players:GetPlayerFromCharacter(child)

											if flag31 then
												flag32 = not blockDetect

												if blockDetect then
													if tbl2.IsTargetBlocked(child) then
														continue
													end
												elseif not flag32 then
													continue
												end
											else
												continue
											end
										else
											continue
										end
									elseif not flag33 then
										continue
									end
								else
									continue
								end

								local magnitude = (arg.Position - v20.Position).Magnitude

								if magnitude < arg2 then
									arg2 = magnitude
									character2 = v20
								end
							end
						end
					end
				end

				for _, child in ipairs(workspace:GetChildren()) do
					if child:IsA("Model") and child ~= player.Character then
						local humanoid2 = child:FindFirstChildOfClass(humanoid)
						local v19 = fn49(child)
						local flag10
						local flag34
						local flag35
						local flag36

						if humanoid2 then
							flag36 = v19

							if v19 then
								flag10 = humanoid2.Health > 0

								if flag10 then
									flag34 = not Players:GetPlayerFromCharacter(child)

									if flag34 then
										flag35 = not blockDetect

										if blockDetect then
											if tbl2.IsTargetBlocked(child) then
												continue
											end
										elseif not flag35 then
											continue
										end
									else
										continue
									end
								else
									continue
								end
							elseif not flag36 then
								continue
							end
						else
							continue
						end

						local magnitude = (arg.Position - v19.Position).Magnitude

						if magnitude < arg2 then
							arg2 = magnitude
							character2 = v19
						end
					end
				end

				return character2
			end

			return nil
		end

		local function fn76(arg, arg2)
			local humanoid = "Humanoid"

			if arg then
				arg2 = 100
				local blockDetect = tbl2.Combat.BlockDetect
				local character

				for _, player2 in ipairs(Players:GetPlayers()) do
					if player2 ~= player and player2.Character then
						local character2 = fn49(player2.Character)
						local humanoid2 = player2.Character:FindFirstChildOfClass(humanoid)
						local flag10
						local flag37
						local flag38

						if character2 then
							flag38 = humanoid2

							if humanoid2 then
								flag10 = humanoid2.Health > 0

								if flag10 then
									flag37 = not blockDetect

									if blockDetect then
										if tbl2.IsTargetBlocked(player2.Character) then
											continue
										end
									elseif not flag37 then
										continue
									end
								else
									continue
								end
							elseif not flag38 then
								continue
							end
						else
							continue
						end

						local magnitude = (arg.Position - character2.Position).Magnitude

						if magnitude < arg2 then
							character = player2.Character
							arg2 = magnitude
						end
					end
				end

				for _, v19 in ipairs({ "Live", "Dummies", "NPCs", "Enemies", "Training" }) do
					local instance = workspace:FindFirstChild(v19)

					if instance then
						for _, child in ipairs(instance:GetChildren()) do
							if child:IsA("Model") and child ~= player.Character then
								local humanoid2 = child:FindFirstChildOfClass(humanoid)
								local v20 = fn49(child)
								local flag10
								local flag39
								local flag40
								local flag41

								if humanoid2 then
									flag41 = v20

									if v20 then
										flag10 = humanoid2.Health > 0

										if flag10 then
											flag39 = not Players:GetPlayerFromCharacter(child)

											if flag39 then
												flag40 = not blockDetect

												if blockDetect then
													if tbl2.IsTargetBlocked(child) then
														continue
													end
												elseif not flag40 then
													continue
												end
											else
												continue
											end
										else
											continue
										end
									elseif not flag41 then
										continue
									end
								else
									continue
								end

								local magnitude = (arg.Position - v20.Position).Magnitude

								if magnitude < arg2 then
									arg2 = magnitude
									character = child
								end
							end
						end
					end
				end

				for _, child in ipairs(workspace:GetChildren()) do
					if child:IsA("Model") and child ~= player.Character then
						local humanoid2 = child:FindFirstChildOfClass(humanoid)
						local v19 = fn49(child)
						local flag10
						local flag42
						local flag43
						local flag44

						if humanoid2 then
							flag44 = v19

							if v19 then
								flag10 = humanoid2.Health > 0

								if flag10 then
									flag42 = not Players:GetPlayerFromCharacter(child)

									if flag42 then
										flag43 = not blockDetect

										if blockDetect then
											if tbl2.IsTargetBlocked(child) then
												continue
											end
										elseif not flag43 then
											continue
										end
									else
										continue
									end
								else
									continue
								end
							elseif not flag44 then
								continue
							end
						else
							continue
						end

						local magnitude = (arg.Position - v19.Position).Magnitude

						if magnitude < arg2 then
							arg2 = magnitude
							character = child
						end
					end
				end

				if character then
					return (fn75(character))
				end
				return character
			end

			return nil
		end

		fn51 = function(arg)
			local character = player.Character

			if character then
				local part = fn49(character)

				if part then
					pcall(function()
						part.Velocity = Vector3.new(part.Velocity.X, arg or 50, part.Velocity.Z)
					end)
				end
			end
		end

		fn52 = function()
			pcall(function()
				remote:FireServer({ { Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" } })
			end)

			if ok then
				if result then
					result:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
					task.wait(0.05)
					result:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
					return
				end

				fn36()
				return
			end

			fn36()
		end

		fn53 = function()
			return UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter
		end

		fn54 = function(arg)
			UserInputService.MouseBehavior = arg and Enum.MouseBehavior.LockCenter or Enum.MouseBehavior.Default
		end

		local function fn77(tiltAmount, tiltDur, arg)
			local currentCamera = getCurrentCamera()
			if not currentCamera then
				return
			end
			local lookVector = currentCamera.CFrame.LookVector
			local v19 = math.atan2(lookVector.Z, lookVector.X)
			local v20 = math.asin(math.clamp(lookVector.Y, -1, 1))
			local now2 = tick()
			local connection

			connection = RunService.RenderStepped:Connect(function()
				currentCamera = getCurrentCamera()

				if currentCamera then
					if flag6 then
						if arg and not arg() then
							connection:Disconnect()
							return
						end
						local n11 = tick() - now2
						if tiltDur <= n11 then
							connection:Disconnect()
							return
						end
						local v21 = v19 + tiltAmount * (1 - math.pow(1 - math.clamp(n11 / tiltDur, 0, 1), 3))

						pcall(function()
							local currentCamera2 = currentCamera
							local cframe = CFrame.new
							local position = currentCamera.CFrame.Position
							local position2 = currentCamera.CFrame.Position
							local vector = Vector3.new
							local v24 = v21
							local n12 = math.cos(v21) * math.cos(v20)
							local v22 = math.sin(v20)
							local v23 = math.sin(v21)
							if not v24 then
								LPH_CRASH()
							end

							currentCamera2.CFrame = cframe(position, position2 + vector(n12, v22, v23 * math.cos(v20)))
							return
						end)

						return
					end

					connection:Disconnect()
					return
				end

				connection:Disconnect()
			end)
		end

		local function fn78(arg, camDur, camSpd, arg2)
			if not arg or not arg.Parent then
				return
			end
			local now2 = tick()
			local connection

			connection = RunService.RenderStepped:Connect(function()
				local currentCamera = getCurrentCamera()
				if not currentCamera or not flag6 then
					connection:Disconnect()
					return
				end

				if arg2 and not arg2() then
					connection:Disconnect()
					return
				end

				if arg then
					if arg.Parent then
						if camDur <= tick() - now2 then
							connection:Disconnect()
							return
						end
						local position = currentCamera.CFrame.Position
						local offset = arg.Position + Vector3.new(0, 0.8, 0) - position
						if offset.Magnitude < 0.1 then
							return
						end
						local lookVector = currentCamera.CFrame.LookVector
						local vector = Vector3.new(offset.X, 0, offset.Z)
						local vector2 = Vector3.new(lookVector.X, 0, lookVector.Z)
						if vector.Magnitude < 0.1 then
							return
						end

						if vector2.Magnitude < 0.1 then
							return
						end
						local v19 = math.atan2(vector.Unit.Z, vector.Unit.X)
						local v20 = math.atan2(vector2.Unit.Z, vector2.Unit.X)
						local n11 = v19 - v20
						local v21, v22, fn79

						if n11 > math.pi then
							n11 -= 6.2831853071795862

							if n11 < (-3.141592653589793) then
								n11 += 6.2831853071795862
							end
						elseif n11 < (-3.141592653589793) then
							n11 += 6.2831853071795862
							v21 = v20 + n11 * camSpd
							v22 = math.asin(math.clamp(lookVector.Y, -1, 1))

							fn79 = function()
								currentCamera.CFrame = CFrame.new(
									position,
									position + Vector3.new(
										math.cos(v21) * math.cos(v22),
										math.sin(v22),
										math.sin(v21) * math.cos(v22)
									)
								)
							end

							pcall(fn79)
							return
						end

						v21 = v20 + n11 * camSpd
						v22 = math.asin(math.clamp(lookVector.Y, -1, 1))

						local function fn80()
							currentCamera.CFrame = CFrame.new(
								position,
								position + Vector3.new(
									math.cos(v21) * math.cos(v22),
									math.sin(v22),
									math.sin(v21) * math.cos(v22)
								)
							)
						end

						pcall(fn80)
						return
					end

					connection:Disconnect()
					return
				end

				connection:Disconnect()
			end)
		end

		local function fn79(character, rotDur, rotSpd, arg)
			if not character then
				return
			end

			local humanoid = character:FindFirstChildOfClass("Humanoid")
			local v19 = fn49(character)
			if not humanoid or not v19 then
				return
			end
			local now2 = tick()
			local autoRotate = humanoid.AutoRotate
			humanoid.AutoRotate = false
			local connection

			connection = RunService.RenderStepped:Connect(function()
				if flag6 and (not arg or arg()) then
					if rotDur <= tick() - now2 then
						connection:Disconnect()

						if humanoid and humanoid.Parent then
							pcall(function()
								humanoid.AutoRotate = autoRotate
							end)

							return
						end

						return
					end

					if v19.Parent then
						pcall(function()
							humanoid.AutoRotate = false
						end)

						local v20 = fn50(v19, 120)

						if v20 and v20.Parent then
							pcall(function()
								v19.CFrame = v19.CFrame:Lerp(
									CFrame.lookAt(v19.Position, Vector3.new(v20.Position.X, v19.Position.Y, v20.Position.Z)),
									rotSpd or 0.2
								)
							end)

							return
						end

						return
					end

					connection:Disconnect()
					return
				end

				connection:Disconnect()

				if humanoid and humanoid.Parent then
					pcall(function()
						humanoid.AutoRotate = autoRotate
					end)
				end
			end)
		end

		local function fn80(arg, arg2)
			for i = 1, 3 do
				if arg2 and arg2.Parent then
					local vector = Vector3.new(arg2.Position.X, arg.Position.Y, arg2.Position.Z)
					arg.CFrame = CFrame.lookAt(arg.Position, vector)
					RunService.RenderStepped:Wait()
					continue
				end

				break
			end
		end

		local function fn81(arg)
			local connection

			connection = arg.ChildAdded:Connect(function(child)
				if child:IsA("BodyVelocity") and (child.Name == "moveme" or child.Name == "dodgevelocity" or child.Name == "DashVelocity") then
					task.delay(0.36, function()
						if child and child.Parent then
							child:Destroy()
						end
					end)

					connection:Disconnect()
				end
			end)

			task.delay(0.5, function()
				if connection then
					connection:Disconnect()
				end
			end)
		end

		local function fn82(arg, getActivo)
			if not arg or not arg.Parent then
				return
			end
			local now2 = tick()
			local connection

			connection = RunService.RenderStepped:Connect(function()
				local currentCamera = getCurrentCamera()
				local noCurrentCamera = not currentCamera
				local flag45
				local flag46

				if noCurrentCamera then
					connection:Disconnect()
					return
				else
					flag46 = not flag6

					if flag6 then
						flag45 = getActivo

						if getActivo then
							if not getActivo() then
								connection:Disconnect()
								return
							end
						elseif flag45 then
							connection:Disconnect()
							return
						end
					elseif flag46 then
						connection:Disconnect()
						return
					end
				end

				if arg then
					if arg.Parent then
						if 0.5 <= tick() - now2 then
							connection:Disconnect()
							return
						end
						local position = currentCamera.CFrame.Position
						local unit = (arg.Position + Vector3.new(0, 0.8, 0) - position).Unit
						local lookVector = currentCamera.CFrame.LookVector
						local v19 = math.atan2(unit.Z, unit.X)
						local v20 = math.atan2(lookVector.Z, lookVector.X)
						local n11 = v19 - v20
						local n12, v21, fn83

						if n11 > math.pi then
							n11 -= 6.2831853071795862

							if n11 < (-3.141592653589793) then
								n11 += 6.2831853071795862
							end
						elseif n11 < (-3.141592653589793) then
							n11 += 6.2831853071795862
							n12 = v20 + n11 * 0.18
							v21 = math.asin(math.clamp(lookVector.Y, -1, 1))

							fn83 = function()
								currentCamera.CFrame = CFrame.new(
									position,
									position + Vector3.new(
										math.cos(n12) * math.cos(v21),
										math.sin(v21),
										math.sin(n12) * math.cos(v21)
									)
								)
							end

							pcall(fn83)
							return
						end

						n12 = v20 + n11 * 0.18
						v21 = math.asin(math.clamp(lookVector.Y, -1, 1))

						local function fn84()
							currentCamera.CFrame = CFrame.new(
								position,
								position + Vector3.new(
									math.cos(n12) * math.cos(v21),
									math.sin(v21),
									math.sin(n12) * math.cos(v21)
								)
							)
						end

						pcall(fn84)
						return
					end

					connection:Disconnect()
					return
				end

				connection:Disconnect()
			end)
		end

		fn55 = function(title, arg, Default, arg2)
			local id = getId(title)
			local v19 = fn40(arg, fn41, arg2)
			tbl23[title] = v19

			local function Callback(activo)
				if arg.activo == activo then
					return
				end

				arg.activo = activo
				arg.ocupado = false
				arg.ultimoUso = 0

				if arg.conexionAnim then
					pcall(function()
						arg.conexionAnim:Disconnect()
					end)

					arg.conexionAnim = nil

					if activo and player.Character and flag6 then
						task.spawn(function()
							task.wait(0.15)

							if arg.activo and player.Character then
								v19(player.Character)
							end
						end)
					end
				elseif activo then
					if player.Character and flag6 then
						task.spawn(function()
							task.wait(0.15)

							if arg.activo and player.Character then
								v19(player.Character)
							end
						end)
					end
				end
			end

			local v20 = techs:AddCard({
				Id = id,
				Title = title,
				Toggle = true,
				Default = false,
				Collapsible = true,
				DefaultExpanded = false,
				Callback = Callback,
			})

			local function callback(espera)
				if math.abs(espera - arg.espera) < 0.0001 then
					return
				end
				arg.espera = espera
				arg.esperaBase = espera
			end

			tbl24[title] = v20:AddSlider({
				Id = id .. "-delay",
				Title = "Delay",
				Min = 0,
				Max = 1,
				Step = 0.01,
				Default = Default,
				Suffix = "s",
				Callback = callback,
			})

			if flag7 then
				return v20, id
			end

			local function OnPress()
				if not flag6 then
					return
				end

				local activo = not arg.activo

				pcall(function()
					v20:SetEnabled(activo)
				end)

				if arg.activo == activo then
					return
				end

				arg.activo = activo
				arg.ocupado = false
				arg.ultimoUso = 0

				if arg.conexionAnim then
					pcall(function()
						arg.conexionAnim:Disconnect()
					end)

					arg.conexionAnim = nil

					if activo and player.Character then
						task.spawn(v19, player.Character)
					end
				elseif activo then
					if player.Character then
						task.spawn(v19, player.Character)
					end
				end
			end

			v20:AddKeybind({ Id = id .. "-key", Title = "Keybind", Default = Enum.KeyCode.Unknown, OnPress = OnPress })
			return v20, id
		end

		local Oreo3 = fn39(
			"Oreo",
			0.25,
			60,
			{ enfriamiento = 3, rotDur = 0.5, rotSpd = 0.2, camSpd = 0.15, camDur = 0.6 }
		)

		local Oreo, v19 = fn55("Oreo", Oreo3, 0.25, function()
			if not (Oreo3.activo and fn35()) then
				return
			end

			local now2 = tick()
			if now2 - Oreo3.ultimoUso < Oreo3.enfriamiento then
				return
			end
			Oreo3.ultimoUso = now2

			task.delay(Oreo3.espera, function()
				if not (Oreo3.activo and flag6) then
					return
				end

				fn52()
				fn51(Oreo3.salto)

				task.delay(0.05, function()
					if not (Oreo3.activo and flag6) then
						return
					end

					local character = player.Character

					if character then
						local v19 = fn49(character)

						if v19 then
							local v20 = fn50(v19, 120)

							if v20 then
								fn78(v20, Oreo3.camDur, Oreo3.camSpd, function()
									return Oreo3.activo
								end)
							end
						end
					end
				end)

				task.delay(0.2, function()
					if Oreo3.activo and flag6 then
						local character = player.Character

						if character then
							fn79(character, Oreo3.rotDur, Oreo3.rotSpd, function()
								return Oreo3.activo
							end)
						end
					end
				end)
			end)
		end)

		Oreo:AddSlider({
			Id = v19 .. "-jump",
			Title = "Jump",
			Min = 30,
			Max = 120,
			Step = 1,
			Default = 60,
			Callback = function(salto)
				Oreo3.salto = salto
			end,
		})

		Oreo:AddSlider({
			Id = v19 .. "-rotdur",
			Title = "Rotate Dur",
			Min = 0.1,
			Max = 2,
			Step = 0.05,
			Default = 0.5,
			Suffix = "s",
			Callback = function(rotDur)
				Oreo3.rotDur = rotDur
			end,
		})

		Oreo:AddSlider({
			Id = v19 .. "-rotspd",
			Title = "Rotate Speed",
			Min = 0.05,
			Max = 1,
			Step = 0.05,
			Default = 0.2,
			Callback = function(rotSpd)
				Oreo3.rotSpd = rotSpd
			end,
		})

		Oreo:AddSlider({
			Id = v19 .. "-camspd",
			Title = "Cam Speed",
			Min = 0.05,
			Max = 0.5,
			Step = 0.01,
			Default = 0.15,
			Callback = function(camSpd)
				Oreo3.camSpd = camSpd
			end,
		})

		Oreo:AddSlider({
			Id = v19 .. "-camdur",
			Title = "Cam Duration",
			Min = 0.1,
			Max = 2,
			Step = 0.05,
			Default = 0.6,
			Suffix = "s",
			Callback = function(camDur)
				Oreo3.camDur = camDur
			end,
		})

		local Oreo2 = Oreo
		local addSlider = Oreo.AddSlider
		cooldown = "Cooldown"

		local tbl28 = {
			Id = v19 .. "-cool",
			Title = cooldown,
			Min = 0.5,
			Max = 10,
			Step = 0.5,
			Default = 3,
			Suffix = "s",
		}

		local function Callback(enfriamiento)
			Oreo3.enfriamiento = enfriamiento
		end

		tbl28.Callback = Callback
		addSlider(Oreo2, tbl28)

		local Solitude2 = fn39(
			"Solitude",
			0.3,
			55,
			{ dur = 0.45, enfriamiento = 2, tiltAmount = 0.5, tiltDur = 0.2 }
		)

		local function fn83()
			if not (Solitude2.activo and fn35()) then
				return
			end

			local now2 = tick()
			if now2 - Solitude2.ultimoUso < Solitude2.enfriamiento then
				return
			end
			Solitude2.ultimoUso = now2

			task.spawn(function()
				fn77(Solitude2.tiltAmount, Solitude2.tiltDur, function()
					return Solitude2.activo
				end)
			end)

			task.delay(Solitude2.espera, function()
				if not (Solitude2.activo and flag6) then
					return
				end

				local character = player.Character
				if not character then
					return
				end

				local v20 = fn49(character)

				if v20 then
					local v21 = fn76(v20)
					local v22 = fn53()

					if v22 then
						fn54(false)
						RunService.RenderStepped:Wait()
					end

					local humanoid = character:FindFirstChildOfClass("Humanoid")

					if v21 and humanoid then
						local AutoRotate = humanoid.AutoRotate
						humanoid.AutoRotate = false
						fn80(v20, v21)
						fn81(v20)
						fn51(Solitude2.salto)
						fn52()

						local function getActivo()
							return Solitude2.activo
						end

						fn82(v21, getActivo)

						local function fn84()
							pcall(function()
								if humanoid and humanoid.Parent then
									humanoid.AutoRotate = AutoRotate
								end
							end)

							if v22 then
								fn54(true)
							end
						end

						task.delay(Solitude2.dur + 0.3, fn84)
						return
					end

					fn51(Solitude2.salto)
					fn52()

					if v22 then
						local function fn84()
							fn54(true)
						end

						task.delay(0.5, fn84)
					end
				end
			end)
		end

		local Solitude, v20 = fn55("Solitude", Solitude2, 0.3, fn83)

		Solitude:AddSlider({
			Id = v20 .. "-jump",
			Title = "Jump",
			Min = 10,
			Max = 120,
			Step = 1,
			Default = 55,
			Callback = function(salto)
				Solitude2.salto = salto
			end,
		})

		Solitude:AddSlider({
			Id = v20 .. "-dur",
			Title = "Duration",
			Min = 0.1,
			Max = 2,
			Step = 0.05,
			Default = 0.45,
			Suffix = "s",
			Callback = function(dur)
				Solitude2.dur = dur
			end,
		})

		Solitude:AddSlider({
			Id = v20 .. "-tiltamt",
			Title = "Tilt Amount",
			Min = 0,
			Max = 2,
			Step = 0.05,
			Default = 0.5,
			Callback = function(tiltAmount)
				Solitude2.tiltAmount = tiltAmount
			end,
		})

		Solitude:AddSlider({
			Id = v20 .. "-tiltdur",
			Title = "Tilt Duration",
			Min = 0.05,
			Max = 1,
			Step = 0.01,
			Default = 0.2,
			Suffix = "s",
			Callback = function(tiltDur)
				Solitude2.tiltDur = tiltDur
			end,
		})

		Solitude:AddSlider({
			Id = v20 .. "-cool",
			Title = cooldown,
			Min = 0.5,
			Max = 5,
			Step = 0.5,
			Default = 2,
			Suffix = "s",
			Callback = function(enfriamiento)
				Solitude2.enfriamiento = enfriamiento
			end,
		})
	end

	do
		local kittyV2 = fn39(
			"Kitty V2",
			0.28,
			58,
			{ jump2 = 30, lockDur = 0.55, spinSide = 1 }
		)

		local function fn56(character2, arg)
			for i = 1, 4 do
				if character2 and character2.Parent and arg and arg.Parent then
					character2.CFrame = CFrame.lookAt(
						character2.Position,
						Vector3.new(arg.Position.X, character2.Position.Y, arg.Position.Z)
					)

					RunService.RenderStepped:Wait()
					continue
				end

				break
			end
		end

		local function fn57(unit, arg)
			local v19 = math.rad(arg)
			local v20 = math.cos(v19)
			local v21 = math.sin(v19)
			return Vector3.new(unit.X * v20 - unit.Z * v21, 0, unit.X * v21 + unit.Z * v20).Unit
		end

		local function fn58(character2, arg)
			if not character2 or not arg then
				return
			end

			local vector = Vector3.new(
				arg.Position.X - character2.Position.X,
				0,
				arg.Position.Z - character2.Position.Z
			)

			if vector.Magnitude < 0.1 then
				return
			end
			local v19 = fn57(vector.Unit, 90 * kittyV2.spinSide)
			kittyV2.spinSide = -kittyV2.spinSide
			local lookVector = character2.CFrame.LookVector
			local vector2 = Vector3.new(lookVector.X, 0, lookVector.Z)

			if vector2.Magnitude < 0.01 then
				vector2 = Vector3.new(0, 0, -1)
			end

			local unit = vector2.Unit
			local v20 = math.atan2(unit.Z, unit.X)
			local n10 = math.atan2(v19.Z, v19.X) - v20
			local n11, now2, connection, onRenderStepped
			local onRenderStepped2

			if n10 > math.pi then
				n10 -= 6.2831853071795862

				if n10 < (-3.141592653589793) then
					n11 = n10 + 6.2831853071795862
				else
					n11 = n10
				end
			elseif n10 < (-3.141592653589793) then
				n11 = n10 + 6.2831853071795862
				now2 = tick()
				connection = nil

				onRenderStepped = function()
					if character2 then
						if character2.Parent then
							local n12 = math.clamp((tick() - now2) / 0.12, 0, 1)
							local v21 = v20 + n11 * n12 * n12 * (3 - 2 * n12)

							character2.CFrame = CFrame.new(
								character2.Position,
								character2.Position + Vector3.new(math.cos(v21), 0, math.sin(v21))
							)

							if n12 >= 1 then
								connection:Disconnect()
								return
							end
							return
						end

						connection:Disconnect()
						return
					end

					connection:Disconnect()
				end

				connection = RunService.RenderStepped:Connect(onRenderStepped)
				task.wait(0.12)
				return
			else
				n11 = n10
				now2 = tick()
				connection = nil

				onRenderStepped2 = function()
					if character2 then
						if character2.Parent then
							local n12 = math.clamp((tick() - now2) / 0.12, 0, 1)
							local v21 = v20 + n11 * n12 * n12 * (3 - 2 * n12)

							character2.CFrame = CFrame.new(
								character2.Position,
								character2.Position + Vector3.new(math.cos(v21), 0, math.sin(v21))
							)

							if n12 >= 1 then
								connection:Disconnect()
								return
							end
							return
						end

						connection:Disconnect()
						return
					end

					connection:Disconnect()
				end

				connection = RunService.RenderStepped:Connect(onRenderStepped2)
				task.wait(0.12)
				return
			end

			now2 = tick()
			connection = nil

			local function onRenderStepped3()
				if character2 then
					if character2.Parent then
						local n12 = math.clamp((tick() - now2) / 0.12, 0, 1)
						local v21 = v20 + n11 * n12 * n12 * (3 - 2 * n12)

						character2.CFrame = CFrame.new(
							character2.Position,
							character2.Position + Vector3.new(math.cos(v21), 0, math.sin(v21))
						)

						if n12 >= 1 then
							connection:Disconnect()
							return
						end
						return
					end

					connection:Disconnect()
					return
				end

				connection:Disconnect()
			end

			connection = RunService.RenderStepped:Connect(onRenderStepped3)
			task.wait(0.12)
		end

		local function fn59(character2, arg, lockDur)
			if not character2 or not arg then
				return
			end
			local now2 = tick()
			local connection

			connection = RunService.RenderStepped:Connect(function()
				if character2 then
					if character2.Parent then
						if arg then
							if arg.Parent then
								if lockDur <= tick() - now2 then
									connection:Disconnect()
									return
								end

								character2.CFrame = CFrame.lookAt(
									character2.Position,
									Vector3.new(arg.Position.X, character2.Position.Y, arg.Position.Z)
								)

								return
							end

							connection:Disconnect()
							return
						end

						connection:Disconnect()
						return
					end

					connection:Disconnect()
					return
				end

				connection:Disconnect()
			end)
		end

		local function fn60(character2, arg)
			local character = player.Character

			if character then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if not humanoid then
					kittyV2.ocupado = false
					return
				end
				local v19 = fn53()

				if v19 then
					fn54(false)
					task.wait(0.04)
				end

				local AutoRotate = humanoid.AutoRotate
				humanoid.AutoRotate = false
				fn56(character2, arg)
				fn58(character2, arg)
				fn51(kittyV2.salto)
				fn52()

				task.delay(0.14, function()
					if character2 and character2.Parent and arg and arg.Parent then
						fn59(character2, arg, kittyV2.lockDur)
					end
				end)

				task.delay(0.13, function()
					fn51(kittyV2.jump2)
				end)

				task.delay(0.75, function()
					pcall(function()
						if humanoid and humanoid.Parent then
							humanoid.AutoRotate = AutoRotate
						end
					end)

					if v19 then
						fn54(true)
					end
				end)

				task.delay(1, function()
					kittyV2.ocupado = false
				end)

				return
			end

			kittyV2.ocupado = false
		end

		local kittyV22, v19 = fn55("Kitty V2", kittyV2, 0.28, function()
			if not kittyV2.activo then
				return
			end

			if kittyV2.ocupado then
				return
			end

			if not fn35() then
				return
			end

			local character = player.Character
			if not character then
				return
			end

			local v19 = fn49(character)

			if v19 then
				local v20 = fn50(v19, 100)

				if v20 then
					kittyV2.ocupado = true

					task.delay(kittyV2.espera, function()
						if kittyV2.activo then
							if flag6 then
								local character2 = fn49(player.Character)

								if character2 then
									if character2.Parent then
										if v20.Parent then
											fn60(character2, v20)
											return
										end
										kittyV2.ocupado = false
										return
									end

									kittyV2.ocupado = false
									return
								end

								kittyV2.ocupado = false
								return
							end

							kittyV2.ocupado = false
							return
						end

						kittyV2.ocupado = false
					end)
				end
			end
		end)

		kittyV22:AddSlider({
			Id = v19 .. "-jump",
			Title = "Jump",
			Min = 30,
			Max = 120,
			Step = 1,
			Default = 58,
			Callback = function(salto)
				kittyV2.salto = salto
			end,
		})

		kittyV22:AddSlider({
			Id = v19 .. "-jump2",
			Title = "Jump2",
			Min = 10,
			Max = 80,
			Step = 1,
			Default = 30,
			Callback = function(jump2)
				kittyV2.jump2 = jump2
			end,
		})

		kittyV22:AddSlider({
			Id = v19 .. "-lockdur",
			Title = "Lock Dur",
			Min = 0.1,
			Max = 2,
			Step = 0.05,
			Default = 0.55,
			Suffix = "s",
			Callback = function(lockDur)
				kittyV2.lockDur = lockDur
			end,
		})
	end

	local tbl28 = {
		Enabled = false,
		LoopDashDelay = 0.3,
		LoopDashJump = 55,
		LoopDashAccuracy = 15,
		LoopDashCancelDelay = 0.54,
		LoopDashMode = "BodyGyro",
		CancelEnabled = true,
		NoClipEnabled = true,
		DashRange = 8,
		DashDuration = 1.9,
		JumpMode = "Normal",
		JumpDelay = 0.25,
		CooldownEnabled = true,
		CamDuration = 3,
		CamSmooth = 0.2,
		TriggerOnUppercut = true,
		TriggerOnLethal = false,
		LethalDelay = 1.7,
		LethalJump = 55,
		LethalCooldown = 3,
		LethalAbortIfStopped = false,
		JumpFirst = true,
		JumpDashDelay = 0.2,
		NoDashCooldown = false,
	}

	local tbl29 = { IsNoclipping = false, IsExecuting = false, activeCamLock = nil, IsCooldown = false, LastUse = 0 }

	do
		local tbl30 = {}
		local connection
		local tbl31 = { ["10503381238"] = true, ["13379003796"] = true }
		local str = "12296113986"

		local function fn56(arg)
			pcall(function()
				if arg then
					workspace:SetAttribute("NoDashCooldown", true)
					workspace:SetAttribute("EffectAffects", 1)
					return
				end

				workspace:SetAttribute("NoDashCooldown", false)
				workspace:SetAttribute("EffectAffects", nil)
			end)
		end

		local function getCharacter(instance)
			if instance then
				local humanoidRootPart = instance:FindFirstChild("HumanoidRootPart")

				if not humanoidRootPart then
					humanoidRootPart = instance:FindFirstChild("UpperTorso")

					if not humanoidRootPart then
						humanoidRootPart = instance:FindFirstChild("LowerTorso")
						if not humanoidRootPart then
							return (instance:FindFirstChild("Torso"))
						end
					end
				end

				return humanoidRootPart
			end

			return nil
		end

		local function fn57()
			local character = player.Character

			if character then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					return humanoid.Health > 0
				end
				return humanoid
			end

			return false
		end

		local function fn58(character)
			local lookVector = character.CFrame.LookVector
			return math.atan2(-lookVector.X, -lookVector.Z)
		end

		local tbl32

		tbl32 = {
			Finish = function()
			end,
			Start = function(arg, arg2, arg3)
				pcall(function()
					RunService:UnbindFromRenderStep("Solitude_DashPathCam")
				end)

				local currentCamera = workspace.CurrentCamera

				if currentCamera then
					currentCamera.CameraType = Enum.CameraType.Custom
				end

				local character = getCharacter(player.Character)
				if not character then
					return nil
				end
				local now2 = os.clock()
				local v20 = fn58(character)
				local n10 = 0
				local flag10 = false

				local function fn59()
					n10 = 0

					pcall(function()
						RunService:UnbindFromRenderStep("Solitude_DashPathCam")
					end)
				end

				function tbl32.Finish()
					flag10 = true
					fn59()
				end

				RunService:BindToRenderStep("Solitude_DashPathCam", Enum.RenderPriority.Camera.Value + 1, function(arg4)
					local currentCamera2 = workspace.CurrentCamera
					if flag10 or not tbl29.IsExecuting then
						fn59()
						return
					end

					if currentCamera2 then
						if flag6 then
							if tbl28.Enabled then
								if character.Parent then
									if fn57() then
										local n11 = os.clock() - now2
										local v21 = arg2

										if arg2 then
											if v21 <= n11 then
												fn59()
												return
											end
										elseif n11 >= 3 then
											fn59()
											return
										end

										local v19 = fn58(character)

										n10 = math.clamp(
											n10 + (v19 - v20 + math.pi) % 6.2831853071795862 - math.pi,
											-3.141592653589793,
											math.pi
										)

										v20 = v19

										if n10 ~= 0 then
											local n12 = n10 * (1 - math.exp(-(120 * 0.05 ^ (arg3 or 0.2)) * arg4))
											n10 -= n12

											if math.abs(n10) < 0.001 then
												n12 += n10
												n10 = 0
											end

											local position = character.Position

											currentCamera2.CFrame = CFrame.new(position) * CFrame.Angles(
												0,
												n12,
												0
											) * CFrame.new(-position) * currentCamera2.CFrame

											return
										end

										return
									end

									fn59()
									return
								end

								fn59()
								return
							end

							fn59()
							return
						end

						fn59()
						return
					end

					fn59()
				end)

				return { Disconnect = function()
					flag10 = true
					fn59()
				end }
			end,
			Stop = function(connection2)
				if connection2 then
					connection2:Disconnect()
					return true
				end
				return false
			end,
			Restore = function()
				pcall(function()
					RunService:UnbindFromRenderStep("Solitude_DashPathCam")
				end)

				local currentCamera = workspace.CurrentCamera
				if not currentCamera then
					return
				end

				currentCamera.CameraType = Enum.CameraType.Custom
				local character = player.Character

				if character then
					local humanoid = character:FindFirstChildOfClass("Humanoid")

					if humanoid then
						currentCamera.CameraSubject = humanoid
					end
				end
			end,
		}

		local function fn59()
			local character = player.Character

			if character then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
				if humanoid and humanoidRootPart then
					return character, humanoid, humanoidRootPart
				end
			end

			return nil
		end

		local function fn60()
			local character = player.Character

			if character then
				local communicate = character:FindFirstChild("Communicate")

				if communicate then
					local tbl33 = { { Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" } }

					pcall(function()
						communicate:FireServer(unpack(tbl33))
					end)
				end
			end
		end

		local function getAnimationId(animationId)
			local str2 = tostring(animationId)
			return str2:match("%d+")
		end

		local function fn61()
			tbl29.IsNoclipping = false
			local v19
			v19, v19 = fn59()

			if v19 then
				v19.AutoRotate = true
			end
		end


		local function fn62()
			tbl29.IsExecuting = false
			fn61()
			local v19, v20, instance = fn59()

			if instance then
				for _, child in pairs(instance:GetChildren()) do
					if child:IsA("BodyVelocity") or child:IsA("LinearVelocity") or child:IsA("BodyAngularVelocity") or child:IsA("AlignOrientation") or child:IsA("Attachment") and child.Name == "LoopDashAtt" then
						child:Destroy()
					end
				end

				instance.AssemblyLinearVelocity = Vector3.zero
				instance.AssemblyAngularVelocity = Vector3.zero
			end

			tbl32.Finish()
		end

		local function getTorso2(dashRange)
			local v19, v20, v21 = fn59()

			if v19 then
				if v21 then
					dashRange = dashRange or tbl28.DashRange
					local overlapParams = OverlapParams.new()
					overlapParams.FilterType = Enum.RaycastFilterType.Exclude
					overlapParams.FilterDescendantsInstances = { v19 }

					local partBoundsInRadius = workspace:GetPartBoundsInRadius(
						v21.Position,
						dashRange,
						overlapParams
					)

					local blockDetect = tbl2.Combat.BlockDetect
					local torso2

					for _, partBoundsInRadiu in pairs(partBoundsInRadius) do
						local model = partBoundsInRadiu:FindFirstAncestorOfClass("Model")
						local flag10
						local flag47
						local flag48
						local flag49

						if model then
							local humanoid = model:FindFirstChildOfClass("Humanoid")
							flag49 = humanoid

							if humanoid then
								flag10 = humanoid.Health > 0

								if flag10 then
									flag47 = model ~= v19

									if flag47 then
										flag48 = not blockDetect

										if blockDetect then
											if tbl2.IsTargetBlocked(model) then
												continue
											end
										elseif not flag48 then
											continue
										end
									else
										continue
									end
								else
									continue
								end
							elseif not flag49 then
								continue
							end
						else
							continue
						end

						local torso = model:FindFirstChild("Torso")

						if not torso then
							torso = model:FindFirstChild("UpperTorso")

							if not torso then
								torso = model:FindFirstChild("HumanoidRootPart")
								if not torso then
									continue
								end
							end
						end

						local magnitude = (v21.Position - torso.Position).Magnitude

						if magnitude < dashRange then
							dashRange = magnitude
							torso2 = torso
						end
					end

					return torso2
				end

				return nil
			end

			return nil
		end

		local function fn63(model, camDuration, camSmooth)
			if tbl29.activeCamLock then
				tbl32.Stop(tbl29.activeCamLock)
				tbl29.activeCamLock = nil
			end

			if tbl2.IsConsoleLocked() then
				return
			end

			if not (model and model.Parent and tbl29.IsExecuting) then
				return
			end

			local v19 = tbl29
			local start = tbl32.Start

			if camDuration then
				camSmooth = camSmooth or tbl28.CamSmooth
			else
				camDuration = tbl28.CamDuration

				if not camSmooth then
					camSmooth = tbl28.CamSmooth
					v19.activeCamLock = start(model, camDuration, camSmooth)
					return
				end
			end

			v19.activeCamLock = start(model, camDuration, camSmooth)
		end

		local function fn64(torso)
			local v19, v20, instance = fn59()
			if not instance or not v20 then
				fn62()
				return
			end

			if not torso then
				fn62()
				return
			end

			if torso.Parent then
				local now2 = os.clock()
				local flag10 = false
				local offset = torso.Position - instance.Position
				local unit

				if offset.Magnitude > 0.0001 then
					unit = offset.Unit or instance.CFrame.LookVector
				else
					unit = instance.CFrame.LookVector
				end

				local vector = Vector3.new(-unit.Z, 0, unit.X)
				v20.AutoRotate = false
				local instance3, instance4, instance5

				if tbl28.LoopDashMode ~= "BodyGyro" then

					if tbl28.LoopDashMode ~= "AlignOrientation" then
						instance3 = nil
						instance4 = nil
						instance5 = nil
					else
						local loopDashAO = instance:FindFirstChild("LoopDashAO") or Instance.new("AlignOrientation")
						loopDashAO.Name = "LoopDashAO"
						loopDashAO.Mode = Enum.OrientationAlignmentMode.OneAttachment
						loopDashAO.MaxTorque = 1000000
						loopDashAO["Responsi\xAE\xBD\xB6\xBDss"] = 100

						local loopDashAtt = instance:FindFirstChild("LoopDashAtt") or Instance.new(
							"Attachment",
							instance
						)

						loopDashAtt.Name = "LoopDashAtt"
						loopDashAO.Attachment0 = loopDashAtt
						loopDashAO.Parent = instance
						instance3 = nil
						instance4 = loopDashAO
						instance5 = loopDashAtt
					end
				else
					local loopDashBAV = instance:FindFirstChild("LoopDashBAV") or Instance.new("BodyAngularVelocity")
					loopDashBAV.Name = "LoopDashBAV"
					loopDashBAV.MaxTorque = Vector3.new(0, 1000000, 0)
					loopDashBAV.P = 15000
					loopDashBAV.AngularVelocity = Vector3.zero
					loopDashBAV.Parent = instance
					instance3 = loopDashBAV
					instance4 = nil
					instance5 = nil
				end

				local connection2

				local function onHeartbeat()
					if torso and torso.Parent and instance and instance.Parent then
						v20.AutoRotate = false
						local n10 = os.clock() - now2
						local position = torso.Position
						local position2 = instance.Position

						if tbl28.LoopDashMode ~= "BodyGyro" then
							if tbl28.LoopDashMode ~= "AlignOrientation" then
								if tbl28.LoopDashAccuracy <= n10 and not flag10 then
									instance.CFrame = instance.CFrame * CFrame.Angles(0, math.pi, 0)
									flag10 = true
								end
							else
								local v21 = n10 / 0.45 * math.pi / tbl28.DashDuration / 1
								local v22 = tbl28.LoopDashAccuracy * (1 - math.clamp(n10 / tbl28.DashDuration * 0.3, 0, 1))
								local unit2 = unit
								local v23 = position + (vector * math.cos(v21) + unit2 * math.sin(v21)) * v22

								if instance4 and instance4.Parent then
									instance4.CFrame = CFrame.lookAt(position2, Vector3.new(v23.X, position2.Y, v23.Z))
								end
							end
						else
							local v21 = n10 / 0.45 * math.pi / tbl28.DashDuration / 1
							local v22 = tbl28.LoopDashAccuracy * (1 - math.clamp(n10 / tbl28.DashDuration * 0.3, 0, 1))
							local unit2 = unit
							local v23 = position + (vector * math.cos(v21) + unit2 * math.sin(v21)) * v22
							local cframe = CFrame.lookAt(position2, Vector3.new(v23.X, position2.Y, v23.Z))
							local v24, v25 = (instance.CFrame:Inverse() * cframe):ToEulerAnglesXYZ()

							if instance3 and instance3.Parent then
								instance3.AngularVelocity = Vector3.new(0, v25 * 30, 0)
							end
						end

						local magnitude = (Vector2.new(position2.X, position2.Z) - Vector2.new(position.X, position.Z)).Magnitude

						if tbl28.CancelEnabled and tbl28.LoopDashCancelDelay < n10 and magnitude < 2.2 or tbl28.DashDuration < n10 or not tbl28.Enabled or not flag6 then
							if instance3 then
								instance3:Destroy()
							end

							if instance4 then
								instance4:Destroy()
							end

							if instance5 then
								instance5:Destroy()
							end

							fn62()
							connection2:Disconnect()
							return
						end

						return
					end

					if instance3 then
						instance3:Destroy()
					end

					if instance4 then
						instance4:Destroy()
					end

					if instance5 then
						instance5:Destroy()
					end

					fn62()

					if connection2 then
						connection2:Disconnect()
					end
				end

				connection2 = RunService.Heartbeat:Connect(onHeartbeat)
				return
			end

			fn62()
		end

		local function fn65(torso, arg)
			local v19, v20, v21 = fn59()
			local flag10 = not v21
			local flag50
			local flag51

			if v21 then
				flag51 = not v20

				if v20 then
					flag50 = not torso

					if torso then
						if not torso.Parent then
							fn62()
							return false
						end
					elseif flag50 then
						fn62()
						return false
					end
				elseif flag51 then
					fn62()
					return false
				end
			elseif flag10 then
				fn62()
				return false
			end

			if fn57() then
				local model = torso:FindFirstAncestorOfClass("Model")
				local n10 = math.max(0.02, tbl28.JumpDashDelay or 0.2)
				local v22, v23

				if tbl28.JumpFirst then
					tbl2.TriggerRealJumpFirst(v21, v20, arg)
					task.wait(n10)
					local v24
					v24, v22, v23 = fn59()
					if not (torso.Parent and v23) then
						fn62()
						return false
					end

					if not v23.Parent then
						fn62()
						return false
					end

					if not fn57() then
						fn62()
						return false
					end
				else
					v21.AssemblyLinearVelocity = Vector3.new(
						v21.AssemblyLinearVelocity.X,
						arg,
						v21.AssemblyLinearVelocity.Z
					)

					task.wait(0.03)
					local v24
					v24, v22, v23 = fn59()
					if not (torso.Parent and v23 and v23.Parent) then
						fn62()
						return false
					end

					if not fn57() then
						fn62()
						return false
					end
				end

				tbl29.IsNoclipping = true

				if v22 then
					v22.AutoRotate = false
				end

				v23.CFrame = CFrame.lookAt(
					v23.Position,
					Vector3.new(torso.Position.X, v23.Position.Y, torso.Position.Z)
				)

				fn60()
				fn64(torso)

				local function fn66()
					if tbl28.Enabled and tbl29.IsExecuting and model and model.Parent then
						fn63(model, tbl28.CamDuration, tbl28.CamSmooth)
					end
				end

				task.defer(fn66)
				return true
			end

			fn62()
			return false
		end

		local function fn66()
			if tbl29.IsExecuting then
				return
			end

			if not (tbl28.Enabled and flag6) then
				return
			end

			if tbl28.CooldownEnabled and tbl29.IsCooldown then
				return
			end
			local v19, v20, v21 = fn59()
			if not v21 or not fn57() then
				return
			end
			local torso = getTorso2()
			if not torso then
				fn61()
				return
			end
			tbl29.IsExecuting = true

			if tbl28.CooldownEnabled then
				tbl29.IsCooldown = true

				task.delay(tbl28.DashDuration + 0.5, function()
					if tbl29.IsCooldown then
						tbl29.IsCooldown = false
					end
				end)
			end

			local connection2

			connection2 = RunService.Heartbeat:Connect(function()
				if tbl29.IsExecuting and torso and torso.Parent and v21 and v21.Parent then
					local v22
					v22, v22 = fn59()

					if v22 then
						v22.AutoRotate = false
					end

					v21.CFrame = CFrame.lookAt(
						v21.Position,
						Vector3.new(torso.Position.X, v21.Position.Y, torso.Position.Z)
					)

					return
				end

				if connection2 then
					connection2:Disconnect()
				end
			end)

			task.spawn(function()
				if tbl28.JumpFirst or tbl28.JumpMode == "Normal" then
					local n10 = math.max(0, tbl28.LoopDashDelay - 0.03)
					task.wait(n10)

					if not (torso.Parent and v21.Parent and fn57() and tbl28.Enabled and flag6) then
						if connection2 then
							connection2:Disconnect()
						end

						fn62()
						return
					end

					if connection2 then
						connection2:Disconnect()
					end

					if not fn65(torso, tbl28.LoopDashJump) then
						return
					end
				else
					local function fn67()
						task.wait(tbl28.JumpDelay)

						if tbl28.Enabled and v21.Parent then
							v21.AssemblyLinearVelocity = Vector3.new(
								v21.AssemblyLinearVelocity.X,
								tbl28.LoopDashJump,
								v21.AssemblyLinearVelocity.Z
							)
						end
					end

					task.spawn(fn67)
					task.wait(tbl28.LoopDashDelay)

					if not (torso.Parent and v21.Parent and fn57() and tbl28.Enabled and flag6) then
						if connection2 then
							connection2:Disconnect()
						end

						fn62()
						return
					end

					if connection2 then
						connection2:Disconnect()
					end

					tbl29.IsNoclipping = true
					local model = torso:FindFirstAncestorOfClass("Model")
					fn60()
					fn64(torso)

					local function fn68()
						if tbl28.Enabled and tbl29.IsExecuting and model and model.Parent then
							fn63(model, tbl28.CamDuration, tbl28.CamSmooth)
						end
					end

					task.defer(fn68)
				end

				local function fn67()
					tbl29.IsExecuting = false
				end

				task.delay(tbl28.DashDuration + 1, fn67)
			end)
		end

		local function fn67(arg)
			if tbl29.IsExecuting then
				return
			end

			if not (tbl28.Enabled and flag6) then
				return
			end

			if tbl28.CooldownEnabled and tbl29.IsCooldown then
				return
			end

			if not tbl2.LethalConfirmed(arg) then
				return
			end

			local v19, v20, v24 = fn59()
			if not v24 or not fn57() then
				return
			end
			local lethalDelay = tbl28.LethalDelay or 1.7
			local lethalJump = tbl28.LethalJump or 55
			local n10

			if tbl28.JumpFirst then
				n10 = math.max(0.02, tbl28.JumpDashDelay or 0.2)
			else
				n10 = 0
			end

			local lethalDelay2

			if tbl28.JumpFirst then
				if n10 + 0.45 < lethalDelay then
					lethalDelay2 = lethalDelay - n10 or lethalDelay
				else
					lethalDelay2 = lethalDelay
				end
			else
				lethalDelay2 = lethalDelay
			end

			tbl29.IsExecuting = true

			if tbl28.CooldownEnabled then
				tbl29.IsCooldown = true
				local delay = task.delay
				local lethalCooldown = tbl28.LethalCooldown or 3

				local function fn68()
					tbl29.IsCooldown = false
				end

				delay(lethalCooldown, fn68)
			end

			local function fn68()
				local now2 = os.clock()

				while os.clock() - now2 < lethalDelay2 do
					task.wait()

					if tbl28.Enabled then
						if flag6 then
							if fn57() then
								if tbl28.LethalAbortIfStopped and arg and not arg.IsPlaying then
									tbl29.IsExecuting = false
									return
								end
								continue
							end

							tbl29.IsExecuting = false
							return
						end

						tbl29.IsExecuting = false
						return
					end

					tbl29.IsExecuting = false
					return
				end

				local v21, v22, v23 = fn59()
				v24 = v23
				local torso = getTorso2(math.max(tbl28.DashRange, 22))

				if v24 then
					if torso then
						if torso.Parent then
							if fn57() then
								if fn65(torso, lethalJump) then
									local function fn69()
										tbl29.IsExecuting = false
									end

									task.delay(tbl28.DashDuration + 1, fn69)
									return
								end

								return
							end

							tbl29.IsExecuting = false
							return
						end

						tbl29.IsExecuting = false
						return
					end

					tbl29.IsExecuting = false
					return
				end

				tbl29.IsExecuting = false
			end

			task.spawn(fn68)
		end

		local v20
		local n10 = 0

		local function onAnimationPlayed(arg)
			if not (tbl28.Enabled and flag6 and arg) then
				return
			end

			local animation = arg.Animation
			if not animation then
				return
			end

			local animationId = getAnimationId(animation.AnimationId)
			local str2 = ((animation.Name or "") .. " " .. (arg.Name or "")):lower()
			local now2 = os.clock()
			local str3 = (animationId or "") .. "|" .. str2
			if str3 == v20 and now2 - n10 < 0.12 then
				return
			end

			v20 = str3
			n10 = now2
			if tbl28.TriggerOnUppercut and animationId and tbl31[animationId] then
				fn66()
				return
			end
			local flag10 = animationId == str

			if not flag10 then
				local looped = arg.Looped
				flag10 = not looped

				if not looped then
					flag10 = str2:find("lethal", 1, true) or str2:find("whirlwind", 1, true)
				end
			end

			if tbl28.TriggerOnLethal and flag10 then
				fn67(arg)
			end
		end

		local function fn68()
			if tbl30.anim then
				tbl30.anim:Disconnect()
			end

			if tbl30.animatorAnim then
				tbl30.animatorAnim:Disconnect()
			end

			local humanoid = (player.Character or player.CharacterAdded:Wait()):WaitForChild("Humanoid")
			tbl30.anim = humanoid.AnimationPlayed:Connect(onAnimationPlayed)
			local animator = humanoid:FindFirstChildOfClass("Animator")

			if animator then
				tbl30.animatorAnim = animator.AnimationPlayed:Connect(onAnimationPlayed)
			end

			if connection then
				connection:Disconnect()
			end

			local function onStepped()
				if not (tbl28.NoClipEnabled and tbl29.IsNoclipping) then
					return
				end

				local character = player.Character

				if character then
					for _, child in pairs(character:GetChildren()) do
						if child:IsA("BasePart") then
							child.CanCollide = false
						end
					end
				end
			end

			connection = RunService.Stepped:Connect(onStepped)
		end

		local function fn69()
			if tbl30.anim then
				tbl30.anim:Disconnect()
				tbl30.anim = nil
			end

			if tbl30.animatorAnim then
				tbl30.animatorAnim:Disconnect()
				tbl30.animatorAnim = nil
			end

			if connection then
				connection:Disconnect()
				connection = nil
			end

			if tbl29.activeCamLock then
				tbl32.Stop(tbl29.activeCamLock)
				tbl29.activeCamLock = nil
			end

			tbl32.Restore()
			fn62()
			tbl29.IsExecuting = false
			tbl29.IsNoclipping = false
			local v19
			v19, v19 = fn59()

			if v19 then
				v19.AutoRotate = true
			end

			fn56(false)
		end

		fn32(player.CharacterAdded, function()
			if tbl28.Enabled and flag6 then
				task.wait(0.5)

				if tbl28.Enabled and flag6 then
					fn68()
					tbl32.Restore()
					fn56(tbl28.NoDashCooldown)
				end
			end
		end)

		tbl8[#tbl8 + 1] = function()
			tbl28.Enabled = false
			fn69()
		end

		local loopdash = fn42("LOOPDASH")

		local loopdashCard = loopdash:AddCard({
			Id = "loopdash-solitude",
			Title = "Loopdash",
			Desc = "Loopdash with Legit Cam",
			Toggle = true,
			Default = false,
			Collapsible = true,
			DefaultExpanded = true,
			Callback = function(enabled)
				tbl28.Enabled = enabled

				if enabled then
					if DP.on and DP.setOn then
						DP.on = false
						DP.setOn(false)

						if tbl2.SaveDrawPath then
							tbl2.SaveDrawPath()
						end
					end

					task.spawn(fn68)
					fn56(tbl28.NoDashCooldown)
					return
				end

				fn69()
			end,
		})

		loopdashCard:AddToggle({
			Id = "ld-uppercut",
			Title = "Uppercut Trigger",
			Desc = "Triggers Loopdash when uppercut plays",
			Default = tbl28.TriggerOnUppercut,
			Callback = function(TriggerOnUppercut)
				tbl28.TriggerOnUppercut = TriggerOnUppercut
			end,
		})

		loopdashCard:AddToggle({
			Id = "ld-jumpfirst",
			Title = "Real Jump First",
			Desc = "Jumps cleanly first, waits Jump-Dash Delay, then dashes (PC & Mobile)",
			Default = tbl28.JumpFirst,
			Callback = function(JumpFirst)
				tbl28.JumpFirst = JumpFirst
			end,
		})

		loopdashCard:AddSlider({
			Id = "ld-jumpdashdelay",
			Title = "Jump-Dash Delay",
			Desc = "Seconds after jumping before Loopdash dashes",
			Min = 0.02,
			Max = 1.5,
			Step = 0.01,
			Default = tbl28.JumpDashDelay,
			Suffix = "s",
			fmt = function(arg)
				return string.format("%.2f s", arg)
			end,
			Callback = function(JumpDashDelay)
				tbl28.JumpDashDelay = JumpDashDelay
			end,
		})

		loopdashCard:AddToggle({
			Id = "ld-cooldown",
			Title = cooldown,
			Desc = "Keeps Loopdash cooldown active",
			Default = tbl28.CooldownEnabled,
			Callback = function(cooldownEnabled)
				tbl28.CooldownEnabled = cooldownEnabled
				if cooldownEnabled then
					return
				end
				tbl29.IsCooldown = false
			end,
		})

		loopdashCard:AddDropdown({
			Id = "ld-mode",
			Title = "Rotation Mode",
			Desc = "Loopdash turn method: BodyGyro, AlignOrientation, or Flip",
			Options = { "BodyGyro", "AlignOrientation", "Flip" },
			Default = tbl28.LoopDashMode,
			Callback = function(LoopDashMode)
				tbl28.LoopDashMode = LoopDashMode
			end,
		})

		loopdashCard:AddDropdown({
			Id = "ld-jumpmode",
			Title = "Jump Mode",
			Desc = "Normal uses Delay jump timing; Custom uses Jump Delay",
			Options = { "Normal", "Custom" },
			Default = tbl28.JumpMode,
			Callback = function(JumpMode)
				tbl28.JumpMode = JumpMode
			end,
		})

		loopdashCard:AddSlider({
			Id = "ld-delay",
			Title = "Delay",
			Desc = "Delay before Loopdash executes after uppercut",
			Min = 0.05,
			Max = 2,
			Step = 0.01,
			Default = tbl28.LoopDashDelay,
			Suffix = "s",
			fmt = function(arg)
				return string.format("%.2f s", arg)
			end,
			Callback = function(LoopDashDelay)
				tbl28.LoopDashDelay = LoopDashDelay
			end,
		})

		loopdashCard:AddSlider({
			Id = "ld-jump",
			Title = "Jump Power",
			Desc = "Upward jump velocity applied at dash start",
			Min = 20,
			Max = 100,
			Step = 1,
			Default = tbl28.LoopDashJump,
			Callback = function(LoopDashJump)
				tbl28.LoopDashJump = LoopDashJump
			end,
		})

		loopdashCard:AddSlider({
			Id = "ld-acc",
			Title = "Accuracy",
			Desc = "Orbital curve radius (BodyGyro/AlignOrientation) or Flip time",
			Min = 0,
			Max = 50,
			Step = 0.5,
			Default = tbl28.LoopDashAccuracy,
			fmt = function(arg)
				return string.format("%.1f", arg)
			end,
			Callback = function(LoopDashAccuracy)
				tbl28.LoopDashAccuracy = LoopDashAccuracy
			end,
		})

		loopdashCard:AddSlider({
			Id = "ld-dur",
			Title = "Duration",
			Desc = "Maximum Loopdash duration before force cancel",
			Min = 0.1,
			Max = 5,
			Step = 0.1,
			Default = tbl28.DashDuration,
			Suffix = "s",
			fmt = function(arg)
				return string.format("%.1f s", arg)
			end,
			Callback = function(DashDuration)
				tbl28.DashDuration = DashDuration
			end,
		})

		loopdashCard:AddSlider({
			Id = "ld-range",
			Title = "Range",
			Desc = "Search radius in studs to find target torso",
			Min = 1,
			Max = 30,
			Step = 1,
			Default = tbl28.DashRange,
			Suffix = "st",
			fmt = function(arg)
				return string.format("%d st", arg)
			end,
			Callback = function(DashRange)
				tbl28.DashRange = DashRange
			end,
		})

		loopdashCard:AddSlider({
			Id = "ld-canceldelay",
			Title = "Cancel Delay",
			Desc = "Minimum seconds before Auto Cancel can stop near enemy",
			Min = 0,
			Max = 2,
			Step = 0.01,
			Default = tbl28.LoopDashCancelDelay,
			Suffix = "s",
			fmt = function(arg)
				return string.format("%.2f s", arg)
			end,
			Callback = function(LoopDashCancelDelay)
				tbl28.LoopDashCancelDelay = LoopDashCancelDelay
			end,
		})

		loopdashCard:AddSlider({
			Id = "ld-jumpdelay",
			Title = "Jump Delay",
			Desc = "Delay before jump when Jump Mode is Custom",
			Min = 0.01,
			Max = 2,
			Step = 0.01,
			Default = tbl28.JumpDelay,
			Suffix = "s",
			fmt = function(arg)
				return string.format("%.2f s", arg)
			end,
			Callback = function(JumpDelay)
				tbl28.JumpDelay = JumpDelay
			end,
		})

		loopdashCard:AddSlider({
			Id = "ld-camdur",
			Title = "Cam Max Time",
			Desc = "Longest duration Legit Cam may follow before releasing",
			Min = 0.5,
			Max = 5,
			Step = 0.05,
			Default = tbl28.CamDuration,
			Suffix = "s",
			fmt = function(arg)
				return string.format("%.2f s", arg)
			end,
			Callback = function(CamDuration)
				tbl28.CamDuration = CamDuration
			end,
		})

		loopdashCard:AddSlider({
			Id = "ld-camsmooth",
			Title = "Cam Smooth",
			Desc = "0 = camera snaps with you, 1 = slow and floaty follow",
			Min = 0,
			Max = 1,
			Step = 0.01,
			Default = tbl28.CamSmooth,
			fmt = function(arg)
				return string.format("%.2f", arg)
			end,
			Callback = function(CamSmooth)
				tbl28.CamSmooth = CamSmooth
			end,
		})

		loopdashCard:AddToggle({
			Id = "ld-noclip",
			Title = "NoClip",
			Desc = "Disables character part collision while Loopdash is active",
			Default = tbl28.NoClipEnabled,
			Callback = function(NoClipEnabled)
				tbl28.NoClipEnabled = NoClipEnabled
			end,
		})

		loopdashCard:AddToggle({
			Id = "ld-autocancel",
			Title = "Auto Cancel",
			Desc = "Stops rotation automatically once close to target",
			Default = tbl28.CancelEnabled,
			Callback = function(CancelEnabled)
				tbl28.CancelEnabled = CancelEnabled
			end,
		})

		local lethalLoopdashCard = loopdash:AddCard({
			Id = "loopdash-lethal",
			Title = "Lethal Loopdash",
			Desc = "Settings for Loopdash when the Lethal animation plays",
			Collapsible = true,
			DefaultExpanded = true,
		})

		lethalLoopdashCard:AddToggle({
			Id = "ld-lethal",
			Title = "Lethal Trigger",
			Desc = "Triggers Loopdash when Lethal plays",
			Default = tbl28.TriggerOnLethal,
			Callback = function(TriggerOnLethal)
				tbl28.TriggerOnLethal = TriggerOnLethal
			end,
		})

		lethalLoopdashCard:AddSlider({
			Id = "ld-lethaldelay",
			Title = "Lethal Delay",
			Desc = "Seconds to wait after Lethal animation before dashing",
			Min = 0.5,
			Max = 3.5,
			Step = 0.05,
			Default = tbl28.LethalDelay,
			Suffix = "s",
			fmt = function(arg)
				return string.format("%.2f s", arg)
			end,
			Callback = function(LethalDelay)
				tbl28.LethalDelay = LethalDelay
			end,
		})

		lethalLoopdashCard:AddSlider({
			Id = "ld-lethaljump",
			Title = "Lethal Jump",
			Desc = "Upward jump velocity for Lethal Loopdash",
			Min = 20,
			Max = 100,
			Step = 1,
			Default = tbl28.LethalJump,
			Callback = function(LethalJump)
				tbl28.LethalJump = LethalJump
			end,
		})

		lethalLoopdashCard:AddToggle({
			Id = "ld-lethalabort",
			Title = "Abort If Stopped",
			Desc = "Cancels Lethal Loopdash if the Lethal animation stops early",
			Default = tbl28.LethalAbortIfStopped,
			Callback = function(LethalAbortIfStopped)
				tbl28.LethalAbortIfStopped = LethalAbortIfStopped
			end,
		})
	end

	local v19 = fn42("TECH DETECTION"):AddCard({
		Id = "tech-detection-card",
		Title = "Block & Hit Detection",
		Collapsible = true,
		DefaultExpanded = true,
	})

	v19:AddToggle({
		Id = "tech-block-detect",
		Title = "Block / Autoblock Detect",
		Desc = "Skips techs & pattern dash if target blocks or triggers autoblock",
		Default = tbl2.Combat.BlockDetect,
		Callback = function(BlockDetect)
			tbl2.Combat.BlockDetect = BlockDetect
		end,
	})

	v19:AddToggle({
		Id = "tech-require-hit",
		Title = "Require Hit (No Miss)",
		Desc = "Only triggers techs & pattern dash when your move actually lands",
		Default = tbl2.Combat.RequireHit,
		Callback = function(RequireHit)
			tbl2.Combat.RequireHit = RequireHit
		end,
	})

	v19:AddSlider({
		Id = "tech-perform-radius",
		Title = "Perform Radius",
		Desc = "Max studs to lock target and execute techs",
		Min = 5,
		Max = 65,
		Step = 1,
		Default = tbl2.Combat.Radius,
		Suffix = "st",
		Callback = function(Radius)
			tbl2.Combat.Radius = Radius
		end,
	})

	local autoConfig = fn42("AUTO CONFIG")
	local autoPingCard = autoConfig:AddCard({ Id = "auto-ping-card", Title = "Auto Ping", Collapsible = true, DefaultExpanded = true })

	autoPingCard:AddToggle({
		Id = "auto-ping",
		Title = "Auto Ping",
		Default = false,
		Callback = function(arg)
			flag8 = arg

			if arg then
				fn31("Auto Ping", "detecting ping every " .. n9 .. "s")
			end
		end,
	})

	autoPingCard:AddSlider({
		Id = "auto-ping-interval",
		Title = "Check Interval (s)",
		Min = 1,
		Max = 15,
		Step = 1,
		Default = 3,
		Callback = function(arg)
			n9 = arg
		end,
	})

	autoPingCard:AddButton({
		Title = "Check Ping Now",
		Callback = function()
			local v20 = fn33()
			fn31("Ping " .. fn34(v20), v20 .. "ms")
		end,
	})

	autoConfig:AddCard({
		Id = "auto-config-card",
		Title = "Auto Configuration",
		Collapsible = true,
		DefaultExpanded = true,
	}):AddToggle({
		Id = "auto-config",
		Title = "Auto Config",
		Default = false,
		Callback = function(arg)
			flag9 = arg

			if arg then
				fn31("Auto Config", "adjusting delays based on ping")
			end
		end,
	})

	local function fn56(arg)
		if arg <= 50 then
			return 0
		end

		if arg <= 100 then
			return 0.05
		end

		if arg <= 180 then
			return 0.12
		end

		if arg <= 260 then
			return 0.2
		end
		return 0.3
	end

	task.spawn(function()
		while flag6 do
			task.wait(n9)

			if flag6 and flag9 and flag8 then
				local v20 = fn56(fn33())

				for k, v21 in pairs(tbl22) do
					if v21.activo and v21.esperaBase then
						local espera = math.floor(math.clamp(v21.esperaBase + v20, 0, 3) / 0.05 + 0.5) * 0.05
						v21.espera = espera
						local v22 = tbl24[k]

						if v22 then
							pcall(function()
								v22:SetValue(espera, true)
							end)
						end
					end
				end
			end
		end
	end)

	local function fn57()
		for _, v20 in pairs(tbl22) do
			v20.activo = false
			v20.ocupado = false
			fn37(v20)

			if v20.conexionAnim then
				pcall(function()
					v20.conexionAnim:Disconnect()
				end)

				v20.conexionAnim = nil
			end

			if v20.conexionCorte then
				pcall(function()
					v20.conexionCorte:Disconnect()
				end)

				v20.conexionCorte = nil
			end

			if v20.conexionDesc then
				pcall(function()
					v20.conexionDesc:Disconnect()
				end)

				v20.conexionDesc = nil
			end
		end

		pcall(function()
			local currentCamera = getCurrentCamera()

			if currentCamera then
				currentCamera.CameraType = Enum.CameraType.Custom
			end
		end)

		local player2 = player


		local character = player2.Character

		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				pcall(function()
					humanoid.AutoRotate = true
				end)

				return
			end
		end

		return
	end

	local ScrollingFrame2, fn58, fn59

	do

		ScrollingFrame2 = fn2("ScrollingFrame", {
			Name = "Settings",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 4,
			ScrollBarImageColor3 = Color3.new(0.43137255311012268, 0.31372550129890442, 0.33725491166114807),
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			Visible = false,
			Parent = Frame2,
		})

		tbl11.Settings = ScrollingFrame2

		fn2("UIPadding", {
			PaddingTop = UDim.new(0, 14),
			PaddingBottom = UDim.new(0, 16),
			PaddingLeft = UDim.new(0, 14),
			PaddingRight = UDim.new(0, 14),
			Parent = ScrollingFrame2,
		})

		fn2(
			"UIListLayout",
			{ Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = ScrollingFrame2 }
		)

		local count = 0

		fn58 = function()
			count += 1
			return count
		end

		fn59 = function(Text)
			if count > 0 then
				local tbl30 = {
					Size = UDim2.new(1, 0, 0, 1),
					BackgroundColor3 = tbl4.Stroke,
					BackgroundTransparency = 0.68,
					BorderSizePixel = 0,
				}

				local LayoutOrder = fn58()
				tbl30.LayoutOrder = LayoutOrder
				tbl30.Parent = ScrollingFrame2
				fn2("Frame", tbl30)
			end

			fn8(ScrollingFrame2, {
				Size = UDim2.new(1, 0, 0, 20),
				Text = Text,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextColor3 = tbl4.Dim,
				TextYAlignment = Enum.TextYAlignment.Bottom,
				LayoutOrder = fn58(),
			})
		end

		fn59("INTERFACE")

		fn47(ScrollingFrame2, fn58(), "UI Scale", "Biggest size the window can have. Auto fits your screen", { "Auto", "Large", "Medium", "Small" }, "Auto", function(arg)
			tbl2.ScaleCap = ({ Auto = 1, Large = 0.9, Medium = 0.75, Small = 0.6 })[arg] or 1
			fn18()
		end, "settings_ui_scale")

		local function fn60(arg)
			if tbl2.SetFloatingBar then
				tbl2.SetFloatingBar(arg)
			end
		end

		fn44(
			ScrollingFrame2,
			fn58(),
			"Floating Toggle Pill",
			"Keeps the small Fantom Hub pill on screen even while the hub is open (it always shows when minimized)",
			false,
			fn60,
			nil,
			"settings_floating_pill"
		)

		local v20 = fn58()

		local function fn61(HideKey)
			tbl2.HideKey = HideKey
		end

		fn48(
			ScrollingFrame2,
			v20,
			"Hide Key",
			"Key that shows and hides the hub. Esc clears it",
			nil,
			fn61,
			tbl2.HideKey and tbl2.HideKey.Name or "None",
			"settings_hide_key",
			"Hide Key"
		)

		fn44(ScrollingFrame2, fn58(), "Welcome Intro", "A red glass line writes Welcome To Fantom Hub when the hub starts", tbl2.WelcomeOn, function(welcomeOn)
			tbl2.WelcomeOn = welcomeOn

			if tbl.writefile then
				pcall(tbl.writefile, "fantom_welcome.txt", welcomeOn and "1" or "0")
			end
		end)

		fn59("THEME")

		local Frame10 = fn2("Frame", {
			Size = UDim2.new(1, 0, 0, 96),
			BackgroundColor3 = tbl4.Card,
			BorderSizePixel = 0,
			LayoutOrder = fn58(),
			Parent = ScrollingFrame2,
		})

		fn3(Frame10, 10)
		local v21 = fn4(Frame10, tbl4.Stroke, 1)

		fn8(Frame10, {
			Position = UDim2.new(0, 12, 0, 8),
			Size = UDim2.new(1, -24, 0, 16),
			Text = "Custom Background",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextTruncate = Enum.TextTruncate.AtEnd,
		})

		fn8(Frame10, {
			Position = UDim2.new(0, 12, 0, 26),
			Size = UDim2.new(1, -24, 0, 26),
			Text = "Paste an image link (png/jpg), Tenor/Giphy/Pinterest, .webm or .mp4 (GIF max 10 MB)",
			TextSize = 10,
			TextColor3 = tbl4.Sub,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
		})

		fn(Frame10.MouseEnter, function()
			fn5(v21, 0.15, { Color = tbl4.Accent, Transparency = 0.45 })
		end)

		fn(Frame10.MouseLeave, function()
			fn5(v21, 0.15, { Color = tbl4.Stroke, Transparency = 0.42 })
		end)

		local Frame11 = fn2("Frame", {
			Position = UDim2.new(0, 12, 1, -38),
			Size = UDim2.new(1, -24, 0, 28),
			BackgroundTransparency = 1,
			Parent = Frame10,
		})

		local Frame12 = fn2("Frame", {
			Size = UDim2.new(1, -124, 1, 0),
			BackgroundColor3 = tbl4.Btn,
			BorderSizePixel = 0,
			Parent = Frame11,
		})

		fn3(Frame12, 7)
		fn4(Frame12, tbl4.Stroke, 1)

		local TextBox = fn2("TextBox", {
			Position = UDim2.new(0, 8, 0, 0),
			Size = UDim2.new(1, -16, 1, 0),
			BackgroundTransparency = 1,
			Text = tbl2.Theme.Url,
			PlaceholderText = "https://i.imgur.com/...",
			PlaceholderColor3 = tbl4.Dim,
			Font = Enum.Font.GothamMedium,
			TextSize = 10,
			TextColor3 = tbl4.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			ClearTextOnFocus = false,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = Frame12,
		})

		local function getTextButton2(Text, arg, arg2)
			local TextButton2 = fn2("TextButton", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, arg, 0, 0),
				Size = UDim2.fromOffset(arg2, 28),
				BackgroundColor3 = tbl4.Btn,
				Text = Text,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextColor3 = Color3.new(0.88235294818878174, 0.88235294818878174, 0.90196079015731812),
				AutoButtonColor = false,
				Parent = Frame11,
			})

			fn3(TextButton2, 7)
			fn4(TextButton2, tbl4.Stroke, 1)
			fn6(TextButton2)

			local function fn62()
				fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.BtnHover })
			end

			fn(TextButton2.MouseEnter, fn62)

			local function fn63()
				fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.Btn })
			end

			fn(TextButton2.MouseLeave, fn63)
			return TextButton2
		end

		local apply = getTextButton2("APPLY", -56, 62)
		local clear = getTextButton2("CLEAR", 0, 52)
		local flag10 = false

		fn(apply.Activated, function()
			if flag10 then
				return
			end
			flag10 = true
			apply.Text = "..."

			task.spawn(function()
				local v22, v23 = tbl2.ApplyTheme(TextBox.Text)
				local str

				if v22 then
					str = "HD Theme applied"
				else
					str = tostring(v23)
				end

				fn15(str)
				apply.Text = "APPLY"
				flag10 = false
			end)
		end)

		fn(clear.Activated, function()
			tbl2.ResetTheme()
			TextBox.Text = ""
			fn15("Theme removed")
		end)

		local v22 = fn58()
		local tbl30 = {}
		local floor = math.floor
		tbl30.val = floor(tbl2.Theme.Dark * 100 + 0.5)
		tbl30.min = 0
		tbl30.max = 90
		tbl30.step = 5

		function tbl30.set(val)
			tbl2.SetThemeDark(val / 100)
		end

		fn46(
			ScrollingFrame2,
			v22,
			"Background Darkness",
			"How dark the layer over the background is (0 to 90)",
			tbl30
		)

		fn46(ScrollingFrame2, fn58(), "Background Size", "Size of the background picture in percent (100 = the window, bigger zooms in)", {
			val = math.floor(tbl2.Theme.Zoom * 100 + 0.5),
			min = 50,
			max = 300,
			step = 5,
			set = function(arg)
				tbl2.SetThemeLook(arg / 100, nil)
			end,
		})

		fn47(ScrollingFrame2, fn58(), "Background Fit", "Fill covers the window (crops), Fit shows the whole picture, Stretch squeezes it", { "Fill", "Fit", "Stretch" }, tbl2.Theme.Fit, function(arg)
			tbl2.SetThemeLook(nil, arg)
		end)

		local v23 = fn58()
		local tbl31 = {}
		tbl31.val = tbl2.Theme.Rotation or 0
		tbl31.min = 0
		tbl31.max = 355
		tbl31.step = 5
		tbl31.wrap = true

		function tbl31.fmt(val)
			return tostring(math.floor(val + 0.5)) .. "°"
		end

		function tbl31.set(val)
			tbl2.SetThemeRotation(val)
		end

		local backgroundRotation = fn46(
			ScrollingFrame2,
			v23,
			"Background Rotation",
			"Rotate the picture or GIF to any angle (0 to 359 degrees)",
			tbl31
		)

		local tbl32 = {
			{ label = "-90°", delta = -90 },
			{ label = "+90°", delta = 90 },
			{ label = "180°", abs = 180 },
			{ label = "0°", abs = 0 },
		}

		local n10 = #tbl32 * 52 + (#tbl32 - 1) * 4

		local rotateDirection = fn43(
			ScrollingFrame2,
			fn58(),
			"Rotate Direction",
			"Quickly rotate left, right, upside-down, or reset to 0°",
			n10
		)

		local Frame13 = fn2("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(n10, 26),
			BackgroundTransparency = 1,
			Parent = rotateDirection,
		})

		for i, v24 in ipairs(tbl32) do
			local TextButton2 = fn2("TextButton", {
				Position = UDim2.fromOffset((i - 1) * 56, 0),
				Size = UDim2.new(0, 52, 0, 26),
				BackgroundColor3 = tbl4.Btn,
				Text = v24.label,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextColor3 = tbl4.Text,
				AutoButtonColor = false,
				Parent = Frame13,
			})

			fn3(TextButton2, 7)
			fn4(TextButton2, tbl4.Stroke, 1)

			fn(TextButton2.MouseEnter, function()
				fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.BtnHover })
			end)

			fn(TextButton2.MouseLeave, function()
				fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.Btn })
			end)

			fn(TextButton2.Activated, function()
				local abs

				if v24.abs ~= nil then
					abs = v24.abs or (tbl2.Theme.Rotation or 0) + v24.delta
				else
					abs = (tbl2.Theme.Rotation or 0) + v24.delta
				end

				local v25 = tbl2.SetThemeRotation(abs)
				backgroundRotation.SetValue(v25)
			end)
		end
	end

	fn47(ScrollingFrame2, fn58(), "GIF Quality", "Ultra = 512px HD (best clarity), HD = 384px, Fast = 256px. Re-applies GIF automatically", { "Fast", "HD", "Ultra" }, tbl2.Gif.Quality, function(quality)
		tbl2.Gif.Quality = quality
		tbl2.Gif.CELL_W = tbl10[quality] or 512
		saveTheme()
		if tbl2.Theme.Url == "" then
			return
		end

		task.spawn(function()
			local v20, v21 = tbl2.ApplyTheme(tbl2.Theme.Url)
			local str

			if v20 then
				str = "GIF set to " .. quality
			else
				str = tostring(v21)
			end

			fn15(str)
		end)
	end)

	fn59("PERFORMANCE")

	fn44(ScrollingFrame2, fn58(), "Animated Effects", "Moving glass rim, heartbeat line, shine and background drift. Turn off for the best FPS on weak devices", tbl2.FX, function(FX)
		tbl2.FX = FX

		if tbl2.SaveTheme then
			tbl2.SaveTheme()
		end
	end)

	fn44(ScrollingFrame2, fn58(), "Smooth GIF", "Blends between GIF frames (off = sharpest HD frames, on = cross-fade motion)", tbl2.Gif.SMOOTH, function(SMOOTH)
		tbl2.Gif.SMOOTH = SMOOTH

		if tbl2.SaveTheme then
			tbl2.SaveTheme()
		end
	end)

	local function saveAll()
		local writefile = tbl2.FS and tbl2.FS("writefile") or tbl.writefile
		local writefile2
		if type(writefile) ~= "function" then
			return false
		end
		local pcallRef, v20
		local pcallRef2
		local pcallRef3
		local v21
		local v22

		if tbl2.SaveMain then
			while true do
				pcall(tbl2.SaveMain)

				if tbl2.SaveDrawPath then
					pcallRef = pcall
					v20 = tbl2
					writefile = not writefile

					if writefile then
						continue
					else
						pcallRef(v20.SaveDrawPath)
						break
					end
				end

				break
			end
		elseif tbl2.SaveDrawPath then
			pcallRef3 = pcall
			v22 = tbl2
			writefile2 = not writefile

			if writefile2 then
				repeat
					pcall(tbl2.SaveMain)

					if tbl2.SaveDrawPath then
						pcallRef2 = pcall
						v21 = tbl2

						pcallRef2(v21.SaveDrawPath)
						break
					end

					break
				until true
			else
				pcallRef3(v22.SaveDrawPath)
			end
		end

		if tbl2.SaveTheme then
			pcall(tbl2.SaveTheme)
		end

		if tbl2.Store and tbl2.Store.Flush then
			pcall(tbl2.Store.Flush)
			return true
		end
		return true
	end

	tbl2.SaveAll = saveAll
	fn(player.OnTeleport, saveAll)

	fn(Players.PlayerRemoving, function(arg)
		if arg ~= player then
			return
		end
		saveAll()
	end)

	pcall(function()
		game:BindToClose(saveAll)
	end)

	fn59("FUN")

	fn45(ScrollingFrame2, fn58(), "Jumpscare", "Plays the cat jumpscare once. Click the screen to skip it", "SCARE", function()
		if tbl2.Jumpscare then
			tbl2.Jumpscare()
		end
	end)

	fn44(ScrollingFrame2, fn58(), "Random Jumpscare", "Scares you once at a random time, every 2 to 6 minutes. Off by default", tbl2.Theme.RandomScare == true, function(RandomScare)
		tbl2.Theme.RandomScare = RandomScare

		if tbl2.SaveTheme then
			tbl2.SaveTheme()
		end
	end)

	fn59("CONFIG")

	local function fn60()
		fn15(saveAll() and "Config saved" or "This executor can't save files")
	end

	fn45(
		ScrollingFrame2,
		fn58(),
		"Save Config",
		"Saves all your values, the dash pattern and the theme link now. It also saves by itself and when you rejoin",
		"SAVE",
		fn60
	)

	fn45(ScrollingFrame2, fn58(), "Copy Theme Link", "Copies your saved picture / gif / webm link", "COPY", function()
		local setclipboard = tbl.setclipboard or tbl.toclipboard

		if tbl2.Theme.Url ~= "" then
			if setclipboard then
				pcall(setclipboard, tbl2.Theme.Url)
				fn15("Theme link copied")
				return
			end

			fn15("This executor can't copy to the clipboard")
			return
		end

		fn15("No theme link saved yet")
	end)

	fn45(ScrollingFrame2, fn58(), "Reload Theme", "Downloads and applies your saved theme link again", "RELOAD", function()
		task.spawn(function()
			local v20, v21 = tbl2.ApplyTheme(tbl2.Theme.Url)
			local str

			if v20 then
				str = "Theme reloaded"
			else
				str = tostring(v21)
			end

			fn15(str)
		end)
	end)

	fn59("CHARACTER")

	fn45(ScrollingFrame2, fn58(), "Reset Character", "Kills your character so you respawn", "RESET", function()
		local character = player.Character

		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.Health = 0
			end
		end
	end)

	if flag7 then
		fn45(ScrollingFrame2, fn58(), "Fix Mobile Buttons", "Rebinds the touch controls if they stop working", "FIX", function()
			fn38()
			fn15("Touch controls rebound")
		end)
	end

	fn59("HUB")

	fn45(ScrollingFrame2, fn58(), "Rejoin Server", "Saves everything, then teleports you back into this game", "REJOIN", function()
		if tbl2.SaveAll then
			tbl2.SaveAll()
		end

		TeleportService:Teleport(game.PlaceId, player)
	end)

	fn45(ScrollingFrame2, fn58(), "Copy Version", "Copies the hub version to the clipboard", "COPY", function()
		local setclipboard = tbl.setclipboard

		if not setclipboard then
			setclipboard = tbl.toclipboard
			if not setclipboard then
				fn15("This executor can't copy to the clipboard")
				return
			end
		end

		pcall(setclipboard, tbl2.Version)
		fn15("Version copied")
	end)

	fn45(ScrollingFrame2, fn58(), "Close Hub", "Turns every tech off and closes the hub", "CLOSE", function()
		fn17()
	end)

	tbl8[#tbl8 + 1] = function()
		if tbl2.SaveAll then
			tbl2.SaveAll()
		end

		flag6 = false
		fn57()

		for _, connection in ipairs(tbl21) do
			pcall(function()
				connection:Disconnect()
			end)
		end

		tbl21 = {}
		fn38()
	end

	fn32(player.CharacterAdded, function(arg)
		task.wait(0.5)

		if flag6 then
			for k, v20 in pairs(tbl22) do
				v20.ocupado = false

				if v20.activo and tbl23[k] then
					task.spawn(tbl23[k], arg)
				end
			end
		end
	end)
end

fn30()

local function fn31()
	local Lighting = game:GetService("Lighting")
	local clamp = math.clamp

	local function getScrollingFrame2(name)
		local ScrollingFrame2 = fn2("ScrollingFrame", {
			Name = name,
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = Color3.new(0.32156863808631897, 0.28235295414924622, 0.29803922772407532),
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			Visible = false,
			Parent = Frame2,
		})

		tbl11[name] = ScrollingFrame2

		fn2("UIPadding", {
			PaddingTop = UDim.new(0, 12),
			PaddingBottom = UDim.new(0, 12),
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 12),
			Parent = ScrollingFrame2,
		})

		fn2(
			"UIListLayout",
			{ Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = ScrollingFrame2 }
		)

		return ScrollingFrame2
	end

	local movement = getScrollingFrame2("Movement")
	local visuals = getScrollingFrame2("Visuals")
	local movement2
	local count = 0

	local function fn33(Text)
		count += 1

		fn8(movement2, {
			Size = UDim2.new(1, 0, 0, 18),
			Text = Text,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = tbl4.Dim,
			LayoutOrder = count,
		})
	end

	local function getFrame10(Text, text, arg)
		count += 1
		local v19 = 12 + arg + 8 + 10
		local packed = fn7(text, v19, 480)
		local udim2 = UDim2.new(1, 0, 0, packed)

		local Frame10 = fn2(
			"Frame",
			{ Size = udim2, BackgroundColor3 = tbl4.Card, BorderSizePixel = 0, LayoutOrder = count, Parent = movement2 }
		)

		fn3(Frame10, 10)
		local v20 = fn4(Frame10, tbl4.Stroke, 1)
		local v21 = -v19

		local tbl20 = {
			Position = UDim2.new(0, 12, 0, 8),
			Size = UDim2.new(1, v21, 0, 16),
			Text = Text,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}

		fn8(Frame10, tbl20)
		local tbl21

		if udim2 then
			tbl21 = { Position = UDim2.new(0, 12, 0, 26) }
			tbl20 = UDim2.new
			v21 = -v19
			packed = table.pack(math.max(20, packed - 32))
		end

		packed.n = 4 + packed.n - 1
		table.move(packed, 1, packed.n, 4, packed)
		packed[1] = 1
		packed[2] = v21
		packed[3] = 0
		tbl21.Size = tbl20(table.unpack(packed, 1, packed.n))
		tbl21.Text = text
		tbl21.TextSize = 10
		tbl21.TextColor3 = tbl4.Sub
		tbl21.TextWrapped = true
		tbl21.TextYAlignment = Enum.TextYAlignment.Top
		fn8(Frame10, tbl21)

		local function fn35()
			fn5(v20, 0.15, { Color = tbl4.Accent, Transparency = 0.45 })
		end

		fn(Frame10.MouseEnter, fn35)

		local function fn36()
			fn5(v20, 0.15, { Color = tbl4.Stroke, Transparency = 0.42 })
		end

		fn(Frame10.MouseLeave, fn36)
		return Frame10
	end

	local function fn35(arg, arg2, arg3, arg4, arg5)
		local text = "[^%w]+"

		local str = arg5 or "mv_" .. tostring(arg):lower():gsub(
			text,
			"_"
		):gsub("^_+", ""):gsub("_+$", "")

		local Parent = getFrame10(arg, arg2, 44)

		local TextButton2 = fn2("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0, 44, 0, 24),
			BackgroundColor3 = tbl4.Btn,
			Text = "",
			AutoButtonColor = false,
			Parent = Parent,
		})

		fn3(TextButton2, 12)
		fn4(TextButton2, tbl4.Stroke, 1)
		fn6(TextButton2)

		local Frame10 = fn2("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 3, 0.5, 0),
			Size = UDim2.new(0, 18, 0, 18),
			BackgroundColor3 = tbl4.Sub,
			BorderSizePixel = 0,
			Parent = TextButton2,
		})

		fn3(Frame10, 9)
		local flag6 = arg3 and true or false
		local store = tbl2.Store and tbl2.Store.Get(str)
		local flag7 = type(store) == "boolean"
		local flag8 = false
		local flag9 = true

		local function fn36(arg6)
			flag8 = arg6 and true or false
			fn5(TextButton2, 0.18, { BackgroundColor3 = flag8 and tbl4.Accent or tbl4.Btn })
			local tbl20 = {}
			local udim2

			if flag8 then
				udim2 = UDim2.new(1, -21, 0.5, 0)
			else
				udim2 = UDim2.new(0, 3, 0.5, 0)
			end

			tbl20.Position = udim2
			tbl20.BackgroundColor3 = flag8 and tbl4.Text or tbl4.Sub
			fn5(Frame10, 0.2, tbl20, Enum.EasingStyle.Back)
			if flag9 or not str or not tbl2.Store then
				return
			end
			tbl2.Store.Set(str, flag8)
		end

		local store2

		if flag7 then
			store2 = store or flag6
		else
			store2 = flag6
		end

		fn36(store2)
		flag9 = false
		local fn37
		local fn38

		if tbl2.Store then
			local function fn39()
				return flag8
			end

			tbl2.Store.Bind(str, fn39)

			if flag7 and store ~= flag6 then
				fn37 = function()
					if flag and flag8 == store then
						pcall(arg4, store)
					end
				end

				task.defer(fn37)
			end
		elseif flag7 then
			if store ~= flag6 then
				fn38 = function()
					if flag and flag8 == store then
						pcall(arg4, store)
					end
				end

				task.defer(fn38)
			end
		end

		local function fn39()
			fn36(not flag8)
			arg4(flag8)
		end

		fn(TextButton2.Activated, fn39)
		return fn36
	end

	local function log(arg, arg2, arg3)
		local Parent = getFrame10(arg, arg2, 58)

		local TextButton2 = fn2("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0, 58, 0, 26),
			BackgroundColor3 = tbl4.Btn,
			Text = "RUN",
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = Color3.new(0.88235294818878174, 0.88235294818878174, 0.90196079015731812),
			AutoButtonColor = false,
			Parent = Parent,
		})

		fn3(TextButton2, 7)
		fn4(TextButton2, tbl4.Stroke, 1)
		fn6(TextButton2)

		local function fn36()
			fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.BtnHover })
		end

		fn(TextButton2.MouseEnter, fn36)

		local function fn37()
			fn5(TextButton2, 0.12, { BackgroundColor3 = tbl4.Btn })
		end

		fn(TextButton2.MouseLeave, fn37)
		fn(TextButton2.Activated, arg3)
	end

	local function fn36(arg, arg2, arg3)
		local text = "[^%w]+"

		local saveKey = arg3.saveKey or "mv_" .. tostring(arg):lower():gsub(
			text,
			"_"
		):gsub("^_+", ""):gsub("_+$", "")

		local Parent = getFrame10(arg, arg2, 114)

		local Frame10 = fn2("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0, 114, 0, 26),
			BackgroundTransparency = 1,
			Parent = Parent,
		})

		local function getTextButton2(Text, arg4)
			local TextButton2 = fn2("TextButton", {
				Position = UDim2.fromOffset(arg4, 0),
				Size = UDim2.new(0, 27, 0, 26),
				BackgroundColor3 = tbl4.Btn,
				Text = Text,
				Font = Enum.Font.GothamBold,
				TextSize = 15,
				TextColor3 = tbl4.Text,
				AutoButtonColor = false,
				Parent = Frame10,
			})

			fn3(TextButton2, 7)
			fn4(TextButton2, tbl4.Stroke, 1)
			return TextButton2
		end

		local textButton = getTextButton2("-", 0)
		local textButton2 = getTextButton2("+", 87)

		local TextBox = fn2("TextBox", {
			Position = UDim2.new(0, 31, 0, 0),
			Size = UDim2.new(0, 52, 0, 26),
			BackgroundTransparency = 1,
			Text = "",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = tbl4.Text,
			ClearTextOnFocus = false,
			Parent = Frame10,
		})

		local val = arg3.val

		local function fn37()
			TextBox.Text = tostring(val)
		end

		local function fn38(arg4, arg5)
			local floor = math.floor
			local v19 = arg3
			local flag6 = not v19
			local min, clamp2

			if not flag6 then
				v19 = floor(arg4 / v19.step + 0.5) * arg3.step
				min = arg3.min
				flag6 = arg3.max
				clamp2 = clamp
			end

			val = math.floor(clamp2(v19, min, flag6) * 100 + 0.5) / 100
			fn37()

			if not arg5 and saveKey and tbl2.Store then
				tbl2.Store.Set(saveKey, val)
			end

			arg3.set(val)
		end

		local store = tbl2.Store and tbl2.Store.Get(saveKey)

		if type(store) == "number" then
			fn38(store, true)
		end

		if tbl2.Store then
			local function fn39()
				return val
			end

			tbl2.Store.Bind(saveKey, fn39)
		end

		local function fn39(arg4, arg5)
			local count2 = 0

			local function fn40()
				count2 += 1
				local count3 = count2
				fn38(val + arg5)

				task.delay(0.4, function()
					while count2 == count3 and arg4.Parent and flag do
						fn38(val + arg5)
						task.wait(0.07)
					end
				end)
			end

			fn(arg4.MouseButton1Down, fn40)

			local function fn41()
				count2 += 1
			end

			fn(arg4.MouseButton1Up, fn41)

			local function fn42()
				count2 += 1
				fn5(arg4, 0.12, { BackgroundColor3 = tbl4.Btn })
			end

			fn(arg4.MouseLeave, fn42)

			local function fn43()
				fn5(arg4, 0.12, { BackgroundColor3 = tbl4.BtnHover })
			end

			fn(arg4.MouseEnter, fn43)
		end

		fn39(textButton, -arg3.step)
		fn39(textButton2, arg3.step)

		fn(TextBox.FocusLost, function()
			local num = tonumber(string.match(TextBox.Text or "", "%-?%d+%.?%d*"))
			if num then
				fn38(num)
				return
			end
			fn37()
		end)

		fn37()
		return fn38
	end

	local function getCharacter()
		return localPlayer.Character
	end

	local function fn37()
		local character = getCharacter()
		if character then
			return (character:FindFirstChildOfClass("Humanoid"))
		end
		return character
	end

	movement2 = movement
	local tbl20 = { velocidadActiva = false, velocidad = 23, noclip = false }
	local flag6 = false
	local connection
	local flag7 = false
	local connection2
	local tbl21 = {}
	local connection3
	local connection4
	local tbl22 = { char = nil, at = 0, parts = {} }

	local function fn38()
		if tbl20.noclip and not connection3 then
			connection3 = RunService.Heartbeat:Connect(function()
				local instance = getCharacter()
				if not instance then
					return
				end

				local now2 = os.clock()

				if instance ~= tbl22.char or now2 - tbl22.at > 0.75 then
					local v19 = tbl22
					tbl22.char = instance
					v19.at = now2
					local parts = {}

					for _, descendant in ipairs(instance:GetDescendants()) do
						if descendant:IsA("BasePart") then
							parts[#parts + 1] = descendant
						end
					end

					tbl22.parts = parts
				end

				local parts = tbl22.parts

				for i = 1, #parts do
					local part = parts[i]

					if part.Parent and part.CanCollide then
						part.CanCollide = false
					end
				end
			end)

			return
		end

		if tbl20.noclip or not connection3 then
			return
		end
		connection3:Disconnect()
		connection3 = nil
	end

	local function fn39()
		if tbl20.velocidadActiva and not connection4 then
			connection4 = RunService.RenderStepped:Connect(function()
				local humanoid = fn37()

				if humanoid and humanoid.WalkSpeed ~= tbl20.velocidad then
					humanoid.WalkSpeed = tbl20.velocidad
				end
			end)

			return
		end

		if tbl20.velocidadActiva or not connection4 then
			return
		end
		connection4:Disconnect()
		connection4 = nil
	end

	local function onDescendantAdded(descendant)
		if descendant.Name ~= "NoRotate" and descendant.Name ~= "NoRotateUltimate" then
			return
		end

		pcall(function()
			descendant:Destroy()
		end)
	end

	local function fn40(instance)
		if connection then
			connection:Disconnect()
			connection = nil
		end

		if flag6 and instance then
			for _, descendant in ipairs(instance:GetDescendants()) do
				onDescendantAdded(descendant)
			end

			connection = instance.DescendantAdded:Connect(onDescendantAdded)
		end
	end

	local function fn41(name)
		local flag8 = name == "JustUnrag"
		local flag52

		if not flag8 then
			flag52 = name:find("iframe") ~= nil
			if not flag52 then
				return name:find("Unrag") ~= nil
			end
		end

		return true
	end

	local function fn42(instance)
		if connection2 then
			connection2:Disconnect()
			connection2 = nil
		end

		if not (flag7 and instance) then
			return
		end

		connection2 = instance.DescendantAdded:Connect(function(descendant)
			if flag7 and fn41(descendant.Name) then
				pcall(descendant.Destroy, descendant)
			end
		end)

		for _, descendant in ipairs(instance:GetDescendants()) do
			if fn41(descendant.Name) then
				pcall(descendant.Destroy, descendant)
			end
		end
	end

	fn33("BYPASSES")

	fn35("No Dash Cooldown", "Removes the dash cooldown", false, function(arg)
		pcall(function()
			local effectAffects = "EffectAffects"
			local noDashCooldown = "NoDashCooldown"

			if arg then
				if tbl21.dash == nil then
					local workspace = workspace
					tbl21.dash = { workspace:GetAttribute(effectAffects), workspace:GetAttribute(noDashCooldown) }
				end

				workspace:SetAttribute(effectAffects, 1)
				workspace:SetAttribute(noDashCooldown, true)
				return
			end

			if tbl21.dash then
				workspace:SetAttribute(effectAffects, tbl21.dash[1])
				workspace:SetAttribute(noDashCooldown, tbl21.dash[2])
				tbl21.dash = nil
			end
		end)
	end)

	local function fn43(arg)
		pcall(function()
			if arg and tbl21.fatiga == nil then
				tbl21.fatiga = { workspace:GetAttribute("NoFatigue") }
			end

			workspace:SetAttribute("NoFatigue", arg)
		end)
	end

	fn35("No Fatigue", "Removes the stamina drain", false, fn43)

	local function fn44(arg)
		flag6 = arg
		fn40(getCharacter())
	end


	fn35(
		"Bypass Rotate",
		"Removes the NoRotate locks so you can turn during moves",
		false,
		fn44
	)

	fn35("Frame Cancel", "Removes the stun frames (Unrag / iframe) as they appear", false, function(arg)
		flag7 = arg
		fn42(getCharacter())
	end)

	local character2 = getCharacter()
	fn42(character2)
	local str = "rbxassetid://10479335397"
	local flag8 = false
	local val = 0.3
	local connection5

	local function fn45(instance)
		if connection5 then
			connection5:Disconnect()
			connection5 = nil
		end

		if not (flag8 and instance) then
			return
		end

		local humanoid = instance:WaitForChild("Humanoid", 5)
		local humanoid9 = humanoid and humanoid:WaitForChild("Animator", 5)
		local humanoidRootPart = instance:WaitForChild("HumanoidRootPart", 5)
		if not humanoid9 then
			return
		end

		if not humanoidRootPart then
			return
		end

		connection5 = humanoid9.AnimationPlayed:Connect(function(arg)
			if not arg then
				return
			end

			local animation = arg.Animation

			if animation and flag8 and animation.AnimationId == str then
				task.delay(val, function()
					if flag8 and humanoidRootPart.Parent then
						local moveme = humanoidRootPart:FindFirstChild("moveme")

						if moveme then
							moveme:Destroy()
						end

						pcall(function()
							humanoidRootPart.AssemblyLinearVelocity = Vector3.new(
								0,
								humanoidRootPart.AssemblyLinearVelocity.Y,
								0
							)
						end)
					end
				end)
			end
		end)
	end

	fn35("Front Dash Cut", "Cuts front dash velocity after Cut Time (from Dash Cut)", false, function(arg)
		flag8 = arg
		if arg then
			task.spawn(fn45, getCharacter())
			return
		end

		if connection5 then
			connection5:Disconnect()
			connection5 = nil
		end
	end)

	fn36("Cut Time", "Seconds before Front Dash Cut stops the front dash", {
		val = val,
		min = 0,
		max = 1,
		step = 0.01,
		set = function(arg)
			val = arg
		end,
	})

	fn(localPlayer.CharacterAdded, function(arg)
		task.wait(0.1)

		if flag8 and flag then
			fn45(arg)
		end
	end)

	tbl8[#tbl8 + 1] = function()
		flag8 = false

		if connection5 then
			connection5:Disconnect()
			connection5 = nil
		end
	end

	fn33("CHARACTER")

	fn35("WalkSpeed", "Keeps your walk speed at the value below", false, function(velocidadActiva)
		tbl20.velocidadActiva = velocidadActiva
		fn39()
		local humanoid = fn37()

		if humanoid then
			humanoid.WalkSpeed = velocidadActiva and tbl20.velocidad or 16
		end
	end)

	fn36("WalkSpeed Value", "Walk speed while WalkSpeed is on", {
		val = 23,
		min = 0,
		max = 1000,
		step = 1,
		set = function(velocidad)
			tbl20.velocidad = velocidad

			if tbl20.velocidadActiva then
				local humanoid = fn37()

				if humanoid then
					humanoid.WalkSpeed = velocidad
				end
			end
		end,
	})

	fn35("Noclip", "Walk through walls and parts", false, function(noclip)
		tbl20.noclip = noclip
		fn38()
	end)

	fn(localPlayer.CharacterAdded, function(arg)
		task.wait(0.4)
		fn40(arg)
		task.wait(0.2)
		fn42(arg)
	end)

	local tbl23 = {
		armed = false,
		climbId = "180436334",
		dashKey = Enum.KeyCode.Q,
		realDash = true,
		side = 1,
		delay = 3,
		upSpeed = 220,
		pushTime = 0.45,
		sidePush = 0,
		hover = 0,
		spin = 0,
		cooldown = 0.6,
		smooth = 0.35,
		sideRay = 25,
	}

	local tbl24 = { "Left", "Right", "Alternate", "Auto" }
	local instance3
	local humanoidRootPart
	local humanoid
	local animator
	local connection6
	local connection7
	local flag9 = false
	local n8 = 0
	local flag10 = false
	local VirtualInputManager

	pcall(function()
		VirtualInputManager = game:GetService("VirtualInputManager")
	end)

	local function fn46(arg)
		return tostring(arg.Animation and arg.Animation.AnimationId or ""):match("%d+")
	end

	local function fn47()
		local parent = humanoid

		if humanoid then
			parent = humanoid.Parent

			if parent then
				parent = humanoid.Health > 0

				if parent then
					parent = humanoidRootPart
					if humanoidRootPart then
						return humanoidRootPart.Parent
					end
				end
			end
		end

		return parent
	end

	local function fn48(arg)
		local filterDescendantsInstances = { instance3 }
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		local position = humanoidRootPart.Position
		local v19 = humanoidRootPart.CFrame.RightVector * arg * tbl23.sideRay

		for i = 1, 10 do
			raycastParams.FilterDescendantsInstances = filterDescendantsInstances
			local raycastResult = workspace:Raycast(position, v19, raycastParams)

			if raycastResult then
				local model = raycastResult.Instance:FindFirstAncestorOfClass("Model")
				if model and model:FindFirstChildOfClass("Humanoid") then
					filterDescendantsInstances[#filterDescendantsInstances + 1] = model
					continue
				end

				if raycastResult.Instance.CanCollide ~= false then
					if raycastResult.Instance.Transparency >= 1 then
						filterDescendantsInstances[#filterDescendantsInstances + 1] = raycastResult.Instance
						continue
					end
					return (raycastResult.Position - position).Magnitude
				end

				filterDescendantsInstances[#filterDescendantsInstances + 1] = raycastResult.Instance
				continue
			end

			return tbl23.sideRay
		end

		return tbl23.sideRay
	end

	local function fn49()
		if tbl23.side == 4 and humanoidRootPart then
			local v19 = fn48(-1)
			local v20 = fn48(1)

			if math.abs(v19 - v20) > 2 then
				if v19 < v20 then
					return 1
				end
				return -1
			end
		end

		if tbl23.side ~= 1 then
			if tbl23.side ~= 2 then
				flag10 = not flag10
				if flag10 then
					return 1
				end
				return -1
			end

			return 1
		end

		return -1
	end

	local function fn50()
		if humanoidRootPart then
			local raycastParams = RaycastParams.new()
			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
			raycastParams.FilterDescendantsInstances = { instance3 }
			local cFrame = humanoidRootPart.CFrame
			local flag11 = false

			for _, v19 in ipairs({ Vector3.zero, cFrame.RightVector, -cFrame.RightVector, cFrame.UpVector * 2, -cFrame.UpVector * 2 }) do
				local raycastResult = workspace:Raycast(
					cFrame.Position + v19,
					cFrame.LookVector * 6,
					raycastParams
				)

				if raycastResult then
					local model = raycastResult.Instance:FindFirstAncestorOfClass("Model")
					if model and model:FindFirstChildOfClass("Humanoid") then
						return false
					end
					flag11 = true
				end
			end

			return flag11
		end

		return false
	end

	local function fn51()
		if connection7 then
			connection7:Disconnect()
			connection7 = nil
		end
	end

	local function fn52(arg)
		if not fn47() then
			return
		end

		n8 = os.clock()
		local v19 = fn49()

		local function fn53()
			arg:Stop(0)
		end

		pcall(fn53)

		local function fn54()
			humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
		end

		pcall(fn54)

		if tbl23.realDash and VirtualInputManager then
			local a = v19 < 0 and Enum.KeyCode.A or Enum.KeyCode.D

			local function fn55()
				VirtualInputManager:SendKeyEvent(true, a, false, game)
				VirtualInputManager:SendKeyEvent(true, tbl23.dashKey, false, game)

				task.delay(0.08, function()
					VirtualInputManager:SendKeyEvent(false, tbl23.dashKey, false, game)
					VirtualInputManager:SendKeyEvent(false, a, false, game)
				end)
			end

			pcall(fn55)
		end

		local lookVector = humanoidRootPart.CFrame.LookVector
		local vector = Vector3.new(lookVector.X, 0, lookVector.Z)

		if vector.Magnitude > 0 then
			lookVector = vector.Unit or lookVector
		end

		local now2 = os.clock()
		local v20 = tbl23.pushTime + tbl23.hover
		fn51()

		local function onHeartbeat(deltaTime)
			local n9 = os.clock() - now2

			if fn47() then
				if v20 < n9 then
					fn51()
					return
				end
				local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity

				if n9 <= tbl23.pushTime then
					local v21 = 1 - n9 / tbl23.pushTime

					humanoidRootPart.AssemblyLinearVelocity = assemblyLinearVelocity:Lerp(
						lookVector * tbl23.sidePush * v21 + Vector3.new(0, tbl23.upSpeed * v21, 0),
						1 - tbl23.smooth
					)
				else
					humanoidRootPart.AssemblyLinearVelocity = Vector3.new(
						assemblyLinearVelocity.X * 0.9,
						0,
						assemblyLinearVelocity.Z * 0.9
					)
				end

				if tbl23.spin ~= 0 then
					humanoidRootPart.CFrame = humanoidRootPart.CFrame * CFrame.Angles(
						0,
						math.rad(tbl23.spin) * deltaTime,
						0
					)

					return
				end

				return
			end

			fn51()
		end

		connection7 = RunService.Heartbeat:Connect(onHeartbeat)
	end

	local function fn53(arg)
		if flag9 then
			return
		end

		if not tbl23.armed then
			return
		end

		if os.clock() - n8 < tbl23.cooldown then
			return
		end

		if not (fn47() and fn50()) then
			return
		end

		flag9 = true
		local instance = instance3

		task.delay(tbl23.delay, function()
			flag9 = false

			if tbl23.armed and flag and instance3 == instance and fn47() and fn50() then
				fn52(arg)
			end
		end)
	end

	local function fn54(instance)
		if connection6 then
			connection6:Disconnect()
			connection6 = nil
		end

		fn51()
		flag9 = false
		instance3 = instance
		humanoidRootPart = instance:WaitForChild("HumanoidRootPart", 5)
		humanoid = instance:WaitForChild("Humanoid", 5)
		animator = humanoid and (humanoid:FindFirstChildOfClass("Animator") or humanoid:WaitForChild("Animator", 5))

		if animator then
			connection6 = animator.AnimationPlayed:Connect(function(arg)
				if fn46(arg) ~= tbl23.climbId then
					return
				end
				fn53(arg)
			end)
		end
	end

	if localPlayer.Character then
		task.spawn(fn54, localPlayer.Character)
	end

	fn(localPlayer.CharacterAdded, fn54)

	tbl8[#tbl8 + 1] = function()
		tbl23.armed = false

		if connection6 then
			connection6:Disconnect()
			connection6 = nil
		end

		fn51()
	end

	fn33("CLIMB SIDE DASH")

	fn35("Climb Side Dash", "Climbing a map part plays the real side dash after the wait, then flings you up. Ignores players and dummies", false, function(armed)
		tbl23.armed = armed
	end)

	fn36("Side", "1 Left, 2 Right, 3 Alternate, 4 Auto (picks the open side)", {
		val = tbl23.side,
		min = 1,
		max = 4,
		step = 1,
		prec = 1,
		fmt = function(arg)
			local v19 = tbl24[arg]
			if v19 then
				return v19
			end
			return (tostring(arg))
		end,
		set = function(side)
			tbl23.side = side
		end,
	})

	local function set(delay)
		local v19 = tbl23
		v19.delay = delay
	end

	fn36(
		"Wait Before Dash",
		"Seconds the climb animation plays before the dash (s)",
		{ val = tbl23.delay, min = 0, max = 6, step = 0.25, set = set }
	)

	fn36("Fling Up", "Upward speed of the fling, higher flies higher", {
		val = tbl23.upSpeed,
		min = 0,
		max = 500,
		step = 5,
		set = function(upSpeed)
			tbl23.upSpeed = upSpeed
		end,
	})

	fn36("Fling Time", "How long the fling lasts (s)", {
		val = tbl23.pushTime,
		min = 0.1,
		max = 1.5,
		step = 0.05,
		set = function(pushTime)
			tbl23.pushTime = pushTime
		end,
	})

	fn36("Sideways Push", "Extra forward push, 0 means only the game's dash moves you", {
		val = tbl23.sidePush,
		min = 0,
		max = 200,
		step = 5,
		set = function(sidePush)
			tbl23.sidePush = sidePush
		end,
	})

	fn36("Float After", "Seconds you float in the air after the fling (s)", {
		val = tbl23.hover,
		min = 0,
		max = 3,
		step = 0.1,
		set = function(hover)
			tbl23.hover = hover
		end,
	})

	local function set2(cooldown)
		tbl23.cooldown = cooldown
	end

	fn36(
		"Cooldown",
		"Seconds between climb dashes (s)",
		{ val = tbl23.cooldown, min = 0.1, max = 10, step = 0.1, set = set2 }
	)

	fn35("Real Dash", "Presses the game's own dash (Q + A or D) so it is the real side dash", true, function(realDash)
		tbl23.realDash = realDash
	end)

	log("Dash Now", "Test the side dash and fling right now", function()
		if fn47() then
			fn52({ Stop = function()
			end })
		end
	end)

	fn33("CONSOLE LOCK")

	local tbl25 = {
		Players = game:GetService("Players"),
		Run = game:GetService("RunService"),
		Tween = game:GetService("TweenService"),
		Input = game:GetService("UserInputService"),
		Gui = game:GetService("GuiService"),
		World = game:GetService("Workspace"),
	}

	local tbl26 = {
		MaxAcquireRange = 120,
		MaxKeepRange = 165,
		Smoothness = 16,
		MinZoom = 5.5,
		MaxZoom = 28,
		CamDistance = 11.5,
		CamHeight = 2.4,
		ShoulderOffset = 0.85,
		AimHeightOffset = 0.35,
		ReticleStuds = 7.2,
		SearchFolders = { "Live", "Dummies", "NPCs", "Enemies", "Training" },
	}

	local tbl27 = {
		on = false,
		locked = false,
		model = nil,
		part = nil,
		hum = nil,
		dir = nil,
		camDist = tbl26.CamDistance,
		conns = {},
		r = 255,
		g = 255,
		b = 255,
		showDpad = true,
	}

	local tbl43

	local function fn55()
	end

	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.IgnoreWater = true

	local function fn56()
		return Color3.fromRGB(tbl27.r, tbl27.g, tbl27.b)
	end

	local function fn57()
		if tbl27.onColor then
			tbl27.onColor(fn56())
		end

		if not tbl43 then
			return
		end

		local backgroundColor3 = fn56()

		for _, bar in ipairs(tbl43.bars) do
			if bar.Parent then
				bar.BackgroundColor3 = backgroundColor3
			end
		end

		for _, upPart in ipairs(tbl43.upParts) do
			if upPart.Parent then
				upPart.BackgroundColor3 = backgroundColor3
			end
		end
	end

	local function fn58(instance)
		if instance then
			local humanoidRootPart2 = instance:FindFirstChild("HumanoidRootPart")

			if not humanoidRootPart2 then
				humanoidRootPart2 = instance:FindFirstChild("UpperTorso")
				if not humanoidRootPart2 then
					return (instance:FindFirstChild("Torso"))
				end
			end

			return humanoidRootPart2
		end

		return nil
	end

	local function fn59(model, character)
		if model then
			if model.Parent then
				if model ~= character then
					if model:IsA("Model") then
						local humanoid2 = model:FindFirstChildOfClass("Humanoid")
						local v19 = fn58(model)

						if humanoid2 then
							if humanoid2.Health <= 0 then
								return false
							end

							if v19 then
								if v19.Parent then
									return true, v19, humanoid2
								end
								return false
							end

							return false
						end

						return false
					end

					return false
				end

				return false
			end

			return false
		end

		return false
	end

	local function fn60()
		local currentCamera = tbl25.World.CurrentCamera
		local character = localPlayer.Character
		local v19 = fn58(character)

		if currentCamera then
			if v19 then
				local position = currentCamera.CFrame.Position
				local lookVector = currentCamera.CFrame.LookVector
				local position2 = v19.Position
				local v23
				local v24
				local v25
				local huge = math.huge
				local tbl28 = {}

				local function fn61(arg)
					if not arg then
						return
					end

					if tbl28[arg] then
						return
					end
					tbl28[arg] = true
					local v20, v21, v22 = fn59(arg, character)
					if not v20 then
						return
					end

					local magnitude = (v21.Position - position2).Magnitude
					if tbl26.MaxAcquireRange < magnitude then
						return
					end

					if magnitude < 0.5 then
						return
					end
					local offset = v21.Position - position
					if offset.Magnitude < 0.1 then
						return
					end
					local n9 = (1 - math.clamp(lookVector:Dot(offset.Unit), -1, 1)) * 85 + magnitude * 0.25

					if n9 < huge then
						huge = n9
						v23 = arg
						v24 = v21
						v25 = v22
					end
				end

				for _, player in ipairs(tbl25.Players:GetPlayers()) do
					if player ~= localPlayer and player.Character then
						fn61(player.Character)
					end
				end

				for _, searchFolder in ipairs(tbl26.SearchFolders) do
					local instance = tbl25.World:FindFirstChild(searchFolder)

					if instance then
						for _, child in ipairs(instance:GetChildren()) do
							fn61(child)
						end
					end
				end

				for _, child in ipairs(tbl25.World:GetChildren()) do
					if child:IsA("Model") and not tbl25.Players:GetPlayerFromCharacter(child) then
						fn61(child)
					end
				end

				return v23, v24, v25
			end

			return nil
		end

		return nil
	end

	local function fn61()
		local v19 = tbl27

		do
			v19.locked = false
			local v20 = tbl27
			local v21 = tbl27
			local v22 = tbl27
			tbl27.model = nil
			v20.part = nil
			v21.hum = nil
			v22.dir = nil

			if tbl43 then
				tbl43.reticleGui.Enabled = false
				tbl43.reticleGui.Adornee = nil
			end
		end

		pcall(function()
			tbl25.Run:UnbindFromRenderStep("FantomConsoleLockCam")
		end)

		local currentCamera = tbl25.World.CurrentCamera

		if currentCamera then
			currentCamera.CameraType = Enum.CameraType.Custom
		end

		if tbl43 and tbl43.updateMobile then
			tbl43.updateMobile()
		end
	end

	local function fn62()
		pcall(function()
			tbl25.Run:UnbindFromRenderStep("FantomConsoleLockCam")
		end)

		tbl25.Run:BindToRenderStep("FantomConsoleLockCam", Enum.RenderPriority.Camera.Value + 1, function(arg)
			if flag then
				if tbl27.on then
					if tbl27.locked then
						local currentCamera = tbl25.World.CurrentCamera
						local character = localPlayer.Character
						local v19 = fn58(character)
						local humanoid2 = character and character:FindFirstChildOfClass("Humanoid")

						if currentCamera and v19 then
							if humanoid2 then
								if humanoid2.Health <= 0 then
									fn61()
									return
								end

								if tbl27.model and tbl27.model.Parent and tbl27.part and tbl27.part.Parent and tbl27.hum then
									if tbl27.hum.Health > 0 then
										local position = v19.Position
										local vector = tbl27.part.Position + Vector3.new(0, tbl26.AimHeightOffset, 0)
										if (vector - position).Magnitude > tbl26.MaxKeepRange then
											fn61()
											return
										end
										local vector2 = position + Vector3.new(0, tbl26.CamHeight, 0)
										local n9 = math.clamp(tbl27.camDist, tbl26.MinZoom, tbl26.MaxZoom)
										local offset = vector - vector2
										if offset.Magnitude < 0.25 then
											return
										end
										local unit = offset.Unit

										if not tbl27.dir then
											tbl27.dir = currentCamera.CFrame.LookVector.Unit
										end

										tbl27.dir = tbl27.dir:Lerp(
											unit,
											1 - math.exp(-tbl26.Smoothness * math.clamp(arg, 0.0041666666666666666, 0.1))
										).Unit

										local vector3 = Vector3.new(-tbl27.dir.Z, 0, tbl27.dir.X)
										local v20 = vector2 + (vector3.Magnitude > 0.0001 and vector3.Unit or Vector3.new(1, 0, 0)) * tbl26.ShoulderOffset
										local v21 = -tbl27.dir * n9
										raycastParams.FilterDescendantsInstances = { character, tbl27.model }
										local raycastResult = tbl25.World:Raycast(v20, v21, raycastParams)
										local v22 = raycastResult and raycastResult.Position + tbl27.dir * 0.6 or v20 + v21
										currentCamera.CameraType = Enum.CameraType.Custom
										currentCamera.CFrame = CFrame.lookAt(v22, vector)
										return
									end

									fn61()
									return
								end

								fn61()
								return
							end

							fn61()
							return
						end

						fn61()
						return
					end

					fn61()
					return
				end

				fn61()
				return
			end

			fn61()
		end)
	end

	local function fn63()
		if not (tbl27.on and tbl43) then
			return
		end

		if tbl27.locked then
			fn61()
			return
		end
		local model, part, hum = fn60()
		if not model then
			return
		end

		local currentCamera = tbl25.World.CurrentCamera
		local character = fn58(localPlayer.Character)

		if currentCamera and character then
			tbl27.camDist = math.clamp(
				(currentCamera.CFrame.Position - character.Position + Vector3.new(0, tbl26.CamHeight, 0)).Magnitude,
				tbl26.MinZoom,
				tbl26.MaxZoom
			)
		end

		tbl27.locked = true
		local v19 = tbl27
		local v20 = tbl27
		tbl27.model = model
		v19.part = part
		v20.hum = hum
		tbl27.dir = currentCamera and currentCamera.CFrame.LookVector.Unit or nil
		tbl43.reticleGui.Adornee = part
		tbl43.reticleGui.Enabled = true
		tbl43.reticleFrame.Size = UDim2.new(1.25, 0, 1.25, 0)

		tbl25.Tween:Create(
			tbl43.reticleFrame,
			TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Size = UDim2.new(1, 0, 1, 0) }
		):Play()

		fn62()

		if tbl43.updateMobile then
			tbl43.updateMobile()
		end
	end

	local function getTbl28()
		local ScreenGui2 = fn2("ScreenGui", {
			Name = "ConsoleLockOnUI",
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			DisplayOrder = 900,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			Parent = ScreenGui.Parent,
		})

		local result = { gui = ScreenGui2, bars = {}, upParts = {} }
		local backgroundColor3 = fn56()

		result.reticleGui = fn2("BillboardGui", {
			Name = "ConsoleLockReticle",
			Size = UDim2.fromScale(tbl26.ReticleStuds, tbl26.ReticleStuds),
			StudsOffset = Vector3.new(0, 0.35, 0),
			AlwaysOnTop = true,
			LightInfluence = 0,
			Active = false,
			Enabled = false,
			Parent = ScreenGui2,
		})

		result.reticleFrame = fn2("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			BackgroundTransparency = 1,
			Parent = result.reticleGui,
		})

		local function fn64(arg, arg2, arg3, arg4, arg5)
			local Frame10 = fn2("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(arg, arg2),
				Size = UDim2.fromScale(arg3, arg4),
				Rotation = arg5 or 0,
				BackgroundColor3 = backgroundColor3,
				BorderSizePixel = 0,
				Parent = result.reticleFrame,
			})

			fn2("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = Frame10 })
			result.bars[#result.bars + 1] = Frame10
		end

		fn64(0.5, 0.5, 0.19, 0.044, 0)
		fn64(0.5, 0.5, 0.044, 0.19, 0)
		fn64(0.332, 0.06, 0.248, 0.044, 0)
		fn64(0.06, 0.332, 0.044, 0.248, 0)
		fn64(0.14, 0.14, 0.258, 0.044, -45)
		fn64(0.668, 0.06, 0.248, 0.044, 0)
		fn64(0.94, 0.332, 0.044, 0.248, 0)
		fn64(0.86, 0.14, 0.258, 0.044, 45)
		fn64(0.332, 0.94, 0.248, 0.044, 0)
		fn64(0.06, 0.668, 0.044, 0.248, 0)
		fn64(0.14, 0.86, 0.258, 0.044, 45)
		fn64(0.668, 0.94, 0.248, 0.044, 0)
		fn64(0.94, 0.668, 0.044, 0.248, 0)
		fn64(0.86, 0.86, 0.258, 0.044, -45)

		result.dpad = fn2("Frame", {
			Name = "ConsoleDPadUp",
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -134),
			Size = UDim2.new(0, 38, 0, 38),
			BackgroundTransparency = 1,
			ZIndex = 10,
			Parent = ScreenGui2,
		})

		local function fn65(arg, arg2, arg3, arg4, arg5, arg6, backgroundColor32, arg7)
			local Frame10 = fn2("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(arg, arg2),
				Size = UDim2.fromOffset(arg5, arg6),
				BackgroundColor3 = backgroundColor32,
				BorderSizePixel = 0,
				ZIndex = 11,
				Parent = result.dpad,
			})

			fn3(Frame10, 2)

			local Frame11 = fn2("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(arg3, arg4),
				Size = UDim2.fromOffset(8, 8),
				Rotation = 45,
				BackgroundColor3 = backgroundColor32,
				BorderSizePixel = 0,
				ZIndex = 11,
				Parent = result.dpad,
			})

			if arg7 then
				result.upParts[#result.upParts + 1] = Frame10
				result.upParts[#result.upParts + 1] = Frame11
			end
		end

		fn65(0.5, 0.17, 0.5, 0.27, 11, 10, backgroundColor3, true)

		fn65(
			0.5,
			0.83,
			0.5,
			0.73,
			11,
			10,
			Color3.new(0.039215687662363052, 0.039215687662363052, 0.047058824449777603)
		)

		fn65(
			0.17,
			0.5,
			0.27,
			0.5,
			10,
			11,
			Color3.new(0.039215687662363052, 0.039215687662363052, 0.047058824449777603)
		)

		fn65(
			0.83,
			0.5,
			0.73,
			0.5,
			10,
			11,
			Color3.new(0.039215687662363052, 0.039215687662363052, 0.047058824449777603)
		)

		if tbl25.Input.TouchEnabled then
			local Frame10 = fn2("Frame", {
				Name = "MobileLockControls",
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -18, 0.55000001192092896, 0),
				Size = UDim2.new(0, 92, 0, 46),
				BackgroundColor3 = Color3.new(0.070588238537311554, 0.070588238537311554, 0.086274512112140656),
				BackgroundTransparency = 0.2,
				BorderSizePixel = 0,
				Parent = ScreenGui2,
			})

			fn3(Frame10, 23)
			local v19 = fn4(Frame10, Color3.new(1, 1, 1), 1.2, 0.65)

			local TextButton2 = fn2("TextButton", {
				Position = UDim2.new(0, 4, 0, 4),
				Size = UDim2.new(0, 54, 0, 38),
				BackgroundColor3 = Color3.new(0.14117647707462311, 0.14117647707462311, 0.17254902422428131),
				Text = "LOCK",
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				TextColor3 = Color3.new(1, 1, 1),
				AutoButtonColor = false,
				Parent = Frame10,
			})

			fn3(TextButton2, 19)

			local TextButton3 = fn2("TextButton", {
				Position = UDim2.new(0, 62, 0, 9),
				Size = UDim2.new(0, 26, 0, 28),
				BackgroundColor3 = Color3.new(0.54901963472366333, 0.15686275064945221, 0.18823529779911041),
				Text = "X",
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				TextColor3 = Color3.new(1, 1, 1),
				AutoButtonColor = false,
				Parent = Frame10,
			})

			fn3(TextButton3, 14)

			local function updateMobile()
				if not TextButton2.Parent then
					return
				end

				if tbl27.locked then
					TextButton2.Text = "ON"

					TextButton2.BackgroundColor3 = Color3.new(
						0.86274510622024536,
						0.20392157137393951,
						0.24313725531101227
					)

					v19.Color = Color3.new(1, 0.35294118523597717, 0.37254902720451355)
					return
				end

				TextButton2.Text = "LOCK"

				TextButton2.BackgroundColor3 = Color3.new(
					0.14117647707462311,
					0.14117647707462311,
					0.17254902422428131
				)

				v19.Color = Color3.new(1, 1, 1)
			end

			result.updateMobile = updateMobile
			local flag11 = false
			local v20
			local position3
			local position4
			local flag12 = false
			local inputBegan = TextButton2.InputBegan

			local function fn66(arg)
				local userInputType = arg.UserInputType
				if userInputType ~= Enum.UserInputType.Touch and userInputType ~= Enum.UserInputType.MouseButton1 then
					return
				end
				local position = arg.Position
				local position2 = Frame10.Position
				flag11 = true
				flag12 = false
				v20 = arg
				position3 = position
				position4 = position2
			end

			inputBegan:Connect(fn66)
			local conns = tbl27.conns
			local index = #tbl27.conns + 1

			local function onInputChanged(input)
				if flag11 and input == v20 then
					local offset = input.Position - position3

					if offset.Magnitude > 8 then
						flag12 = true

						Frame10.Position = UDim2.new(
							position4.X.Scale,
							position4.X.Offset + offset.X,
							position4.Y.Scale,
							position4.Y.Offset + offset.Y
						)
					end
				end
			end

			conns[index] = tbl25.Input.InputChanged:Connect(onInputChanged)
			local conns2 = tbl27.conns
			local index2 = #tbl27.conns + 1

			local function onInputEnded(input)
				if flag11 and input == v20 then
					flag11 = false
					v20 = nil

					if not flag12 then
						fn63()
					end
				end
			end

			conns2[index2] = tbl25.Input.InputEnded:Connect(onInputEnded)

			TextButton3.Activated:Connect(function()
				fn55(false)
				tbl27.disable()
			end)

			return result
		end

		return result
	end

	local function fn64()
		local screenGui = "ScreenGui"
		if not (tbl43 and tbl43.dpad.Parent) then
			return
		end

		tbl43.dpad.Visible = tbl27.showDpad
		local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
		local guiInset = tbl25.Gui:GetGuiInset()
		local magicHealth2
		local n9 = -8

		if playerGui then
			local bar = playerGui:FindFirstChild("Bar")

			local magicHealth = bar and bar:FindFirstChild(
				"MagicHealth",
				true
			) or playerGui:FindFirstChild("MagicHealth", true)

			magicHealth2 = nil

			if magicHealth then
				magicHealth2 = nil

				if magicHealth:IsA("GuiObject") then
					magicHealth2 = nil

					if magicHealth.Visible then
						magicHealth2 = nil

						if magicHealth.AbsoluteSize.X > 40 then
							local v19 = magicHealth:FindFirstAncestorOfClass(screenGui)

							if v19 then
								magicHealth2 = nil

								if v19.Enabled then
									magicHealth2 = magicHealth
								end
							else
								magicHealth2 = magicHealth
							end
						end
					end
				end
			end

			if magicHealth2 then
				if not magicHealth2 then
					tbl43.dpad.Position = UDim2.new(0.5, 0, 1, -134)
					return
				end
			else
				local hotbar = playerGui:FindFirstChild("Hotbar", true)

				if hotbar and hotbar:IsA("GuiObject") and hotbar.Visible and hotbar.AbsoluteSize.Y > 10 then
					local v19 = hotbar:FindFirstAncestorOfClass(screenGui)

					if v19 then
						if v19.Enabled then
							n9 = -40
							magicHealth2 = hotbar
						else
							tbl43.dpad.Position = UDim2.new(0.5, 0, 1, -134)
							return
						end
					else
						n9 = -40
						magicHealth2 = hotbar
					end
				else
					tbl43.dpad.Position = UDim2.new(0.5, 0, 1, -134)
					return
				end
			end
		else
			tbl43.dpad.Position = UDim2.new(0.5, 0, 1, -134)
			return
		end

		local v19 = magicHealth2:FindFirstAncestorOfClass(screenGui)
		local x, n10
		local n11
		local n12
		local n13
		local n14
		local n15
		local n16
		local n17

		if v19 and not v19.IgnoreGuiInset then
			x = guiInset.X

			if x then
				if v19.IgnoreGuiInset then
					n10 = 0
				else
					n10 = guiInset.Y

					if not n10 then
						n11 = 0

						tbl43.dpad.Position = UDim2.fromOffset(
							magicHealth2.AbsolutePosition.X + magicHealth2.AbsoluteSize.X * 0.5 + x,
							magicHealth2.AbsolutePosition.Y + n11 + n9
						)

						return
					end
				end
			else
				x = 0

				if v19 then
					if v19.IgnoreGuiInset then
						n12 = 0

						tbl43.dpad.Position = UDim2.fromOffset(
							magicHealth2.AbsolutePosition.X + magicHealth2.AbsoluteSize.X * 0.5 + x,
							magicHealth2.AbsolutePosition.Y + n12 + n9
						)

						return
					else
						n10 = guiInset.Y

						if not n10 then
							n13 = 0

							tbl43.dpad.Position = UDim2.fromOffset(
								magicHealth2.AbsolutePosition.X + magicHealth2.AbsoluteSize.X * 0.5 + x,
								magicHealth2.AbsolutePosition.Y + n13 + n9
							)

							return
						end
					end
				else
					n14 = 0

					tbl43.dpad.Position = UDim2.fromOffset(
						magicHealth2.AbsolutePosition.X + magicHealth2.AbsoluteSize.X * 0.5 + x,
						magicHealth2.AbsolutePosition.Y + n14 + n9
					)

					return
				end
			end
		else
			x = 0

			if v19 then
				if v19.IgnoreGuiInset then
					n15 = 0

					tbl43.dpad.Position = UDim2.fromOffset(
						magicHealth2.AbsolutePosition.X + magicHealth2.AbsoluteSize.X * 0.5 + x,
						magicHealth2.AbsolutePosition.Y + n15 + n9
					)

					return
				else
					n10 = guiInset.Y

					if not n10 then
						n16 = 0

						tbl43.dpad.Position = UDim2.fromOffset(
							magicHealth2.AbsolutePosition.X + magicHealth2.AbsoluteSize.X * 0.5 + x,
							magicHealth2.AbsolutePosition.Y + n16 + n9
						)

						return
					end
				end
			else
				n17 = 0

				tbl43.dpad.Position = UDim2.fromOffset(
					magicHealth2.AbsolutePosition.X + magicHealth2.AbsoluteSize.X * 0.5 + x,
					magicHealth2.AbsolutePosition.Y + n17 + n9
				)

				return
			end
		end

		tbl43.dpad.Position = UDim2.fromOffset(
			magicHealth2.AbsolutePosition.X + magicHealth2.AbsoluteSize.X * 0.5 + x,
			magicHealth2.AbsolutePosition.Y + n10 + n9
		)
	end

	local function enable()
		if tbl27.on then
			return
		end
		tbl27.on = true

		local function IsConsoleLocked()
			local on = flag

			if on then
				on = tbl27.on
				if on then
					return tbl27.locked
				end
			end

			return on
		end

		tbl2.IsConsoleLocked = IsConsoleLocked
		tbl43 = getTbl28()
		fn57()

		task.spawn(function()
			while flag and tbl27.on and tbl43 and tbl43.dpad.Parent do
				pcall(fn64)
				task.wait(0.25)
			end
		end)

		local conns = tbl27.conns
		local index = #tbl27.conns + 1
		local inputChanged = tbl25.Input.InputChanged

		local function fn65(arg, arg2)
			if tbl27.locked then
				if arg2 then
					return
				end

				if arg.UserInputType ~= Enum.UserInputType.MouseWheel then
					return
				end
				tbl27.camDist = math.clamp(tbl27.camDist - arg.Position.Z * 1.5, tbl26.MinZoom, tbl26.MaxZoom)
			end
		end

		conns[index] = inputChanged:Connect(fn65)
		local conns2 = tbl27.conns
		local index2 = #tbl27.conns + 1

		local function onTouchPinch(arg, arg2, arg3, arg4, arg5)
			if tbl27.locked then
				if arg5 then
					return
				end

				if type(arg2) ~= "number" or not (arg2 > 0) then
					return
				end

				tbl27.camDist = math.clamp(
					tbl27.camDist / (1 + (arg2 - 1) * 0.25),
					tbl26.MinZoom,
					tbl26.MaxZoom
				)
			end
		end

		conns2[index2] = tbl25.Input.TouchPinch:Connect(onTouchPinch)
		local conns3 = tbl27.conns
		local index3 = #tbl27.conns + 1

		local function onCharacterAdded()
			if tbl27.locked then
				fn61()
			end
		end

		conns3[index3] = localPlayer.CharacterAdded:Connect(onCharacterAdded)
	end

	tbl27.enable = enable

	function tbl27.disable()
		if not tbl27.on then
			return
		end

		fn61()
		tbl27.on = false

		for _, conn in ipairs(tbl27.conns) do
			pcall(function()
				conn:Disconnect()
			end)
		end

		table.clear(tbl27.conns)

		if tbl43 and tbl43.gui then
			pcall(function()
				tbl43.gui:Destroy()
			end)
		end

		tbl43 = nil
	end

	tbl8[#tbl8 + 1] = function()
		tbl27.disable()
	end

	fn55 = fn35("Console Lock-On", "Locks the camera onto the player or enemy nearest your crosshair with the console style lock icon. Set a Console Lock Key below, or use the on-screen LOCK button on mobile", false, function(arg)
		if arg then
			tbl27.enable()
			return
		end
		tbl27.disable()
	end, "cl_on")

	count += 1

	tbl2.MakeKeyRow(movement2, count, "Console Lock Key", "Press a key to lock onto the nearest player or enemy and press it again to unlock. Esc clears it", "cl_lockkey", "Console Lock Key", nil, function()
		fn63()
	end)

	count += 1

	tbl2.MakeKeyRow(movement2, count, "Console Lock On/Off Key", "Press a key to turn Console Lock-On on or off without opening the hub. Esc clears it", "cl_togglekey", "Console Lock On/Off Key", nil, function()
		local on = tbl27.on
		fn55(not on)
		local str2

		if on then
			tbl27.disable()
			str2 = "Console Lock OFF"
		else
			tbl27.enable()
			str2 = "Console Lock ON"
		end

		fn15(str2)
	end)

	fn35("D-Pad Icon", "Shows the small console D-Pad Up icon above your Ult bar", true, function(showDpad)
		tbl27.showDpad = showDpad

		if tbl43 then
			tbl43.dpad.Visible = showDpad
		end
	end, "cl_dpad")

	fn36("Icon Size", "Size of the lock-on symbol in studs, it still shrinks when the enemy is far", {
		val = tbl26.ReticleStuds,
		min = 3,
		max = 14,
		step = 0.2,
		saveKey = "cl_size",
		set = function(reticleStuds)
			tbl26.ReticleStuds = reticleStuds

			if tbl43 then
				tbl43.reticleGui.Size = UDim2.fromScale(reticleStuds, reticleStuds)
			end
		end,
	})

	fn36("Lock Smoothness", "How fast the camera follows the target, higher is snappier", {
		val = tbl26.Smoothness,
		min = 4,
		max = 40,
		step = 1,
		saveKey = "cl_smooth",
		set = function(Smoothness)
			tbl26.Smoothness = Smoothness
		end,
	})

	fn36("Lock Range", "Farthest enemy the lock can pick (studs)", {
		val = tbl26.MaxAcquireRange,
		min = 30,
		max = 300,
		step = 5,
		saveKey = "cl_range",
		set = function(maxAcquireRange)
			tbl26.MaxAcquireRange = maxAcquireRange
			tbl26.MaxKeepRange = maxAcquireRange + 45
		end,
	})

	local iconColorRed = fn36("Icon Color Red", "Red amount of the lock-on symbol color (0 to 255)", {
		val = 255,
		min = 0,
		max = 255,
		step = 5,
		saveKey = "cl_r",
		set = function(r)
			tbl27.r = r
			fn57()
		end,
	})

	local iconColorGreen = fn36("Icon Color Green", "Green amount of the lock-on symbol color (0 to 255)", {
		val = 255,
		min = 0,
		max = 255,
		step = 5,
		saveKey = "cl_g",
		set = function(g)
			tbl27.g = g
			fn57()
		end,
	})

	local iconColorBlue = fn36("Icon Color Blue", "Blue amount of the lock-on symbol color (0 to 255)", {
		val = 255,
		min = 0,
		max = 255,
		step = 5,
		saveKey = "cl_b",
		set = function(b)
			tbl27.b = b
			fn57()
		end,
	})

	local Parent = getFrame10(
		"Icon Color Presets",
		"Tap a color for the lock-on symbol and the D-Pad Up icon",
		232
	)

	local Frame10 = fn2("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.new(0, 232, 0, 24),
		BackgroundTransparency = 1,
		Parent = Parent,
	})

	local Frame11 = fn2("Frame", {
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(0, 24, 0, 24),
		BackgroundColor3 = fn56(),
		BorderSizePixel = 0,
		Parent = Frame10,
	})

	fn3(Frame11, 6)
	fn4(Frame11, tbl4.Stroke, 1)

	function tbl27.onColor(BackgroundColor3)
		Frame11.BackgroundColor3 = BackgroundColor3
	end

	for i, v19 in ipairs({
		{ 255, 255, 255 },
		{ 255, 60, 70 },
		{ 255, 150, 40 },
		{ 255, 225, 60 },
		{ 70, 230, 110 },
		{ 60, 220, 255 },
		{ 70, 120, 255 },
		{ 180, 90, 255 },
		{ 255, 110, 190 },
	}) do
		local TextButton2 = fn2("TextButton", {
			Position = UDim2.fromOffset(32 + (i - 1) * 22, 3),
			Size = UDim2.new(0, 18, 0, 18),
			Text = "",
			BackgroundColor3 = Color3.fromRGB(v19[1], v19[2], v19[3]),
			AutoButtonColor = false,
			Parent = Frame10,
		})

		fn3(TextButton2, 9)
		fn4(TextButton2, tbl4.Stroke, 1)

		fn(TextButton2.Activated, function()
			iconColorRed(v19[1])
			iconColorGreen(v19[2])
			iconColorBlue(v19[3])
		end)
	end

	movement2 = visuals
	local tbl28 = {}
	local tbl29 = {}
	local flag11 = false

	local function fn65(adornee)
		if tbl28[adornee] then
			return
		end
		local highlight = Instance.new("Highlight")
		highlight.FillColor = Color3.new(1, 0.40000000596046448, 0.80000001192092896)
		highlight.FillTransparency = 0.5
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Adornee = adornee
		highlight.Parent = adornee
		tbl28[adornee] = highlight
	end

	local function fn66(arg)
		if tbl28[arg] then
			tbl28[arg]:Destroy()
			tbl28[arg] = nil
		end

		if tbl29[arg] then
			for _, connection8 in ipairs(tbl29[arg]) do
				pcall(function()
					connection8:Disconnect()
				end)
			end

			tbl29[arg] = nil
		end
	end

	local function fn67(instance)
		for _, child in ipairs(instance:GetChildren()) do
			if child:IsA("Accessory") and child.Name == "Counter" then
				return true
			end
		end

		return false
	end

	local function fn68(arg)
		if tbl29[arg] then
			return
		end

		if fn67(arg) then
			fn65(arg)
		end

		tbl29[arg] = {
			arg.ChildAdded:Connect(function(child)
				if flag11 and child:IsA("Accessory") and child.Name == "Counter" then
					fn65(arg)
				end
			end),
			arg.ChildRemoved:Connect(function(child)
				if child:IsA("Accessory") and child.Name == "Counter" and tbl28[arg] then
					tbl28[arg]:Destroy()
					tbl28[arg] = nil
				end
			end),
		}
	end

	local function fn69(player)
		if player == localPlayer then
			return
		end

		fn(player.CharacterAdded, function(arg)
			if flag11 then
				fn68(arg)
			end
		end)

		fn(player.CharacterRemoving, function(arg)
			fn66(arg)
		end)
	end

	for _, player in ipairs(Players:GetPlayers()) do
		fn69(player)
	end

	fn(Players.PlayerAdded, fn69)
	local flag12 = false

	local function fn70(parent, arg)
		local espHighlight = parent:FindFirstChild("ESP_Highlight")

		if arg then
			if not espHighlight then
				local highlight = Instance.new("Highlight")
				highlight.Name = "ESP_Highlight"
				highlight.FillColor = Color3.new(1, 0, 0)
				highlight.FillTransparency = 0.5
				highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				highlight.Parent = parent
			end
		elseif espHighlight then
			espHighlight:Destroy()
		end
	end

	local tbl30

	local function fn71(arg)
		if arg then
			if not tbl30 then
				tbl30 = { Lighting.Brightness, Lighting.FogEnd, Lighting.GlobalShadows }
			end

			Lighting.Brightness = 2
			Lighting.FogEnd = 100000
			Lighting.GlobalShadows = false
			return
		end

		if not tbl30 then
			return
		end

		local Lighting2 = Lighting
		local Lighting3 = Lighting
		local Brightness = tbl30[1]
		local FogEnd = tbl30[2]
		local GlobalShadows = tbl30[3]
		Lighting.Brightness = Brightness
		Lighting2.FogEnd = FogEnd
		Lighting3.GlobalShadows = GlobalShadows
		tbl30 = nil
	end

	fn33("ESP")

	fn35("Counter ESP", "Highlights players wearing the Counter accessory", false, function(arg)
		flag11 = arg

		if arg then
			for _, player in ipairs(Players:GetPlayers()) do
				if player ~= localPlayer and player.Character then
					fn68(player.Character)
				end
			end

			return
		end

		for k in pairs(tbl28) do
			fn66(k)
		end

		for k in pairs(tbl29) do
			fn66(k)
		end
	end)

	fn35("Player ESP", "Red highlight on every player, visible through walls", false, function(arg)
		flag12 = arg

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer and player.Character then
				fn70(player.Character, arg)
			end
		end
	end)

	local function fn72(player)
		if player ~= localPlayer then
			fn(player.CharacterAdded, function(arg)
				task.wait(0.3)

				if flag12 then
					fn70(arg, true)
				end
			end)
		end
	end

	for _, player in ipairs(Players:GetPlayers()) do
		fn72(player)
	end

	fn(Players.PlayerAdded, fn72)
	fn33("LIGHTING")
	fn35("Fullbright", "Bright map with no fog and no shadows", false, fn71)
	local val2 = 170
	local flag13 = false
	local tbl31 = {}
	local tbl32 = {}
	local tbl33
	local atmosphere
	local tbl34 = { "SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp" }

	local function fn73()
		if not flag13 then
			return
		end

		local color = Color3.fromRGB(val2, val2, val2)

		if atmosphere then
			local atmosphere2 = atmosphere
			atmosphere.Color = color
			atmosphere2.Decay = color
		end

		local n9 = math.floor(val2 * 0.8)

		pcall(function()
			Lighting.Ambient = Color3.fromRGB(n9, n9, n9)
			Lighting.OutdoorAmbient = Color3.fromRGB(n9, n9, n9)
		end)
	end

	local function fn74(arg)
		flag13 = arg

		if arg then
			tbl33 = tbl33 or { Lighting.ClockTime, Lighting.Ambient, Lighting.OutdoorAmbient, Lighting.FogColor, Lighting.FogEnd }

			for _, child in ipairs(Lighting:GetChildren()) do
				if child:IsA("Sky") and not tbl31[child] then
					local tbl35 = {}

					for _, v19 in ipairs(tbl34) do
						tbl35[v19] = child[v19]
						child[v19] = ""
					end

					local function fn75()
						child.StarCount = 0
					end

					pcall(fn75)
					tbl31[child] = tbl35
				elseif child:IsA("Atmosphere") and child ~= atmosphere and tbl32[child] == nil then
					tbl32[child] = child.Parent
					child.Parent = nil
				end
			end

			local function fn75()
				local Lighting2 = Lighting
				Lighting2.ClockTime = 14
			end

			pcall(fn75)

			if not atmosphere then
				atmosphere = Instance.new("Atmosphere")
				atmosphere.Name = "FantomGraySky"
				local atmosphere2 = atmosphere
				local atmosphere3 = atmosphere
				local atmosphere4 = atmosphere
				atmosphere.Density = 0.3
				atmosphere2.Offset = 1
				atmosphere3.Glare = 0
				atmosphere4.Haze = 0
			end

			atmosphere.Parent = Lighting
			fn73()
			return
		end

		if atmosphere then
			atmosphere.Parent = nil
		end

		for k, v19 in pairs(tbl31) do
			if k.Parent then
				for k2, v20 in pairs(v19) do
					k[k2] = v20
				end
			end
		end

		for k, parent in pairs(tbl32) do
			local function fn75()
				local k2 = k
				k2.Parent = parent
			end

			pcall(fn75)
		end

		tbl31 = {}
		tbl32 = {}
		if not tbl33 then
			return
		end

		local function fn75()
			local Lighting2 = Lighting
			local Lighting3 = Lighting
			local ClockTime = tbl33[1]
			local Ambient = tbl33[2]
			local OutdoorAmbient = tbl33[3]
			Lighting.ClockTime = ClockTime
			Lighting2.Ambient = Ambient
			Lighting3.OutdoorAmbient = OutdoorAmbient
			local Lighting4 = Lighting
			local FogColor = tbl33[4]
			local FogEnd = tbl33[5]
			Lighting.FogColor = FogColor
			Lighting4.FogEnd = FogEnd
		end

		pcall(fn75)
		tbl33 = nil
	end

	fn35(
		"Gray Sky",
		"A flat gray daytime sky instead of night. Turn off to bring the old sky back",
		false,
		fn74
	)

	fn36("Gray Shade", "How light the gray is (60 dark gray to 230 light gray)", {
		val = val2,
		min = 60,
		max = 230,
		step = 10,
		set = function(arg)
			val2 = arg
			fn73()
		end,
	})

	tbl8[#tbl8 + 1] = function()
		pcall(fn74, false)

		if atmosphere then
			atmosphere:Destroy()
		end
	end

	fn33("POTATO MODE")
	local instance = Lighting
	local tbl35 = { ParticleEmitter = true, Trail = true, Smoke = true, Fire = true, Sparkles = true, Beam = true }

	local tbl36 = {
		BlurEffect = true,
		BloomEffect = true,
		SunRaysEffect = true,
		DepthOfField = true,
		ColorCorrectionEffect = true,
	}

	local tbl37 = {}
	local tbl38 = {}
	local tbl39 = {}
	local tbl40 = {}
	local globalShadows
	local tbl41
	local qualityLevel
	local connection8

	local function fn75(basePart)
		if tbl37.particles and tbl35[basePart.ClassName] then
			if tbl39[basePart] == nil then
				tbl39[basePart] = basePart.Enabled
			end

			basePart.Enabled = false
			return
		end

		if tbl37.plastic and basePart:IsA("BasePart") and not basePart:IsA("Terrain") then
			if tbl38[basePart] == nil then
				tbl38[basePart] = { basePart.Material, basePart.CastShadow, basePart.Reflectance }
			end

			basePart.Material = Enum.Material.SmoothPlastic
			basePart.Reflectance = 0
			basePart.CastShadow = false
		end
	end

	local function fn76()
		if (tbl37.plastic or tbl37.particles) and not connection8 then
			connection8 = workspace.DescendantAdded:Connect(function(descendant)
				pcall(fn75, descendant)
			end)

			return
		end

		if tbl37.plastic or tbl37.particles or not connection8 then
			return
		end
		connection8:Disconnect()
		connection8 = nil
	end

	local function fn77()
		task.spawn(function()
			local count2 = 0

			for _, descendant in ipairs(workspace:GetDescendants()) do
				if tbl37.plastic or tbl37.particles then
					pcall(fn75, descendant)
					count2 += 1

					if count2 % 400 == 0 then
						task.wait()
					end

					continue
				end

				return
			end
		end)
	end

	local handlers = {
		plastic = function(plastic)
			tbl37.plastic = plastic

			if plastic then
				fn77()
			else
				for k, v19 in pairs(tbl38) do
					if k.Parent then
						pcall(function()
							local k2 = k
							local k3 = k
							local Material = v19[1]
							local CastShadow = v19[2]
							local Reflectance = v19[3]
							k.Material = Material
							k2.CastShadow = CastShadow
							k3.Reflectance = Reflectance
						end)
					end
				end

				tbl38 = {}
			end

			fn76()
		end,
		particles = function(particles)
			tbl37.particles = particles

			if particles then
				fn77()
			else
				for k, Enabled in pairs(tbl39) do
					if k.Parent then
						pcall(function()
							k.Enabled = Enabled
						end)
					end
				end

				tbl39 = {}
			end

			fn76()
		end,
		shadows = function(shadows)
			tbl37.shadows = shadows

			if shadows then
				if globalShadows == nil then
					globalShadows = instance.GlobalShadows
				end

				pcall(function()
					instance.GlobalShadows = false
				end)

				return
			end

			if globalShadows ~= nil then
				pcall(function()
					instance.GlobalShadows = globalShadows
				end)

				globalShadows = nil
			end
		end,
		post = function(post)
			tbl37.post = post

			if post then
				for _, child in ipairs(instance:GetChildren()) do
					if tbl36[child.ClassName] then
						if tbl40[child] == nil then
							tbl40[child] = child.Enabled
						end

						pcall(function()
							child.Enabled = false
						end)
					end
				end

				return
			end

			for k, Enabled in pairs(tbl40) do
				if k.Parent then
					pcall(function()
						k.Enabled = Enabled
					end)
				end
			end

			tbl40 = {}
		end,
		water = function(water)
			tbl37.water = water
			local terrain = workspace:FindFirstChildOfClass("Terrain")
			if not terrain then
				return
			end

			if water then
				if not tbl41 then
					tbl41 = { terrain.WaterWaveSize, terrain.WaterReflectance }
				end

				pcall(function()
					local terrain2 = terrain
					terrain.WaterWaveSize = 0
					terrain2.WaterReflectance = 0
				end)

				return
			end

			if not tbl41 then
				return
			end

			pcall(function()
				local terrain2 = terrain
				local WaterWaveSize = tbl41[1]
				local WaterReflectance = tbl41[2]
				terrain.WaterWaveSize = WaterWaveSize
				terrain2.WaterReflectance = WaterReflectance
			end)

			tbl41 = nil
		end,
		quality = function(quality)
			tbl37.quality = quality

			if quality then
				if not qualityLevel then
					pcall(function()
						qualityLevel = settings().Rendering.QualityLevel
					end)
				end

				pcall(function()
					settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
				end)

				return
			end

			if qualityLevel then
				pcall(function()
					settings().Rendering.QualityLevel = qualityLevel
				end)

				qualityLevel = nil
			end
		end,
	}

	local tbl42 = { "plastic", "particles", "shadows", "post", "water", "quality" }
	local handlers2 = {}

	fn35("Potato Mode (all)", "Turns every option below on or off in one go. Everything is restored when off", false, function(arg)
		for _, v19 in ipairs(tbl42) do
			if handlers2[v19] then
				handlers2[v19](arg)
			end

			handlers[v19](arg)
		end
	end)

	local plastic = fn35(
		"Smooth Plastic",
		"Every part becomes flat SmoothPlastic with no reflections or shadows",
		false,
		handlers.plastic
	)

	handlers2.plastic = plastic

	local particles = fn35(
		"No Particles",
		"Turns off particles, trails, smoke, fire and beams, including new ones in fights",
		false,
		handlers.particles
	)

	handlers2.particles = particles

	local shadows = fn35(
		"No Shadows",
		"Turns global shadows off",
		false,
		handlers.shadows
	)

	handlers2.shadows = shadows

	local post = fn35(
		"No Post Effects",
		"Turns off blur, bloom, sun rays, depth of field and color correction",
		false,
		handlers.post
	)

	handlers2.post = post

	local water = fn35(
		"Flat Water",
		"No waves and no reflections on the water",
		false,
		handlers.water
	)

	handlers2.water = water

	local quality = fn35(
		"Lowest Quality Level",
		"Sets the Roblox graphics quality to 1",
		false,
		handlers.quality
	)

	handlers2.quality = quality

	tbl8[#tbl8 + 1] = function()
		if connection8 then
			connection8:Disconnect()
			connection8 = nil
		end

		for _, v19 in ipairs(tbl42) do
			pcall(handlers[v19], false)
		end
	end

	fn33("ANTI-LAG")

	fn35("Disable Shadows", "Turns global shadows off", false, function(arg)
		Lighting.GlobalShadows = not arg
	end)

	log("Disable Meshes", "Deletes every mesh in the map", function()
		local count2 = 0

		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("MeshPart") or descendant:IsA("SpecialMesh") then
				pcall(function()
					descendant:Destroy()
				end)

				count2 += 1
			end
		end

		fn15(count2 .. " meshes removed")
	end)

	log("Disable Textures", "Deletes every texture and decal", function()
		local count2 = 0

		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("Texture") or descendant:IsA("Decal") then
				pcall(function()
					descendant:Destroy()
				end)

				count2 += 1
			end
		end

		fn15(count2 .. " textures removed")
	end)

	log("Low Poly Mode", "Makes every part plain plastic", function()
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("BasePart") then
				pcall(function()
					descendant.Material = Enum.Material.Plastic
					descendant.Reflectance = 0
				end)
			end
		end

		fn15("Low poly applied")
	end)

	log("Reduce Lag (Max)", "Deletes textures, particles, trails, smoke, fire and beams", function()
		for _, descendant in ipairs(workspace:GetDescendants()) do
			pcall(function()
				if descendant:IsA("Decal") or descendant:IsA("Texture") or descendant:IsA("ParticleEmitter") then
					descendant:Destroy()
					return
				end

				if descendant:IsA("Trail") then
					descendant:Destroy()
					return
				end

				if descendant:IsA("Smoke") then
					descendant:Destroy()
					return
				end

				if descendant:IsA("Fire") then
					descendant:Destroy()
					return
				end

				if descendant:IsA("Beam") then
					descendant:Destroy()
				end
			end)
		end

		fn15("Max reduce applied")
	end)

	tbl8[#tbl8 + 1] = function()
		local v19 = tbl20


		local v20 = tbl20
		v19.noclip = false
		v20.velocidadActiva = false
		fn38()
		fn39()
		flag7 = false
		flag6 = false

		if connection then
			connection:Disconnect()
		end

		if connection2 then
			connection2:Disconnect()
		end

		pcall(function()
			if tbl21.dash then
				workspace:SetAttribute("EffectAffects", tbl21.dash[1])
				workspace:SetAttribute("NoDashCooldown", tbl21.dash[2])
			end

			if tbl21.fatiga then
				workspace:SetAttribute("NoFatigue", tbl21.fatiga[1])
			end
		end)

		for k in pairs(tbl28) do
			fn66(k)
		end

		for k in pairs(tbl29) do
			fn66(k)
		end

		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then
				fn70(player.Character, false)
			end
		end

		fn71(false)
		local humanoid2 = fn37()

		if humanoid2 then
			humanoid2.WalkSpeed = 16
		end
	end
end

fn31()
local flag6 = false
local Text = "Welcome To Fantom Hub"
local n8 = 0.07
local n9 = 2.9

local function fn32(arg)
	local n10 = 1.07
	local n11 = math.clamp((-0.07) + arg * n10, 0.001, 0.996)
	local clamp = math.clamp
	local v19 = n8
	do
		local n12 = clamp(n11 + v19, n11 + 0.002, 0.999)
		return NumberSequence.new({ tbl5.ns(0, 0), tbl5.ns(n11, 0), tbl5.ns(n12, 1), tbl5.ns(1, 1) })
	end
end

function tbl2.PlayWelcome(arg)
	if flag6 then
		if arg then
			arg()
			return
		end
		return
	end

	local uIGradient = "UIGradient"

	if flag then
		flag6 = true
		local flag7 = false

		local n10 = math.clamp(
			(workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)).X * 0.62,
			300,
			860
		)

		local n11 = n10 / 6.2

		local TextButton2 = fn2("TextButton", {
			Name = "Welcome",
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			ZIndex = 100,
			Parent = ScreenGui,
		})

		local function fn33()
			flag7 = true
		end

		fn(TextButton2.Activated, fn33)

		local Frame10 = fn2("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.fromOffset(n10, n11),
			BackgroundTransparency = 1,
			ZIndex = 102,
			Parent = TextButton2,
		})

		local colorSequence = ColorSequence.new({ tbl5.kp(0, 255, 150, 160), tbl5.kp(0.45, 238, 30, 58), tbl5.kp(1, 150, 8, 30) })

		local CanvasGroup = fn2("CanvasGroup", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			GroupTransparency = 0.5,
			Parent = Frame10,
		})

		local CanvasGroup2 = fn2(
			"CanvasGroup",
			{ Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Parent = Frame10 }
		)

		fn2(uIGradient, { Rotation = 90, Color = colorSequence, Parent = CanvasGroup })
		fn2(uIGradient, { Rotation = 90, Color = colorSequence, Parent = CanvasGroup2 })
		local tbl20 = {}

		local function fn34(arg2, Parent, arg3)
			local TextLabel = fn2("TextLabel", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				Text = Text,
				Font = Enum.Font.Fondamento,
				TextScaled = true,
				TextColor3 = Color3.new(1, 1, 1),
				TextXAlignment = Enum.TextXAlignment.Center,
				Parent = Parent,
			})

			fn2("UITextSizeConstraint", { MaxTextSize = 120, Parent = TextLabel })
			tbl20[#tbl20 + 1] = fn2("UIGradient", { Transparency = fn32(0), Parent = TextLabel })

			if arg3 then
				local UIStroke = fn2("UIStroke", {
					Color = Color3.new(1, 1, 1),
					Thickness = 7,
					Transparency = 0.6,
					LineJoinMode = Enum.LineJoinMode.Round,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
					Parent = TextLabel,
				})

				tbl20[#tbl20 + 1] = fn2("UIGradient", { Transparency = fn32(0), Parent = UIStroke })
			end

			return 315174399
		end

		fn34(fn34(5233479, CanvasGroup, true), CanvasGroup2, false)

		TweenService:Create(
			CanvasGroup,
			TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
			{ GroupTransparency = 0.72 }
		):Play()

		local Frame11 = fn2("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(0, n11 / 2),
			Size = UDim2.fromOffset(math.max(16, n11 * 0.4), n11 * 1.1),
			BackgroundColor3 = Color3.new(1, 0.27450981736183167, 0.35294118523597717),
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 103,
			Parent = Frame10,
		})

		fn2(uIGradient, {
			Transparency = NumberSequence.new({ tbl5.ns(0, 1), tbl5.ns(0.5, 0.65), tbl5.ns(1, 1) }),
			Parent = Frame11,
		})

		local Frame12 = fn2("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, 2, 0.75, 0),
			BackgroundColor3 = Color3.new(1, 0.88627451658248901, 0.90196079015731812),
			BorderSizePixel = 0,
			Parent = Frame11,
		})

		fn2(uIGradient, {
			Rotation = 90,
			Transparency = NumberSequence.new({ tbl5.ns(0, 1), tbl5.ns(0.5, 0.05), tbl5.ns(1, 1) }),
			Parent = Frame12,
		})

		local TextLabel = fn2("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -22),
			Size = UDim2.new(0, 240, 0, 16),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			TextTransparency = 1,
			Text = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and "tap to skip" or "click to skip",
			TextColor3 = Color3.new(0.43137255311012268, 0.43921568989753723, 0.49019607901573181),
			ZIndex = 102,
			Parent = TextButton2,
		})

		local function fn35()
			pcall(function()
				fn5(TextButton2, 0.5, { BackgroundTransparency = 0.1 })
				fn5(TextLabel, 0.8, { TextTransparency = 0.45 })
				local now2 = os.clock()

				while flag and not flag7 and os.clock() - now2 < 0.5 do
					task.wait(0.03)
				end

				Frame11.Visible = true
				local now3 = os.clock()

				while flag and not flag7 do
					local n12 = (os.clock() - now3) / n9

					if not (n12 >= 1) then
						local value = TweenService:GetValue(n12, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
						local Transparency = fn32(value)

						for _, v19 in ipairs(tbl20) do
							v19.Transparency = Transparency
						end

						local v19 = (-0.07) + value * 1.07 + 0.035
						local n13 = n11 / 2
						Frame11.Position = UDim2.fromOffset(math.clamp(v19, 0, 1) * n10, n13)
						RunService.RenderStepped:Wait()
						continue
					end

					break
				end

				for _, v19 in ipairs(tbl20) do
					v19.Transparency = NumberSequence.new(0)
				end

				Frame11.Visible = false
				local now4 = os.clock()

				while flag and not flag7 and os.clock() - now4 < 0.7 do
					task.wait(0.03)
				end
			end)

			pcall(function()
				if arg then
					arg()
				end
			end)

			fn5(TextLabel, 0.25, { TextTransparency = 1 })
			fn5(CanvasGroup2, 0.85, { GroupTransparency = 1 }, Enum.EasingStyle.Quad)
			fn5(CanvasGroup, 0.7, { GroupTransparency = 1 }, Enum.EasingStyle.Quad)
			fn5(TextButton2, 0.75, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)
			task.wait(0.95)

			pcall(function()
				TextButton2:Destroy()
			end)
		end

		task.spawn(fn35)
		return
	end

	if arg then
		arg()
	end
end

tbl8[#tbl8 + 1] = function()
	flag6 = true
end

local Image = "rbxassetid://100377985804716"
local flag7 = false

task.spawn(function()
	pcall(function()
		game:GetService("ContentProvider"):PreloadAsync({ "rbxassetid://100377985804716" })
	end)
end)

local function Jumpscare()
	if flag7 then
		return
	end

	if not flag then
		return
	end

	flag7 = true

	local ScreenGui2 = fn2("ScreenGui", {
		Name = "FantomScare",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 2e9,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		Parent = ScreenGui.Parent or CoreGui,
	})

	local flag8 = false

	local TextButton2 = fn2("TextButton", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		Parent = ScreenGui2,
	})

	local ImageLabel2 = fn2("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundTransparency = 1,
		Image = Image,
		ScaleType = Enum.ScaleType.Crop,
		ImageTransparency = 1,
		ResampleMode = Enum.ResamplerMode.Default,
		BorderSizePixel = 0,
		Parent = TextButton2,
	})

	local Frame10 = fn2("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(1, 0, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = TextButton2,
	})

	local function fn33()
		flag8 = true
	end

	fn(TextButton2.Activated, fn33)

	local function fn34()
		pcall(function()
			fn5(TextButton2, 0.05, { BackgroundTransparency = 0 })
			ImageLabel2.ImageTransparency = 0
			local tbl20 = { Size = UDim2.new(1.2999999523162842, 0, 1.2999999523162842, 0) }

			fn5(ImageLabel2, 0.12, tbl20, Enum.EasingStyle.Quad)
			Frame10.BackgroundTransparency = 0.55
			local tbl58 = {}

			tbl58.BackgroundTransparency = 1
			fn5(Frame10, 0.7, tbl58)
			local now2 = os.clock()

			while flag and not flag8 do
				local n10 = os.clock() - now2

				if not (n10 > 1.1) then
					local v19 = 0.02 * (1 - n10 / 1.1)
					local n11 = 1.3 + math.sin(n10 * 40) * 0.03
					ImageLabel2.Size = UDim2.fromScale(n11, n11)

					ImageLabel2.Position = UDim2.fromScale(
						0.5 + (math.random() - 0.5) * 2 * v19,
						0.5 + (math.random() - 0.5) * 2 * v19
					)

					RunService.RenderStepped:Wait()
					continue
				end

				break
			end

			fn5(ImageLabel2, 0.35, { ImageTransparency = 1 })
			fn5(TextButton2, 0.35, { BackgroundTransparency = 1 })
			task.wait(0.4)
		end)

		pcall(function()
			ScreenGui2:Destroy()
		end)

		flag7 = false
	end

	task.spawn(fn34)
end

tbl2.Jumpscare = Jumpscare

task.spawn(function()
	while flag do
		task.wait(120 + math.random() * 240)

		if flag and tbl2.Theme.RandomScare then
			tbl2.Jumpscare()
		end
	end
end)

local flag8 = false
local flag9 = false
local tbl20 = {}
local index = 1

local Frame10 = fn2("Frame", {
	Name = "SearchBar",
	Position = UDim2.new(0, 176, 0, 16),
	Size = UDim2.new(0, 0, 0, 32),
	BackgroundColor3 = tbl4.Btn,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Visible = false,
	ZIndex = 40,
	Parent = instance2,
})

fn3(Frame10, 9)
fn4(Frame10, tbl4.Accent, 1, 0.4)
local v19 = fn10(Frame10, search, 14, tbl4.Sub)
v19.Instance.AnchorPoint = Vector2.new(0, 0.5)
v19.Instance.Position = UDim2.new(0, 10, 0.5, 0)

local TextBox = fn2("TextBox", {
	Position = UDim2.new(0, 32, 0, 0),
	Size = UDim2.new(1, -78, 1, 0),
	BackgroundTransparency = 1,
	Text = "",
	PlaceholderText = "Search settings, buttons, toggles...",
	PlaceholderColor3 = tbl4.Dim,
	Font = Enum.Font.GothamMedium,
	TextSize = 12,
	TextColor3 = tbl4.Text,
	TextXAlignment = Enum.TextXAlignment.Left,
	ClearTextOnFocus = false,
	Parent = Frame10,
})

fn8(Frame10, {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.new(0, 34, 0, 14),
	Text = "ESC",
	TextSize = 9,
	Font = Enum.Font.GothamBold,
	TextColor3 = tbl4.Dim,
	TextXAlignment = Enum.TextXAlignment.Right,
})

local ScrollingFrame2 = fn2("ScrollingFrame", {
	Name = "SearchResults",
	Position = UDim2.new(0, 176, 0, 54),
	Size = UDim2.new(0, 374, 0, 0),
	BackgroundColor3 = tbl4.Panel,
	BackgroundTransparency = 0.08,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = Color3.new(0.32156863808631897, 0.28235295414924622, 0.29803922772407532),
	CanvasSize = UDim2.new(),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollingDirection = Enum.ScrollingDirection.Y,
	Visible = false,
	ZIndex = 40,
	Parent = instance2,
})

fn3(ScrollingFrame2, 10)
fn4(ScrollingFrame2, tbl4.Stroke, 1)

fn2(uIPadding, {
	PaddingTop = UDim.new(0, 4),
	PaddingBottom = UDim.new(0, 4),
	PaddingLeft = UDim.new(0, 4),
	PaddingRight = UDim.new(0, 4),
	Parent = ScrollingFrame2,
})

fn2(
	uIListLayout,
	{ Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = ScrollingFrame2 }
)

local result2

local function getTbl21()
	local result = {}
	local tbl22 = {}

	for k, instance in pairs(tbl11) do
		pcall(function()
			for _, descendant in ipairs(instance:GetDescendants()) do
				if descendant:IsA("TextLabel") and #descendant.Text >= 2 then
					local parent = descendant.Parent

					if parent ~= instance then
						if parent and parent:IsA("GuiObject") and not tbl22[parent] then
							tbl22[parent] = true
							local tbl23 = {}
							local huge = math.huge
							local text

							for _, child in ipairs(parent:GetChildren()) do
								if child:IsA("TextLabel") and #child.Text >= 2 then
									local v20 = child.Position.Y.Offset + child.Position.X.Offset * 0.001

									if v20 < huge then
										if text then
											tbl23[#tbl23 + 1] = text
										end

										text = child.Text
										huge = v20
									else
										tbl23[#tbl23 + 1] = child.Text
									end
								end
							end

							if text then
								local desc = table.concat(tbl23, " ")

								result[#result + 1] = {
									tab = k,
									title = text,
									desc = desc,
									target = parent,
									page = instance,
									hay = (text .. " " .. desc .. " " .. k):lower(),
								}
							end
						end
					elseif not tbl22[descendant] then
						tbl22[descendant] = true

						result[#result + 1] = {
							tab = k,
							title = descendant.Text,
							desc = "",
							target = descendant,
							page = instance,
							hay = (descendant.Text .. " " .. k):lower(),
						}
					end
				end
			end
		end)
	end

	result2 = result
	return result
end

local function fn33()
	for _, child in ipairs(ScrollingFrame2:GetChildren()) do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
end

local fn34
local tbl21 = {}

local function fn35()
	for i, v20 in ipairs(tbl21) do
		v20.BackgroundColor3 = i == index and tbl4.BtnHover or tbl4.Card
	end
end

local function log(text)
	fn33()
	tbl21 = {}

	fn8(ScrollingFrame2, {
		Size = UDim2.new(1, 0, 0, 30),
		Text = text,
		TextSize = 11,
		TextColor3 = tbl4.Dim,
		TextXAlignment = Enum.TextXAlignment.Center,
	})

	ScrollingFrame2.Visible = true
	fn5(ScrollingFrame2, 0.18, { Size = UDim2.fromOffset(374, 40) }, Enum.EasingStyle.Quint)
end

local function fn36(arg)
	local str2 = arg:lower():gsub("^%s+", ""):gsub("%s+$", "")

	if str2 ~= "" then
		local tbl22 = {}

		for match in str2:gmatch("%S+") do
			tbl22[#tbl22 + 1] = match
		end

		local tbl23 = {}
		local ipairs = ipairs
		local tbl24 = result2 or getTbl21()

		for _, v20 in ipairs(tbl24) do
			local exitTo

			for _, v21 in ipairs(tbl22) do
				if not v20.hay:find(v21, 1, true) then
					exitTo = 1
					break
				end
			end

			if exitTo ~= 1 then
				local str3 = v20.title:lower()

				if str3:sub(1, #str2) == str2 then
					v20.score = 100
				elseif str3:find(str2, 1, true) then
					v20.score = 60
				else
					v20.score = 30
				end

				tbl23[#tbl23 + 1] = v20
			end
		end

		local function fn37(arg2, arg3)
			if arg2.score ~= arg3.score then
				return arg2.score > arg3.score
			end
			return arg2.title < arg3.title
		end

		table.sort(tbl23, fn37)

		while #tbl23 > 30 do
			table.remove(tbl23)
		end

		tbl20 = tbl23
		index = 1

		if #tbl23 ~= 0 then
			fn33()
			tbl21 = {}

			for i, v20 in ipairs(tbl23) do
				local TextButton2 = fn2("TextButton", {
					Size = UDim2.new(1, 0, 0, 40),
					BackgroundColor3 = tbl4.Card,
					BorderSizePixel = 0,
					Text = "",
					AutoButtonColor = false,
					LayoutOrder = i,
					ZIndex = 41,
					Parent = ScrollingFrame2,
				})

				fn3(TextButton2, 8)

				fn8(TextButton2, {
					Position = UDim2.new(0, 10, 0, 5),
					Size = UDim2.new(1, -110, 0, 16),
					Text = v20.title,
					Font = Enum.Font.GothamBold,
					TextSize = 12,
					TextTruncate = Enum.TextTruncate.AtEnd,
				})

				fn8(TextButton2, {
					Position = UDim2.new(0, 10, 0, 22),
					Size = UDim2.new(1, -110, 0, 14),
					Text = v20.desc,
					TextSize = 10,
					TextColor3 = tbl4.Sub,
					TextTruncate = Enum.TextTruncate.AtEnd,
				})

				fn8(TextButton2, {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -10, 0.5, 0),
					Size = UDim2.new(0, 90, 0, 14),
					Text = v20.tab:upper(),
					Font = Enum.Font.GothamBold,
					TextSize = 9,
					TextColor3 = tbl4.Accent,
					TextXAlignment = Enum.TextXAlignment.Right,
				})

				local function fn38()
					index = i
					fn35()
				end

				fn(TextButton2.MouseEnter, fn38)

				local function fn39()
					local v21 = fn34
					v21(v20)
				end

				fn(TextButton2.MouseButton1Down, fn39)
				tbl21[i] = TextButton2
				TextButton2.Position = UDim2.new(0, 0, 0, 8)
				TextButton2.BackgroundTransparency = 1

				local function fn40()
					if TextButton2.Parent then
						fn5(TextButton2, 0.18, { BackgroundTransparency = 0 })
					end
				end

				task.delay(math.min(i, 8) * 0.025, fn40)
			end

			fn35()
			ScrollingFrame2.Visible = true
			local n10 = 43

			fn5(
				ScrollingFrame2,
				0.2,
				{ Size = UDim2.fromOffset(374, math.min(#tbl23, 6) * n10 + 5) },
				Enum.EasingStyle.Quint
			)

			return
		end

		log('No results for "' .. str2 .. '"')
		return
	end

	tbl20 = {}
	log("Type to search every tab")
end

local function fn37()
	if not flag8 then
		return
	end

	flag8 = false
	TextBox:ReleaseFocus()
	fn5(ScrollingFrame2, 0.12, { Size = UDim2.fromOffset(374, 0) })
	fn5(Frame10, 0.18, { Size = UDim2.fromOffset(0, 32) }, Enum.EasingStyle.Quint)

	task.delay(0.2, function()
		if flag8 or not Frame10.Parent then
			return
		end
		Frame10.Visible = false
		ScrollingFrame2.Visible = false
		fn33()
	end)
end

local function fn38(guiObject, parent)
	if guiObject then
		while guiObject ~= parent do
			if guiObject:IsA("GuiObject") and not guiObject.Visible then
				return false
			end
			guiObject = guiObject.Parent
			if not guiObject then
				break
			end
		end
	end

	return true
end

fn34 = function(arg)
	if flag9 then
		return
	end
	flag9 = true

	task.delay(0.3, function()
		flag9 = false
	end)

	fn37()
	fn16(arg.tab)

	task.delay(0.18, function()
		if not flag then
			return
		end

		pcall(function()
			local target = arg.target
			local page = arg.page
			local textLabel

			if fn38(target, page.Parent) then
				textLabel = target
			else
				while target.Parent and target.Parent ~= page do
					target = target.Parent
				end

				textLabel = nil

				for _, child in ipairs(page:GetChildren()) do
					if child:IsA("GuiObject") and child.Visible and child.LayoutOrder < target.LayoutOrder then
						if textLabel then
							if textLabel.LayoutOrder < child.LayoutOrder then
								textLabel = child
							end
						else
							textLabel = child
						end
					end
				end

				textLabel = textLabel or target
			end

			if not page:IsA("ScrollingFrame") then
				page = textLabel.Parent

				if page then
					while not page:IsA("ScrollingFrame") do
						page = page.Parent
						if not page then
							break
						end
					end
				end
			end

			if page then
				fn5(page, 0.35, {
					CanvasPosition = Vector2.new(
						0,
						math.max(
							0,
							(textLabel.AbsolutePosition.Y - page.AbsolutePosition.Y) / v2.Scale + page.CanvasPosition.Y - 10
						)
					),
				}, Enum.EasingStyle.Quint)
			end

			local uiStroke = textLabel:FindFirstChildOfClass("UIStroke")

			if uiStroke then
				local color = uiStroke.Color
				local transparency = uiStroke.Transparency
				fn5(uiStroke, 0.2, { Color = tbl4.Accent, Transparency = 0 })

				local function fn39()
					if uiStroke.Parent then
						fn5(uiStroke, 0.4, { Color = color, Transparency = transparency })
					end
				end

				task.delay(1.4, fn39)
				return
			end

			if not textLabel:IsA("TextLabel") then
				return
			end

			local textColor3 = textLabel.TextColor3
			fn5(textLabel, 0.2, { TextColor3 = tbl4.Accent })

			local function fn39()
				if textLabel.Parent then
					fn5(textLabel, 0.4, { TextColor3 = textColor3 })
				end
			end

			task.delay(1.4, fn39)
		end)
	end)
end

function tbl2.OpenSearch()
	if flag8 then
		fn37()
		return
	end

	if flag2 then
		fn15("Expand the hub to search")
		return
	end
	flag8 = true
	result2 = nil
	Frame10.Visible = true
	TextBox.Text = ""
	fn5(Frame10, 0.25, { Size = UDim2.fromOffset(374, 32) }, Enum.EasingStyle.Quint)
	fn36("")

	task.delay(0.1, function()
		if flag8 then
			TextBox:CaptureFocus()
		end
	end)
end

fn(TextBox:GetPropertyChangedSignal("Text"), function()
	if flag8 then
		fn36(TextBox.Text)
	end
end)

fn(TextBox.FocusLost, function(arg, arg2)
	if not flag8 then
		return
	end

	if arg and tbl20[index] then
		fn34(tbl20[index])
		return
	end

	if arg2 and arg2.KeyCode == Enum.KeyCode.Escape then
		fn37()
		return
	end

	task.delay(0.3, function()
		if flag8 and not TextBox:IsFocused() then
			fn37()
		end
	end)
end)

fn(UserInputService.InputBegan, function(arg)
	if not flag8 then
		return
	end

	if arg.KeyCode ~= Enum.KeyCode.Down or not (#tbl21 > 0) then
		if arg.KeyCode ~= Enum.KeyCode.Up or not (#tbl21 > 0) then
			return
		end
		index = math.max(index - 1, 1)
		fn35()
		ScrollingFrame2.CanvasPosition = Vector2.new(0, math.max(0, (index - 3) * 43))
		return
	end

	index = math.min(index + 1, #tbl21)
	fn35()

	if tbl21[index] then
		ScrollingFrame2.CanvasPosition = Vector2.new(0, math.max(0, (index - 3) * 43))
	end
end)

tbl8[#tbl8 + 1] = function()
	flag8 = false
end

fn16("Info", true)

local function fn39()
	local flag10 = true
	local flag11 = false
	local flag12 = false

	local TextButton2 = fn2("TextButton", {
		Name = "TogglePill",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0, 24),
		Size = UDim2.new(0, 188, 0, 32),
		BackgroundColor3 = Color3.new(0.062745101749897, 0.027450980618596077, 0.039215687662363052),
		BackgroundTransparency = 0.08,
		Text = "",
		AutoButtonColor = false,
		Visible = false,
		ZIndex = 60,
		Parent = ScreenGui,
	})

	fn3(TextButton2, 16)
	local UIScale = fn2("UIScale", { Scale = 0, Parent = TextButton2 })

	local Frame11 = fn2("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		ZIndex = 60,
		Parent = TextButton2,
	})

	fn3(Frame11, 16)
	local uIGradient = "UIGradient"

	fn2(uIGradient, {
		Rotation = 25,
		Transparency = NumberSequence.new({ tbl5.ns(0, 0.88), tbl5.ns(0.4, 0.96), tbl5.ns(1, 0.92) }),
		Parent = Frame11,
	})

	local UIStroke = fn2("UIStroke", {
		Color = Color3.new(1, 1, 1),
		Thickness = 1.6,
		Transparency = 0.15,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = TextButton2,
	})


	tbl5.spin(fn2(uIGradient, {
		Color = ColorSequence.new({
			tbl5.kp(0, 255, 195, 195),
			tbl5.kp(0.28, 232, 48, 58),
			tbl5.kp(0.55, 75, 16, 24),
			tbl5.kp(0.82, 232, 48, 58),
			tbl5.kp(1, 255, 195, 195),
		}),
		Parent = UIStroke,
	}), 5)

	local Frame12 = fn2("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 5, 0.5, 0),
		Size = UDim2.new(0, 22, 0, 22),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 61,
		Parent = TextButton2,
	})

	fn3(Frame12, 7)

	fn2(uIGradient, {
		Rotation = 45,
		Color = ColorSequence.new({ tbl5.kp(0, 245, 72, 82), tbl5.kp(1, 130, 18, 30) }),
		Parent = Frame12,
	})

	fn4(Frame12, Color3.new(1, 0.58823531866073608, 0.61960786581039429), 1, 0.35)

	fn8(Frame12, {
		Size = UDim2.new(1, 0, 1, 0),
		Text = "FH",
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Center,
		ZIndex = 62,
	})

	tbl5.glassText(fn8(TextButton2, {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 34, 0.5, 0),
		Size = UDim2.new(0, 84, 0, 20),
		Text = "Fantom Hub",
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		ZIndex = 61,
	}), false)

	local v20 = fn9(TextButton2, 120, 13, 6, Color3.new(1, 0.47058823704719543, 0.35294118523597717))
	v20.ZIndex = 62

	tbl7[#tbl7 + 1] = TweenService:Create(
		v20,
		TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
		{ BackgroundTransparency = 0.65 }
	)

	tbl7[#tbl7]:Play()

	local function fn40()
		if not (flag12 and flag) then
			return
		end

		if flag10 and not flag11 then
			if TextButton2.Visible then
				fn5(UIScale, 0.18, { Scale = 0 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

				task.delay(0.19, function()
					if flag and flag10 and not flag11 then
						TextButton2.Visible = false
					end
				end)
			end
		elseif not TextButton2.Visible then
			TextButton2.Visible = true
			UIScale.Scale = 0.85
			fn5(UIScale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
		end
	end

	local function fn41(arg)
		if flag10 == arg then
			return
		end

		if flag3 then
			return
		end
		flag10 = arg
		flag2 = not arg

		if arg then
			ScreenGui.Enabled = true
			instance2.Visible = true
			Frame.Visible = true
			local instance = instance2
			local udim2 = UDim2.fromOffset

			repeat
				instance.Size = udim2(700, 460)
			until n2 == n2

			v2.Scale = scale * 0.92
			fn5(instance2, 0.28, { GroupTransparency = 0 })
			fn5(v2, 0.34, { Scale = scale }, Enum.EasingStyle.Back)
		else
			fn5(instance2, 0.18, { GroupTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			fn5(v2, 0.18, { Scale = scale * 0.92 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

			local function fn42()
				if flag and not flag10 then
					instance2.Visible = false
				end
			end

			task.delay(0.2, fn42)
		end

		fn40()
	end

	local function ToggleWindow()
		fn41(not flag10)
	end

	tbl2.ToggleWindow = ToggleWindow

	local function EnsureShown()
		if flag10 then
			return
		end
		fn41(true)
	end

	tbl2.EnsureShown = EnsureShown

	local function SetFloatingBar(arg)
		flag11 = arg and true or false
		fn40()
	end

	tbl2.SetFloatingBar = SetFloatingBar

	local function fn42(arg, arg2, arg3, arg4)
		local TextButton3 = fn2("TextButton", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, arg2, 0.5, 0),
			Size = UDim2.new(0, 22, 0, 22),
			BackgroundColor3 = arg3 or tbl4.Btn,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 62,
			Parent = TextButton2,
		})

		fn3(TextButton3, 7)
		local v21 = fn10(TextButton3, arg, 12, tbl4.Sub)
		v21.Instance.AnchorPoint = Vector2.new(0.5, 0.5)
		v21.Instance.Position = UDim2.new(0.5, 0, 0.5, 0)
		v21.Instance.ZIndex = 63

		for _, descendant in ipairs(v21.Instance:GetDescendants()) do
			if descendant:IsA("GuiObject") then
				descendant.ZIndex = 63
			end
		end

		local function fn43()
			v21.SetColor(tbl4.Text)
			fn5(TextButton3, 0.12, { BackgroundTransparency = 0.35 })
		end

		fn(TextButton3.MouseEnter, fn43)

		local function fn44()
			v21.SetColor(tbl4.Sub)
			fn5(TextButton3, 0.12, { BackgroundTransparency = 1 })
		end

		fn(TextButton3.MouseLeave, fn44)
		fn(TextButton3.Activated, arg4)
	end

	fn42("expand", 140, tbl4.BtnHover, function()
		fn41(not flag10)
	end)

	fn42("x", 163, Color3.new(0.58823531866073608, 0.10980392247438431, 0.14901961386203766), function()
		fn17()
	end)

	local flag13 = false
	local flag14 = false
	local position3
	local position4

	fn(TextButton2.InputBegan, function(arg)
		if arg.UserInputType ~= Enum.UserInputType.MouseButton1 and arg.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		local position = arg.Position
		local position2 = TextButton2.Position
		flag13 = true
		flag14 = false
		position3 = position
		position4 = position2
		local connection

		connection = arg.Changed:Connect(function()
			if arg.UserInputState == Enum.UserInputState.End then
				connection:Disconnect()
				flag13 = false

				if not flag14 then
					fn41(not flag10)
				end
			end
		end)
	end)

	fn(UserInputService.InputChanged, function(arg)
		if not (flag13 and (arg.UserInputType == Enum.UserInputType.MouseMovement or arg.UserInputType == Enum.UserInputType.Touch)) then
			return
		end

		local offset = arg.Position - position3

		if offset.Magnitude > 6 then
			flag14 = true
		end

		if not flag14 then
			return
		end

		local absoluteSize = ScreenGui.AbsoluteSize
		local v21 = position4.X.Offset + offset.X
		local v22 = position4.Y.Offset + offset.Y

		if absoluteSize.X > 0 and absoluteSize.Y > 0 then
			local v23 = position4.X.Scale * absoluteSize.X + v21
			local v24 = position4.Y.Scale * absoluteSize.Y + v22
			local n10 = math.clamp(v23, 100, math.max(100, absoluteSize.X - 94 - 6))
			local n11 = math.clamp(v24, 22, math.max(22, absoluteSize.Y - 16 - 6))
			TextButton2.Position = UDim2.fromOffset(n10, n11)
		else
			TextButton2.Position = UDim2.new(position4.X.Scale, v21, position4.Y.Scale, v22)
		end
	end)

	fn(TextButton2.MouseEnter, function()
		fn5(UIScale, 0.15, { Scale = 1.04 })
	end)

	fn(TextButton2.MouseLeave, function()
		fn5(UIScale, 0.15, { Scale = 1 })
	end)

	local function fn43()
		task.delay(0.5, function()
			if flag then
				flag12 = true
				fn40()
			end
		end)
	end

	return fn43
end

tbl2.PopOrb = fn39()

local function fn40()
	local v21 = tbl2

	if not v21 then
		local button, udim2

		while true do
			button.Position = udim2

			local function fn41()
				if flag then
					fn5(
						button,
						0.4,
						{ Position = UDim2.fromOffset(0, n5 + (v21 - 1) * n3) },
						Enum.EasingStyle.Quint
					)
				end
			end

			task.delay(0.08 + v21 * 0.05, fn41)
			local packed = table.pack(R_0())

			if packed[1] then
				v21 = packed[2]
				button = tbl12[(packed[3])[1]].Button
				udim2 = UDim2.fromOffset(n4 - 18, n5 + (v21 - 1) * n3)
			else
				break
			end
		end

		LPH_CRASH()
	end

	v21.PopOrb()

	for i, v20 in ipairs(tbl9) do
		local button = tbl12[v20[1]].Button
		button.Position = UDim2.fromOffset(n4 - 18, n5 + (i - 1) * n3)

		local function fn41()
			if flag then
				fn5(button, 0.4, { Position = UDim2.fromOffset(0, n5 + (i - 1) * n3) }, Enum.EasingStyle.Quint)
			end
		end

		task.delay(0.08 + i * 0.05, fn41)
	end

	instance2.Visible = true
	v2.Scale = scale * 0.92
	fn5(instance2, 0.4, { GroupTransparency = 0 })
	fn5(v2, 0.42, { Scale = scale }, Enum.EasingStyle.Back)

	for i, Parent in ipairs(tbl13) do
		local UIScale = fn2("UIScale", { Scale = 0.95, Parent = Parent })

		local function fn41()
			if flag and UIScale.Parent then
				fn5(UIScale, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
			end
		end

		task.delay(0.1 + i * 0.06, fn41)
	end
end

if tbl2.WelcomeOn then
	if tbl2.PlayWelcome then
		tbl2.PlayWelcome(fn40)
		return
	end
	fn40()
	return
end

fn40()
