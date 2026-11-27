require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7720505Trigger = class("Q7720505Trigger", GadgetActorProxy)
Q7720505Trigger.defaultAlias = "Q7720505Trigger"
local Q77205ClientConfig = require("Quest/Client/Q77205ClientConfig")

local this
local subIDs = Q77205ClientConfig.SubIDs
local datas = Q77205ClientConfig.Datas
local npcs = Q77205ClientConfig.Npcs
local points = Q77205ClientConfig.Points

function Q7720505Trigger:OnPostDataPrepare()
    print("Q7720505Trigger - OnPostDataPrepare")
    this = self
end

function Q7720505Trigger:OnPostComponentPrepare()
    print("Q7720505Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77205)
end

function Q7720505Trigger:TriggerIn()
    print("Q7720505Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7720505})
    this:DestroySelf()
end

function Q7720505Trigger:PreTriggerIn()
    print("Q7720505Trigger - PreTriggerIn")
end

function Q7720505Trigger:LightUpTriggerIn()
    print("Q7720505Trigger - LightUpTriggerIn")
end

function Q7720505Trigger:TriggerOut()
    print("Q7720505Trigger - TriggerOut")
end

return Q7720505Trigger
