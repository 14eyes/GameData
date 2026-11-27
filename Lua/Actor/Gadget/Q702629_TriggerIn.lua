require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702629_TriggerIn = class("Q702629_TriggerIn", GadgetActorProxy)
Q702629_TriggerIn.defaultAlias = "Q702629_TriggerIn"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702629_TriggerIn:OnPostDataPrepare()
    print("Q702629_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702629_TriggerIn:OnPostComponentPrepare()
    print("Q702629_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(50, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702629_TriggerIn:TriggerIn()
    print("Q702629_TriggerIn - TriggerIn")
    actorMgr:GetActor("7026"):TransmitPlayerWithQuestIdByData(702629, 1, datas.TransmitData_Q702629, nil, nil, nil)
    this:DestroySelf()
end

function Q702629_TriggerIn:PreTriggerIn()
    print("Q702629_TriggerIn - PreTriggerIn")
end

function Q702629_TriggerIn:LightUpTriggerIn()
    print("Q702629_TriggerIn - LightUpTriggerIn")
end

function Q702629_TriggerIn:TriggerOut()
    print("Q702629_TriggerIn - TriggerOut")
end

return Q702629_TriggerIn
