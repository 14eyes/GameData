require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702706Trigger = class("Q702706Trigger", GadgetActorProxy)
Q702706Trigger.defaultAlias = "Q702706Trigger"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702706Trigger:OnPostDataPrepare()
    print("Q702706Trigger - OnPostDataPrepare")
    this = self
end

function Q702706Trigger:OnPostComponentPrepare()
    print("Q702706Trigger - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702706Trigger:TriggerIn()
    print("Q702706Trigger - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {702706})
    actorMgr:GetActor("7027"):TransmitPlayerUseCustomizedTplByQuestId(702706, 1, 49, true, 10017, 1, 12, 0)
    this:DestroySelf()
end

function Q702706Trigger:PreTriggerIn()
    print("Q702706Trigger - PreTriggerIn")
end

function Q702706Trigger:LightUpTriggerIn()
    print("Q702706Trigger - LightUpTriggerIn")
end

function Q702706Trigger:TriggerOut()
    print("Q702706Trigger - TriggerOut")
end

return Q702706Trigger
