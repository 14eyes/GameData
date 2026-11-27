require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local QUEST_FIN_EscapeCave = class("QUEST_FIN_EscapeCave", GadgetActorProxy)
QUEST_FIN_EscapeCave.defaultAlias = "QUEST_FIN_EscapeCave"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function QUEST_FIN_EscapeCave:OnPostDataPrepare()
    print("QUEST_FIN_EscapeCave - OnPostDataPrepare")
    this = self
end

function QUEST_FIN_EscapeCave:OnPostComponentPrepare()
    print("QUEST_FIN_EscapeCave - OnPostComponentPrepare")
    this:AddComponentTrigger(17, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function QUEST_FIN_EscapeCave:TriggerIn()
    print("QUEST_FIN_EscapeCave - TriggerIn")
    actorUtils.FinishQuestID(false, 7714506)
    this:DestroySelf()
end

function QUEST_FIN_EscapeCave:PreTriggerIn()
    print("QUEST_FIN_EscapeCave - PreTriggerIn")
end

function QUEST_FIN_EscapeCave:LightUpTriggerIn()
    print("QUEST_FIN_EscapeCave - LightUpTriggerIn")
end

function QUEST_FIN_EscapeCave:TriggerOut()
    print("QUEST_FIN_EscapeCave - TriggerOut")
end

return QUEST_FIN_EscapeCave
