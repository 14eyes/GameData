require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711402Trigger = class("Q7711402Trigger", GadgetActorProxy)
Q7711402Trigger.defaultAlias = "Q7711402Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711402Trigger:OnPostDataPrepare()
    print("Q7711402Trigger - OnPostDataPrepare")
    this = self
end

function Q7711402Trigger:OnPostComponentPrepare()
    print("Q7711402Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(40, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711402Trigger:TriggerIn()
    print("Q7711402Trigger - TriggerIn")
    actorMgr:GetActor("77114"):QuestNarratorTask(datas.NarratorWithId7711402CommentDragon, nil)
    this:DestroySelf()
end

function Q7711402Trigger:PreTriggerIn()
    print("Q7711402Trigger - PreTriggerIn")
end

function Q7711402Trigger:LightUpTriggerIn()
    print("Q7711402Trigger - LightUpTriggerIn")
end

function Q7711402Trigger:TriggerOut()
    print("Q7711402Trigger - TriggerOut")
end

return Q7711402Trigger
