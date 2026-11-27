require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714527Trigger_FIN_save7 = class("Q7714527Trigger_FIN_save7", GadgetActorProxy)
Q7714527Trigger_FIN_save7.defaultAlias = "Q7714527Trigger_FIN_save7"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function Q7714527Trigger_FIN_save7:OnPostDataPrepare()
    print("Q7714527Trigger_FIN_save7 - OnPostDataPrepare")
    this = self
end

function Q7714527Trigger_FIN_save7:OnPostComponentPrepare()
    print("Q7714527Trigger_FIN_save7 - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function Q7714527Trigger_FIN_save7:TriggerIn()
    print("Q7714527Trigger_FIN_save7 - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7714527})
    this:DestroySelf()
end

function Q7714527Trigger_FIN_save7:PreTriggerIn()
    print("Q7714527Trigger_FIN_save7 - PreTriggerIn")
end

function Q7714527Trigger_FIN_save7:LightUpTriggerIn()
    print("Q7714527Trigger_FIN_save7 - LightUpTriggerIn")
end

function Q7714527Trigger_FIN_save7:TriggerOut()
    print("Q7714527Trigger_FIN_save7 - TriggerOut")
end

return Q7714527Trigger_FIN_save7
