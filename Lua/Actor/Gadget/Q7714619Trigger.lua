require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714619Trigger = class("Q7714619Trigger", GadgetActorProxy)
Q7714619Trigger.defaultAlias = "Q7714619Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714619Trigger:OnPostDataPrepare()
    print("Q7714619Trigger - OnPostDataPrepare")
    this = self
end

function Q7714619Trigger:OnPostComponentPrepare()
    print("Q7714619Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714619Trigger:TriggerIn()
    print("Q7714619Trigger - TriggerIn")
    actorUtils.FinishQuestID(false, 7714619)
    this:DestroySelf()
end

function Q7714619Trigger:PreTriggerIn()
    print("Q7714619Trigger - PreTriggerIn")
    actorMgr:GetActor("77146"):QuestNarratorTask(datas.NarratorWithId7714619_1, nil)
end

function Q7714619Trigger:LightUpTriggerIn()
    print("Q7714619Trigger - LightUpTriggerIn")
end

function Q7714619Trigger:TriggerOut()
    print("Q7714619Trigger - TriggerOut")
end

return Q7714619Trigger
