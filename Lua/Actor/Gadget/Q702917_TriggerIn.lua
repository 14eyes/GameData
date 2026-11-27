require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702917_TriggerIn = class("Q702917_TriggerIn", GadgetActorProxy)
Q702917_TriggerIn.defaultAlias = "Q702917_TriggerIn"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702917_TriggerIn:OnPostDataPrepare()
    print("Q702917_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702917_TriggerIn:OnPostComponentPrepare()
    print("Q702917_TriggerIn - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(300, 300, 50, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702917_TriggerIn:TriggerIn()
    print("Q702917_TriggerIn - TriggerIn")
    actorMgr:GetActor("7029"):TransmitPlayerWithQuestIdByData(702917, 1, datas.TransmitData_Return, nil, nil, nil)
end

function Q702917_TriggerIn:PreTriggerIn()
    print("Q702917_TriggerIn - PreTriggerIn")
end

function Q702917_TriggerIn:LightUpTriggerIn()
    print("Q702917_TriggerIn - LightUpTriggerIn")
end

function Q702917_TriggerIn:TriggerOut()
    print("Q702917_TriggerIn - TriggerOut")
end

return Q702917_TriggerIn
