require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q702616_TriggerIn02 = class("Q702616_TriggerIn02", GadgetActorProxy)
Q702616_TriggerIn02.defaultAlias = "Q702616_TriggerIn02"
local Q7026ClientConfig = require("Quest/Client/Q7026ClientConfig")

local this
local subIDs = Q7026ClientConfig.SubIDs
local datas = Q7026ClientConfig.Datas
local npcs = Q7026ClientConfig.Npcs
local points = Q7026ClientConfig.Points

function Q702616_TriggerIn02:OnPostDataPrepare()
    print("Q702616_TriggerIn02 - OnPostDataPrepare")
    this = self
end

function Q702616_TriggerIn02:OnPostComponentPrepare()
    print("Q702616_TriggerIn02 - OnPostComponentPrepare")
    this:AddComponentTrigger(90, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 7026)
end

function Q702616_TriggerIn02:TriggerIn()
    print("Q702616_TriggerIn02 - TriggerIn")
    actorUtils.FinishQuestWithParam({false}, {702617})
    this:DestroySelf()
end

function Q702616_TriggerIn02:PreTriggerIn()
    print("Q702616_TriggerIn02 - PreTriggerIn")
end

function Q702616_TriggerIn02:LightUpTriggerIn()
    print("Q702616_TriggerIn02 - LightUpTriggerIn")
end

function Q702616_TriggerIn02:TriggerOut()
    print("Q702616_TriggerIn02 - TriggerOut")
end

return Q702616_TriggerIn02
