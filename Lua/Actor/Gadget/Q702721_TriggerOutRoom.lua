require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702721_TriggerOutRoom = class("Q702721_TriggerOutRoom", GadgetActorProxy)
Q702721_TriggerOutRoom.defaultAlias = "Q702721_TriggerOutRoom"
local Q7027ClientConfig = require("Quest/Client/Q7027ClientConfig")

local this
local subIDs = Q7027ClientConfig.SubIDs
local datas = Q7027ClientConfig.Datas
local npcs = Q7027ClientConfig.Npcs
local points = Q7027ClientConfig.Points

function Q702721_TriggerOutRoom:OnPostDataPrepare()
    print("Q702721_TriggerOutRoom - OnPostDataPrepare")
    this = self
end

function Q702721_TriggerOutRoom:OnPostComponentPrepare()
    print("Q702721_TriggerOutRoom - OnPostComponentPrepare")
    this:AddComponentTrigger(80, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7027)
end

function Q702721_TriggerOutRoom:TriggerIn()
    print("Q702721_TriggerOutRoom - TriggerIn")
    actorMgr:GetActor("7027"):PlayerEnterDungeonByData({entrySceneId = 20393, pointId = 1, dungeonId = 1345, questId = 702721, questPointCfgId = 2}, datas.__EmbedClientConfig_49, nil, nil)
    this:DestroySelf()
end

function Q702721_TriggerOutRoom:PreTriggerIn()
    print("Q702721_TriggerOutRoom - PreTriggerIn")
end

function Q702721_TriggerOutRoom:LightUpTriggerIn()
    print("Q702721_TriggerOutRoom - LightUpTriggerIn")
end

function Q702721_TriggerOutRoom:TriggerOut()
    print("Q702721_TriggerOutRoom - TriggerOut")
end

return Q702721_TriggerOutRoom
