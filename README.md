# Game data

| | Files |
|-|-|
| BinOutput | 182,841 (incl. 2,883 in `_meta`, 4 in `_unknown`) |
| ExcelBinOutput | 2,122 |
| Lua | 31,285 |

## Notes
- Only files that exist and parse in live: nothing is carried over from older versions.
- Values are never dropped for being default; floats are doubles.
- AbilityGroup, QuestExcelConfigData and DialogExcelConfigData are parsed correctly.
- Lua is decompiled and prettified.
- No TextMap yet.
- `DialogExcelConfigData` and `TalkExcelConfigData` are split into `_0`/`_1` parts (GitHub's 100 MB limit).

### Unknown files
- `BinOutput/_meta/<category>`: path unknown but the category is known, so these are almost certainly parsed correctly.
- `BinOutput/_unknown/<root>`: path and category unknown; mostly parsed correctly.

## New folders

- **BinOutput:** AbilityTimeTrack, AbyssPurify, AbyssWarRegion, ActivityAutoChessData, ActivityDigV2, ActivityMapMarkValidArea, ActivityMusicParty, ActivityMusicPartyV2, ActivityShortVideo, ActivityTowerDefenseData, ActivityTpsDefenseData, AnimatorLayerSetupData, AvatarMastery, Beyond, BeyondAvatarDisturber, BeyondHallDummy, BeyondHallFacility, BlackScreenTPL, BomberDodoco, BomberV3, BulletDistributionTemplate, CinePlay, CustomSkill, CutsceneEvent, DanicaDinner, DataSnake, DrugCollect, EffectIDData, EffectPath, Firmament, FirmamentDeform, ForgeOreInfo, GadgetMark, GalleryPreload, GalleryTheme, GuideV2, JoypadForbid, LevelPaimonEnableSetting, LevelSetting, LocalSpecialty, MapAction, MarkOfLife, MusicGameBook, NeferChess, QuestClueDecryption, QuestPlayMap, QuestSpecHint, QuickTimeCombat, ShaderConvert, ShortDialog, SoundBankMediaRef, TalkLinkBehavior, TicTacToe, ToonPerspective, TrafficGroupData, UGCBrick, UGCGadgetState, UGCGadgetTrigger, UGCMonsterGroupTrigger, UGCMonsterWaveTrigger, UGCSuite
- **AnimatorConfig:** NPC_Monster_Controller, NPC_Others_Controller
- **Audio:** Area3DAmbience/Area3DAmbienceDynamic, Beyond, GME, Maglev, Mono, MusicSegmentActs, Preload
- **AutoGen:** LSOConfig, LSOGroupedConfig, UgcHallGadget
- **Avatar:** Beyond
- **Camera:** ConfigCameraFramingParamData
- **CharacterMiscs:** AimOffset, GrapplingHookMove, LevelCurveMoveAvatar
- **Guide:** Dive, UGC
- **InterAction:** Activity/ThemeParkSim, and 117 QuestDialogue folders (WQ 84, AQ 10, Anecdote 8, EQ 5, HomeWorld 5, RoleCombat 2, COOP 1, GCG 1, Q303 1)
- **LevelDesign:** Curves, CustomGadgetVolumes, RegionalPlay/AsyncGadget, RegionalPlay/BlockIceCreature, SimplePolygons/MpForbiddenAreas, TPSCovers
- **MultilayerMapRegion:** Hesperides
- **Scene:** SceneBrokenIceTile, SceneNpcVision, SceneProp, SceneVar
- **Talent:** EquipTalents/TPSWeaponTalents
- **Talk:** Furniture, Scenery, SceneryGroup

## New excels
`<Name>ExcelConfigDataPrimaryIndex` for BydMaterial, CusmtomGadgetConfigId, CusmtomGadgetSlot, CustomGadgetRoot, CustomGadgetTab, Dungeon, DynamicBookDetails, Gadget, InferenceConclusion, InferencePage, InferenceWord, MagicStorybookDialog, Material, Npc, ProudSkill, QuestCheckBonus, QuestCheck, Reliquary, Reward.

## Hand-written readers

The client has no working reader for these files, so their readers were written for this repo, derived from older dumps
(or, for a few, from the data alone). Every one reads its file exactly to the end.

**Fields:** *unnamed* fields are `unk_<n>` or obfuscated names; *raw* fields are read without a key (the stored bytes,
not the real value).

<details>
<summary>Table of the 113 Excel readers</summary>

| Table | Rows | Fields | Notes |
|-|-:|-|-|
| `10529769793576803109` (unnamed) | 4 | 5 (5 unnamed, 5 raw) | Path unknown; sits between two excels, so most likely an excel. Only the row count key is known: all fields raw. |
| ActivityAutoTimeStopMonsterExcelConfigData | 216 | 3 (3 unnamed) | |
| ActivityCatcafeCatExcelConfigData | 5 | 9 (6 unnamed, 2 raw) | |
| ActivityGCGPVPABCEnemyExcelConfigData | 200 | 6 (6 unnamed) | 69 rows newer than the older dump. Table rebuilt since the older dump (482 rows then): only id, round and strings are certain. |
| ActivityGCGPVPABCRoundExcelConfigData | 9 | 2 (2 unnamed) | 8 rows newer than the older dump. Rounds 2-7 changed since the older dump, 8-9 new: only round 1 checked. List count key partly a guess. |
| ActivityGearExcelConfigData | 1 | 14 (1 unnamed) | |
| ActivityGearGadgetGearExcelConfigData | 7 | 8 (5 unnamed) | id and materialID both count up per row, so their order is a guess. |
| ActivityGearGadgetJigsawExcelConfigData | 6 | 5 (1 unnamed) | |
| ActivityGearGadgetShaftExcelConfigData | 1 | 6 | |
| ActivityGearJigsawExcelConfigData | 1 | 7 (1 unnamed) | |
| ActivityGearLevelExcelConfigData | 6 | 7 (1 unnamed) | |
| AlchemySimPropFactorExcelConfigData | 5,000 | 2 (2 unnamed) | |
| AlchemySimRoundQuestLimitExcelConfigData | 4 | 2 (2 unnamed) | |
| AranaraCollectionExcelConfigData | 15 | 2 (1 raw) | |
| BirthdayMailExcelConfigData | 7 | 5 | |
| BlossomOpenExcelConfigData | 11 | 2 (2 unnamed) | 5 rows newer than the older dump. |
| BlossomReviseExcelConfigData | 2 | 2 | |
| BlossomSectionOrderExcelConfigData | 97 | 4 | |
| BonusActivityExcelConfigData | 6 | 11 (5 unnamed) | |
| BrickBreakerWorldLevelExcelConfigData | 13 | 20 (7 unnamed, 4 raw) | |
| CaptureTagsExcelConfigData | 8 | 3 (1 raw) | |
| ChestLevelSetConfigData | 6 | 2 | |
| CityTaskOpenExcelConfigData | 8 | 3 | |
| DailyTaskLevelExcelConfigData | 12 | 7 (1 unnamed) | |
| DailyTaskRewardExcelConfigData | 3 | 4 | |
| DeathRegionLevelExcelConfigData | 4 | 3 (3 unnamed) | |
| DialogExcelConfigData | 443,652 | 19 (3 unnamed, 1 raw) | Refitted on the current rows; all ids of the older dump present. unkBit30 kept raw. |
| DungeonMapAreaExcelConfigData | 1 | 2 | |
| EchoShellFloatSignalExcelConfigData | 4 | 3 | |
| EchoShellSummerTimeDungeonExcelConfigData | 8 | 3 | |
| EffigyChallengeV2DifficultyExcelConfigData | 5 | 3 (1 unnamed) | |
| EffigyChallengeV2OverallExcelConfigData | 1 | 4 (1 unnamed) | |
| EpicCatalogShieldConfigData | 3 | 2 (1 unnamed) | |
| ExploreExcelConfigData | 3 | 2 | |
| ForgeRandomExcelConfigData | 11 | 5 | |
| GatherBundleExcelConfigData | 63 | 12 (12 unnamed) | 21 rows newer than the older dump. Element order and keys from the 42 rows in the older dump. |
| GCGArenaScheduleExcelConfigData | 109 | 4 (1 unnamed) | 3 rows newer than the older dump. |
| GCGArenaValueExcelConfigData | 1 | 8 (6 unnamed) | |
| GCGBossLevelExcelConfigData | 39 | 10 | |
| GCGChallengeExcelConfigData | 29 | 6 | |
| GCGDeckBackExcelConfigData | 40 | 10 | |
| GCGElementReactionExcelConfigData | 37 | 4 | |
| GCGElementReactionShowExcelConfigData | 17 | 2 (2 unnamed) | |
| GCGGameGroupExcelConfigData | 1 | 2 | |
| GCGLevelLockExcelConfigData | 4 | 6 | |
| GCGMatchExcelConfigData | 27 | 2 (2 unnamed) | 8 rows newer than the older dump. |
| GcgOtherLevelExcelConfigData | 12 | 2 | |
| GCGQuestLevelExcelConfigData | 6 | 2 | |
| GCGRuleExcelConfigData | 3 | 19 (15 unnamed) | |
| GCGSceneDistributionExcelConfigData | 6 | 5 (5 unnamed) | |
| GCGTalkDetailExcelConfigData | 1,272 | 5 | 8 rows newer than the older dump. |
| GCGTalkExcelConfigData | 547 | 17 (8 unnamed) | 4 rows newer than the older dump. |
| GCGTutorialTextExcelConfigData | 181 | 3 | |
| GcgWorldWorkTimeExcelConfigData | 3 | 3 | |
| GroupTagExcelConfigData | 4 | 2 | |
| HomeWorldExtraFurnitureExcelConfigData | 1 | 2 | |
| HomeWorldLeastShopExcelConfigData | 30 | 3 | |
| HomeWorldServerGadgetExcelConfigData | 3 | 2 | Row 3 serverGadgetId differs from the older dump (77204368, a gadget that exists now). |
| HuntingClueGatherExcelConfigData | 4 | 4 | |
| HuntingClueMonsterExcelConfigData | 14 | 7 (1 raw) | |
| HuntingGroupInfoExcelConfigData | 533 | 5 (1 raw) | |
| LanV3ShadowCameraExcelConfigData | 6 | 6 | |
| LanV3ShadowExcelConfigData | 1 | 15 (1 unnamed) | |
| LanV3ShadowLevelExcelConfigData | 12 | 10 | levelId/watcherId and inGameScreenId/outGameScreenId pairs move together, so which is which is a guess. |
| LevelTagGroupsExcelConfigData | 76 | 5 (5 unnamed) | 20 rows newer than the older dump. Two counts fitted on 3 values each: their high key bits are a guess. |
| LevelTagResetExcelConfigData | 10 | 3 | |
| MatchPunishExcelConfigData | 10 | 2 | |
| MichiaeOfferingDataExcelConfigData | 16 | 6 (3 unnamed, 2 raw) | |
| MiracleRingDropExcelConfigData | 6 | 2 | |
| MonsterChessTargetExcelConfigData | 30 | 5 (5 unnamed) | |
| MonsterRelationshipExcelConfigData | 776 | 5 (5 unnamed) | 218 rows newer than the older dump. unk_2 is the older dump's value halved (zigzag). Strings agree on all 558 older rows. |
| MonsterRelOverloadExcelConfigData | 15 | 7 (7 unnamed) | 1 row newer than the older dump. Two fields are the older dump's values halved (it dumped them zigzag-encoded). |
| MpPlayAbilityGroupExcelConfigData | 10 | 2 | |
| MpPlayScoreExcelConfigData | 5 | 3 | |
| MultistageExcelConfigData | 6 | 1 | |
| NewActivityTimeGroupExcelConfigData | 7 | 3 | |
| OfferingRandomRewardExcelConfigData | 1 | 2 (2 unnamed) | |
| OraionokamiDescExcelConfigData | 15 | 2 (2 unnamed, 1 raw) | |
| PriceTierConfigData | 96 | 2 | |
| ProductAppleGiftCardDetailConfigData | 4 | 9 (9 unnamed, 3 raw) | The older dump is misparsed: base fields and keys from ProductPsnCompensationDetail. |
| ProductGoogleGiftCardDetailConfigData | 19 | 10 (10 unnamed, 3 raw) | 4 rows newer than the older dump. |
| ProductPsnCompensationDetailConfigData | 3 | 10 (10 unnamed, 3 raw) | |
| ProductXboxPackageDetailConfigData | 2 | 10 (10 unnamed, 5 raw) | The older dump is misparsed: base fields and keys from ProductPsnCompensationDetail. |
| ProductXgpPackageDetailConfigData | 3 | 10 (10 unnamed, 5 raw) | The older dump is misparsed: same layout as ProductPsnCompensationDetail. |
| PS4DLCExcelConfigData | 2 | 10 (10 unnamed, 6 raw) | |
| PS4GroupExcelConfigData | 16 | 4 (4 unnamed, 2 raw) | 2 rows newer than the older dump. |
| PS5GroupExcelConfigData | 14 | 4 (4 unnamed, 1 raw) | 4 rows newer than the older dump. |
| PSActivitiesActivityConfigData | 8 | 10 (10 unnamed, 3 raw) | 2 rows newer than the older dump. Second mask byte. The two trailing hashes fit no key: raw. |
| PSActivitiesSubTaskConfigData | 227 | 6 (6 unnamed, 1 raw) | 66 rows newer than the older dump. Second mask byte. unk_5 (always 0x79) is not in the older dump: raw. |
| PSActivitiesTaskConfigData | 50 | 8 (8 unnamed, 2 raw) | 20 rows newer than the older dump. Second mask byte mid-row. unk_1 (a hash) fits no key: raw. |
| PuzzleFighterPreloadBlockExcelConfigData | 34 | 4 (4 unnamed) | |
| QuestAbyssWarMistExcelConfigData | 5 | 2 (2 unnamed) | |
| QuestExcelConfigData | 34,553 | 23 (8 unnamed) | Refitted on the current rows; all subIds of the older dump present. guide/guideHint are new classes. |
| QuestSummarizationTextExcelConfigData | 1,745 | 2 (2 unnamed, 1 raw) | 605 rows newer than the older dump. |
| RaffleTicketMarkExcelConfigData | 15 | 2 (2 unnamed) | |
| RandomQuestEntranceExcelConfigData | 32 | 5 | |
| RandomQuestTemplateExcelConfigData | 26 | 2 | |
| RandTaskLevelConfigData | 120 | 4 | ID, minZoneLevel and maxZoneLevel are equal in every row, so their order is a guess. |
| RandTaskRewardConfigData | 4 | 3 | One mask value in every row: fields read unconditionally. |
| RefreshIndexExcelConfigData | 167 | 5 (1 raw) | |
| RefreshPolicyExcelConfigData | 34 | 3 (3 unnamed) | 14 rows newer than the older dump. |
| ReunionScheduleExcelConfigData | 1 | 6 | |
| RoomWeatherExcelConfigData | 9 | 4 | |
| SalvageTypeDataExcelConfigData | 5 | 1 | |
| ShopmallSubTabExcelConfigData | 8 | 2 | |
| ShopRotateExcelConfigData | 22 | 4 | |
| TransPointRewardConfigData | 952 | 5 (5 unnamed) | 341 rows newer than the older dump. |
| TreasureSeelieExcelConfigData | 1 | 4 (1 unnamed) | |
| TreasureSeelieRegionExcelConfigData | 6 | 7 (3 unnamed) | |
| TriggerExcelConfigData | 184 | 4 | |
| UIInteractExcelConfigData | 9 | 1 | |
| WidgetActiveExcelConfigData | 18 | 7 (7 unnamed) | 1 row newer than the older dump. |
| WorldAreaExploreEventConfigData | 78 | 6 | |

</details>

**BinOutput readers, written or patched by hand:**

| File | Files | Notes |
|-|-:|-|
| AbilityGroup | 184 | Ported from the older reader; constants solved against the older dump. The field order changed. One presence bit and a count transform are not determined by the data. |
| GCG/Gcg_Behaviour | 315 | The client inlines the list reader, so the root is written from the data. Behaviour counts match the older dump. |
| Global/Mark/ConfigMarkGlobal | 1 | One client function was not decompiled. Its current class has the same layout as the older one; 544 entries, values match the older dump. |
| ScanEntity/ConfigScanEntity, ConfigScanEntity_Beyond | 2 | The lifter stopped after the element tag. Element tags were taken from the data and matched against the older dump by name. |
| Ability specials (float values) | - | The client's float read was lost on one path; written by hand. |
| Common/MetaConfigData | 1 | Read natively by the client (no generated reader). It is the MetaConfig path-hash tables the `_meta` categories come from: each field lists `origin`/`bin` path-hash pairs. |
| ResourceCollection | 1 | No reader in the client. Solved against an older dump, with its field names. |
| SGVRegister | 1 | No reader in the client. Solved against an older file; the class never had names, so fields are `unk_<n>`. |
| WhiteList | 1 | No reader in the client. Solved against an older file; the class never had names, so fields are `unk_<n>`. |

Also patched in the client readers:
- strings the client skips, recovered with keys from the older dump;
- MaterialSourceData and Dungeon rows, whose sub-object reads were inlined;
- arrays of structs whose reader is inlined;
- stub reads, rewritten to output their values.

## Not parsed

**3 BinOutput files** have no reader found in the client or hand-written: `Widget/ConfigWidget`, `HomeworldFurnitureLight`, `UGCLevelRecommend`.

**62 excels** ship in game files but have no reader, neither in the client nor hand-written. Other excels missing here are not shipped.

<details>
<summary>List of the 62</summary>

ActivityAdventurerStatueWatcherTypeConfigData
ActivityBubbleDramaBladeOverallExcelConfigData
AnecdoteRepeatRefreshExcelConfigData
AquariumDivingDangerExcelConfigData
AquariumDivingDropExcelConfigData
AquariumDivingDropExtraExcelConfigData
AquariumDivingGetHitExcelConfigData
AquariumDivingMonsterExcelConfigData
AquariumSellUpGoodsExcelConfigData
AutoChessTutorialData
AvatarExtraPropExcelConfigData
BaseProfileTagExcelConfigData
BeyondActivityCondExcelConfigData
BeyondActivityLevelSetExcelConfigData
BeyondActivityWelfareOverallExcelConfigData
BeyondCompAffixExcelConfigData
BeyondCompUsabilityExcelConfigData
BeyondElementReactionTypeExcelConfigData
BeyondFreeDlcRankListExcelConfigData
BeyondFreeDlcTierExcelConfigData
BeyondGlobalExcelConfigData
BeyondMatchingHidePointExcelConfigData
BeyondMatchingPunishExcelConfigData
BeyondMatchingRuleReleaseExcelConfigData
BeyondMPActionCheckExcelConfigData
BeyondNpcBodyTypeExcelConfigData
BrickBreakerLimitChallengeExcelConfigData
BydMaterialChangeExcelConfigData
DungeonExcelConfigDataSceneIndex
DungeonRosterConfigData
EnvAnimalGatherOverloadExcelConfigData
EnvAnimalWeightExcelConfigData
GamblingChessPosExcelConfigData
GCGWeekRefreshExcelConfigData
MatchNewRuleExcelConfigData
MatchNewRuleSpecifiedExcelConfigData
MCPVEMinionExcelConfigData
MCPVESkillEffectExcelConfigData
MonsterChessTurnRuleExcelConfigData
MonsterChessV2SkillExcelConfigData
MonsterChessV2TurnRuleExcelConfigData
MoonFatigueLevelExcelConfigData
NicoleReputationOverallExcelConfigData
ProductBydSubscriberDetailConfigData
ProductPS4PackageDetailConfigData
ProudSkillExcelConfigDataIndexGroupId
ProudSkillExcelConfigDataIndexGroupIdAndLevel
PS5VoiceLanguageExcelConfigData
PublicHallScheduleExcelConfigData
QuestChoicesExcelConfigData
ServerEntityDefendExcelConfigData
SnezhnayaTrainSGVExcelConfigData
SnezhnayaTrainTrackGraphExcelConfigData
TextMapOverridePS4ExcelConfigData
TextMapOverridePS5ExcelConfigData
TextMapOverrideXboxScarlettExcelConfigData
TowerDefenseArtifactGroupExcelConfigData
TpsCombatExcelConfigData
VineManRunOverallExcelConfigData
WeatherTemplateExcelConfigData
WorldAreaLevelupConfigData
WorldWatcherCondConfigData
</details>

**9 unknown files** that no found reader can read, by their asset-index neighbours. 6 sit between excels, so they are most likely more reader-less Excels.

<details>
<summary>List of the 9</summary>

| Hash | Previous | Next |
|-|-|-|
| 1106553538968314970 | LevelDesign/RegionalPlay/DeathZone/GamePlayDeathZoneConfig | LevelDesign/Routes/scene1_0_0_routes |
| 12084900476852081385 | LevelDesign/RegionalPlay/DeathZone/GamePlayDeathZoneConfig | LevelDesign/Routes/scene1_0_0_routes |
| 18149365982751639929 | Beyond/Editor/Timeline/NoteTemplates/Templates | Beyond/MonsterDefinedState/ConfigDefinedState_Beyd_Animal_Bird_Medium_Swan_01 |
| 11827258415327939101 | | Excel: AbilityOverrideExcelConfigData |
| 12023880624651808913 | Excel: BeyondSocialLevelExcelConfigData | Excel: BeyondTransferEffectExcelConfigData |
| 12127870732655167346 | Excel: GCGAbcAccelerateExcelConfigData | Excel: GCGArenaIconExcelConfigData |
| 15673377187295123837 | Excel: LilouparDataData | Excel: LimitRegionExcelConfigData |
| 16786687206630136823 | Excel: MonsterAffixExcelConfigData | Excel: MonsterChessArtifactExcelConfigData |
| 13256527909215150922 | Excel: TimeStopPhotoSettingExcelConfigData | Excel: TowerBuffExcelConfigData |

</details>
