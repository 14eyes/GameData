require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702904_TriggerInTalk = class("Q702904_TriggerInTalk", GadgetActorProxy)
Q702904_TriggerInTalk.defaultAlias = "Q702904_TriggerInTalk"
local Q7029ClientConfig = require("Quest/Client/Q7029ClientConfig")

local this
local subIDs = Q7029ClientConfig.SubIDs
local datas = Q7029ClientConfig.Datas
local npcs = Q7029ClientConfig.Npcs
local points = Q7029ClientConfig.Points

function Q702904_TriggerInTalk:OnPostDataPrepare()
    print("Q702904_TriggerInTalk - OnPostDataPrepare")
    this = self
end

function Q702904_TriggerInTalk:OnPostComponentPrepare()
    print("Q702904_TriggerInTalk - OnPostComponentPrepare")
    this:AddCubeShapeTrigger(70, 20, 200, true, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7029)
end

function Q702904_TriggerInTalk:TriggerIn()
    print("Q702904_TriggerInTalk - TriggerIn")
    actorMgr:GetActor("7029"):CreateQuestNpcById(702904, 17201, 0, false, 0)
    actorMgr:GetActor("7029"):RequestInteraction(npcs.Npc17201.alias, "", true)
    this:DestroySelf()
end

function Q702904_TriggerInTalk:PreTriggerIn()
    print("Q702904_TriggerInTalk - PreTriggerIn")
end

function Q702904_TriggerInTalk:LightUpTriggerIn()
    print("Q702904_TriggerInTalk - LightUpTriggerIn")
end

function Q702904_TriggerInTalk:TriggerOut()
    print("Q702904_TriggerInTalk - TriggerOut")
end

return Q702904_TriggerInTalk
