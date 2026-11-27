require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7724804Trigger_1 = class("Q7724804Trigger_1", GadgetActorProxy)
Q7724804Trigger_1.defaultAlias = "Q7724804Trigger_1"
local Q77248ClientConfig = require("Quest/Client/Q77248ClientConfig")

local this
local subIDs = Q77248ClientConfig.SubIDs
local datas = Q77248ClientConfig.Datas
local npcs = Q77248ClientConfig.Npcs
local points = Q77248ClientConfig.Points

function Q7724804Trigger_1:ActorDestroy(arg1, arg2)
    if arg2 == nil or arg2 == 0 then
        local actor = actorMgr:GetActor(arg1)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    else
        local str = arg1 .. tostring(arg2)
        local actor = actorMgr:GetActor(str)
        if actor ~= nil then
            actor:DestroySelf()
            return
        end
    end
end

function Q7724804Trigger_1:OnPostDataPrepare()
    print("Q7724804Trigger_1 - OnPostDataPrepare")
    this = self
end

function Q7724804Trigger_1:OnPostComponentPrepare()
    print("Q7724804Trigger_1 - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(60, 60, 30, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77248)
end

function Q7724804Trigger_1:TriggerIn()
    print("Q7724804Trigger_1 - TriggerIn")
    actorMgr:GetActor("77248"):QuestNarratorTask(datas.NarratorWithId_7713418, nil)
    this:DestroySelf()
    this:ActorDestroy("Q7724804Trigger", 77248)
end

function Q7724804Trigger_1:PreTriggerIn()
    print("Q7724804Trigger_1 - PreTriggerIn")
end

function Q7724804Trigger_1:LightUpTriggerIn()
    print("Q7724804Trigger_1 - LightUpTriggerIn")
end

function Q7724804Trigger_1:TriggerOut()
    print("Q7724804Trigger_1 - TriggerOut")
end

return Q7724804Trigger_1
