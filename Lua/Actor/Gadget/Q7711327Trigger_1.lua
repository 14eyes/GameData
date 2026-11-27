require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711327Trigger_1 = class("Q7711327Trigger_1", GadgetActorProxy)
Q7711327Trigger_1.defaultAlias = "Q7711327Trigger_1"
local Q77113ClientConfig = require("Quest/Client/Q77113ClientConfig")

local this
local subIDs = Q77113ClientConfig.SubIDs
local datas = Q77113ClientConfig.Datas
local npcs = Q77113ClientConfig.Npcs
local points = Q77113ClientConfig.Points

function Q7711327Trigger_1:OnPostDataPrepare()
    print("Q7711327Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q7711327Trigger_1:OnPostComponentPrepare()
    print("Q7711327Trigger_1 - OnPostComponentPrepare")
    this:AddComponentTrigger(9.640174, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77113)
end

function Q7711327Trigger_1:TriggerIn()
    print("Q7711327Trigger_1 - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7711327})
    this:DestroySelf()
end

function Q7711327Trigger_1:PreTriggerIn()
    print("Q7711327Trigger_1 - PreTriggerIn")
end

function Q7711327Trigger_1:LightUpTriggerIn()
    print("Q7711327Trigger_1 - LightUpTriggerIn")
end

function Q7711327Trigger_1:TriggerOut()
    print("Q7711327Trigger_1 - TriggerOut")
end

return Q7711327Trigger_1
