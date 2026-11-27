require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702916_TriggerIn = class("Q702916_TriggerIn", GadgetActorProxy)
Q702916_TriggerIn.defaultAlias = "Q702916_TriggerIn"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702916_TriggerIn:OnPostDataPrepare()
    print("Q702916_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702916_TriggerIn:OnPostComponentPrepare()
    print("Q702916_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(80, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702916_TriggerIn:TriggerIn()
    print("Q702916_TriggerIn - TriggerIn")
    actorMgr:GetActor("7029"):TransmitPlayerWithQuestIdByData(702916, 1, datas.TransmitData_Q702916, nil, nil, nil)
    this:DestroySelf()
end

function Q702916_TriggerIn:PreTriggerIn()
    print("Q702916_TriggerIn - PreTriggerIn")
end

function Q702916_TriggerIn:LightUpTriggerIn()
    print("Q702916_TriggerIn - LightUpTriggerIn")
end

function Q702916_TriggerIn:TriggerOut()
    print("Q702916_TriggerIn - TriggerOut")
end

return Q702916_TriggerIn
