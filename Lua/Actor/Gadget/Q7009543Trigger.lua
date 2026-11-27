require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009543Trigger = class("Q7009543Trigger", GadgetActorProxy)
Q7009543Trigger.defaultAlias = "Q7009543Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009543Trigger:OnPostDataPrepare()
    print("Q7009543Trigger - OnPostDataPrepare")
    this = self
end

function Q7009543Trigger:OnPostComponentPrepare()
    print("Q7009543Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(23.35389, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009543Trigger:TriggerIn()
    print("Q7009543Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7009543})
    this:DestroySelf()
end

function Q7009543Trigger:PreTriggerIn()
    print("Q7009543Trigger - PreTriggerIn")
end

function Q7009543Trigger:LightUpTriggerIn()
    print("Q7009543Trigger - LightUpTriggerIn")
end

function Q7009543Trigger:TriggerOut()
    print("Q7009543Trigger - TriggerOut")
end

return Q7009543Trigger
