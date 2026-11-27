require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7720506Trigger = class("Q7720506Trigger", GadgetActorProxy)
Q7720506Trigger.defaultAlias = "Q7720506Trigger"
local Q77205ClientConfig = require("Quest/Client/Q77205ClientConfig")

local this
local subIDs = Q77205ClientConfig.SubIDs
local datas = Q77205ClientConfig.Datas
local npcs = Q77205ClientConfig.Npcs
local points = Q77205ClientConfig.Points

function Q7720506Trigger:OnPostDataPrepare()
    print("Q7720506Trigger - OnPostDataPrepare")
    this = self
end

function Q7720506Trigger:OnPostComponentPrepare()
    print("Q7720506Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(4.69461, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77205)
end

function Q7720506Trigger:TriggerIn()
    print("Q7720506Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7720506})
    this:DestroySelf()
end

function Q7720506Trigger:PreTriggerIn()
    print("Q7720506Trigger - PreTriggerIn")
end

function Q7720506Trigger:LightUpTriggerIn()
    print("Q7720506Trigger - LightUpTriggerIn")
end

function Q7720506Trigger:TriggerOut()
    print("Q7720506Trigger - TriggerOut")
end

return Q7720506Trigger
