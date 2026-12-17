require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q4025701Trigger = class("Q4025701Trigger", GadgetActorProxy)
Q4025701Trigger.defaultAlias = "Q4025701Trigger"
local Q40257ClientConfig = require("Quest/Client/Q40257ClientConfig")

local this
local subIDs = Q40257ClientConfig.SubIDs
local datas = Q40257ClientConfig.Datas
local npcs = Q40257ClientConfig.Npcs
local points = Q40257ClientConfig.Points

function Q4025701Trigger:OnPostDataPrepare()
    print("Q4025701Trigger - OnPostDataPrepare")
    this = self
end

function Q4025701Trigger:OnPostComponentPrepare()
    print("Q4025701Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 40257)
end

function Q4025701Trigger:TriggerIn()
    print("Q4025701Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {4025701})
    this:DestroySelf()
end

function Q4025701Trigger:PreTriggerIn()
    print("Q4025701Trigger - PreTriggerIn")
end

function Q4025701Trigger:LightUpTriggerIn()
    print("Q4025701Trigger - LightUpTriggerIn")
end

function Q4025701Trigger:TriggerOut()
    print("Q4025701Trigger - TriggerOut")
end

return Q4025701Trigger
