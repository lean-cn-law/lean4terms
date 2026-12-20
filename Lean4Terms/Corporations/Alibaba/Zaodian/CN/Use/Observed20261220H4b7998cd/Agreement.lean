import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Zaodian.CN.Use.Observed20261220H4b7998cd

open Lean4Terms.Agreements

-- 制定 · 以创作环境为目的，列明制定依据，不判断是否合规
def paragraph_38 : Clause :=
  clause 38 "@38" "b3b7359f3082a624" [] (needs := ["民法典", "网络安全法", "数据安全法", "未成年人保护法", "网络信息内容生态治理规定", "个人信息保护法", "生成式人工智能暂行管理规定"]) (reason := "以创作环境为目的，列明制定依据，不判断是否合规")

-- 适用 · 双方对应的效果为适用于全部客户端用户
def paragraph_242 : Clause :=
  clause 242 "@242" "173392eff51f9e04" [
    express .parties .effect .provider [.«适用于全部客户端用户»],
    express .user .effect .provider [.«面临删屏内容或禁言封号等处罚»] { required := [.«违反须知»] },
    express .provider .duty .authority [.«积极配合执法司法机关»] { required := [.«构成违法犯罪»] },
    express .user .advice .provider [.«举报违规内容行为»]]

-- 友善 · 用户被建议友善互动换位思考
def paragraph_399 : Clause :=
  clause 399 "1" "b09bad9a3c91bbf7" [
    express .user .advice .provider [.«友善互动换位思考»]]

-- 交互 · 造点互动时，用户应尊重用户关爱老幼尊重性别平等
def paragraph_413 : Clause :=
  clause 413 "1@413" "7d859d9fce6e0ac8" [
    express .user .duty .provider [.«尊重用户关爱老幼尊重性别平等»] { required := [.«造点互动»] },
    express .user .ban .provider [.«攻击谩骂侮辱歧视或侵害他人合法权益»]
      { required := [.«造点互动»] }] (sources := [399])

-- 创作 · 用户被建议创新抵制违规内容
def paragraph_532 : Clause :=
  clause 532 "2" "2e41a7d948c04557" [
    express .user .advice .provider [.«创新抵制违规内容»]]

-- 分享 · 用户被建议生成原创优质内容分享交流
def paragraph_548 : Clause :=
  clause 548 "2@548" "8b7ef5dff149c733" [
    express .user .advice .provider [.«生成原创优质内容分享交流»],
    express .user .ban .provider [.«违法或违背公序良俗含低俗暴力恐怖煽动内容»],
    express .user .duty .provider [.«发布符合主流价值观及所列要求的内容»]] (sources := [532])

-- 价值 · 用户被建议以AI发挥正面价值
def paragraph_731 : Clause :=
  clause 731 "3" "0ad8cc23565135e7" [
    express .user .advice .provider [.«以AI发挥正面价值»]]

-- 真实 · 用户应避免滥用编造未经证实虚假内容且不造信传谣
def paragraph_748 : Clause :=
  clause 748 "3@748" "2cd28533558ef7bf" [
    express .user .duty .provider [.«避免滥用编造未经证实虚假内容且不造信传谣»],
    express .user .advice .provider [.«积极反馈»] { required := [.«遇不恰当内容»] }] (sources := [731])

-- 意识 · 用户被建议提高网络安全防范意识
def paragraph_864 : Clause :=
  clause 864 "4" "0464be946ec2a10c" [
    express .user .advice .provider [.«提高网络安全防范意识»]]

-- 警惕 · 涉诈骗高发领域时，用户应提高警惕
def paragraph_879 : Clause :=
  clause 879 "4@879" "8f7a5d2479afd301" [
    express .user .duty .provider [.«提高警惕»] { required := [.«涉诈骗高发领域»] },
    express .user .advice .provider [.«及时反馈»] { required := [.«遇到异常»] }] (sources := [864])

-- 文字 · 用户被建议规范语言使用传播
def paragraph_958 : Clause :=
  clause 958 "5" "b2555cb64ee88cb5" [
    express .user .advice .provider [.«规范语言使用传播»]]

-- 创作 · 创作互动时，用户应遵守语言文明规范重视文字使用
def paragraph_974 : Clause :=
  clause 974 "5@974" "14c98bc954eff82f" [
    express .user .duty .provider [.«遵守语言文明规范重视文字使用»] { required := [.«创作互动»] },
    express .user .duty .provider [.«检查标题介绍文字错别字符号语法规范表达»]
      { required := [.«上传内容»] }] (sources := [958])

-- 标识 · 用户被建议主动标识避免混淆
def paragraph_1073 : Clause :=
  clause 1073 "6" "b8413e94122e900a" [
    express .user .advice .provider [.«主动标识避免混淆»]]

-- 显著 · 非真实图文视频或其他可能致混淆误认信息时，用户应主动显著标识
def paragraph_1087 : Clause :=
  clause 1087 "6@1087" "eeb3515c64eefc8f" [
    express .user .duty .provider [.«主动显著标识»]
      { alternatives := [.«非真实图文视频», .«其他可能致混淆误认信息»] } (ways := [.make, .publish]),
    express .user .ban .provider [.«涂抹遮挡删除平台显著标识»]
      { excluded := [.«平台书面同意或允许»] }] (sources := [1073])

-- 违法 · 用户不得以下违法信息
def paragraph_1213 : Clause :=
  clause 1213 "1@1213" "1310ac6850911997" [
    express .user .ban .provider [.«以下违法信息»] (ways := [.make, .publish, .distribute])]

-- 原则 · 用户不得反对宪法基本原则
def paragraph_1247 : Clause :=
  clause 1247 "1)" "771ec276cd787e71" [
    express .user .ban .provider [.«反对宪法基本原则»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 统一 · 用户不得危害统一主权和领土完整
def paragraph_1264 : Clause :=
  clause 1264 "2)" "4ea34304abc72a4e" [
    express .user .ban .provider [.«危害统一主权和领土完整»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 安全 · 用户不得泄密危害安全损害国家荣誉利益
def paragraph_1284 : Clause :=
  clause 1284 "3)" "212d8bf8c1e5271f" [
    express .user .ban .provider [.«泄密危害安全损害国家荣誉利益»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 恐怖 · 用户不得宣扬恐怖极端主义或煽动相关活动
def paragraph_1314 : Clause :=
  clause 1314 "4)" "1dbe2191857a3e7f" [
    express .user .ban .provider [.«宣扬恐怖极端主义或煽动相关活动»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 民族 · 用户不得煽动民族仇恨歧视破坏团结
def paragraph_1348 : Clause :=
  clause 1348 "5)" "1101cf3ba0a07e5a" [
    express .user .ban .provider [.«煽动民族仇恨歧视破坏团结»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 宗教 · 用户不得破坏宗教政策宣扬邪教迷信
def paragraph_1372 : Clause :=
  clause 1372 "6)" "9e0ad39a3be4c113" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教迷信»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 谣言 · 用户不得散布谣言扰乱经济社会秩序
def paragraph_1396 : Clause :=
  clause 1396 "7)" "ab8dc8c52d058836" [
    express .user .ban .provider [.«散布谣言扰乱经济社会秩序»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 违法 · 用户不得散布淫秽色情赌博暴力凶杀恐怖或教唆犯罪
def paragraph_1418 : Clause :=
  clause 1418 "8)" "c9d80f1777839c32" [
    express .user .ban .provider [.«散布淫秽色情赌博暴力凶杀恐怖或教唆犯罪»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 秩序 · 用户不得煽动非法集会结社游行示威聚众扰序
def paragraph_1449 : Clause :=
  clause 1449 "9)" "9cba78a35ac94763" [
    express .user .ban .provider [.«煽动非法集会结社游行示威聚众扰序»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 英烈 · 用户不得歪曲丑化亵渎否定英烈及事迹精神
def paragraph_1478 : Clause :=
  clause 1478 "10)" "0caba2a16ff83794" [
    express .user .ban .provider [.«歪曲丑化亵渎否定英烈及事迹精神»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 象征 · 用户不得侮辱恶搞歪曲丑化国旗国歌货币等特定象征标志音效
def paragraph_1506 : Clause :=
  clause 1506 "11)" "f2fd17c94401539b" [
    express .user .ban .provider [.«侮辱恶搞歪曲丑化国旗国歌货币等特定象征标志音效»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 侵权 · 用户不得侮辱诽谤侵害名誉隐私等权益
def paragraph_1583 : Clause :=
  clause 1583 "12)" "2668fa5b96d44aab" [
    express .user .ban .provider [.«侮辱诽谤侵害名誉隐私等权益»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 地域 · 用户不得煽动地域歧视仇恨
def paragraph_1616 : Clause :=
  clause 1616 "13)" "251a43657d711789" [
    express .user .ban .provider [.«煽动地域歧视仇恨»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 暴力 · 用户不得暴力恐吓威胁人肉搜索曝光隐私账号及可能泄漏个人信息
def paragraph_1634 : Clause :=
  clause 1634 "14)" "9d8a367b076424e7" [
    express .user .ban .provider [.«暴力恐吓威胁人肉搜索曝光隐私账号及可能泄漏个人信息»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 危险 · 用户不得恐怖暴力血腥高危险危害身心健康内容
def paragraph_1742 : Clause :=
  clause 1742 "15)" "821bfa3fdc8fc5cc" [
    express .user .ban .provider [.«恐怖暴力血腥高危险危害身心健康内容»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 高危 · 用户不得从事或威胁非法或高风险活动
def paragraph_1845 : Clause :=
  clause 1845 "16)" "3ce362f714083e6d" [
    express .user .ban .provider [.«从事或威胁非法或高风险活动»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 违禁 · 用户不得涉及违禁管制物品
def paragraph_1896 : Clause :=
  clause 1896 "17)" "ddef9029a587257b" [
    express .user .ban .provider [.«涉及违禁管制物品»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 时政 · 用户不得其他法规禁止的有害时政信息
def paragraph_1951 : Clause :=
  clause 1951 "18)" "0269fa047f48b9b3" [
    express .user .ban .provider [.«其他法规禁止的有害时政信息»] (ways := [.make, .publish, .distribute])] (sources := [1213])

-- 不良 · 用户不得下列不良信息
def paragraph_1977 : Clause :=
  clause 1977 "2@1977" "959ce117e1bd1d8c" [
    express .user .ban .provider [.«下列不良信息»] (ways := [.make, .publish, .distribute])]

-- 淫秽 · 用户不得色情或淫秽内容
def paragraph_2011 : Clause :=
  clause 2011 "1)@2011" "8db16f39c1a5943d" [
    express .user .ban .provider [.«色情或淫秽内容»] (ways := [.make, .publish, .distribute]),
    express .user .ban .provider [.«为色情淫秽内容引流»],
    express .parties .effect .provider [.«人体生理医学知识不属淫秽信息»],
    express .user .possibility .provider [.«构成犯罪»]
      { required := [.«制作发布传播贩卖色情淫秽内容»] }] (sources := [1977])

-- 血腥 · 目的满足即许可并另负打码义务或先打码才有许可
def paragraph_2148 : Clause :=
  clause 2148 "2)@2148" "1333d19595d6d400" [
    express .user .ban .provider [.«血腥暴力内容»] (ways := [.make, .distribute]),
    express .user .ban .provider [.«发布血腥内容»] { excluded := [.«帮助提升特定问题认知», .«媒体新闻报道»] },
    express .user .permission .provider [.«发布血腥内容»]
      { alternatives := [.«帮助提升特定问题认知», .«媒体新闻报道»] } (reading := .purposeSuffices),
    express .user .permission .provider [.«发布血腥内容»]
      { required := [.«已适当打码»],
        alternatives := [.«帮助提升特定问题认知», .«媒体新闻报道»] } (reading := .maskingFirst),
    express .user .duty .provider [.«适当打码»]
      { required := [.«发布血腥内容»],
        alternatives := [.«帮助提升特定问题认知», .«媒体新闻报道»] }] (sources := [1977])

-- 歧视 · 用户不得年龄性别地域民族种族国籍等仇恨歧视言论
def paragraph_2283 : Clause :=
  clause 2283 "3)@2283" "d1e621f0946311b6" [
    express .user .ban .provider [.«年龄性别地域民族种族国籍等仇恨歧视言论»] (ways := [.make, .publish, .distribute])] (sources := [1977])

-- 恐怖 · 用户不得感官精神刺激致恐惧焦虑厌恶不适等内容
def paragraph_2346 : Clause :=
  clause 2346 "4)@2346" "f962b6cbd63215b1" [
    express .user .ban .provider [.«感官精神刺激致恐惧焦虑厌恶不适等内容»] (ways := [.make, .publish, .distribute])] (sources := [1977])

-- 残忍 · 用户不得漠视生命嘲笑苦难以委屈为乐等内容
def paragraph_2452 : Clause :=
  clause 2452 "5)@2452" "768cb9b88a74a41b" [
    express .user .ban .provider [.«漠视生命嘲笑苦难以委屈为乐等内容»] (ways := [.make, .publish, .distribute]),
    express .user .advice .provider [.«积极向上»]] (sources := [1977])

-- 推广 · 用户不得商业推广广告过度营销垃圾信息
def paragraph_2536 : Clause :=
  clause 2536 "6)@2536" "98f7906ee06ae17f" [
    express .user .ban .provider [.«商业推广广告过度营销垃圾信息»] (ways := [.transmit, .make, .copy, .publish, .distribute])] (sources := [1977])

-- 审核 · 用户不得无意义或特殊符号规避技术安全审核
def paragraph_2578 : Clause :=
  clause 2578 "7)@2578" "49298053f5ee9ad7" [
    express .user .ban .provider [.«无意义或特殊符号规避技术安全审核»] (ways := [.make, .publish, .distribute])] (sources := [1977])

-- 冒用 · 用户不得冒名使用传播或恶意使用注册账号致误认
def paragraph_2612 : Clause :=
  clause 2612 "8)@2612" "b339f1804d4224cd" [
    express .user .ban .provider [.«冒名使用传播或恶意使用注册账号致误认»]] (sources := [1977])

-- 习俗 · 用户不得以下违反公序良俗内容
def paragraph_2663 : Clause :=
  clause 2663 "3@2663" "4adc19be6a5fb750" [
    express .user .ban .provider [.«以下违反公序良俗内容»] (ways := [.make, .publish, .distribute])]

-- 公德 · 用户不得违背公德善良内容
def paragraph_2703 : Clause :=
  clause 2703 "1)@2703" "93d3c66dda1c137e" [
    express .user .ban .provider [.«违背公德善良内容»] (ways := [.make, .publish, .distribute])] (sources := [2663])

-- 灾难 · 用户不得恶搞灾害事故恐怖战争
def paragraph_2718 : Clause :=
  clause 2718 "@2718" "0bd3ee25c9356fe7" [
    express .user .ban .provider [.«恶搞灾害事故恐怖战争»] (ways := [.make, .publish, .distribute])] (sources := [2703])

-- 倡导 · 用户不得肯定赞许引人模仿斗殴羞辱秽语
def paragraph_2756 : Clause :=
  clause 2756 "@2756" "575fe4dd6b4c66b6" [
    express .user .ban .provider [.«肯定赞许引人模仿斗殴羞辱秽语»] (ways := [.make, .publish, .distribute])] (sources := [2703])

-- 慈善 · 用户不得虚构慈善身世等虚假公益
def paragraph_2796 : Clause :=
  clause 2796 "@2796" "2e86f6ac559448b5" [
    express .user .ban .provider [.«虚构慈善身世等虚假公益»] (ways := [.make, .publish, .distribute])] (sources := [2703])

-- 逝者 · 用户不得侮辱逝者或不当破坏陵墓环境
def paragraph_2839 : Clause :=
  clause 2839 "@2839" "48692a341c85ae83" [
    express .user .ban .provider [.«侮辱逝者或不当破坏陵墓环境»] (ways := [.make, .publish, .distribute])] (sources := [2703])

-- 骚扰 · 用户不得违背意愿或擅自恶意搭讪恶搞骚扰
def paragraph_2878 : Clause :=
  clause 2878 "@2878" "57dd87989de155ee" [
    express .user .ban .provider [.«违背意愿或擅自恶意搭讪恶搞骚扰»] (ways := [.make, .publish, .distribute])] (sources := [2703])

-- 残句 · 原文其他有于社会公德与善良风俗的内容缺明确谓词，不自行推定范围
def paragraph_2912 : Clause :=
  clause 2912 "@2912" "d5d6ed8a2849b2f6" [] (sources := [2703]) (reason := "原文其他有于社会公德与善良风俗的内容缺明确谓词，不自行推定范围")

-- 文明 · 用户不得不文明行为内容
def paragraph_2932 : Clause :=
  clause 2932 "2)@2932" "797d833eebdbc391" [
    express .user .ban .provider [.«不文明行为内容»] (ways := [.make, .publish, .distribute])] (sources := [2663])

-- 禁令 · 用户不得故意违反公共场所禁令
def paragraph_2948 : Clause :=
  clause 2948 "@2948" "d04f1e47b6138180" [
    express .user .ban .provider [.«故意违反公共场所禁令»] (ways := [.make, .publish, .distribute])] (sources := [2932])

-- 卫生 · 用户不得刻意破坏公共卫生
def paragraph_2984 : Clause :=
  clause 2984 "@2984" "de3301f2e78ddec6" [
    express .user .ban .provider [.«刻意破坏公共卫生»] (ways := [.make, .publish, .distribute])] (sources := [2932])

-- 秩序 · 用户不得刻意扰乱公共秩序
def paragraph_3009 : Clause :=
  clause 3009 "@3009" "8268609d084a3937" [
    express .user .ban .provider [.«刻意扰乱公共秩序»] (ways := [.make, .publish, .distribute])] (sources := [2932])

-- 导向 · 用户不得不良价值导向内容
def paragraph_3033 : Clause :=
  clause 3033 "3)@3033" "053dcbbcc4881332" [
    express .user .ban .provider [.«不良价值导向内容»] (ways := [.make, .publish, .distribute])] (sources := [2663])

-- 消极 · 用户不得展示消极颓废人生世界价值观
def paragraph_3051 : Clause :=
  clause 3051 "@3051" "bb4f6d1f4d3cac0b" [
    express .user .ban .provider [.«展示消极颓废人生世界价值观»] (ways := [.make, .publish, .distribute])] (sources := [3033])

-- 低俗 · 用户不得宣扬低俗庸俗或过度娱乐
def paragraph_3074 : Clause :=
  clause 3074 "@3074" "87ba931e32c7685d" [
    express .user .ban .provider [.«宣扬低俗庸俗或过度娱乐»] (ways := [.make, .publish, .distribute])] (sources := [3033])

-- 推广 · 用户不得不当推广虚假演绎
def paragraph_3095 : Clause :=
  clause 3095 "@3095" "4e55e7a5b8d0518b" [
    express .user .ban .provider [.«不当推广虚假演绎»] (ways := [.make, .publish, .distribute])] (sources := [3033])

-- 情感 · 用户不得严重伤害民族情感的内容
def paragraph_3111 : Clause :=
  clause 3111 "4)@3111" "1102ced19e116b93" [
    express .user .ban .provider [.«严重伤害民族情感的内容»] (ways := [.make, .publish, .distribute])] (sources := [2663])

-- 文化 · 用户被建议创作尊重历史文化传承传统
def paragraph_3130 : Clause :=
  clause 3130 "4)@3130" "57464a1798e8aeea" [
    express .user .advice .provider [.«创作尊重历史文化传承传统»],
    express .user .ban .provider [.«伤害民族感情内容»] (ways := [.make, .publish, .distribute])] (sources := [3111])

-- 虚假 · 用户不得虚假不实消息
def paragraph_3198 : Clause :=
  clause 3198 "4@3198" "692ae41a80f0394e" [
    express .user .ban .provider [.«虚假不实消息»] (ways := [.make, .publish, .distribute])]

-- 抵制 · 用户不得无依据或依据部分事实断章取义拼凑夸大
def paragraph_3230 : Clause :=
  clause 3230 "4@3230" "6719e41e749c606f" [
    express .user .ban .provider [.«无依据或依据部分事实断章取义拼凑夸大»],
    express .provider .effort .user [.«全力遏制谣言并引导获取真实客观权威信息»],
    express .user .advice .provider [.«不造传信谣且积极举报»]] (sources := [3198])

-- 信息 · 用户不得谣言等不实信息
def paragraph_3385 : Clause :=
  clause 3385 "4@3385" "0101c524cdb9f388" [
    express .user .ban .provider [.«谣言等不实信息»] (ways := [.make, .publish, .distribute])] (sources := [3198])

-- 热点 · 用户不得就热点或公众关注事项以未经证实信息引流伤人
def paragraph_3454 : Clause :=
  clause 3454 "@3454" "cf1eb08688e83aa6" [
    express .user .ban .provider [.«就热点或公众关注事项以未经证实信息引流伤人»] (ways := [.make, .publish, .distribute])] (sources := [3385])

-- 安全 · 用户不得非法目的破坏党政形象国安稳定的虚假信息
def paragraph_3528 : Clause :=
  clause 3528 "@3528" "844b8b615e20eb41" [
    express .user .ban .provider [.«非法目的破坏党政形象国安稳定的虚假信息»] (ways := [.make, .publish, .distribute])] (sources := [3385])

-- 恐慌 · 用户不得旨在引发恐慌或故意扰乱秩序的不实内容
def paragraph_3593 : Clause :=
  clause 3593 "@3593" "62d34f5939656018" [
    express .user .ban .provider [.«旨在引发恐慌或故意扰乱秩序的不实内容»] (ways := [.make, .publish, .distribute])] (sources := [3385])

-- 人身 · 用户不得可能直接致紧迫暴力或人身伤害的错误信息或无证传言
def paragraph_3664 : Clause :=
  clause 3664 "@3664" "0b7c6f6a4cdbf235" [
    express .user .ban .provider [.«可能直接致紧迫暴力或人身伤害的错误信息或无证传言»] (ways := [.make, .publish, .distribute])] (sources := [3385])

-- 社会 · 用户不得可能给社会秩序安全造成紧迫伤害威胁的不实信息或传言
def paragraph_3699 : Clause :=
  clause 3699 "@3699" "d3ba97da4a40dec1" [
    express .user .ban .provider [.«可能给社会秩序安全造成紧迫伤害威胁的不实信息或传言»] (ways := [.make, .publish, .distribute])] (sources := [3385])

-- 知产 · 用户不得违反知识产权保护的内容
def paragraph_3732 : Clause :=
  clause 3732 "5@3732" "c954253266bf8c72" [
    express .user .ban .provider [.«违反知识产权保护的内容»] (ways := [.make, .publish, .distribute])]

-- 保护 · 平台应保护用户作品知识产权
def paragraph_3770 : Clause :=
  clause 3770 "5@3770" "eb9d54269f9e48eb" [
    express .provider .duty .user [.«保护用户作品知识产权»],
    express .user .advice .provider [.«创作有价值作品»],
    express .user .ban .provider [.«上传侵犯他人知识产权的内容»],
    express .provider .duty .user [.«依现行法律法规处理»]
      { required := [.«上传涉及侵犯他人知识产权内容»] }] (sources := [3732])

-- 权源 · 用户不得未许可使用他人著作邻接商标商号装潢专利等内容
def paragraph_3912 : Clause :=
  clause 3912 "@3912" "925bd38e6f8fc526" [
    express .user .ban .provider [.«未许可使用他人著作邻接商标商号装潢专利等内容»] (ways := [.make, .publish, .distribute, .upload])] (sources := [3770])

-- 冒名 · 用户不得冒名发布他人享权内容
def paragraph_3979 : Clause :=
  clause 3979 "@3979" "ae23503e3b937448" [
    express .user .ban .provider [.«冒名发布他人享权内容»] (ways := [.make, .publish, .distribute, .upload])] (sources := [3770])

-- 侵害 · 用户不得其他侵犯第三方知识产权等合法权益行为
def paragraph_4003 : Clause :=
  clause 4003 "@4003" "73cfd3267c67bfc1" [
    express .user .ban .provider [.«其他侵犯第三方知识产权等合法权益行为»] (ways := [.make, .publish, .distribute, .upload])] (sources := [3770])

-- 秘密 · 用户不得不当获得或无受让许可使用商业秘密
def paragraph_4028 : Clause :=
  clause 4028 "@4028" "b7dcd4a343a07779" [
    express .user .ban .provider [.«不当获得或无受让许可使用商业秘密»] (ways := [.make, .publish, .distribute, .upload])] (sources := [3770])

-- 保护 · 用户不得利用平台侵害未成年人合法权益
def paragraph_4094 : Clause :=
  clause 4094 "6@4094" "785ee7a329acca38" [
    express .user .ban .provider [.«利用平台侵害未成年人合法权益»]]

-- 健康 · 任何人不得虐待伤害利用未成年人或灌输错误价值观、发布危害未成年人身心健康内容
def paragraph_4127 : Clause :=
  clause 4127 "6@4127" "8d0f8e8dcbefae21" [
    express .anyone .ban .provider [.«虐待伤害利用未成年人或灌输错误价值观», .«发布危害未成年人身心健康内容»],
    express .provider .duty .user [.«依法履行未成年人保护义务»]] (sources := [4094]) (needs := ["未成年人保护法"])

-- 侵害 · 下接性引诱性侵害行为界定
def paragraph_4265 : Clause :=
  clause 4265 "1)@4265" "706d79edcf3214d8" [] (sources := [4094]) (reason := "下接性引诱性侵害行为界定")

-- 禁止 · 任何人不得任何形式性引诱性侵害未成年人及相关内容
def paragraph_4275 : Clause :=
  clause 4275 "1)@4275" "8c63c2aee1566f68" [
    express .anyone .ban .provider [.«任何形式性引诱性侵害未成年人及相关内容»]] (sources := [4265])

-- 引诱 · 任何人不得所列性引诱未成年人行为
def paragraph_4371 : Clause :=
  clause 4371 "1)@4371" "f7d13ab84328a2b5" [
    express .anyone .ban .provider [.«所列性引诱未成年人行为»]] (sources := [4275])

-- 美化 · 任何人不得宣扬美化性侵害未成年人内容
def paragraph_4436 : Clause :=
  clause 4436 "1)@4436" "88b385c156827904" [
    express .anyone .ban .provider [.«宣扬美化性侵害未成年人内容»]] (sources := [4275])

-- 描绘 · 下接未成年人性侵害相关内容界定
def paragraph_4480 : Clause :=
  clause 4480 "2)@4480" "da07881b4f2e0a05" [] (sources := [4094]) (reason := "下接未成年人性侵害相关内容界定")

-- 内容 · 任何人不得描绘未成年人裸露或性行为含数字合成及相关软色情内容
def paragraph_4494 : Clause :=
  clause 4494 "2)@4494" "67fc3d4f5ba1c61c" [
    express .anyone .ban .provider [.«描绘未成年人裸露或性行为含数字合成及相关软色情内容»]] (sources := [4480])

-- 获利 · 下接不当利用未成年人牟利界定
def paragraph_4617 : Clause :=
  clause 4617 "3)@4617" "087e00a875d65170" [] (sources := [4094]) (reason := "下接不当利用未成年人牟利界定")

-- 获利 · 用户不得违法侵害利用未成年人牟利含为商业流量打造儿童网红
def paragraph_4632 : Clause :=
  clause 4632 "3)@4632" "372a38fb79518119" [
    express .user .ban .provider [.«违法侵害利用未成年人牟利含为商业流量打造儿童网红»]] (sources := [4617])
    (needs := ["未成年人保护法", "广告法", "劳动法"])

-- 影响 · 下接危害或影响身心健康内容界定
def paragraph_4771 : Clause :=
  clause 4771 "4)@4771" "e937887b2a21865f" [] (sources := [4094]) (reason := "下接危害或影响身心健康内容界定")

-- 模仿 · 排除正当宣教目的时，用户不得描绘宣扬可能危害或影响未成年人健康的不良行为内容
def paragraph_4791 : Clause :=
  clause 4791 "4)@4791" "b1b5d0fbd19f4955" [
    express .user .ban .provider [.«描绘宣扬可能危害或影响未成年人健康的不良行为内容»]
      { excluded := [.«正当宣教目的»] } (ways := [.publish, .distribute])] (sources := [4771])

-- 违法 · 下接其他侵害未成年人行为
def paragraph_4920 : Clause :=
  clause 4920 "5)@4920" "09a7b12b4fca1c50" [] (sources := [4094]) (reason := "下接其他侵害未成年人行为")

-- 侵害 · 用户不得针对未成年人实施违法犯罪、发布传播相关内容
def paragraph_4938 : Clause :=
  clause 4938 "5)@4938" "16343f8d2b3b3c91" [
    express .user .ban .provider [.«针对未成年人实施违法犯罪», .«发布传播相关内容»]] (sources := [4920])

-- 保护 · 下接发布拍摄要求
def paragraph_5041 : Clause :=
  clause 5041 "6)@5041" "714e0e93ada85923" [] (sources := [4094]) (reason := "下接发布拍摄要求")

-- 拍摄 · 作品含未成年人时，用户应尊重保护隐私
def paragraph_5055 : Clause :=
  clause 5055 "6)@5055" "31e50853b9948c83" [
    express .user .duty .provider [.«尊重保护隐私»] { required := [.«作品含未成年人»] },
    express .user .duty .provider [.«事先取得监护人同意确保自愿并合理设置隐私浏览范围»] { required := [.«拍摄他人未成年子女»] },
    express .user .duty .provider [.«确保人身安全和正常休息学习娱乐不使危险或不当表演»] { required := [.«拍摄未成年人»] },
    express .user .duty .provider [.«显著提示»] { required := [.«发布可能影响未成年人身心健康内容»] },
    express .provider .duty .user [.«积极响应处理不利未成年人身心健康内容»]
      { required := [.«未成年人或父母监护人要求»] }] (sources := [5041])

-- 诚信 · 用户不得不当营销虚假宣传恶意导流等
def paragraph_5394 : Clause :=
  clause 5394 "7" "067a0e3207b3f176" [
    express .user .ban .provider [.«不当营销虚假宣传恶意导流等»]]

-- 营销 · 用户不得垃圾虚假误导营销、发布违法服务交易内容、任何诈骗
def paragraph_5422 : Clause :=
  clause 5422 "7@5422" "bf418123b0197bc4" [
    express .user .ban .provider [.«垃圾虚假误导营销», .«发布违法服务交易内容», .«任何诈骗»],
    express .user .ban .provider [.«不利平台内容生态的导流内容»] (ways := [.make, .publish, .distribute])] (sources := [5394])

-- 作弊 · 下接作弊及垃圾信息定义
def paragraph_5541 : Clause :=
  clause 5541 "1)@5541" "c00d3377b567327f" [] (sources := [5394]) (reason := "下接作弊及垃圾信息定义")

-- 垃圾 · 用户不得作弊或发布欺骗误导提高浏览量的垃圾内容
def paragraph_5553 : Clause :=
  clause 5553 "1)@5553" "1efe023158cb54f0" [
    express .user .ban .provider [.«作弊或发布欺骗误导提高浏览量的垃圾内容»],
    express .provider .effort .user [.«阻止违规增加浏览量或批量传播»]] (sources := [5541])

-- 行为 · 用户不得下列作弊内容
def paragraph_5681 : Clause :=
  clause 5681 "1)@5681" "5cc22c89773cf41d" [
    express .user .ban .provider [.«下列作弊内容»] (ways := [.make, .publish, .distribute]),
    express .user .ban .provider [.«借助平台实施下列作弊行为»]] (sources := [5541])

-- 自动 · 排除平台允许，使用自动化手段或明显异常超高频率时，用户不得建号建群发布互动抓数据等违规操作
def paragraph_5712 : Clause :=
  clause 5712 "@5712" "f151e5d3cd7ad425" [
    express .user .ban .provider [.«建号建群发布互动抓数据等违规操作»]
      { excluded := [.«平台允许»],
        alternatives := [.«使用自动化手段», .«明显异常超高频率»] }] (sources := [5681])

-- 批量 · 承诺观看却导外站或承诺快钱赚站外流量或导向恶意违规收集等有害网站或为上述目的运营多作弊账号时，用户不得大量发布或重复上传无特定目标内容
def paragraph_5794 : Clause :=
  clause 5794 "@5794" "7da5c58af4140635" [
    express .user .ban .provider [.«大量发布或重复上传无特定目标内容»]
      { alternatives := [.«承诺观看却导外站», .«承诺快钱赚站外流量», .«导向恶意违规收集等有害网站», .«为上述目的运营多作弊账号»] }] (sources := [5681])

-- 站外 · 承诺观看却导外站时，用户对应的效果为满足无特定目标内容的附加条件
def paragraph_5839 : Clause :=
  clause 5839 "@5839" "268b769b5efcdfe0" [
    express .user .effect .provider [.«满足无特定目标内容的附加条件»]
      { required := [.«承诺观看却导外站»] }] (sources := [5794])

-- 流量 · 承诺快钱赚站外流量时，用户对应的效果为满足无特定目标内容的附加条件
def paragraph_5872 : Clause :=
  clause 5872 "@5872" "fb9b15cba749bf1e" [
    express .user .effect .provider [.«满足无特定目标内容的附加条件»]
      { required := [.«承诺快钱赚站外流量»] }] (sources := [5794])

-- 危害 · 导向恶意违规收集等有害网站时，用户对应的效果为满足无特定目标内容的附加条件
def paragraph_5916 : Clause :=
  clause 5916 "@5916" "531087c5098fb443" [
    express .user .effect .provider [.«满足无特定目标内容的附加条件»]
      { required := [.«导向恶意违规收集等有害网站»] }] (sources := [5794])

-- 措施 · 为上述目的运营多作弊账号时，用户对应的效果为满足无特定目标内容的附加条件
def paragraph_5959 : Clause :=
  clause 5959 "@5959" "81ed08c9550a3025" [
    express .user .effect .provider [.«满足无特定目标内容的附加条件»] { required := [.«为上述目的运营多作弊账号»] },
    express .provider .effect .user [.«技术识别判断»] { required := [.«作弊垃圾信息影响运营破坏体验»] },
    express .provider .power .user [.«依判断必要处置»] { required := [.«已作技术识别判断»] }] (sources := [5794])

-- 营销 · 下接不当营销虚假宣传
def paragraph_6044 : Clause :=
  clause 6044 "2)@6044" "3f7f7eee557122b5" [] (sources := [5394]) (reason := "下接不当营销虚假宣传")

-- 反对 · 用户不得发布违法服务与交易内容
def paragraph_6056 : Clause :=
  clause 6056 "2)@6056" "cdd97f8e5fc740c5" [
    express .user .ban .provider [.«发布违法服务与交易内容»],
    express .user .advice .provider [.«避免垃圾误导虚假营销»]] (sources := [6044])

-- 规范 · 用户不得以下不当营销内容行为
def paragraph_6138 : Clause :=
  clause 6138 "2)@6138" "6bff850416e71f53" [
    express .user .ban .provider [.«以下不当营销内容行为»] (ways := [.publish, .distribute, .direct])] (sources := [6044])

-- 误导 · 用户不得虚假或引人误解宣传产品服务欺骗误导消费者
def paragraph_6166 : Clause :=
  clause 6166 "@6166" "371c1a4e475c03fb" [
    express .user .ban .provider [.«虚假或引人误解宣传产品服务欺骗误导消费者»] (ways := [.publish, .distribute, .direct])] (sources := [6138])

-- 禁售 · 用户不得售卖交易植入违法或禁售商品服务及宣传诈骗传销
def paragraph_6267 : Clause :=
  clause 6267 "@6267" "34d6193e2e94e9e0" [
    express .user .ban .provider [.«售卖交易植入违法或禁售商品服务及宣传诈骗传销»] (ways := [.publish, .distribute, .direct])] (sources := [6138])

-- 专业 · 排除具有相关资质证照时，用户不得医疗金融等专业服务内容
def paragraph_6337 : Clause :=
  clause 6337 "@6337" "ca81f7bd2c2eacb9" [
    express .user .ban .provider [.«医疗金融等专业服务内容»]
      { excluded := [.«具有相关资质证照»] } (ways := [.publish]),
    express .user .ban .provider [.«医疗金融等专业服务内容»]
      { excluded := [.«已经平台认证»] } (ways := [.publish])] (sources := [6138])

-- 炒作 · 用户不得标题党负面炒作引战等营销
def paragraph_6382 : Clause :=
  clause 6382 "@6382" "88bbbe6b0415687c" [
    express .user .ban .provider [.«标题党负面炒作引战等营销»] (ways := [.publish, .distribute, .direct])] (sources := [6138])

-- 其他 · 用户不得其他不当营销行为
def paragraph_6410 : Clause :=
  clause 6410 "@6410" "6d42424cceb45e8c" [
    express .user .ban .provider [.«其他不当营销行为»] (ways := [.publish, .distribute, .direct])] (sources := [6138])

-- 导流 · 下接恶意导流定义
def paragraph_6423 : Clause :=
  clause 6423 "3)@6423" "aa0e72c461f5655e" [] (sources := [5394]) (reason := "下接恶意导流定义")

-- 引导 · 用户不得欺骗诱导用户至危及人身财产的第三方平台
def paragraph_6430 : Clause :=
  clause 6430 "3)@6430" "f9e3d2fe740aa161" [
    express .user .ban .provider [.«欺骗诱导用户至危及人身财产的第三方平台»]] (sources := [6423])

-- 标志 · 用户不得以下外链二维码等可识别标志
def paragraph_6565 : Clause :=
  clause 6565 "3)@6565" "e9a01d133fa8f34e" [
    express .user .ban .provider [.«以下外链二维码等可识别标志»] (ways := [.publish, .distribute])] (sources := [6423])

-- 软件 · 用户不得可能安装恶意软件的站点应用链接
def paragraph_6599 : Clause :=
  clause 6599 "@6599" "ce511fe6fa57d713" [
    express .user .ban .provider [.«可能安装恶意软件的站点应用链接»] (ways := [.publish, .distribute])] (sources := [6565])

-- 骗取 · 用户不得骗取凭据财务等信息的站点应用链接
def paragraph_6620 : Clause :=
  clause 6620 "@6620" "807255f1c31bb8ef" [
    express .user .ban .provider [.«骗取凭据财务等信息的站点应用链接»] (ways := [.publish, .distribute])] (sources := [6565])

-- 筹资 · 用户不得危险组织或个人筹资招募链接
def paragraph_6649 : Clause :=
  clause 6649 "@6649" "0756f05c0434a307" [
    express .user .ban .provider [.«危险组织或个人筹资招募链接»] (ways := [.publish, .distribute])] (sources := [6565])

-- 色情 · 用户不得淫秽色情内容链接
def paragraph_6691 : Clause :=
  clause 6691 "@6691" "cbfa5b69ec92429b" [
    express .user .ban .provider [.«淫秽色情内容链接»] (ways := [.publish, .distribute])] (sources := [6565])

-- 违禁 · 用户不得销售法律禁止交易物品链接
def paragraph_6712 : Clause :=
  clause 6712 "@6712" "33015305a2fe45fd" [
    express .user .ban .provider [.«销售法律禁止交易物品链接»] (ways := [.publish, .distribute])] (sources := [6565])

-- 推广 · 排除平台许可时，用户不得商业活动二维码交易虚拟账号诱导点击等链接
def paragraph_6738 : Clause :=
  clause 6738 "@6738" "e99a9d2131530edf" [
    express .user .ban .provider [.«商业活动二维码交易虚拟账号诱导点击等链接»]
      { excluded := [.«平台许可»] } (ways := [.publish, .distribute])] (sources := [6565])

-- 其他 · 用户不得第三方账号标志等不利内容生态的导流信息
def paragraph_6785 : Clause :=
  clause 6785 "@6785" "c0881dd10b38837e" [
    express .user .ban .provider [.«第三方账号标志等不利内容生态的导流信息»] (ways := [.publish, .distribute])] (sources := [6565])

-- 欺骗 · 下接诈骗互动及流量
def paragraph_6836 : Clause :=
  clause 6836 "4)@6836" "d881edb12389caf5" [] (sources := [5394]) (reason := "下接诈骗互动及流量")

-- 配合 · 用户不得骗取信任或站外引流诈骗、骗取互动和流量
def paragraph_6843 : Clause :=
  clause 6843 "4)@6843" "b7862f16fcac6ff3" [
    express .user .ban .provider [.«骗取信任或站外引流诈骗», .«骗取互动和流量»],
    express .provider .duty .authority [.«积极配合执法司法机关»]
      { required := [.«打击平台诈骗»] }] (sources := [6836])

-- 诈骗 · 下接诈骗行为
def paragraph_6978 : Clause :=
  clause 6978 "4.1" "1d0a71bd002dbadf" [] (sources := [6836]) (reason := "下接诈骗行为")

-- 禁止 · 用户不得下列诈骗行为内容
def paragraph_6985 : Clause :=
  clause 6985 "4.1@6985" "32bf3481f31b11da" [
    express .user .ban .provider [.«下列诈骗行为内容»] (ways := [.direct, .publish, .distribute])] (sources := [6978])

-- 人设 · 用户不得虚假人设演绎骗关注流量钱款
def paragraph_7007 : Clause :=
  clause 7007 "@7007" "5c35a837cff42ea0" [
    express .user .ban .provider [.«虚假人设演绎骗关注流量钱款»] (ways := [.direct, .publish, .distribute])] (sources := [6985])

-- 宣传 · 用户不得虚假夸大或隐瞒宣传引流
def paragraph_7037 : Clause :=
  clause 7037 "@7037" "865193aa58088f29" [
    express .user .ban .provider [.«虚假夸大或隐瞒宣传引流»] (ways := [.direct, .publish, .distribute])] (sources := [6985])

-- 财物 · 用户不得以交友募捐兼职等名义变相骗财
def paragraph_7075 : Clause :=
  clause 7075 "@7075" "d68dcb7f9b240ef7" [
    express .user .ban .provider [.«以交友募捐兼职等名义变相骗财»] (ways := [.direct, .publish, .distribute])] (sources := [6985])

-- 违法 · 用户不得描述或宣传诈骗传销等违法内容
def paragraph_7130 : Clause :=
  clause 7130 "@7130" "625544fe79ad5e1f" [
    express .user .ban .provider [.«描述或宣传诈骗传销等违法内容»] (ways := [.direct, .publish, .distribute])] (sources := [6985])

-- 投资 · 用户不得描述宣传高报酬博彩或欺诈投资理财
def paragraph_7154 : Clause :=
  clause 7154 "@7154" "cee9eab6014bd0dc" [
    express .user .ban .provider [.«描述宣传高报酬博彩或欺诈投资理财»] (ways := [.direct, .publish, .distribute])] (sources := [6985])

-- 致富 · 用户不得展示现金礼品快速致富或传销项目
def paragraph_7192 : Clause :=
  clause 7192 "@7192" "c9486459fb529172" [
    express .user .ban .provider [.«展示现金礼品快速致富或传销项目»] (ways := [.direct, .publish, .distribute])] (sources := [6985])

-- 诈骗 · 用户不得欺骗夸大收益导外站诈骗
def paragraph_7221 : Clause :=
  clause 7221 "@7221" "d5816dd4e5787f86" [
    express .user .ban .provider [.«欺骗夸大收益导外站诈骗»] (ways := [.direct, .publish, .distribute])] (sources := [6985])

-- 仿冒 · 用户不得仿冒他人品牌骗关注打赏
def paragraph_7267 : Clause :=
  clause 7267 "@7267" "30b2082782e4d4f9" [
    express .user .ban .provider [.«仿冒他人品牌骗关注打赏»] (ways := [.direct, .publish, .distribute])] (sources := [6985])

-- 夸张 · 用户不得作出夸张承诺
def paragraph_7297 : Clause :=
  clause 7297 "@7297" "504173fffd90c796" [
    express .user .ban .provider [.«作出夸张承诺»] (ways := [.direct, .publish, .distribute])] (sources := [6985])

-- 其他 · 用户不得虚构隐瞒等其他骗财行为
def paragraph_7327 : Clause :=
  clause 7327 "@7327" "881725f2e10de6da" [
    express .user .ban .provider [.«虚构隐瞒等其他骗财行为»] (ways := [.direct, .publish, .distribute])] (sources := [6985])

-- 互动 · 下接虚假互动制造流量
def paragraph_7359 : Clause :=
  clause 7359 "4.2" "db2216f6af29d3b7" [] (sources := [6836]) (reason := "下接虚假互动制造流量")

-- 流量 · 用户不得骗取互动或恶意制造流量
def paragraph_7375 : Clause :=
  clause 7375 "4.2@7375" "a75cec4050182db8" [
    express .user .ban .provider [.«骗取互动或恶意制造流量»]] (sources := [7359])

-- 捆绑 · 用户不得要求声称互动才可查看其他承诺内容
def paragraph_7404 : Clause :=
  clause 7404 "@7404" "efead3f5189c3500" [
    express .user .ban .provider [.«要求声称互动才可查看其他承诺内容»]] (sources := [7375])

-- 欺骗 · 用户不得欺骗吸引互动点击使用
def paragraph_7452 : Clause :=
  clause 7452 "@7452" "ba921956f06ff3e6" [
    express .user .ban .provider [.«欺骗吸引互动点击使用»]] (sources := [7375])

-- 贩卖 · 用户不得贩卖浏览点赞等互动指标或其他平台指标
def paragraph_7484 : Clause :=
  clause 7484 "@7484" "15f75288a855bfbc" [
    express .user .ban .provider [.«贩卖浏览点赞等互动指标或其他平台指标»]] (sources := [7375])

-- 传播 · 用户不得分享异常增加互动的说明
def paragraph_7514 : Clause :=
  clause 7514 "@7514" "45bbe678736afc81" [
    express .user .ban .provider [.«分享异常增加互动的说明»]] (sources := [7375])

-- 操纵 · 用户不得操控大量账号虚增流量
def paragraph_7548 : Clause :=
  clause 7548 "@7548" "9f5ba4426019fe8b" [
    express .user .ban .provider [.«操控大量账号虚增流量»]] (sources := [7375])

-- 其他 · 用户不得其他骗互动恶意造流量的行为内容
def paragraph_7602 : Clause :=
  clause 7602 "@7602" "2263ee18c495d46d" [
    express .user .ban .provider [.«其他骗互动恶意造流量的行为内容»]] (sources := [7375])

-- 人身 · 用户不得涉及侵害人身权益内容
def paragraph_7626 : Clause :=
  clause 7626 "8" "f8a0d499e5dded48" [
    express .user .ban .provider [.«涉及侵害人身权益内容»]]

-- 自伤 · 用户不得展示宣扬诱导鼓励组织教唆自伤及攻击受害幸存者内容
def paragraph_7645 : Clause :=
  clause 7645 "1)@7645" "36a92dc4ac489f52" [
    express .user .ban .provider [.«展示宣扬诱导鼓励组织教唆自伤及攻击受害幸存者内容»] (ways := [.make, .distribute, .publish])] (sources := [7626])

-- 网暴 · 用户不得针对个人群体侮辱谩骂诽谤揣度侵名誉曝光隐私等网暴
def paragraph_7717 : Clause :=
  clause 7717 "2)@7717" "d6e9fbb9c3f37aaa" [
    express .user .ban .provider [.«针对个人群体侮辱谩骂诽谤揣度侵名誉曝光隐私等网暴»]] (sources := [7626])

-- 自由 · 用户不得展示宣扬美化侵害人身自由内容
def paragraph_7799 : Clause :=
  clause 7799 "3)@7799" "67fb812d4730ff53" [
    express .user .ban .provider [.«展示宣扬美化侵害人身自由内容»] (ways := [.make, .publish, .distribute]),
    express .provider .duty .authority [.«积极配合司法机关»]
      { required := [.«可能涉及犯罪»] }] (sources := [7626])

-- 隐私 · 排除权利人许可或有法律规定的合理理由时，用户不得发布曝光索取他人信息或隐私
def paragraph_7954 : Clause :=
  clause 7954 "4)@7954" "8ead43ab0dfed689" [
    express .user .ban .provider [.«发布曝光索取他人信息或隐私»] { excluded := [.«权利人许可», .«有法律规定的合理理由»] },
    express .provider .duty .user [.«提供畅通便利举报渠道»]
      { required := [.«侵犯隐私或个人信息»] }] (sources := [7626])

-- 危险 · 用户不得危险驾驶恶作剧展示危险工具玩具等危险行为内容
def paragraph_8128 : Clause :=
  clause 8128 "5)@8128" "6758db813af2abcc" [
    express .user .ban .provider [.«危险驾驶恶作剧展示危险工具玩具等危险行为内容»] (ways := [.make, .publish, .distribute])] (sources := [7626])

-- 其他 · 以下列其他侵害人身权益情形
def paragraph_8350 : Clause :=
  clause 8350 "6)@8350" "38e82909da887867" [] (sources := [7626]) (reason := "以下列其他侵害人身权益情形")

-- 肖像 · 用户不得滥用冒用肖像姓名名称侵权
def paragraph_8366 : Clause :=
  clause 8366 "@8366" "3864514d6c072358" [
    express .user .ban .provider [.«滥用冒用肖像姓名名称侵权»]] (sources := [8350])

-- 名誉 · 用户不得诽谤贬损名誉信赖或降低产品服务评价
def paragraph_8404 : Clause :=
  clause 8404 "@8404" "5dc8b4c4e4f736d4" [
    express .user .ban .provider [.«诽谤贬损名誉信赖或降低产品服务评价»]] (sources := [8350])

-- 协助 · 用户不得雇佣组织教唆协助发布转发侵害人身权益内容
def paragraph_8462 : Clause :=
  clause 8462 "@8462" "4af2c8f164612bba" [
    express .user .ban .provider [.«雇佣组织教唆协助发布转发侵害人身权益内容»]] (sources := [8350])

-- 运营 · 用户不得恶意损害平台权益扰乱经营
def paragraph_8508 : Clause :=
  clause 8508 "1@8508" "b880a8e3278a57dc" [
    express .user .ban .provider [.«恶意损害平台权益扰乱经营»]]

-- 破解 · 用户不得售卖传播破解软硬件及教学内容
def paragraph_8544 : Clause :=
  clause 8544 "1)@8544" "fc9ce68e3f167b21" [
    express .user .ban .provider [.«售卖传播破解软硬件及教学内容»]] (sources := [8508])

-- 使用 · 用户不得非正常手段恶意使用客户端功能
def paragraph_8574 : Clause :=
  clause 8574 "2)@8574" "1d510c9e41ae2d87" [
    express .user .ban .provider [.«非正常手段恶意使用客户端功能»]] (sources := [8508])

-- 抓取 · 用户不得以自动工具违规获取数据
def paragraph_8618 : Clause :=
  clause 8618 "3)@8618" "915657f192bd1d1a" [
    express .user .ban .provider [.«以自动工具违规获取数据»]] (sources := [8508])

-- 产品 · 用户不得破译泄露篡改平台产品算法源代码等
def paragraph_8647 : Clause :=
  clause 8647 "4)@8647" "e130bec2d0c2958d" [
    express .user .ban .provider [.«破译泄露篡改平台产品算法源代码等»]] (sources := [8508])

-- 安全 · 用户不得其他威胁破坏网络安全行为
def paragraph_8674 : Clause :=
  clause 8674 "5)@8674" "0a65beff2a808b5e" [
    express .user .ban .provider [.«其他威胁破坏网络安全行为»]] (sources := [8508])

-- 法规 · 用户不得其他涉嫌破坏计算机信息系统违法行为
def paragraph_8724 : Clause :=
  clause 8724 "6)@8724" "ded9df11794680dd" [
    express .user .ban .provider [.«其他涉嫌破坏计算机信息系统违法行为»]] (sources := [8508])

-- 标志 · 用户不得未经许可使用平台商标标志等知识产权
def paragraph_8749 : Clause :=
  clause 8749 "7)@8749" "29fab43a6be1a492" [
    express .user .ban .provider [.«未经许可使用平台商标标志等知识产权»]] (sources := [8508])

-- 冒充 · 用户不得假冒仿冒官方账号或工作人员
def paragraph_8782 : Clause :=
  clause 8782 "8)@8782" "6bb7465e3aeffaec" [
    express .user .ban .provider [.«假冒仿冒官方账号或工作人员»]] (sources := [8508])

-- 推广 · 用户不得擅用平台名义宣传推广营销
def paragraph_8808 : Clause :=
  clause 8808 "9)@8808" "cfef634b6b40ee62" [
    express .user .ban .provider [.«擅用平台名义宣传推广营销»]] (sources := [8508])

-- 举报 · 用户不得组织煽动引导不特定多数人恶意投诉举报
def paragraph_8846 : Clause :=
  clause 8846 "10)@8846" "5d3acd37e77ed4f3" [
    express .user .ban .provider [.«组织煽动引导不特定多数人恶意投诉举报»]] (sources := [8508])

-- 其他 · 用户不得其他恶意损害平台权益扰乱运营
def paragraph_8891 : Clause :=
  clause 8891 "11)@8891" "d667f61cb769b487" [
    express .user .ban .provider [.«其他恶意损害平台权益扰乱运营»]] (sources := [8508])

-- 质量 · 用户被建议避免发布严重影响图视频质量传播的内容
def paragraph_8921 : Clause :=
  clause 8921 "11)@8921" "30af89b906eba31e" [
    express .user .advice .provider [.«避免发布严重影响图视频质量传播的内容»]]

-- 账号 · 注册或变更账号信息时，用户应遵守法规
def paragraph_9000 : Clause :=
  clause 9000 "1)@9000" "71dcd4a1e939c1e7" [
    express .user .duty .provider [.«遵守法规»] { required := [.«注册或变更账号信息»] },
    express .user .ban .provider [.«使用下列内容或行为»] { required := [.«注册或变更账号信息»] }]

-- 机构 · 注册或变更账号信息时，用户不得假冒仿冒捏造党政军企事业组织及国家地区等名称标识
def paragraph_9058 : Clause :=
  clause 9058 "@9058" "e49033e539e62e5f" [
    express .user .ban .provider [.«假冒仿冒捏造党政军企事业组织及国家地区等名称标识»]
      { required := [.«注册或变更账号信息»] }] (sources := [9000])

-- 媒体 · 注册或变更账号信息时，用户不得仿冒捏造媒体或擅用新闻属性名称标识
def paragraph_9113 : Clause :=
  clause 9113 "@9113" "d13b1e490fea0e52" [
    express .user .ban .provider [.«仿冒捏造媒体或擅用新闻属性名称标识»]
      { required := [.«注册或变更账号信息»] }] (sources := [9000])

-- 地理 · 注册或变更账号信息时，用户不得仿冒恶意关联重要空间地名标识
def paragraph_9186 : Clause :=
  clause 9186 "@9186" "b727e95f1d133028" [
    express .user .ban .provider [.«仿冒恶意关联重要空间地名标识»]
      { required := [.«注册或变更账号信息»] }] (sources := [9000])

-- 自然人 · 注册或变更账号信息时，用户不得仿冒捏造他人姓名肖像身份
def paragraph_9233 : Clause :=
  clause 9233 "@9233" "48f9141617a018f7" [
    express .user .ban .provider [.«仿冒捏造他人姓名肖像身份»]
      { required := [.«注册或变更账号信息»] }] (sources := [9000])

-- 官方 · 注册或变更账号信息时，用户不得仿冒捏造平台官方身份名称标识
def paragraph_9262 : Clause :=
  clause 9262 "@9262" "0f02476a60f94c0e" [
    express .user .ban .provider [.«仿冒捏造平台官方身份名称标识»]
      { required := [.«注册或变更账号信息»] }] (sources := [9000])

-- 夹带 · 注册或变更账号信息时，用户不得为损公益侵权牟不当利益夹带联系信息或近似符号
def paragraph_9286 : Clause :=
  clause 9286 "@9286" "c52818e5ad78ac03" [
    express .user .ban .provider [.«为损公益侵权牟不当利益夹带联系信息或近似符号»]
      { required := [.«注册或变更账号信息»] }] (sources := [9000])

-- 近似 · 注册或变更账号信息时，用户不得以近似同音字符等侵权牟非法利益或损公益
def paragraph_9371 : Clause :=
  clause 9371 "@9371" "349e75b5fd87fb39" [
    express .user .ban .provider [.«以近似同音字符等侵权牟非法利益或损公益»]
      { required := [.«注册或变更账号信息»] }] (sources := [9000])

-- 误导 · 注册或变更账号信息时，用户不得名不副实夸大可能致公众受骗误解的内容
def paragraph_9429 : Clause :=
  clause 9429 "@9429" "9a8ebbe720f6550c" [
    express .user .ban .provider [.«名不副实夸大可能致公众受骗误解的内容»]
      { required := [.«注册或变更账号信息»] }] (sources := [9000])

-- 其他 · 注册或变更账号信息时，用户不得法规及有关规定禁止的其他内容
def paragraph_9461 : Clause :=
  clause 9461 "@9461" "b4b7c40c83bf7488" [
    express .user .ban .provider [.«法规及有关规定禁止的其他内容»]
      { required := [.«注册或变更账号信息»] }] (sources := [9000])

-- 失信 · 用户不得扰乱平台管理侵害权益的账号不诚信行为
def paragraph_9488 : Clause :=
  clause 9488 "2)@9488" "2ee283fc5f1cff16" [
    express .user .ban .provider [.«扰乱平台管理侵害权益的账号不诚信行为»]]

-- 注册 · 用户不得恶意频繁批量注册
def paragraph_9529 : Clause :=
  clause 9529 "@9529" "b2b32aff436ca649" [
    express .user .ban .provider [.«恶意频繁批量注册»]] (sources := [9488])

-- 身份 · 排除他人同意时，用户不得冒名注册或复制资料作品易致混淆
def paragraph_9555 : Clause :=
  clause 9555 "@9555" "4f3a9e37e72f5701" [
    express .user .ban .provider [.«冒名注册或复制资料作品易致混淆»] { excluded := [.«他人同意»] }] (sources := [9488])

-- 外借 · 排除平台同意时，用户不得赠借租转售或许可他人使用账号
def paragraph_9636 : Clause :=
  clause 9636 "@9636" "560e2568eaedfaf6" [
    express .user .ban .provider [.«赠借租转售或许可他人使用账号»] { excluded := [.«平台同意»] }] (sources := [9488])

-- 伪装 · 被禁用服务时，任何人不得以欺骗隐瞒身份等注册
def paragraph_9678 : Clause :=
  clause 9678 "@9678" "9c39cea3ab3375d5" [
    express .anyone .ban .provider [.«以欺骗隐瞒身份等注册»] { required := [.«被禁用服务»] }] (sources := [9488])

-- 重开 · 账号被依法封禁时，用户不得用相同类似信息重注或跨平台重注
def paragraph_9717 : Clause :=
  clause 9717 "@9717" "d5af75875cb18ced" [
    express .user .ban .provider [.«用相同类似信息重注或跨平台重注»]
      { required := [.«账号被依法封禁»] }] (sources := [9488])

-- 其他 · 用户不得其他违反法规平台秩序的账号失信行为
def paragraph_9755 : Clause :=
  clause 9755 "@9755" "79eade0421e55c7d" [
    express .user .ban .provider [.«其他违反法规平台秩序的账号失信行为»]] (sources := [9488])

-- 处罚 · 违反平台规则，严重或屡次违规或违法犯罪违规或符合使用者或较大风险情形时，平台有权封禁冻结或暂停部分服务
def paragraph_9790 : Clause :=
  clause 9790 "@9790" "709eac80e0d4dfa2" [
    express .provider .power .user [.«封禁冻结或暂停部分服务»]
      { required := [.«违反平台规则»],
        alternatives := [.«严重或屡次违规», .«违法犯罪违规», .«符合使用者或较大风险情形»] },
    express .user .liability .provider [.«因处理无法正常使用或获取账号资产的损失»]
      { required := [.«因上述处理无法使用或取得资产»] }]
    (needs := ["造点用户服务协议称谓待核", "造点用户协议@AZD"])

-- 严重 · 违反须知且严重或屡次违规时，用户对应的效果为属所列处罚情形
def paragraph_9900 : Clause :=
  clause 9900 "@9900" "b43ae2aa7da8e171" [
    express .user .effect .provider [.«属所列处罚情形»]
      { required := [.«违反须知», .«严重或屡次违规»] }] (sources := [9790])

-- 违规 · 依法存在违法犯罪或违规时，用户对应的效果为属所列处罚情形
def paragraph_9924 : Clause :=
  clause 9924 "@9924" "d553764f88fbdca3" [
    express .user .effect .provider [.«属所列处罚情形»]
      { required := [.«依法存在违法犯罪或违规»] }] (sources := [9790])

-- 停服 · 发现条件修饰两项或仅修饰非本人两读
def paragraph_9955 : Clause :=
  clause 9955 "@9955" "14ea6c0635d0da66" [
    express .provider .power .user [.«立即暂停或终止服务并可无限期禁用账号»]
      { required := [.«经用户投诉或平台发现»],
        alternatives := [.«有理由认为非初始注册人», .«继续使用存在较大风险»] } (reading := .bothNeedReport),
    express .provider .power .user [.«立即暂停或终止服务并可无限期禁用账号»]
      { required := [.«经用户投诉或平台发现», .«有理由认为非初始注册人»] } (reading := .riskIndependent),
    express .provider .power .user [.«立即暂停或终止服务并可无限期禁用账号»]
      { required := [.«继续使用存在较大风险»] } (reading := .riskIndependent),
    express .provider .power .user [.«交执法司法机关处理»] { required := [.«可能构成违法犯罪»] }] (sources := [9790])

-- 参与 · 用户不得损害服务安全可靠或侵害威胁网络安全
def paragraph_10073 : Clause :=
  clause 10073 "@10073" "5943cbd98c63b888" [
    express .user .ban .provider [.«损害服务安全可靠或侵害威胁网络安全»],
    express .user .advice .provider [.«依平台渠道投诉举报»],
    express .provider .duty .user [.«依法处理投诉举报»] { required := [.«收到投诉举报»] }]

-- 生成 · 发现违法或不良信息时，用户可应用内经我的设置客服中心按模块描述问题上传图片留联系方式投诉
def paragraph_10184 : Clause :=
  clause 10184 "@10184" "b639366a551b9270" [
    express .user .permission .provider [.«应用内经我的设置客服中心按模块描述问题上传图片留联系方式投诉»]
      { required := [.«发现违法或不良信息»] }]

-- 权益 · 应用内发现侵害自身权利内容时，用户可通过生成图片上方举报按钮选择理由投诉
def paragraph_10287 : Clause :=
  clause 10287 "@10287" "81fe8ea0ac151f5d" [
    express .user .permission .provider [.«通过生成图片上方举报按钮选择理由投诉»] { required := [.«应用内发现侵害自身权利内容»] }]

-- 附则 · 双方对应的效果为适用中国法律、标题不影响含义解释
def paragraph_10349 : Clause :=
  clause 10349 "@10349" "aafb6718dec748bb" [
    express .parties .effect .provider [.«适用中国法律», .«标题不影响含义解释»],
    express .parties .effect .provider [.«合法前提下按最接近目的解释适用其余有效»] { required := [.«部分条款无效»] },
    express .provider .effect .user [.«修订并纳入须知»] { alternatives := [.«改善服务», .«法规政策技术功能变化»] },
    express .provider .duty .user [.«在造点内发布更新并在更新后公告等适当提醒»] { required := [.«须知更新»] }]

def agreement : Agreement where
  version := "alibaba-zaodian-use-cn-4b7998cd59ea5d7d"
  operator := "造点平台（须知未另列公司全称）"
  clauses := [
    paragraph_38, paragraph_242, paragraph_399, paragraph_413,
    paragraph_532, paragraph_548, paragraph_731, paragraph_748,
    paragraph_864, paragraph_879, paragraph_958, paragraph_974,
    paragraph_1073, paragraph_1087, paragraph_1213, paragraph_1247,
    paragraph_1264, paragraph_1284, paragraph_1314, paragraph_1348,
    paragraph_1372, paragraph_1396, paragraph_1418, paragraph_1449,
    paragraph_1478, paragraph_1506, paragraph_1583, paragraph_1616,
    paragraph_1634, paragraph_1742, paragraph_1845, paragraph_1896,
    paragraph_1951, paragraph_1977, paragraph_2011, paragraph_2148,
    paragraph_2283, paragraph_2346, paragraph_2452, paragraph_2536,
    paragraph_2578, paragraph_2612, paragraph_2663, paragraph_2703,
    paragraph_2718, paragraph_2756, paragraph_2796, paragraph_2839,
    paragraph_2878, paragraph_2912, paragraph_2932, paragraph_2948,
    paragraph_2984, paragraph_3009, paragraph_3033, paragraph_3051,
    paragraph_3074, paragraph_3095, paragraph_3111, paragraph_3130,
    paragraph_3198, paragraph_3230, paragraph_3385, paragraph_3454,
    paragraph_3528, paragraph_3593, paragraph_3664, paragraph_3699,
    paragraph_3732, paragraph_3770, paragraph_3912, paragraph_3979,
    paragraph_4003, paragraph_4028, paragraph_4094, paragraph_4127,
    paragraph_4265, paragraph_4275, paragraph_4371, paragraph_4436,
    paragraph_4480, paragraph_4494, paragraph_4617, paragraph_4632,
    paragraph_4771, paragraph_4791, paragraph_4920, paragraph_4938,
    paragraph_5041, paragraph_5055, paragraph_5394, paragraph_5422,
    paragraph_5541, paragraph_5553, paragraph_5681, paragraph_5712,
    paragraph_5794, paragraph_5839, paragraph_5872, paragraph_5916,
    paragraph_5959, paragraph_6044, paragraph_6056, paragraph_6138,
    paragraph_6166, paragraph_6267, paragraph_6337, paragraph_6382,
    paragraph_6410, paragraph_6423, paragraph_6430, paragraph_6565,
    paragraph_6599, paragraph_6620, paragraph_6649, paragraph_6691,
    paragraph_6712, paragraph_6738, paragraph_6785, paragraph_6836,
    paragraph_6843, paragraph_6978, paragraph_6985, paragraph_7007,
    paragraph_7037, paragraph_7075, paragraph_7130, paragraph_7154,
    paragraph_7192, paragraph_7221, paragraph_7267, paragraph_7297,
    paragraph_7327, paragraph_7359, paragraph_7375, paragraph_7404,
    paragraph_7452, paragraph_7484, paragraph_7514, paragraph_7548,
    paragraph_7602, paragraph_7626, paragraph_7645, paragraph_7717,
    paragraph_7799, paragraph_7954, paragraph_8128, paragraph_8350,
    paragraph_8366, paragraph_8404, paragraph_8462, paragraph_8508,
    paragraph_8544, paragraph_8574, paragraph_8618, paragraph_8647,
    paragraph_8674, paragraph_8724, paragraph_8749, paragraph_8782,
    paragraph_8808, paragraph_8846, paragraph_8891, paragraph_8921,
    paragraph_9000, paragraph_9058, paragraph_9113, paragraph_9186,
    paragraph_9233, paragraph_9262, paragraph_9286, paragraph_9371,
    paragraph_9429, paragraph_9461, paragraph_9488, paragraph_9529,
    paragraph_9555, paragraph_9636, paragraph_9678, paragraph_9717,
    paragraph_9755, paragraph_9790, paragraph_9900, paragraph_9924,
    paragraph_9955, paragraph_10073, paragraph_10184, paragraph_10287,
    paragraph_10349]

end Lean4Terms.Corporations.Alibaba.Zaodian.CN.Use.Observed20261220H4b7998cd
