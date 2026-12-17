require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q4025729Trigger = class("Q4025729Trigger", GadgetActorProxy)
Q4025729Trigger.defaultAlias = "Q4025729Trigger"
local Q40257ClientConfig = require("Quest/Client/Q40257ClientConfig")

local this
local subIDs = Q40257ClientConfig.SubIDs
local datas = Q40257ClientConfig.Datas
local npcs = Q40257ClientConfig.Npcs
local points = Q40257ClientConfig.Points

function Q4025729Trigger:OnPostDataPrepare()
    print("Q4025729Trigger - OnPostDataPrepare")
    this = self
end

function Q4025729Trigger:OnPostComponentPrepare()
    print("Q4025729Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 40257)
end

function Q4025729Trigger:TriggerIn()
    print("Q4025729Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {4025729})
    this:DestroySelf()
end

function Q4025729Trigger:PreTriggerIn()
    print("Q4025729Trigger - PreTriggerIn")
end

function Q4025729Trigger:LightUpTriggerIn()
    print("Q4025729Trigger - LightUpTriggerIn")
end

function Q4025729Trigger:TriggerOut()
    print("Q4025729Trigger - TriggerOut")
end

return Q4025729Trigger
