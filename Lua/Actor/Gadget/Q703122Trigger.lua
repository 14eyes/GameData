require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q703122Trigger = class("Q703122Trigger", GadgetActorProxy)
Q703122Trigger.defaultAlias = "Q703122Trigger"
local Q7031ClientConfig = require("Quest/Client/Q7031ClientConfig")

local this
local subIDs = Q7031ClientConfig.SubIDs
local datas = Q7031ClientConfig.Datas
local npcs = Q7031ClientConfig.Npcs
local points = Q7031ClientConfig.Points

function Q703122Trigger:OnPostDataPrepare()
    print("Q703122Trigger - OnPostDataPrepare")
    this = self
end

function Q703122Trigger:OnPostComponentPrepare()
    print("Q703122Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7031)
end

function Q703122Trigger:TriggerIn()
    print("Q703122Trigger - TriggerIn")
    local actor = actorMgr:GetActor("7031")
    if actor:GetQuestVar(703121, 1) == 0 then
        actor:QuestNarratorTask(datas.NarratorWithId_703106, nil)
    end

    actorMgr:GetActor("7031"):SetQuestVarByMainId(1, 1)
    this:DestroySelf()
end

function Q703122Trigger:PreTriggerIn()
    print("Q703122Trigger - PreTriggerIn")
end

function Q703122Trigger:LightUpTriggerIn()
    print("Q703122Trigger - LightUpTriggerIn")
end

function Q703122Trigger:TriggerOut()
    print("Q703122Trigger - TriggerOut")
end

return Q703122Trigger
