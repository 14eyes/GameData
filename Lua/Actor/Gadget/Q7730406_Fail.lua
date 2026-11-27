require("Actor/ActorCommon")
local GadgetActorProxy = require("Actor/Gadget/GadgetActorProxy")

local Q7730406_Fail = class("Q7730406_Fail", GadgetActorProxy)
Q7730406_Fail.defaultAlias = "Q7730406_Fail"
local Q77304ClientConfig = require("Quest/Client/Q77304ClientConfig")

local this
local subIDs = Q77304ClientConfig.SubIDs
local datas = Q77304ClientConfig.Datas
local npcs = Q77304ClientConfig.Npcs
local points = Q77304ClientConfig.Points

function Q7730406_Fail:OnPostDataPrepare()
    print("Q7730406_Fail - OnPostDataPrepare")
    this = self
end

function Q7730406_Fail:OnPostComponentPrepare()
    print("Q7730406_Fail - OnPostComponentPrepare")
    this:AddComponentTrigger(1, DistType.EULER, {x = 0, y = 0, z = 0}, self.TriggerIn, self.TriggerOut, nil, self.PreTriggerIn, self.LightUpTriggerIn, 77304)
end

function Q7730406_Fail:TriggerIn()
    print("Q7730406_Fail - TriggerIn")
    this:DestroySelf()
end

function Q7730406_Fail:PreTriggerIn()
    print("Q7730406_Fail - PreTriggerIn")
end

function Q7730406_Fail:LightUpTriggerIn()
    print("Q7730406_Fail - LightUpTriggerIn")
end

function Q7730406_Fail:TriggerOut()
    print("Q7730406_Fail - TriggerOut")
end

return Q7730406_Fail
