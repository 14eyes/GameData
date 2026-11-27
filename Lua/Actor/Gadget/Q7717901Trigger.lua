require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7717901Trigger = class("Q7717901Trigger", GadgetActorProxy)
Q7717901Trigger.defaultAlias = "Q7717901Trigger"
local Q77179ClientConfig = require("Quest/Client/Q77179ClientConfig")

local this
local subIDs = Q77179ClientConfig.SubIDs
local datas = Q77179ClientConfig.Datas
local npcs = Q77179ClientConfig.Npcs
local points = Q77179ClientConfig.Points

function Q7717901Trigger:OnPostDataPrepare()
    print("Q7717901Trigger - OnPostDataPrepare")
    this = self
end

function Q7717901Trigger:OnPostComponentPrepare()
    print("Q7717901Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(41.023056, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77179)
end

function Q7717901Trigger:TriggerIn()
    print("Q7717901Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7717901})
    this:DestroySelf()
end

function Q7717901Trigger:PreTriggerIn()
    print("Q7717901Trigger - PreTriggerIn")
end

function Q7717901Trigger:LightUpTriggerIn()
    print("Q7717901Trigger - LightUpTriggerIn")
end

function Q7717901Trigger:TriggerOut()
    print("Q7717901Trigger - TriggerOut")
end

return Q7717901Trigger
