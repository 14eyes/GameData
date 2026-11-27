require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702801_TriggerInReturn = class("Q702801_TriggerInReturn", GadgetActorProxy)
Q702801_TriggerInReturn.defaultAlias = "Q702801_TriggerInReturn"
local Q7028ClientConfig = require("Quest/Client/Q7028ClientConfig")

local this
local subIDs = Q7028ClientConfig.SubIDs
local datas = Q7028ClientConfig.Datas
local npcs = Q7028ClientConfig.Npcs
local points = Q7028ClientConfig.Points

function Q702801_TriggerInReturn:OnPostDataPrepare()
    print("Q702801_TriggerInReturn - OnPostDataPrepare")
    this = self
end

function Q702801_TriggerInReturn:OnPostComponentPrepare()
    print("Q702801_TriggerInReturn - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(150, 150, 20, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7028)
end

function Q702801_TriggerInReturn:TriggerIn()
    print("Q702801_TriggerInReturn - TriggerIn")
    actorMgr:GetActor("7028"):TransmitPlayerWithQuestIdByData(702801, 1, datas.TransmitData_Q702801, nil, nil, nil)
end

function Q702801_TriggerInReturn:PreTriggerIn()
    print("Q702801_TriggerInReturn - PreTriggerIn")
end

function Q702801_TriggerInReturn:LightUpTriggerIn()
    print("Q702801_TriggerInReturn - LightUpTriggerIn")
end

function Q702801_TriggerInReturn:TriggerOut()
    print("Q702801_TriggerInReturn - TriggerOut")
end

return Q702801_TriggerInReturn
