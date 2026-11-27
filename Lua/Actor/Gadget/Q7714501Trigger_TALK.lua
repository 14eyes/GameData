require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7714501Trigger_TALK = class("Q7714501Trigger_TALK", GadgetActorProxy)
Q7714501Trigger_TALK.defaultAlias = "Q7714501Trigger_TALK"
local Q77145ClientConfig = require("Quest/Client/Q77145ClientConfig")

local this
local subIDs = Q77145ClientConfig.SubIDs
local datas = Q77145ClientConfig.Datas
local npcs = Q77145ClientConfig.Npcs
local points = Q77145ClientConfig.Points

function Q7714501Trigger_TALK:OnPostDataPrepare()
    print("Q7714501Trigger_TALK - OnPostDataPrepare")
    this = self
end

function Q7714501Trigger_TALK:OnPostComponentPrepare()
    print("Q7714501Trigger_TALK - OnPostComponentPrepare")
    this:AddComponentTrigger(6, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77145)
end

function Q7714501Trigger_TALK:TriggerIn()
    print("Q7714501Trigger_TALK - TriggerIn")
    actorMgr:GetActor("77145"):RequestInteraction("", "", true)
    this:DestroySelf()
end

function Q7714501Trigger_TALK:PreTriggerIn()
    print("Q7714501Trigger_TALK - PreTriggerIn")
end

function Q7714501Trigger_TALK:LightUpTriggerIn()
    print("Q7714501Trigger_TALK - LightUpTriggerIn")
end

function Q7714501Trigger_TALK:TriggerOut()
    print("Q7714501Trigger_TALK - TriggerOut")
end

return Q7714501Trigger_TALK
