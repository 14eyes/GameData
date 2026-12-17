require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77260Trigger = class("Q77260Trigger", GadgetActorProxy)
Q77260Trigger.defaultAlias = "Q77260Trigger"
local Q77260ClientConfig = require("Quest/Client/Q77260ClientConfig")

local this
local subIDs = Q77260ClientConfig.SubIDs
local datas = Q77260ClientConfig.Datas
local npcs = Q77260ClientConfig.Npcs
local points = Q77260ClientConfig.Points

function Q77260Trigger:OnPostDataPrepare()
    print("Q77260Trigger - OnPostDataPrepare")
    this = self
end

function Q77260Trigger:OnPostComponentPrepare()
    print("Q77260Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(30, 26, 20, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77260)
end

function Q77260Trigger:TriggerIn()
    print("Q77260Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7726014})
    this:DestroySelf()
end

function Q77260Trigger:PreTriggerIn()
    print("Q77260Trigger - PreTriggerIn")
end

function Q77260Trigger:LightUpTriggerIn()
    print("Q77260Trigger - LightUpTriggerIn")
end

function Q77260Trigger:TriggerOut()
    print("Q77260Trigger - TriggerOut")
end

return Q77260Trigger
