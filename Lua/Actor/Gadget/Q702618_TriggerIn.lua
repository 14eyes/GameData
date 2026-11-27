require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702618_TriggerIn = class("Q702618_TriggerIn", GadgetActorProxy)
Q702618_TriggerIn.defaultAlias = "Q702618_TriggerIn"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702618_TriggerIn:OnPostDataPrepare()
    print("Q702618_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702618_TriggerIn:OnPostComponentPrepare()
    print("Q702618_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(80, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702618_TriggerIn:TriggerIn()
    print("Q702618_TriggerIn - TriggerIn")
    actorMgr:GetActor("7026"):TransmitPlayerWithQuestIdByData(702618, 1, datas.TransmitData_Q702618, nil, nil, nil)
    this:DestroySelf()
end

function Q702618_TriggerIn:PreTriggerIn()
    print("Q702618_TriggerIn - PreTriggerIn")
end

function Q702618_TriggerIn:LightUpTriggerIn()
    print("Q702618_TriggerIn - LightUpTriggerIn")
end

function Q702618_TriggerIn:TriggerOut()
    print("Q702618_TriggerIn - TriggerOut")
end

return Q702618_TriggerIn
