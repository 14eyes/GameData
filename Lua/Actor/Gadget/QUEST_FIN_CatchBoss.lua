require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local QUEST_FIN_CatchBoss = class("QUEST_FIN_CatchBoss", GadgetActorProxy)
QUEST_FIN_CatchBoss.defaultAlias = "QUEST_FIN_CatchBoss"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function QUEST_FIN_CatchBoss:OnPostDataPrepare()
    print("QUEST_FIN_CatchBoss - OnPostDataPrepare")
    this = self
end

function QUEST_FIN_CatchBoss:OnPostComponentPrepare()
    print("QUEST_FIN_CatchBoss - OnPostComponentPrepare")
    this:AddCylinderShapeTrigger(35, 15, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function QUEST_FIN_CatchBoss:TriggerIn()
    print("QUEST_FIN_CatchBoss - TriggerIn")
    actorUtils.FinishQuestID(false, 7714505)
    this:DestroySelf()
end

function QUEST_FIN_CatchBoss:PreTriggerIn()
    print("QUEST_FIN_CatchBoss - PreTriggerIn")
end

function QUEST_FIN_CatchBoss:LightUpTriggerIn()
    print("QUEST_FIN_CatchBoss - LightUpTriggerIn")
end

function QUEST_FIN_CatchBoss:TriggerOut()
    print("QUEST_FIN_CatchBoss - TriggerOut")
end

return QUEST_FIN_CatchBoss
