require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7009527Trigger = class("Q7009527Trigger", GadgetActorProxy)
Q7009527Trigger.defaultAlias = "Q7009527Trigger"
local Q70095ClientConfig = require("Quest/Client/Q70095ClientConfig")

local this
local subIDs = Q70095ClientConfig.SubIDs
local datas = Q70095ClientConfig.Datas
local npcs = Q70095ClientConfig.Npcs
local points = Q70095ClientConfig.Points

function Q7009527Trigger:OnPostDataPrepare()
    print("Q7009527Trigger - OnPostDataPrepare")
    this = self
end

function Q7009527Trigger:OnPostComponentPrepare()
    print("Q7009527Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 70095)
end

function Q7009527Trigger:TriggerIn()
    print("Q7009527Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {7009527})
    this:DestroySelf()
end

function Q7009527Trigger:PreTriggerIn()
    print("Q7009527Trigger - PreTriggerIn")
end

function Q7009527Trigger:LightUpTriggerIn()
    print("Q7009527Trigger - LightUpTriggerIn")
end

function Q7009527Trigger:TriggerOut()
    print("Q7009527Trigger - TriggerOut")
end

return Q7009527Trigger
