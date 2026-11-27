require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009531Trigger = class("Q7009531Trigger", GadgetActorProxy)
Q7009531Trigger.defaultAlias = "Q7009531Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009531Trigger:OnPostDataPrepare()
    print("Q7009531Trigger - OnPostDataPrepare")
    this = self
end

function Q7009531Trigger:OnPostComponentPrepare()
    print("Q7009531Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(34.289967, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009531Trigger:TriggerIn()
    print("Q7009531Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7009531})
    this:DestroySelf()
end

function Q7009531Trigger:PreTriggerIn()
    print("Q7009531Trigger - PreTriggerIn")
end

function Q7009531Trigger:LightUpTriggerIn()
    print("Q7009531Trigger - LightUpTriggerIn")
end

function Q7009531Trigger:TriggerOut()
    print("Q7009531Trigger - TriggerOut")
end

return Q7009531Trigger
