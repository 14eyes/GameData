require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702512_TriggerInReturn = class("Q702512_TriggerInReturn", GadgetActorProxy)
Q702512_TriggerInReturn.defaultAlias = "Q702512_TriggerInReturn"
local Q7025ClientConfig = require("Quest/Client/Q7025ClientConfig")

local this
local subIDs = Q7025ClientConfig.SubIDs
local datas = Q7025ClientConfig.Datas
local npcs = Q7025ClientConfig.Npcs
local points = Q7025ClientConfig.Points

function Q702512_TriggerInReturn:OnPostDataPrepare()
    print("Q702512_TriggerInReturn - OnPostDataPrepare")
    this = self
end

function Q702512_TriggerInReturn:OnPostComponentPrepare()
    print("Q702512_TriggerInReturn - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(350, 400, 80, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7025)
end

function Q702512_TriggerInReturn:TriggerIn()
    print("Q702512_TriggerInReturn - TriggerIn")
    actorMgr:GetActor("7025"):TransmitPlayerWithQuestIdByData(702512, 1, datas.TransmitData_Up, nil, nil, nil)
end

function Q702512_TriggerInReturn:PreTriggerIn()
    print("Q702512_TriggerInReturn - PreTriggerIn")
end

function Q702512_TriggerInReturn:LightUpTriggerIn()
    print("Q702512_TriggerInReturn - LightUpTriggerIn")
end

function Q702512_TriggerInReturn:TriggerOut()
    print("Q702512_TriggerInReturn - TriggerOut")
end

return Q702512_TriggerInReturn
