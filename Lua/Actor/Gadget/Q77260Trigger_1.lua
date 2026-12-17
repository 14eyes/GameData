require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q77260Trigger_1 = class("Q77260Trigger_1", GadgetActorProxy)
Q77260Trigger_1.defaultAlias = "Q77260Trigger_1"
local Q77260ClientConfig = require("Quest/Client/Q77260ClientConfig")

local this
local subIDs = Q77260ClientConfig.SubIDs
local datas = Q77260ClientConfig.Datas
local npcs = Q77260ClientConfig.Npcs
local points = Q77260ClientConfig.Points

function Q77260Trigger_1:OnPostDataPrepare()
    print("Q77260Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q77260Trigger_1:OnPostComponentPrepare()
    print("Q77260Trigger_1 - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(30, 24, 20, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77260)
end

function Q77260Trigger_1:TriggerIn()
    print("Q77260Trigger_1 - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7726015})
    this:DestroySelf()
end

function Q77260Trigger_1:PreTriggerIn()
    print("Q77260Trigger_1 - PreTriggerIn")
end

function Q77260Trigger_1:LightUpTriggerIn()
    print("Q77260Trigger_1 - LightUpTriggerIn")
end

function Q77260Trigger_1:TriggerOut()
    print("Q77260Trigger_1 - TriggerOut")
end

return Q77260Trigger_1
