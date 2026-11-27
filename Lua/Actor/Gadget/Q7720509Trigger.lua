require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7720509Trigger = class("Q7720509Trigger", GadgetActorProxy)
Q7720509Trigger.defaultAlias = "Q7720509Trigger"
local Q77205ClientConfig = require("Quest/Client/Q77205ClientConfig")

local this
local subIDs = Q77205ClientConfig.SubIDs
local datas = Q77205ClientConfig.Datas
local npcs = Q77205ClientConfig.Npcs
local points = Q77205ClientConfig.Points

function Q7720509Trigger:OnPostDataPrepare()
    print("Q7720509Trigger - OnPostDataPrepare")
    this = self
end

function Q7720509Trigger:OnPostComponentPrepare()
    print("Q7720509Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77205)
end

function Q7720509Trigger:TriggerIn()
    print("Q7720509Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7720509})
    this:DestroySelf()
end

function Q7720509Trigger:PreTriggerIn()
    print("Q7720509Trigger - PreTriggerIn")
end

function Q7720509Trigger:LightUpTriggerIn()
    print("Q7720509Trigger - LightUpTriggerIn")
end

function Q7720509Trigger:TriggerOut()
    print("Q7720509Trigger - TriggerOut")
end

return Q7720509Trigger
