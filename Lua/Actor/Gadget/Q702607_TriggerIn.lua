require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702607_TriggerIn = class("Q702607_TriggerIn", GadgetActorProxy)
Q702607_TriggerIn.defaultAlias = "Q702607_TriggerIn"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702607_TriggerIn:OnPostDataPrepare()
    print("Q702607_TriggerIn - OnPostDataPrepare")
    this = self
end

function Q702607_TriggerIn:OnPostComponentPrepare()
    print("Q702607_TriggerIn - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(3000, 500, 550, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702607_TriggerIn:TriggerIn()
    print("Q702607_TriggerIn - TriggerIn")
    actorMgr:GetActor("7026"):PlayerEnterDungeonByData({entrySceneId = 20385, pointId = 3, dungeonId = 1355, questId = 702609, questPointCfgId = 1}, datas.__EmbedClientConfig_35, nil, nil)
    this:DestroySelf()
end

function Q702607_TriggerIn:PreTriggerIn()
    print("Q702607_TriggerIn - PreTriggerIn")
end

function Q702607_TriggerIn:LightUpTriggerIn()
    print("Q702607_TriggerIn - LightUpTriggerIn")
end

function Q702607_TriggerIn:TriggerOut()
    print("Q702607_TriggerIn - TriggerOut")
end

return Q702607_TriggerIn
