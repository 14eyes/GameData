require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009540Trigger = class("Q7009540Trigger", GadgetActorProxy)
Q7009540Trigger.defaultAlias = "Q7009540Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009540Trigger:OnPostDataPrepare()
    print("Q7009540Trigger - OnPostDataPrepare")
    this = self
end

function Q7009540Trigger:OnPostComponentPrepare()
    print("Q7009540Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009540Trigger:TriggerIn()
    print("Q7009540Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7009540})
    this:DestroySelf()
end

function Q7009540Trigger:PreTriggerIn()
    print("Q7009540Trigger - PreTriggerIn")
end

function Q7009540Trigger:LightUpTriggerIn()
    print("Q7009540Trigger - LightUpTriggerIn")
end

function Q7009540Trigger:TriggerOut()
    print("Q7009540Trigger - TriggerOut")
end

return Q7009540Trigger
