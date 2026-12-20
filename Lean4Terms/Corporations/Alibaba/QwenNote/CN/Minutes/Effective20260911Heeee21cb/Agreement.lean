import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb

open Lean4Terms.Agreements

-- 更新 · 2026年9月11日更新
def paragraph_46 : Clause :=
  clause 46 "@46" "bfd80e9e0ebba3b1" [] (reason := "2026年9月11日更新")

-- 欢迎 · 本规则适用于所称听记服务
def paragraph_69 : Clause :=
  clause 69 "@69" "07b908026e66d2b3" [] (reason := "本规则适用于所称听记服务")

-- 主体 · 以下两个入口由钉钉中国与钉钉科技提供
def paragraph_94 : Clause :=
  clause 94 "@94" "ee73c40353647238" [] (reason := "以下两个入口由钉钉中国与钉钉科技提供")

-- 钉钉 · 双方对应的效果为含钉钉客户端网页或其他认证渠道听记
def paragraph_141 : Clause :=
  clause 141 "@141" "1d45283f687ea00f" [
    express .parties .effect .provider [.«含钉钉客户端网页或其他认证渠道听记»]] (sources := [94])

-- 独立 · 双方对应的效果为含QwenNote应用及关联服务
def paragraph_181 : Clause :=
  clause 181 "@181" "0581ad0b22365d4a" [
    express .parties .effect .provider [.«含QwenNote应用及关联服务»]] (sources := [94])

-- 顺序 · 双方对应的效果为听记规则补充所在渠道主协议
def paragraph_218 : Clause :=
  clause 218 "@218" "a6bdc9031bcc9dca" [
    express .parties .effect .provider [.«听记规则补充所在渠道主协议»],
    express .parties .priority .provider [.«钉钉主协议补充»]
      { required := [.«听记规则未约定», .«钉钉渠道»] }
      (takesPriority := ["钉钉服务协议@AQWNE"]),
    express .parties .priority .provider [.«独立应用主协议补充»]
      { required := [.«听记规则未约定», .«QwenNote渠道»] }
      (takesPriority := ["QwenNote服务协议@AQWN"]),
    express .parties .priority .provider [.«听记规则优先»]
      { required := [.«与所在渠道主协议冲突»] }
      (takesPriority := ["本规则导言"])]
    (needs := ["钉钉服务协议@AQWNE", "QwenNote服务协议@AQWN", "本规则导言"])

-- 个人 · 双方对应的效果为按渠道适用相应隐私政策
def paragraph_354 : Clause :=
  clause 354 "@354" "31092054f44bf164" [
    express .parties .effect .provider [.«按渠道适用相应隐私政策»]]
    (needs := ["钉钉基本功能隐私权政策@ADPZ", "QwenNote隐私政策@AQWNP"])

-- 生效 · 双方对应的效果为自更新日起生效
def paragraph_432 : Clause :=
  clause 432 "@432" "21018803efd586ad" [
    express .parties .effect .provider [.«自更新日起生效»],
    express .user .duty .provider [.«使用前完整阅读理解»],
    express .user .duty .provider [.«停用»] { required := [.«不同意规则»] },
    express .user .effect .provider [.«视为已读懂且接受全部约束»] { required := [.«继续使用»] }]

-- 范围 · 听记包含转写及据此提供的总结辨人翻译等
def paragraph_535 : Clause :=
  clause 535 "1" "9836b0a159c5d7d6" [] (reason := "听记包含转写及据此提供的总结辨人翻译等")

-- 功能 · 双方适用顺序为功能终端版本方式依实际提供及官方公示
def paragraph_588 : Clause :=
  clause 588 "2" "cacbc617abf57f78" [
    express .parties .priority .provider [.«功能终端版本方式依实际提供及官方公示»] (takesPriority := ["产品和官方页面"]),
    express .provider .effect .user [.«持续更新迭代»]] (needs := ["产品和官方页面"])

-- 计费 · 平台可能包含免费或收费方案
def paragraph_658 : Clause :=
  clause 658 "1@658" "c0cb7360beddb007" [
    express .provider .possibility .user [.«包含免费或收费方案»],
    express .provider .duty .user [.«官网订购页或其他官方渠道公布价格权益消耗期限结转等»],
    express .parties .priority .provider [.«以购买时页面有效说明为准»]
      (takesPriority := ["订购页面"])]
    (needs := ["订购页面"])

-- 核对 · 购买收费服务时，用户应核对服务内容时限数量价格权益归属
def paragraph_760 : Clause :=
  clause 760 "2@760" "3d32e647f70fc794" [
    express .user .duty .provider [.«核对服务内容时限数量价格权益归属»] { required := [.«购买收费服务»] }]

-- 组织 · 权益归属组织且组织成员时，用户可在该组织内使用
def paragraph_797 : Clause :=
  clause 797 "@797" "94f292b6fb90a0ed" [
    express .user .permission .provider [.«在该组织内使用»]
      { required := [.«权益归属组织», .«组织成员»] }] (sources := [760])

-- 个人 · 权益归属个人时，用户对应的效果为仅限本人使用
def paragraph_822 : Clause :=
  clause 822 "@822" "cc189a7bed0f48c8" [
    express .user .effect .provider [.«仅限本人使用»] { required := [.«权益归属个人»] },
    express .user .ban .provider [.«转让出借共享或重新分配»] { required := [.«权益归属个人»] }] (sources := [760])

-- 费用 · 用户应依约支付
def paragraph_858 : Clause :=
  clause 858 "3" "706c8640924d59b2" [
    express .user .duty .provider [.«依约支付»],
    express .provider .power .user [.«中止终止服务与支持», .«追究欠费责任»] { required := [.«未按约付费»] }]

-- 续费 · 期满拟继续使用时，用户被建议到期前续费
def paragraph_919 : Clause :=
  clause 919 "4" "a582d37fa22f5c40" [
    express .user .advice .provider [.«到期前续费»] { required := [.«期满拟继续使用»] },
    express .parties .effect .provider [.«续费适用调整后有效标准»] { required := [.«续费时体系名称价格计费等已调整»] }]

-- 调价 · 平台可能调整收费政策价格计费
def paragraph_981 : Clause :=
  clause 981 "5" "58a2c2d66cd2fcc1" [
    express .provider .possibility .user [.«调整收费政策价格计费»],
    express .provider .duty .user [.«经网站页面消息或邮件等提前告知»] { required := [.«调整收费»] },
    express .user .duty .provider [.«停用»] { required := [.«不同意调整»] },
    express .user .effect .provider [.«视为同意调整»] { required := [.«调整后继续使用»] }]

-- 退款 · 排除法律法规另有规定或平台原因未提供中断或未完全提供或违约导致限停时，双方对应的效果为付款后原则不退款
def paragraph_1066 : Clause :=
  clause 1066 "6" "8f5e8e24635855cc" [
    express .parties .effect .provider [.«付款后原则不退款»]
      { excluded := [.«法律法规另有规定», .«平台原因未提供中断或未完全提供», .«违约导致限停»] },
    express .provider .duty .user [.«按比例退还对应费用»] { required := [.«平台原因未提供中断或未完全提供»] },
    express .parties .effect .provider [.«已提供服务费用不退未消费部分按规则其他条款处理»]
      { required := [.«违约导致限停»] }]
    (needs := ["第四部分第4项"])

-- 规范 · 用户应遵守规则主协议及购买页面管理规范
def paragraph_1208 : Clause :=
  clause 1208 "1@1208" "ab60f7ff915fc731" [
    express .user .duty .provider [.«遵守规则主协议及购买页面管理规范»]] (needs := ["对应渠道主协议", "购买页面"])

-- 采购 · 用户应经钉钉或QwenNote应用官网或认证渠道购买
def paragraph_1235 : Clause :=
  clause 1235 "2@1235" "aa497f15887de61c" [
    express .user .duty .provider [.«经钉钉或QwenNote应用官网或认证渠道购买»],
    express .provider .disclaimer .user [.«可用性保证»] { required := [.«经未授权第三方获取开通或使用»] },
    express .user .liability .provider [.«由此所生损失»] { required := [.«经未授权第三方获取开通或使用»] }]

-- 他用 · 排除平台许可时，用户不得转让租借分享出售赠与等向他人提供服务、利用服务营利或用机器人等不当开通使用
def paragraph_1320 : Clause :=
  clause 1320 "3@1320" "8cc394143c408b67" [
    express .user .ban .provider [.«转让租借分享出售赠与等向他人提供服务», .«利用服务营利或用机器人等不当开通使用»]
      { excluded := [.«平台许可»] }]

-- 违规 · 发现违法违规违约时，平台有权屏蔽断开删除内容限禁功能中止终止或处置账号
def paragraph_1408 : Clause :=
  clause 1408 "4@1408" "2880d1e832f8418f" [
    express .provider .power .user [.«屏蔽断开删除内容限禁功能中止终止或处置账号»] { required := [.«发现违法违规违约»] }]

-- 现状 · 平台对应的效果为按现状和当前功能提供
def paragraph_1474 : Clause :=
  clause 1474 "5@1474" "adc2dd74ea85ee13" [
    express .provider .effect .user [.«按现状和当前功能提供»],
    express .provider .effort .user [.«保障连续安全»],
    express .provider .disclaimer .user [.«完全无中断无瑕疵保证»],
    express .user .ban .provider [.«主张平台过错或要求赔偿»] { required := [.«正常更新维护检修等»] }]

-- 版本 · 用户应及时更新至最新
def paragraph_1570 : Clause :=
  clause 1570 "6@1570" "c245c78c10958225" [
    express .user .duty .provider [.«及时更新至最新»],
    express .provider .possibility .user [.«旧版长期使用及客服维护无保障»],
    express .user .liability .provider [.«未及时更新导致的后果»]]

-- 输出 · 双方可能不准确不恰当
def paragraph_1631 : Clause :=
  clause 1631 "7" "c98e62d15372e754" [
    express .parties .possibility .provider [.«不准确不恰当»],
    express .parties .effect .provider [.«不代表平台观点»],
    express .provider .disclaimer .user [.«输出真实准确可靠保证»],
    express .user .advice .provider [.«自行核实重要信息»]]

-- 备份 · 用户应在服务外合理安全备份所生或存储数据
def paragraph_1707 : Clause :=
  clause 1707 "8" "319caf800c350f4a" [
    express .user .duty .provider [.«在服务外合理安全备份所生或存储数据»],
    express .provider .duty .user [.«提前合理期限通知»] { required := [.«依本规则或主协议采取终止措施»] },
    express .user .permission .provider [.«导出相关数据»] { required := [.«依本规则或主协议采取终止措施», .«通知期内»] },
    express .provider .duty .user [.«删除相关数据»] { required := [.«依本规则或主协议采取终止措施», .«通知期届满»] }]

-- 第三方 · 平台可能调用第三方系统或服务
def paragraph_1805 : Clause :=
  clause 1805 "9" "8c58978707b6efd0" [
    express .provider .possibility .user [.«调用第三方系统或服务»],
    express .provider .duty .user [.«审慎选择督促履约»] { required := [.«使用第三方服务»] },
    express .external .liability .user [.«自负第三方内容质量合规责任»],
    express .user .duty .external [.«遵守第三方协议政策»]
      { required := [.«使用第三方服务»] }]
    (needs := ["第三方协议及政策"])

-- 公平 · 下列为开通或使用时的禁止方式
def paragraph_1917 : Clause :=
  clause 1917 "1@1917" "539ac8d79e4ff466" [] (reason := "下列为开通或使用时的禁止方式")

-- 自动 · 用户不得以脚本插件自动工具机器人接口模拟等非人工方式发起提交转写总结等任务
def paragraph_1939 : Clause :=
  clause 1939 "1(1)" "188a6d8f4a029e28" [
    express .user .ban .provider [.«以脚本插件自动工具机器人接口模拟等非人工方式发起提交转写总结等任务»]] (sources := [1917])

-- 规避 · 为规避计量或公平使用上限时，用户不得多账号共享换号切设备网络拆分批传定时排队等
def paragraph_2014 : Clause :=
  clause 2014 "1(2)" "7b0251c72aade984" [
    express .user .ban .provider [.«多账号共享换号切设备网络拆分批传定时排队等»]
      { required := [.«为规避计量或公平使用上限»] }] (sources := [1917])

-- 营利 · 用户不得为他人转写总结获对价或对外提供类似服务及搭建中转镜像分发站
def paragraph_2084 : Clause :=
  clause 2084 "1(3)" "0293d9d573fdd560" [
    express .user .ban .provider [.«为他人转写总结获对价或对外提供类似服务及搭建中转镜像分发站»]] (sources := [1917])

-- 负担 · 句尾不合理负担是否限制本项全部行为分读
def paragraph_2174 : Clause :=
  clause 2174 "1(4)" "3126514e64239e05" [
    express .user .ban .provider [.«提交异常音频或持续占用»]
      { required := [.«对系统算力或他人公平使用造成不合理负担»],
        alternatives := [.«明显异于个人正常的大批音频», .«非本人录音», .«明显超人工节奏持续占用»] } (reading := .allNeedBurden),
    express .user .ban .provider [.«提交异常音频或持续占用»]
      { alternatives := [.«明显异于个人正常的大批音频», .«非本人录音»] } (reading := .occupationNeedsBurden),
    express .user .ban .provider [.«提交异常音频或持续占用»]
      { required := [.«明显超人工节奏持续占用», .«对系统算力或他人公平使用造成不合理负担»] } (reading := .occupationNeedsBurden)] (sources := [1917])

-- 竞争 · 用户不得用服务或输出训练竞争模型产品服务或反向工程抓取规避访问控制
def paragraph_2258 : Clause :=
  clause 2258 "1(5)" "eda3cf985608b5c9" [
    express .user .ban .provider [.«用服务或输出训练竞争模型产品服务或反向工程抓取规避访问控制»]] (sources := [1917])

-- 其他 · 用户不得其他违背诚信明显超个人使用损害公平使用或影响稳定行为
def paragraph_2331 : Clause :=
  clause 2331 "1(6)" "afc0e6e34d47296a" [
    express .user .ban .provider [.«其他违背诚信明显超个人使用损害公平使用或影响稳定行为»]] (sources := [1917])

-- 核验 · 平台可能依技术特征记录识别判定
def paragraph_2384 : Clause :=
  clause 2384 "2@2384" "1d7e9968c36a5637" [
    express .provider .possibility .user [.«依技术特征记录识别判定»],
    express .user .effect .provider [.«同意为判定作必要技术核验»]]

-- 措施 · 发现涉嫌滥用或违约时，平台应依性质情节后果影响采取相当合理措施
def paragraph_2445 : Clause :=
  clause 2445 "3@2445" "54bced8128c4787f" [
    express .provider .duty .user [.«依性质情节后果影响采取相当合理措施»] { required := [.«发现涉嫌滥用或违约»] }]

-- 警告 · 发现涉嫌滥用或违约且相当且合理时，平台有权提示警告要求说明或改变
def paragraph_2508 : Clause :=
  clause 2508 "3(1)" "852940c4a109119e" [
    express .provider .power .user [.«提示警告要求说明或改变»]
      { required := [.«发现涉嫌滥用或违约», .«相当且合理»] }] (sources := [2445])

-- 任务 · 发现涉嫌滥用或违约且相当且合理且任务超公平使用上限时，平台有权排队延后降速限流或终止当次任务
def paragraph_2534 : Clause :=
  clause 2534 "3(2)" "8a11e9c8c3802d5f" [
    express .provider .power .user [.«排队延后降速限流或终止当次任务»]
      { required := [.«发现涉嫌滥用或违约», .«相当且合理», .«任务超公平使用上限»] }] (sources := [2445])

-- 账号 · 发现涉嫌滥用或违约且相当且合理时，平台有权调低上限暂停部分功能或自动续费
def paragraph_2576 : Clause :=
  clause 2576 "3(3)" "96d4e072e0a7b60b" [
    express .provider .power .user [.«调低上限暂停部分功能或自动续费»]
      { required := [.«发现涉嫌滥用或违约», .«相当且合理»] }] (sources := [2445])

-- 终止 · 发现涉嫌滥用或违约且相当且合理时，平台有权中止终止服务或限冻注销账号
def paragraph_2609 : Clause :=
  clause 2609 "3(4)" "a815383b468356a9" [
    express .provider .power .user [.«中止终止服务或限冻注销账号»] { required := [.«发现涉嫌滥用或违约», .«相当且合理»] },
    express .provider .duty .user [.«事前合理通知并说明理由»]
      { alternatives := [.«采取第三项措施», .«采取第四项措施»],
        excluded := [.«法律法规另有规定», .«情况紧急»] },
    express .user .permission .provider [.«收通知后七日内经客服提出异议»]
      { required := [.«收到措施通知»] }] (sources := [2445, 2576])

-- 费用 · 下列处理以实施上述行为导致限停为前提
def paragraph_2723 : Clause :=
  clause 2723 "4@2723" "f7871314a524b704" [] (reason := "下列处理以实施上述行为导致限停为前提")

-- 已用 · 实施所列行为致限停时，双方对应的效果为已实际提供部分不退款
def paragraph_2760 : Clause :=
  clause 2760 "4(1)" "407570aab23a1ebf" [
    express .parties .effect .provider [.«已实际提供部分不退款»]
      { required := [.«实施所列行为致限停»] }] (sources := [2723])

-- 余款 · 实施所列行为致限停且扣损后有正余额时，平台应扣实际损失后依剩余期限或用量比例退款
def paragraph_2783 : Clause :=
  clause 2783 "4(2)" "1055d9ba655f4dd3" [
    express .provider .duty .user [.«扣实际损失后依剩余期限或用量比例退款»]
      { required := [.«实施所列行为致限停», .«扣损后有正余额»] },
    express .parties .effect .provider [.«不再退还»]
      { required := [.«实施所列行为致限停», .«扣损后非正»] }] (sources := [2723])

-- 追偿 · 停后续扣款是随措施还是限已实施所列行为分读
def paragraph_2850 : Clause :=
  clause 2850 "4(3)" "1563e61cc46a659e" [
    express .provider .power .user [.«依法索赔»] { required := [.«平台或第三人因用户行为损失»] },
    express .provider .duty .user [.«停止后续自动续费扣款»]
      { required := [.«已采取所述措施»] } (reading := .chargeOnAction),
    express .provider .duty .user [.«停止后续自动续费扣款»]
      { required := [.«已采取所述措施», .«实施所列行为致限停»] } (reading := .chargeOnProven)] (sources := [2723])

-- 免责 · 本条合理措施，排除平台故意致损或平台重大过失致损时，双方对应的效果为不构成违约
def paragraph_2911 : Clause :=
  clause 2911 "5@2911" "8bbfe151987b219e" [
    express .parties .effect .provider [.«不构成违约»]
      { required := [.«本条合理措施»],
        excluded := [.«平台故意致损», .«平台重大过失致损»] },
    express .provider .disclaimer .user [.«赔偿责任»]
      { required := [.«本条合理措施»],
        excluded := [.«平台故意致损», .«平台重大过失致损»] }]

-- 无痕 · QwenNote渠道且主动选择无痕模式且转写完成且智能总结完成且已向用户展示时，平台应自动删除录音与转写文件不再长期保留
def paragraph_2983 : Clause :=
  clause 2983 "@2983" "86054b56b7e9d897" [
    express .provider .duty .user [.«自动删除录音与转写文件不再长期保留»]
      { required := [.«QwenNote渠道», .«主动选择无痕模式», .«转写完成», .«智能总结完成», .«已向用户展示»] }]

-- 上限 · 排除平台故意致损或平台重大过失致损时，双方对应的效果为听记赔偿限于平台提供本服务实际收取费用总额
def paragraph_3062 : Clause :=
  clause 3062 "1@3062" "8523b0d36c7d58b8" [
    express .parties .effect .provider [.«听记赔偿限于平台提供本服务实际收取费用总额»]
      { excluded := [.«平台故意致损», .«平台重大过失致损»] }]

-- 免责 · 不可抗力意外或第三方原因致损时，平台声明免于承担中断延误数据丢失等损失责任
def paragraph_3151 : Clause :=
  clause 3151 "2@3151" "83627563c4d52c34" [
    express .provider .disclaimer .user [.«中断延误数据丢失等损失责任»] { required := [.«不可抗力意外或第三方原因致损»] },
    express .provider .duty .user [.«及时通知并采取合理措施减损»] { required := [.«不可抗力意外或第三方原因致损»] }]

-- 其他 · 用户应遵守主协议及相关规则含账号知识产权变更终止争议等
def paragraph_3230 : Clause :=
  clause 3230 "1@3230" "77bb2a1eee0898fd" [
    express .user .duty .provider [.«遵守主协议及相关规则含账号知识产权变更终止争议等»]] (needs := ["对应渠道主协议"])

-- 修订 · 法律法规变化或业务需要时，平台有权修订规则
def paragraph_3319 : Clause :=
  clause 3319 "2@3319" "803f3811197a4bef" [
    express .provider .power .user [.«修订规则»] { alternatives := [.«法律法规变化», .«业务需要»] },
    express .provider .duty .user [.«在服务页公示»] { required := [.«已修改规则»] },
    express .user .duty .provider [.«停用»] { required := [.«不同意修改»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«变更后继续使用»] }]

-- 可分 · 部分条款无效或部分条款不可执行时，双方对应的效果为其余仍有效
def paragraph_3388 : Clause :=
  clause 3388 "3@3388" "d55bc257d1d43287" [
    express .parties .effect .provider [.«其余仍有效»] { alternatives := [.«部分条款无效», .«部分条款不可执行»] }]

def agreement : Agreement where
  version := "alibaba-qwennote-minutes-cn-eeee21cb75c885a6"
  operator := "钉钉（中国）信息技术有限公司、钉钉科技有限公司。钉钉端和 QwenNote 端按渠道分列"
  clauses := [
    paragraph_46, paragraph_69, paragraph_94, paragraph_141,
    paragraph_181, paragraph_218, paragraph_354, paragraph_432,
    paragraph_535, paragraph_588, paragraph_658, paragraph_760,
    paragraph_797, paragraph_822, paragraph_858, paragraph_919,
    paragraph_981, paragraph_1066, paragraph_1208, paragraph_1235,
    paragraph_1320, paragraph_1408, paragraph_1474, paragraph_1570,
    paragraph_1631, paragraph_1707, paragraph_1805, paragraph_1917,
    paragraph_1939, paragraph_2014, paragraph_2084, paragraph_2174,
    paragraph_2258, paragraph_2331, paragraph_2384, paragraph_2445,
    paragraph_2508, paragraph_2534, paragraph_2576, paragraph_2609,
    paragraph_2723, paragraph_2760, paragraph_2783, paragraph_2850,
    paragraph_2911, paragraph_2983, paragraph_3062, paragraph_3151,
    paragraph_3230, paragraph_3319, paragraph_3388]

end Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb
