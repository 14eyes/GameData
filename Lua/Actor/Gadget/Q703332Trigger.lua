require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703332Trigger = class("Q703332Trigger", GadgetActorProxy)
Q703332Trigger.defaultAlias = "Q703332Trigger"
local Q7033ClientConfig = require("Quest/Client/Q7033ClientConfig")

local this
local subIDs = Q7033ClientConfig.SubIDs
local datas = Q7033ClientConfig.Datas
local npcs = Q7033ClientConfig.Npcs
local points = Q7033ClientConfig.Points

function Q703332Trigger:OnPostDataPrepare()
    print("Q703332Trigger - OnPostDataPrepare")
    this = self
end

function Q703332Trigger:OnPostComponentPrepare()
    print("Q703332Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7033)
end

function Q703332Trigger:TriggerIn()
    print("Q703332Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {703332})
    this:DestroySelf()
end

function Q703332Trigger:PreTriggerIn()
    print("Q703332Trigger - PreTriggerIn")
end

function Q703332Trigger:LightUpTriggerIn()
    print("Q703332Trigger - LightUpTriggerIn")
end

function Q703332Trigger:TriggerOut()
    print("Q703332Trigger - TriggerOut")
end

return Q703332Trigger
