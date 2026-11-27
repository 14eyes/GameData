require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009525Trigger = class("Q7009525Trigger", GadgetActorProxy)
Q7009525Trigger.defaultAlias = "Q7009525Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009525Trigger:OnPostDataPrepare()
    print("Q7009525Trigger - OnPostDataPrepare")
    this = self
end

function Q7009525Trigger:OnPostComponentPrepare()
    print("Q7009525Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009525Trigger:TriggerIn()
    print("Q7009525Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7009525)
    this:DestroySelf()
end

function Q7009525Trigger:PreTriggerIn()
    print("Q7009525Trigger - PreTriggerIn")
end

function Q7009525Trigger:LightUpTriggerIn()
    print("Q7009525Trigger - LightUpTriggerIn")
end

function Q7009525Trigger:TriggerOut()
    print("Q7009525Trigger - TriggerOut")
end

return Q7009525Trigger
