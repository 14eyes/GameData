require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711803_TaskFinish = class("Q7711803_TaskFinish", GadgetActorProxy)
Q7711803_TaskFinish.defaultAlias = "Q7711803_TaskFinish"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711803_TaskFinish:OnPostDataPrepare()
    print("Q7711803_TaskFinish - OnPostDataPrepare")
    this = self
end

function Q7711803_TaskFinish:OnPostComponentPrepare()
    print("Q7711803_TaskFinish - OnPostComponentPrepare")
    this:AddComponentTrigger(5, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711803_TaskFinish:TriggerIn()
    print("Q7711803_TaskFinish - TriggerIn")
    actorUtils.FinishQuestID(false, 7711803)
    this:DestroySelf()
end

function Q7711803_TaskFinish:PreTriggerIn()
    print("Q7711803_TaskFinish - PreTriggerIn")
end

function Q7711803_TaskFinish:LightUpTriggerIn()
    print("Q7711803_TaskFinish - LightUpTriggerIn")
end

function Q7711803_TaskFinish:TriggerOut()
    print("Q7711803_TaskFinish - TriggerOut")
end

return Q7711803_TaskFinish
