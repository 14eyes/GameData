require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702908_TriggerOutRoom = class("Q702908_TriggerOutRoom", GadgetActorProxy)
Q702908_TriggerOutRoom.defaultAlias = "Q702908_TriggerOutRoom"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702908_TriggerOutRoom:OnPostDataPrepare()
    print("Q702908_TriggerOutRoom - OnPostDataPrepare")
    this = self
end

function Q702908_TriggerOutRoom:OnPostComponentPrepare()
    print("Q702908_TriggerOutRoom - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(50, 50, 50, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702908_TriggerOutRoom:TriggerIn()
    print("Q702908_TriggerOutRoom - TriggerIn")
    actorMgr:GetActor("7029"):PlayerEnterDungeonByData({entrySceneId = 20391, pointId = 1, dungeonId = 1345, questId = 702908, questPointCfgId = 1}, datas.__EmbedClientConfig_34, nil, nil)
    this:DestroySelf()
end

function Q702908_TriggerOutRoom:PreTriggerIn()
    print("Q702908_TriggerOutRoom - PreTriggerIn")
end

function Q702908_TriggerOutRoom:LightUpTriggerIn()
    print("Q702908_TriggerOutRoom - LightUpTriggerIn")
end

function Q702908_TriggerOutRoom:TriggerOut()
    print("Q702908_TriggerOutRoom - TriggerOut")
end

return Q702908_TriggerOutRoom
