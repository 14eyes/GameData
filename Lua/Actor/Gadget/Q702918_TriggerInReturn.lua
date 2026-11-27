require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702918_TriggerInReturn = class("Q702918_TriggerInReturn", GadgetActorProxy)
Q702918_TriggerInReturn.defaultAlias = "Q702918_TriggerInReturn"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702918_TriggerInReturn:OnPostDataPrepare()
    print("Q702918_TriggerInReturn - OnPostDataPrepare")
    this = self
end

function Q702918_TriggerInReturn:OnPostComponentPrepare()
    print("Q702918_TriggerInReturn - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(200, 280, 200, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702918_TriggerInReturn:TriggerIn()
    print("Q702918_TriggerInReturn - TriggerIn")
end

function Q702918_TriggerInReturn:PreTriggerIn()
    print("Q702918_TriggerInReturn - PreTriggerIn")
end

function Q702918_TriggerInReturn:LightUpTriggerIn()
    print("Q702918_TriggerInReturn - LightUpTriggerIn")
end

function Q702918_TriggerInReturn:TriggerOut()
    print("Q702918_TriggerInReturn - TriggerOut")
    actorMgr:GetActor("7029"):TransmitPlayerWithQuestIdByData(702918, 1, datas.TransmitData_Return, nil, nil, nil)
end

return Q702918_TriggerInReturn
