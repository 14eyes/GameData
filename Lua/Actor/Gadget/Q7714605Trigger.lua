require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714605Trigger = class("Q7714605Trigger", GadgetActorProxy)
Q7714605Trigger.defaultAlias = "Q7714605Trigger"
local Q77146ClientConfig = require("Quest/Client/Q77146ClientConfig")

local this
local subIDs = Q77146ClientConfig.SubIDs
local datas = Q77146ClientConfig.Datas
local npcs = Q77146ClientConfig.Npcs
local points = Q77146ClientConfig.Points

function Q7714605Trigger:OnPostDataPrepare()
    print("Q7714605Trigger - OnPostDataPrepare")
    this = self
end

function Q7714605Trigger:OnPostComponentPrepare()
    print("Q7714605Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(25, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77146)
end

function Q7714605Trigger:TriggerIn()
    print("Q7714605Trigger - TriggerIn")
    actorMgr:GetActor("77146"):EnterSceneLookCamera({x = 9978.122, y = 198.548, z = 3824.652}, 0, 3, false, false)
    actorUtils.FinishQuestID(false, 7714605)
    this:DestroySelf()
end

function Q7714605Trigger:PreTriggerIn()
    print("Q7714605Trigger - PreTriggerIn")
    actorMgr:GetActor("77146"):QuestNarratorTask(datas.NarratorWithId7714605, nil)
end

function Q7714605Trigger:LightUpTriggerIn()
    print("Q7714605Trigger - LightUpTriggerIn")
end

function Q7714605Trigger:TriggerOut()
    print("Q7714605Trigger - TriggerOut")
end

return Q7714605Trigger
