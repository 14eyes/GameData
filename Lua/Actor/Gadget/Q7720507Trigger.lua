require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7720507Trigger = class("Q7720507Trigger", GadgetActorProxy)
Q7720507Trigger.defaultAlias = "Q7720507Trigger"
local Q77205ClientConfig = require("Quest/Client/Q77205ClientConfig")

local this
local subIDs = Q77205ClientConfig.SubIDs
local datas = Q77205ClientConfig.Datas
local npcs = Q77205ClientConfig.Npcs
local points = Q77205ClientConfig.Points

function Q7720507Trigger:OnPostDataPrepare()
    print("Q7720507Trigger - OnPostDataPrepare")
    this = self
end

function Q7720507Trigger:OnPostComponentPrepare()
    print("Q7720507Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(5, 4.8, 4, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77205)
end

function Q7720507Trigger:TriggerIn()
    print("Q7720507Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7720507})
    this:DestroySelf()
end

function Q7720507Trigger:PreTriggerIn()
    print("Q7720507Trigger - PreTriggerIn")
end

function Q7720507Trigger:LightUpTriggerIn()
    print("Q7720507Trigger - LightUpTriggerIn")
end

function Q7720507Trigger:TriggerOut()
    print("Q7720507Trigger - TriggerOut")
end

return Q7720507Trigger
