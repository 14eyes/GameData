require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7732103igger = class("Q7732103igger", GadgetActorProxy)
Q7732103igger.defaultAlias = "Q7732103igger"
local Q77321ClientConfig = require("Quest/Client/Q77321ClientConfig")

local this
local subIDs = Q77321ClientConfig.SubIDs
local datas = Q77321ClientConfig.Datas
local points = Q77321ClientConfig.Points

function Q7732103igger:OnPostDataPrepare()
    print("Q7732103igger - OnPostDataPrepare")
    this = self
end

function Q7732103igger:OnPostComponentPrepare()
    print("Q7732103igger - OnPostComponentPrepare")
    this:AddComponentTrigger(10, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77321)
end

function Q7732103igger:TriggerIn()
    print("Q7732103igger - TriggerIn")
    actorMgr:GetActor("77321"):QuestNarratorTask(datas.Narrator7732103, nil)
    this:DestroySelf()
end

function Q7732103igger:PreTriggerIn()
    print("Q7732103igger - PreTriggerIn")
end

function Q7732103igger:LightUpTriggerIn()
    print("Q7732103igger - LightUpTriggerIn")
end

function Q7732103igger:TriggerOut()
    print("Q7732103igger - TriggerOut")
end

return Q7732103igger
