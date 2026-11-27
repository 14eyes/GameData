require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711403Trigger = class("Q7711403Trigger", GadgetActorProxy)
Q7711403Trigger.defaultAlias = "Q7711403Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711403Trigger:OnPostDataPrepare()
    print("Q7711403Trigger - OnPostDataPrepare")
    this = self
end

function Q7711403Trigger:OnPostComponentPrepare()
    print("Q7711403Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(8, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711403Trigger:TriggerIn()
    print("Q7711403Trigger - TriggerIn")
    actorMgr:GetActor("77114"):QuestNarratorTask(datas.NarratorWithId7711403CommentStage, nil)
    this:DestroySelf()
end

function Q7711403Trigger:PreTriggerIn()
    print("Q7711403Trigger - PreTriggerIn")
end

function Q7711403Trigger:LightUpTriggerIn()
    print("Q7711403Trigger - LightUpTriggerIn")
end

function Q7711403Trigger:TriggerOut()
    print("Q7711403Trigger - TriggerOut")
end

return Q7711403Trigger
