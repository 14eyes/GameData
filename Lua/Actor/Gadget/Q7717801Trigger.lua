require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7717801Trigger = class("Q7717801Trigger", GadgetActorProxy)
Q7717801Trigger.defaultAlias = "Q7717801Trigger"
local Q77178ClientConfig = require("Quest/Client/Q77178ClientConfig")

local this
local subIDs = Q77178ClientConfig.SubIDs
local datas = Q77178ClientConfig.Datas
local npcs = Q77178ClientConfig.Npcs
local points = Q77178ClientConfig.Points

function Q7717801Trigger:OnPostDataPrepare()
    print("Q7717801Trigger - OnPostDataPrepare")
    this = self
end

function Q7717801Trigger:OnPostComponentPrepare()
    print("Q7717801Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(23.591457, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77178)
end

function Q7717801Trigger:TriggerIn()
    print("Q7717801Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7717801})
    this:DestroySelf()
end

function Q7717801Trigger:PreTriggerIn()
    print("Q7717801Trigger - PreTriggerIn")
end

function Q7717801Trigger:LightUpTriggerIn()
    print("Q7717801Trigger - LightUpTriggerIn")
end

function Q7717801Trigger:TriggerOut()
    print("Q7717801Trigger - TriggerOut")
end

return Q7717801Trigger
