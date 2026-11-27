require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009541Trigger = class("Q7009541Trigger", GadgetActorProxy)
Q7009541Trigger.defaultAlias = "Q7009541Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009541Trigger:OnPostDataPrepare()
    print("Q7009541Trigger - OnPostDataPrepare")
    this = self
end

function Q7009541Trigger:OnPostComponentPrepare()
    print("Q7009541Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(16.970257, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009541Trigger:TriggerIn()
    print("Q7009541Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7009541})
    this:DestroySelf()
end

function Q7009541Trigger:PreTriggerIn()
    print("Q7009541Trigger - PreTriggerIn")
end

function Q7009541Trigger:LightUpTriggerIn()
    print("Q7009541Trigger - LightUpTriggerIn")
end

function Q7009541Trigger:TriggerOut()
    print("Q7009541Trigger - TriggerOut")
end

return Q7009541Trigger
