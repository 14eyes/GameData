require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7717701Trigger = class("Q7717701Trigger", GadgetActorProxy)
Q7717701Trigger.defaultAlias = "Q7717701Trigger"
local Q77177ClientConfig = require("Quest/Client/Q77177ClientConfig")

local this
local subIDs = Q77177ClientConfig.SubIDs
local datas = Q77177ClientConfig.Datas
local npcs = Q77177ClientConfig.Npcs
local points = Q77177ClientConfig.Points

function Q7717701Trigger:OnPostDataPrepare()
    print("Q7717701Trigger - OnPostDataPrepare")
    this = self
end

function Q7717701Trigger:OnPostComponentPrepare()
    print("Q7717701Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(27.376863, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77177)
end

function Q7717701Trigger:TriggerIn()
    print("Q7717701Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7717701})
    this:DestroySelf()
end

function Q7717701Trigger:PreTriggerIn()
    print("Q7717701Trigger - PreTriggerIn")
end

function Q7717701Trigger:LightUpTriggerIn()
    print("Q7717701Trigger - LightUpTriggerIn")
end

function Q7717701Trigger:TriggerOut()
    print("Q7717701Trigger - TriggerOut")
end

return Q7717701Trigger
