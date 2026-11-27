require("Actor/ActorCommon")
local QuestActorProxy = require("Actor/Quest/QuestActorProxy")

local Quest70140 = class("Quest70140", QuestActorProxy)
Quest70140.defaultAlias = "Quest70140"
local clientData
local this
local mainID
local actorAlias

function Quest70140:OnDataLoaded()
    clientData = self.clientData
    this = self
    mainID = clientData.MainID
    actorAlias = clientData.ActorAlias
end

function Quest70140:OnSubStartHandlerBuild()
    self.subStartHandlers = {
        ["7014001"] = self.OnSubStart7014001,
        ["7014002"] = self.OnSubStart7014002,
        ["7014003"] = self.OnSubStart7014003,
        ["7014004"] = self.OnSubStart7014004,
        ["7014005"] = self.OnSubStart7014005,
        ["7014006"] = self.OnSubStart7014006,
        ["7014007"] = self.OnSubStart7014007,
        ["7014008"] = self.OnSubStart7014008,
        ["7014009"] = self.OnSubStart7014009,
        ["7014030"] = self.OnSubStart7014030,
        ["7014010"] = self.OnSubStart7014010,
        ["7014011"] = self.OnSubStart7014011,
        ["7014012"] = self.OnSubStart7014012,
        ["7014013"] = self.OnSubStart7014013,
        ["7014014"] = self.OnSubStart7014014,
        ["7014015"] = self.OnSubStart7014015,
        ["7014016"] = self.OnSubStart7014016,
        ["7014017"] = self.OnSubStart7014017,
        ["7014018"] = self.OnSubStart7014018,
        ["7014019"] = self.OnSubStart7014019,
        ["7014020"] = self.OnSubStart7014020,
        ["7014021"] = self.OnSubStart7014021,
        ["7014022"] = self.OnSubStart7014022,
        ["7014023"] = self.OnSubStart7014023,
        ["7014024"] = self.OnSubStart7014024,
        ["7014025"] = self.OnSubStart7014025,
        ["7014026"] = self.OnSubStart7014026,
        ["7014027"] = self.OnSubStart7014027,
        ["7014028"] = self.OnSubStart7014028,
        ["7014029"] = self.OnSubStart7014029,
        ["7014031"] = self.OnSubStart7014031,
        ["7014032"] = self.OnSubStart7014032,
        ["7014033"] = self.OnSubStart7014033,
        ["7014034"] = self.OnSubStart7014034,
        ["7014035"] = self.OnSubStart7014035,
        ["7014036"] = self.OnSubStart7014036,
        ["7014037"] = self.OnSubStart7014037
    }
end

function Quest70140:OnSubFinishHandlerBuild()
    self.subFinishHandlers = {
        ["7014001"] = self.OnSubFinish7014001,
        ["7014002"] = self.OnSubFinish7014002,
        ["7014003"] = self.OnSubFinish7014003,
        ["7014004"] = self.OnSubFinish7014004,
        ["7014005"] = self.OnSubFinish7014005,
        ["7014006"] = self.OnSubFinish7014006,
        ["7014007"] = self.OnSubFinish7014007,
        ["7014008"] = self.OnSubFinish7014008,
        ["7014009"] = self.OnSubFinish7014009,
        ["7014030"] = self.OnSubFinish7014030,
        ["7014010"] = self.OnSubFinish7014010,
        ["7014011"] = self.OnSubFinish7014011,
        ["7014012"] = self.OnSubFinish7014012,
        ["7014013"] = self.OnSubFinish7014013,
        ["7014014"] = self.OnSubFinish7014014,
        ["7014015"] = self.OnSubFinish7014015,
        ["7014016"] = self.OnSubFinish7014016,
        ["7014017"] = self.OnSubFinish7014017,
        ["7014018"] = self.OnSubFinish7014018,
        ["7014019"] = self.OnSubFinish7014019,
        ["7014020"] = self.OnSubFinish7014020,
        ["7014021"] = self.OnSubFinish7014021,
        ["7014022"] = self.OnSubFinish7014022,
        ["7014023"] = self.OnSubFinish7014023,
        ["7014024"] = self.OnSubFinish7014024,
        ["7014025"] = self.OnSubFinish7014025,
        ["7014026"] = self.OnSubFinish7014026,
        ["7014027"] = self.OnSubFinish7014027,
        ["7014028"] = self.OnSubFinish7014028,
        ["7014029"] = self.OnSubFinish7014029,
        ["7014031"] = self.OnSubFinish7014031,
        ["7014032"] = self.OnSubFinish7014032,
        ["7014033"] = self.OnSubFinish7014033,
        ["7014034"] = self.OnSubFinish7014034,
        ["7014035"] = self.OnSubFinish7014035,
        ["7014036"] = self.OnSubFinish7014036,
        ["7014037"] = self.OnSubFinish7014037
    }
end

function Quest70140:OnSubFailedHandlerBuild()
    self.subFailedHandlers = {}
end

function Quest70140:Start()
    print("Start")
end

function Quest70140:OnDestroy()
    print("OnDestroy")
end

function Quest70140:OnMainFinished(arg1)
    print("OnMainFinished")
end

function Quest70140:OnMainFailed(arg1)
    print("OnMainFailed")
end

function Quest70140:OnMainCanceled(arg1)
    print("OnMainCanceled")
end

function Quest70140:OnMainPaused(arg1)
    print("OnMainPaused")
end

function Quest70140:OnSubStart7014001(arg1)
    print("OnSubStart7014001")
    actorUtils.FinishQuestWithParam({false}, {7014001})
end

function Quest70140:OnSubFinish7014001(arg1)
    print("OnSubFinish7014001")
end

function Quest70140:OnSubStart7014002(arg1)
    print("OnSubStart7014002")
end

function Quest70140:OnSubFinish7014002(arg1)
    print("OnSubFinish7014002")
end

function Quest70140:OnSubStart7014003(arg1)
    print("OnSubStart7014003")
end

function Quest70140:OnSubFinish7014003(arg1)
    print("OnSubFinish7014003")
end

function Quest70140:OnSubStart7014004(arg1)
    print("OnSubStart7014004")
end

function Quest70140:OnSubFinish7014004(arg1)
    print("OnSubFinish7014004")
end

function Quest70140:OnSubStart7014005(arg1)
    print("OnSubStart7014005")
end

function Quest70140:OnSubFinish7014005(arg1)
    print("OnSubFinish7014005")
end

function Quest70140:OnSubStart7014006(arg1)
    print("OnSubStart7014006")
end

function Quest70140:OnSubFinish7014006(arg1)
    print("OnSubFinish7014006")
end

function Quest70140:OnSubStart7014007(arg1)
    print("OnSubStart7014007")
end

function Quest70140:OnSubFinish7014007(arg1)
    print("OnSubFinish7014007")
end

function Quest70140:OnSubStart7014008(arg1)
    print("OnSubStart7014008")
end

function Quest70140:OnSubFinish7014008(arg1)
    print("OnSubFinish7014008")
end

function Quest70140:OnSubStart7014009(arg1)
    print("OnSubStart7014009")
end

function Quest70140:OnSubFinish7014009(arg1)
    print("OnSubFinish7014009")
end

function Quest70140:OnSubStart7014030(arg1)
    print("OnSubStart7014030")
end

function Quest70140:OnSubFinish7014030(arg1)
    print("OnSubFinish7014030")
end

function Quest70140:OnSubStart7014010(arg1)
    print("OnSubStart7014010")
end

function Quest70140:OnSubFinish7014010(arg1)
    print("OnSubFinish7014010")
end

function Quest70140:OnSubStart7014011(arg1)
    print("OnSubStart7014011")
end

function Quest70140:OnSubFinish7014011(arg1)
    print("OnSubFinish7014011")
end

function Quest70140:OnSubStart7014012(arg1)
    print("OnSubStart7014012")
end

function Quest70140:OnSubFinish7014012(arg1)
    print("OnSubFinish7014012")
end

function Quest70140:OnSubStart7014013(arg1)
    print("OnSubStart7014013")
end

function Quest70140:OnSubFinish7014013(arg1)
    print("OnSubFinish7014013")
end

function Quest70140:OnSubStart7014014(arg1)
    print("OnSubStart7014014")
end

function Quest70140:OnSubFinish7014014(arg1)
    print("OnSubFinish7014014")
end

function Quest70140:OnSubStart7014015(arg1)
    print("OnSubStart7014015")
end

function Quest70140:OnSubFinish7014015(arg1)
    print("OnSubFinish7014015")
end

function Quest70140:OnSubStart7014016(arg1)
    print("OnSubStart7014016")
end

function Quest70140:OnSubFinish7014016(arg1)
    print("OnSubFinish7014016")
end

function Quest70140:OnSubStart7014017(arg1)
    print("OnSubStart7014017")
end

function Quest70140:OnSubFinish7014017(arg1)
    print("OnSubFinish7014017")
end

function Quest70140:OnSubStart7014018(arg1)
    print("OnSubStart7014018")
end

function Quest70140:OnSubFinish7014018(arg1)
    print("OnSubFinish7014018")
end

function Quest70140:OnSubStart7014019(arg1)
    print("OnSubStart7014019")
end

function Quest70140:OnSubFinish7014019(arg1)
    print("OnSubFinish7014019")
end

function Quest70140:OnSubStart7014020(arg1)
    print("OnSubStart7014020")
end

function Quest70140:OnSubFinish7014020(arg1)
    print("OnSubFinish7014020")
end

function Quest70140:OnSubStart7014021(arg1)
    print("OnSubStart7014021")
end

function Quest70140:OnSubFinish7014021(arg1)
    print("OnSubFinish7014021")
end

function Quest70140:OnSubStart7014022(arg1)
    print("OnSubStart7014022")
end

function Quest70140:OnSubFinish7014022(arg1)
    print("OnSubFinish7014022")
end

function Quest70140:OnSubStart7014023(arg1)
    print("OnSubStart7014023")
end

function Quest70140:OnSubFinish7014023(arg1)
    print("OnSubFinish7014023")
end

function Quest70140:OnSubStart7014024(arg1)
    print("OnSubStart7014024")
end

function Quest70140:OnSubFinish7014024(arg1)
    print("OnSubFinish7014024")
end

function Quest70140:OnSubStart7014025(arg1)
    print("OnSubStart7014025")
end

function Quest70140:OnSubFinish7014025(arg1)
    print("OnSubFinish7014025")
end

function Quest70140:OnSubStart7014026(arg1)
    print("OnSubStart7014026")
end

function Quest70140:OnSubFinish7014026(arg1)
    print("OnSubFinish7014026")
end

function Quest70140:OnSubStart7014027(arg1)
    print("OnSubStart7014027")
end

function Quest70140:OnSubFinish7014027(arg1)
    print("OnSubFinish7014027")
end

function Quest70140:OnSubStart7014028(arg1)
    print("OnSubStart7014028")
end

function Quest70140:OnSubFinish7014028(arg1)
    print("OnSubFinish7014028")
end

function Quest70140:OnSubStart7014029(arg1)
    print("OnSubStart7014029")
end

function Quest70140:OnSubFinish7014029(arg1)
    print("OnSubFinish7014029")
end

function Quest70140:OnSubStart7014031(arg1)
    print("OnSubStart7014031")
end

function Quest70140:OnSubFinish7014031(arg1)
    print("OnSubFinish7014031")
end

function Quest70140:OnSubStart7014032(arg1)
    print("OnSubStart7014032")
end

function Quest70140:OnSubFinish7014032(arg1)
    print("OnSubFinish7014032")
end

function Quest70140:OnSubStart7014033(arg1)
    print("OnSubStart7014033")
end

function Quest70140:OnSubFinish7014033(arg1)
    print("OnSubFinish7014033")
end

function Quest70140:OnSubStart7014034(arg1)
    print("OnSubStart7014034")
end

function Quest70140:OnSubFinish7014034(arg1)
    print("OnSubFinish7014034")
end

function Quest70140:OnSubStart7014035(arg1)
    print("OnSubStart7014035")
end

function Quest70140:OnSubFinish7014035(arg1)
    print("OnSubFinish7014035")
end

function Quest70140:OnSubStart7014036(arg1)
    print("OnSubStart7014036")
end

function Quest70140:OnSubFinish7014036(arg1)
    print("OnSubFinish7014036")
end

function Quest70140:OnSubStart7014037(arg1)
    print("OnSubStart7014037")
end

function Quest70140:OnSubFinish7014037(arg1)
    print("OnSubFinish7014037")
end

return Quest70140
