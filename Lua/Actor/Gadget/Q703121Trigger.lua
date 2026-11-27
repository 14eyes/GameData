require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703121Trigger = class("Q703121Trigger", GadgetActorProxy)
Q703121Trigger.defaultAlias = "Q703121Trigger"
local Q7031ClientConfig = require("Quest/Client/Q7031ClientConfig")

local this
local subIDs = Q7031ClientConfig.SubIDs
local datas = Q7031ClientConfig.Datas
local npcs = Q7031ClientConfig.Npcs
local points = Q7031ClientConfig.Points

function Q703121Trigger:OnPostDataPrepare()
    print("Q703121Trigger - OnPostDataPrepare")
    this = self
end

function Q703121Trigger:OnPostComponentPrepare()
    print("Q703121Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7031)
end

function Q703121Trigger:TriggerIn()
    print("Q703121Trigger - TriggerIn")
    local actor = actorMgr:GetActor("7031")
    if actor:GetQuestVar(703121, 1) == 0 then
        actor:QuestNarratorTask(datas.NarratorWithId_703106, nil)
    end

    actorMgr:GetActor("7031"):SetQuestVarByMainId(1, 1)
    this:DestroySelf()
end

function Q703121Trigger:PreTriggerIn()
    print("Q703121Trigger - PreTriggerIn")
end

function Q703121Trigger:LightUpTriggerIn()
    print("Q703121Trigger - LightUpTriggerIn")
end

function Q703121Trigger:TriggerOut()
    print("Q703121Trigger - TriggerOut")
end

return Q703121Trigger
