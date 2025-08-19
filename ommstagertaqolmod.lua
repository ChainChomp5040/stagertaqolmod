-- name: OMM Stage RTA QOL Mod \\#c000c0\\V\\#0000ff\\2
-- description: \\#ff0000\\This is a slight edit of the Usamune Mod made by mjcox24 that disables savestaves.\\#ffffff\\ \n\nA partial remake of the Usamune practice rom. \n\nYou can reload the stage you're in by pressing L. \n\nThere is a warp command in order to warp to a stage, usage is: \n/warp (abreviation) (star)  \n\nMade by mjcox24, modifications made by \\#c000c0\\Chain\\#0000ff\\Chomp\\#000000\\5040


local states = {}


--Level Timer Vars
local FrameTimer = 0
local DisplayTimer = "off"
local RunTimer = true
local Stars = 0

local LastStage  = { 
	[0] = {LEVEL_CASTLE_GROUNDS,1},
	[1] = {LEVEL_CASTLE_GROUNDS,1}
}

local THIEntry = 1

--Known Issues with these actions means they need to be blacklisted.
local InvalidActions = {
	ACT_PULLING_DOOR,
	ACT_PUSHING_DOOR,
	ACT_ENTERING_STAR_DOOR,
	ACT_READING_AUTOMATIC_DIALOG,
	ACT_READING_NPC_DIALOG,
	ACT_READING_SIGN,
	ACT_STAR_DANCE_EXIT,
	ACT_STAR_DANCE_NO_EXIT,
	ACT_STAR_DANCE_WATER
} 

--Converts string into a table useing a determiner
function Split(s, delimiter)
    local result = {}
    for match in (s):gmatch(string.format("[^%s]+", delimiter)) do
        table.insert(result, match)
    end
    return result
end

--converts table to string
function table_to_string(o)
	if type(o) == 'table' then
	   local s = '{ '
	   for k,v in pairs(o) do
		  if type(k) ~= 'number' then k = '"'..k..'"' end
		  s = s .. '['..k..'] = ' .. dump(v) .. ','
	   end
	   return s .. '} '
	else
	   return tostring(o)
	end
end

-- function SaveState(m, slot)

-- 	for _, Action in pairs(InvalidActions) do
-- 		if Action == m.action then
-- 			djui_chat_message_create("Can't Save in this action.")
-- 			print("User attempted to SaveState in an Invalid Action")
-- 			return false
-- 		end
-- 	end

-- 	print("User SaveStated")

-- 	if states[slot] == nil then
--         states[slot] = {{},{},{},{}}
--     end

-- 	--Position 
-- 	states[slot][1]["x"] = m.pos.x
-- 	states[slot][1]["y"] = m.pos.y
-- 	states[slot][1]["z"] = m.pos.z

-- 	--Face angle  
-- 	states[slot][2]["x"] = m.faceAngle.x
-- 	states[slot][2]["y"] = m.faceAngle.y
-- 	states[slot][2]["z"] = m.faceAngle.z

-- 	--SlideData
-- 	states[slot][3]["x"] = m.slideVelX
-- 	states[slot][3]["z"] = m.slideVelZ
-- 	states[slot][3]["yaw"] = m.slideYaw

-- 	--AngleVel (used for turning/flying)
-- 	states[slot][4]["x"] = m.angleVel.x
--     states[slot][4]["y"] = m.angleVel.y
--     states[slot][4]["z"] = m.angleVel.z

-- 	--Other Data
-- 	states[slot][5] = m.actionArg
-- 	states[slot][6] = m.actionState
-- 	states[slot][7] = m.actionTimer
-- 	states[slot][8] = m.capTimer
-- 	states[slot][9] = m.ceilHeight
-- 	states[slot][10] = m.collidedObjInteractTypes
-- 	states[slot][11] = m.curAnimOffset
-- 	states[slot][12] = m.doubleJumpTimer
-- 	states[slot][13] = m.fadeWarpOpacity
-- 	states[slot][14] = m.flags
-- 	states[slot][15] = m.floorAngle
-- 	states[slot][16] = m.floorHeight
-- 	states[slot][17] = m.forwardVel
-- 	states[slot][18] = m.framesSinceA
-- 	states[slot][19] = m.framesSinceB
-- 	states[slot][20] = m.freeze
-- 	states[slot][21] = m.healCounter
-- 	states[slot][22] = m.health
-- 	states[slot][23] = m.heldByObj
-- 	--states[slot][24] = m.heldObj   --Enableing this enables cloneing
-- 	states[slot][25] = m.hurtCounter
-- 	states[slot][26] = m.input
-- 	states[slot][27] = m.intendedMag
-- 	states[slot][28] = m.intendedYaw
-- 	states[slot][29] = m.interactObj
-- 	states[slot][30] = m.invincTimer
-- 	states[slot][31] = m.isSnoring
-- 	states[slot][32] = m.knockbackTimer
-- 	states[slot][33] = m.minimumBoneY
-- 	states[slot][34] = m.particleFlags
-- 	states[slot][35] = m.peakHeight
-- 	states[slot][36] = m.prevAction
-- 	states[slot][37] = m.prevNumStarsForDialog
-- 	states[slot][38] = m.quicksandDepth
-- 	states[slot][39] = m.specialTripleJump
-- 	states[slot][40] = m.splineKeyframeFraction
-- 	states[slot][41] = m.splineState
-- 	states[slot][42] = m.squishTimer
-- 	states[slot][43] = m.terrainSoundAddend
-- 	states[slot][44] = m.twirlYaw
-- 	states[slot][45] = m.wallKickTimer
-- 	states[slot][46] = m.waterLevel
-- 	states[slot][47] = m.action
-- end

-- function LoadState(m, slot)
-- 	if states[slot] == nil then
-- 		djui_chat_message_create("Can't load empty state")
-- 		print("User attempted to LoadState to an Empty state")
-- 		return false
-- 	end

-- 	for _, Action in pairs(InvalidActions) do
-- 		if Action == m.action then
-- 			djui_chat_message_create("Can't Load in this action.")
-- 			print("User attempted to LoadState in an Invalid Action")
-- 			return false
-- 		end
-- 	end
	
-- 	print("User Loaded State")

-- 	--Position 
-- 	m.pos.x = states[slot][1]["x"]
-- 	m.pos.y = states[slot][1]["y"]
-- 	m.pos.z = states[slot][1]["z"]

-- 	--Face angle 
-- 	m.faceAngle.x = states[slot][2]["x"]
-- 	m.faceAngle.y = states[slot][2]["y"]
-- 	m.faceAngle.z = states[slot][2]["z"]

-- 	--SlideData
-- 	m.slideVelX = states[slot][3]["x"]
-- 	m.slideVelZ = states[slot][3]["z"]
-- 	m.slideYaw = states[slot][3]["yaw"]

-- 	--AngleVel (used for turning/flying)
-- 	m.angleVel.x = states[slot][4]["x"]
--     m.angleVel.y = states[slot][4]["y"]
--     m.angleVel.z = states[slot][4]["z"]

-- 	--Other Data
-- 	m.actionArg = states[slot][5]
-- 	m.actionState = states[slot][6]
-- 	m.actionTimer = states[slot][7]
-- 	m.capTimer = states[slot][8]
-- 	m.ceilHeight = states[slot][9]
-- 	m.collidedObjInteractTypes = states[slot][10]
-- 	m.curAnimOffset = states[slot][11]
-- 	m.doubleJumpTimer = states[slot][12]
-- 	m.fadeWarpOpacity = states[slot][13]
-- 	m.flags = states[slot][14]
-- 	m.floorAngle = states[slot][15]
-- 	m.floorHeight = states[slot][16]
-- 	m.forwardVel = states[slot][17]
-- 	m.framesSinceA = states[slot][18]
-- 	m.framesSinceB = states[slot][19]
-- 	m.freeze = states[slot][20]
-- 	m.healCounter = states[slot][21]
-- 	m.health = states[slot][22]
-- 	m.heldByObj = states[slot][23]
-- 	m.hurtCounter = states[slot][25]
-- 	m.input = states[slot][26]
-- 	m.intendedMag = states[slot][27]
-- 	m.intendedYaw = states[slot][28]
-- 	m.interactObj = states[slot][29]
-- 	m.invincTimer = states[slot][30]
-- 	m.isSnoring = states[slot][31]
-- 	m.knockbackTimer = states[slot][32]
-- 	m.minimumBoneY = states[slot][33]
-- 	m.particleFlags = states[slot][34]
-- 	m.peakHeight = states[slot][35]
-- 	m.prevAction = states[slot][36]
-- 	m.prevNumStarsForDialog = states[slot][37]
-- 	m.quicksandDepth = states[slot][38]
-- 	m.specialTripleJump = states[slot][39]
-- 	m.splineKeyframeFraction = states[slot][40]
-- 	m.splineState = states[slot][41]
-- 	m.squishTimer = states[slot][42]
-- 	m.terrainSoundAddend = states[slot][43]
-- 	m.twirlYaw = states[slot][44]
-- 	m.wallKickTimer = states[slot][45]
-- 	m.waterLevel = states[slot][46]
-- 	m.action = states[slot][47]
-- end

function ResetLevel()
	local m = gMarioStates[0]
	local np = gNetworkPlayers[0]

	--[[
		Ok so I need to explain something here.
		THI is a strange stage.
		Rather than the entry of the stage allways being area 1 it can also be area 2

		as such this code here resets the stage to the other island when the L button is pressed.
	]]

	if np.currCourseNum == LEVEL_THI then
		warp_to_level(LEVEL_THI,np.currAreaIndex%2+1,np.currActNum)
	else
		warp_restart_level()
	end
end



function Render_Timer()
    -- render to N64 screen space, with the HUD font
    djui_hud_set_resolution(RESOLUTION_N64)
    djui_hud_set_font(FONT_NORMAL)

    local background = 0
    local text = ""
	local sign = ""

    local minutes = 0
    local Seconds = 0
    local MilliSeconds = 0
    local Hours = 0
    if math.floor(FrameTimer/30/60) < 0 then
        Seconds = math.ceil(FrameTimer/30)
        MilliSeconds = (1000 - math.ceil(FrameTimer/30%1 * 1000)) % 1000
    else
        Hours = math.floor(FrameTimer/30/60/60)
        minutes = math.floor(FrameTimer/30/60%60)
        Seconds = math.floor(FrameTimer/30)%60
        MilliSeconds = math.floor(FrameTimer/30%1 * 1000)
    end

    --hud_bottom_render    
	if FrameTimer < 0 then 
        sign = "-" 
    end

    if math.floor(FrameTimer/30/60/60) > 0 then 
        text = string.format("%s:%s:%s.%s", string.format("%d", Hours), string.format("%02d", minutes), string.format("%02d", Seconds), string.format("%03d", MilliSeconds))
    else 
        text = string.format("%s%s:%s.%s", sign, string.format("%d", minutes), string.format("%02d", math.abs(Seconds)), string.format("%03d", MilliSeconds))
    end

    local scale = 0.50
    -- get width of screen and text
    local screenWidth = djui_hud_get_screen_width()
    local screenHeight = djui_hud_get_screen_height()
    local width = djui_hud_measure_text(text) * scale
    local x = (screenWidth - width) / 2.0
    local y = screenHeight - 16
    
    -- render to screen
    djui_hud_set_color(255 * background, 0, 0, 128);
    djui_hud_render_rect(x - 6, y, width + 12, 16);
    djui_hud_set_color(255, 255, 255, 255);
    djui_hud_print_text(text, x, y, scale);
end

-- WARP COMMAND
function on_warp_command(msg)
    local stages = {
        {"bob",LEVEL_BOB,1},
        {"wf",LEVEL_WF,1},
        {"jrb",LEVEL_JRB,1},
        {"ccm",LEVEL_CCM,1},
        {"bitdw",LEVEL_BITDW,1},
        {"bbh",LEVEL_BBH,1},
        {"lll",LEVEL_LLL,1},
        {"hmc",LEVEL_HMC,1},
        {"ssl",LEVEL_SSL,1},
        {"ddd",LEVEL_DDD,1},
        {"bitfs",LEVEL_BITFS,1},
        {"wdw",LEVEL_WDW,1},
        {"sl",LEVEL_SL,1},
        {"ttm",LEVEL_TTM,1},
		{"thibig",LEVEL_THI,1},
        {"thismall",LEVEL_THI,2},
        {"ttc",LEVEL_TTC,1},
        {"rr",LEVEL_RR,1},
        {"bits",LEVEL_BITS,1}
    }

    local input = Split(msg, " ")  --Convert input into a table of arguments


	--[[
		Liniar search of all the stages
		If the stage can not be found return false in turn erroring
	]]

    for _, stage in pairs(stages) do
        if stage[1] == input[1] then
            warp_to_level(stage[2], tonumber(stage[3]), tonumber(input[2]))
            return true
        end
    end

    return false
end

function on_LevelTimer_command(arg)
	if arg == "on" then
		DisplayTimer = arg
	elseif arg == "off" then
		DisplayTimer = arg
	elseif arg == "star" then
		DisplayTimer = arg
	else
		return false
	end

	return true
end

function on_hud_render()
	if DisplayTimer == "on" then
		Render_Timer()
	elseif DisplayTimer == "star" then
		if RunTimer == false then
			Render_Timer()
		end
	end
end

function on_level_init()
	FrameTimer = 0
	RunTimer = true
	Stars = 0
end

function on_object_interact(m, interactee, intType, intValue)
    if intType == INTERACT_STAR_OR_KEY then --If player gets key or star
        Stars = Stars + 1
		if Stars == 7 then --If 7 Stars have been collected
    		RunTimer = false
		end
    end
end

function update()
	local m = gMarioStates[0]
	local np = gNetworkPlayers[0]
	slot = tostring(np.currCourseNum) .. "-" .. tostring(np.currAreaIndex)

	
	-- if (m.controller.buttonPressed & U_JPAD) ~= 0 then
	-- 	SaveState(m,slot)
	-- end
	-- if (m.controller.buttonPressed & D_JPAD) ~= 0 then
	-- 	LoadState(m,slot)
	-- end
	if (m.controller.buttonPressed & L_TRIG) ~= 0 then
		ResetLevel()
	end

	if RunTimer then
		FrameTimer = FrameTimer + 1
	end
end

---------
--Hooks--
---------

hook_event(HOOK_UPDATE, update)
hook_event(HOOK_ON_HUD_RENDER, on_hud_render)
hook_event(HOOK_ON_LEVEL_INIT, on_level_init)
hook_event(HOOK_ON_INTERACT, on_object_interact)


hook_chat_command('warp', "usage is: /warp (abreviation) (star)", on_warp_command)
hook_chat_command('LevelTimer', "Toggle the level timer on the bottom of the screen (on, star, off)", on_LevelTimer_command)