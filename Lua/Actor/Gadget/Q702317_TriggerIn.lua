require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702317_TriggerIn = class("Q702317_TriggerIn", GadgetActorProxy)
Q702317_TriggerIn.defaultAlias = "Q702317_TriggerIn"
local Q7023ClientConfig = require("Quest/Client/Q7023ClientConfig")

local this
local subIDs = Q7023ClientConfig.SubIDs
local datas = Q7023ClientConfig.Datas
local npcs = Q7023ClientConfig.Npcs
local points = Q7023ClientConfig.Points

function Q702317_TriggerIn:OnPostDataPrepare()
    print("Q702317_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702317_TriggerIn:OnPostComponentPrepare()
    print("Q702317_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(20, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7023)
end

function Q702317_TriggerIn:TriggerIn()
    print("Q702317_TriggerIn - TriggerIn")
    actorMgr:GetActor("7023"):TransmitPlayerWithQuestIdByData(702317, 1, datas.TransmitData_Q702317, nil, nil, nil)
end

function Q702317_TriggerIn:PreTriggerIn()
    print("Q702317_TriggerIn - PreTriggerIn")
end

function Q702317_TriggerIn:LightUpTriggerIn()
    print("Q702317_TriggerIn - LightUpTriggerIn")
end

function Q702317_TriggerIn:TriggerOut()
    print("Q702317_TriggerIn - TriggerOut")
end

return Q702317_TriggerIn
