require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711817_Fail = class("Q7711817_Fail", GadgetActorProxy)
Q7711817_Fail.defaultAlias = "Q7711817_Fail"
local Q77118ClientConfig = require("Quest/Client/Q77118ClientConfig")

local this
local subIDs = Q77118ClientConfig.SubIDs
local datas = Q77118ClientConfig.Datas
local npcs = Q77118ClientConfig.Npcs
local points = Q77118ClientConfig.Points

function Q7711817_Fail:OnPostDataPrepare()
    print("Q7711817_Fail - OnPostDataPrepare")
    this = self
end

function Q7711817_Fail:OnPostComponentPrepare()
    print("Q7711817_Fail - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77118)
end

function Q7711817_Fail:TriggerIn()
    print("Q7711817_Fail - TriggerIn")
end

function Q7711817_Fail:PreTriggerIn()
    print("Q7711817_Fail - PreTriggerIn")
end

function Q7711817_Fail:LightUpTriggerIn()
    print("Q7711817_Fail - LightUpTriggerIn")
end

function Q7711817_Fail:TriggerOut()
    print("Q7711817_Fail - TriggerOut")
    actorUtils.FinishQuestID(true, 7711817)
    this:DestroySelf()
end

return Q7711817_Fail
