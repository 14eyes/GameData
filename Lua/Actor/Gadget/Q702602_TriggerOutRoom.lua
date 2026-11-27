require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702602_TriggerOutRoom = class("Q702602_TriggerOutRoom", GadgetActorProxy)
Q702602_TriggerOutRoom.defaultAlias = "Q702602_TriggerOutRoom"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702602_TriggerOutRoom:OnPostDataPrepare()
    print("Q702602_TriggerOutRoom - OnPostDataPrepare")
    this = self
end

function Q702602_TriggerOutRoom:OnPostComponentPrepare()
    print("Q702602_TriggerOutRoom - OnPostComponentPrepare")
    this:AddComponentTrigger(100, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702602_TriggerOutRoom:TriggerIn()
    print("Q702602_TriggerOutRoom - TriggerIn")
    actorMgr:GetActor("7026"):PlayerEnterDungeonByData({entrySceneId = 20392, pointId = 1, dungeonId = 1345, questId = 702602, questPointCfgId = 1}, datas.__EmbedClientConfig_29, nil, nil)
    this:DestroySelf()
end

function Q702602_TriggerOutRoom:PreTriggerIn()
    print("Q702602_TriggerOutRoom - PreTriggerIn")
end

function Q702602_TriggerOutRoom:LightUpTriggerIn()
    print("Q702602_TriggerOutRoom - LightUpTriggerIn")
end

function Q702602_TriggerOutRoom:TriggerOut()
    print("Q702602_TriggerOutRoom - TriggerOut")
end

return Q702602_TriggerOutRoom
