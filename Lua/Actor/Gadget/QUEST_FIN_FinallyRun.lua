require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local QUEST_FIN_FinallyRun = class("QUEST_FIN_FinallyRun", GadgetActorProxy)
QUEST_FIN_FinallyRun.defaultAlias = "QUEST_FIN_FinallyRun"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function QUEST_FIN_FinallyRun:OnPostDataPrepare()
    print("QUEST_FIN_FinallyRun - OnPostDataPrepare")
    this = self
end

function QUEST_FIN_FinallyRun:OnPostComponentPrepare()
    print("QUEST_FIN_FinallyRun - OnPostComponentPrepare")
    this:AddComponentTrigger(15, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function QUEST_FIN_FinallyRun:TriggerIn()
    print("QUEST_FIN_FinallyRun - TriggerIn")
    actorUtils.FinishQuestID(false, 7714507)
    this:DestroySelf()
end

function QUEST_FIN_FinallyRun:PreTriggerIn()
    print("QUEST_FIN_FinallyRun - PreTriggerIn")
end

function QUEST_FIN_FinallyRun:LightUpTriggerIn()
    print("QUEST_FIN_FinallyRun - LightUpTriggerIn")
end

function QUEST_FIN_FinallyRun:TriggerOut()
    print("QUEST_FIN_FinallyRun - TriggerOut")
end

return QUEST_FIN_FinallyRun
