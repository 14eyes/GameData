require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7711406Trigger = class("Q7711406Trigger", GadgetActorProxy)
Q7711406Trigger.defaultAlias = "Q7711406Trigger"
local Q77114ClientConfig = require("Quest/Client/Q77114ClientConfig")

local this
local subIDs = Q77114ClientConfig.SubIDs
local datas = Q77114ClientConfig.Datas
local npcs = Q77114ClientConfig.Npcs
local points = Q77114ClientConfig.Points

function Q7711406Trigger:OnPostDataPrepare()
    print("Q7711406Trigger - OnPostDataPrepare")
    this = self
end

function Q7711406Trigger:OnPostComponentPrepare()
    print("Q7711406Trigger - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(18, 10, 5, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77114)
end

function Q7711406Trigger:TriggerIn()
    print("Q7711406Trigger - TriggerIn")
    actorMgr:GetActor("77114"):QuestNarratorTask(datas.NarratorWithId7711406FindStage, nil)
    this:DestroySelf()
end

function Q7711406Trigger:PreTriggerIn()
    print("Q7711406Trigger - PreTriggerIn")
end

function Q7711406Trigger:LightUpTriggerIn()
    print("Q7711406Trigger - LightUpTriggerIn")
end

function Q7711406Trigger:TriggerOut()
    print("Q7711406Trigger - TriggerOut")
end

return Q7711406Trigger
