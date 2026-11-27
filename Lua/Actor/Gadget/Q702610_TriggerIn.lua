require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702610_TriggerIn = class("Q702610_TriggerIn", GadgetActorProxy)
Q702610_TriggerIn.defaultAlias = "Q702610_TriggerIn"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702610_TriggerIn:OnPostDataPrepare()
    print("Q702610_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702610_TriggerIn:OnPostComponentPrepare()
    print("Q702610_TriggerIn - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702610_TriggerIn:TriggerIn()
    print("Q702610_TriggerIn - TriggerIn")
    actorMgr:GetActor("7026"):PlayerEnterDungeonByData({entrySceneId = 20389, pointId = 1, dungeonId = 1345, questId = 702610, questPointCfgId = 1}, datas.__EmbedClientConfig_31, nil, nil)
    this:DestroySelf()
end

function Q702610_TriggerIn:PreTriggerIn()
    print("Q702610_TriggerIn - PreTriggerIn")
end

function Q702610_TriggerIn:LightUpTriggerIn()
    print("Q702610_TriggerIn - LightUpTriggerIn")
end

function Q702610_TriggerIn:TriggerOut()
    print("Q702610_TriggerIn - TriggerOut")
end

return Q702610_TriggerIn
