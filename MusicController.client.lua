--!strict
-- MusicController.client.lua
-- LocalScript in StarterPlayer > StarterPlayerScripts
-- Plays Menu at normal volume in Main/Settings/Matchmaking, lowers Menu in Lobby/Draft/Reveal/End,
-- and crossfades to Game during HeadStart/Hunt/Stage3.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")

local LOCAL_PLAYER = Players.LocalPlayer
local MatchState = ReplicatedStorage:WaitForChild("MatchState")

local MENU_VOLUME = 0.45
local MENU_VOLUME_LOBBY = 0.18
local GAME_VOLUME = 0.58
local FADE_TIME = 1.5

local GAME_PHASES: { [string]: boolean } = {
	HeadStart = true,
	Hunt = true,
	Stage3 = true,
}

local LOW_MENU_PHASES: { [string]: boolean } = {
	Reveal = true,
	Draft = true,
	End = true,
}

local conns: { RBXScriptConnection } = {}
local activeTweens: { [Sound]: Tween } = {}

local function findSoundNamed(name: string): Sound?
	local musics = SoundService:FindFirstChild("Musics")
	if musics then
		local hp = musics:FindFirstChild("Hunt-Protocol") or musics:FindFirstChild("Hunt Protocol")
		if hp then
			local s = hp:FindFirstChild(name)
			if s and s:IsA("Sound") then return s end
		end
		local direct = musics:FindFirstChild(name)
		if direct and direct:IsA("Sound") then return direct end
	end

	for _, d in ipairs(SoundService:GetDescendants()) do
		if d:IsA("Sound") and (d.Name == name or d.Name == name .. ".mp3") then
			return d
		end
	end

	return nil
end

local menuSound = findSoundNamed("Menu")
local gameSound = findSoundNamed("Game")

if not menuSound then
	warn("[MusicController] Sound 'Menu' not found in SoundService/Musics/Hunt-Protocol/Menu")
end
if not gameSound then
	warn("[MusicController] Sound 'Game' not found in SoundService/Musics/Hunt-Protocol/Game")
end

local function setupSound(sound: Sound?)
	if not sound then return end
	sound.Looped = true
	sound.Volume = 0
end

setupSound(menuSound)
setupSound(gameSound)

local function hasValidAsset(sound: Sound?): boolean
	return sound ~= nil and sound.SoundId ~= ""
end

local function fadeTo(sound: Sound?, targetVolume: number, shouldPlay: boolean)
	if not sound or not hasValidAsset(sound) then return end

	local prev = activeTweens[sound]
	if prev then
		prev:Cancel()
		activeTweens[sound] = nil
	end

	if shouldPlay and not sound.IsPlaying then
		sound.Volume = 0
		sound:Play()
	end

	local tween = TweenService:Create(
		sound,
		TweenInfo.new(FADE_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ Volume = targetVolume }
	)
	activeTweens[sound] = tween
	tween.Completed:Once(function()
		if activeTweens[sound] == tween then
			activeTweens[sound] = nil
		end
		if not shouldPlay and sound.Volume <= 0.01 then
			sound:Stop()
		end
	end)
	tween:Play()
end

local function getMasterVolume(): number
	local v = LOCAL_PLAYER:GetAttribute("MasterVolume")
	if typeof(v) == "number" then
		return math.clamp(v, 0, 1)
	end
	return 0.85
end

local function refreshMusic()
	local phaseAttr = MatchState:GetAttribute("Phase")
	local phase = if typeof(phaseAttr) == "string" then phaseAttr else "Lobby"
	local screenAttr = LOCAL_PLAYER:GetAttribute("MenuScreen")
	local screen = if typeof(screenAttr) == "string" then screenAttr else "Main"
	local master = getMasterVolume()

	if GAME_PHASES[phase] then
		fadeTo(menuSound, 0, false)
		fadeTo(gameSound, GAME_VOLUME * master, true)
		return
	end

	local menuTarget = MENU_VOLUME
	if LOW_MENU_PHASES[phase] or screen == "Lobby" then
		menuTarget = MENU_VOLUME_LOBBY
	end

	fadeTo(gameSound, 0, false)
	fadeTo(menuSound, menuTarget * master, true)
end

table.insert(conns, MatchState:GetAttributeChangedSignal("Phase"):Connect(refreshMusic))
table.insert(conns, LOCAL_PLAYER:GetAttributeChangedSignal("MenuScreen"):Connect(refreshMusic))
table.insert(conns, LOCAL_PLAYER:GetAttributeChangedSignal("MasterVolume"):Connect(refreshMusic))

if menuSound then
	table.insert(conns, menuSound:GetPropertyChangedSignal("SoundId"):Connect(refreshMusic))
end
if gameSound then
	table.insert(conns, gameSound:GetPropertyChangedSignal("SoundId"):Connect(refreshMusic))
end

table.insert(conns, script.AncestryChanged:Connect(function(_, parent)
	if parent == nil then
		for _, t in pairs(activeTweens) do
			t:Cancel()
		end
		table.clear(activeTweens)
		for _, c in ipairs(conns) do
			c:Disconnect()
		end
		table.clear(conns)
	end
end))

refreshMusic()
