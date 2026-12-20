import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26

open Lean4Terms.Agreements

-- 旗舰 · 用户可购买旗舰会员
def paragraph_584 : Clause :=
  clause 584 "@584" "63ffe644960cf9bf" [
    express .user .permission .provider [.«购买旗舰会员»],
    express .organization .permission .provider [.«按席位购买并分配给指定人员»],
    express .parties .effect .provider [.«个人与企业旗舰功能额度刷新公平使用一致»],
    express .user .duty .provider [.«仅购买者或当前指定成员正常使用并遵守相关说明协议»]] (needs := ["听记规则及渠道协议"])

-- 公平 · 下列为开通或使用时的禁止方式
def paragraph_789 : Clause :=
  clause 789 "一" "18d91afaad561c10" [] (reason := "下列为开通或使用时的禁止方式")

-- 自动 · 用户不得以脚本插件自动工具机器人接口模拟等非人工方式发起提交转写总结等任务
def paragraph_822 : Clause :=
  clause 822 "一(1)" "188a6d8f4a029e28" [
    express .user .ban .provider [.«以脚本插件自动工具机器人接口模拟等非人工方式发起提交转写总结等任务»]] (sources := [789])

-- 规避 · 为规避计量或公平使用上限时，用户不得多账号共享换号切设备网络拆分批传定时排队等
def paragraph_897 : Clause :=
  clause 897 "一(2)" "7b0251c72aade984" [
    express .user .ban .provider [.«多账号共享换号切设备网络拆分批传定时排队等»]
      { required := [.«为规避计量或公平使用上限»] }] (sources := [789])

-- 营利 · 用户不得为他人转写总结获对价或对外提供类似服务及搭建中转镜像分发站
def paragraph_967 : Clause :=
  clause 967 "一(3)" "0293d9d573fdd560" [
    express .user .ban .provider [.«为他人转写总结获对价或对外提供类似服务及搭建中转镜像分发站»]] (sources := [789])

-- 负担 · 句尾不合理负担是否限制本项全部行为分读
def paragraph_1057 : Clause :=
  clause 1057 "一(4)" "3126514e64239e05" [
    express .user .ban .provider [.«提交异常音频或持续占用»]
      { required := [.«对系统算力或他人公平使用造成不合理负担»],
        alternatives := [.«明显异于个人正常的大批音频», .«非本人录音», .«明显超人工节奏持续占用»] } (reading := .allNeedBurden),
    express .user .ban .provider [.«提交异常音频或持续占用»]
      { alternatives := [.«明显异于个人正常的大批音频», .«非本人录音»] } (reading := .occupationNeedsBurden),
    express .user .ban .provider [.«提交异常音频或持续占用»]
      { required := [.«明显超人工节奏持续占用», .«对系统算力或他人公平使用造成不合理负担»] } (reading := .occupationNeedsBurden)] (sources := [789])

-- 竞争 · 用户不得用服务或输出训练竞争模型产品服务或反向工程抓取规避访问控制
def paragraph_1141 : Clause :=
  clause 1141 "一(5)" "eda3cf985608b5c9" [
    express .user .ban .provider [.«用服务或输出训练竞争模型产品服务或反向工程抓取规避访问控制»]] (sources := [789])

-- 其他 · 用户不得其他违背诚信明显超个人使用损害公平使用或影响稳定行为
def paragraph_1214 : Clause :=
  clause 1214 "一(6)" "5773dafb255b3e1b" [
    express .user .ban .provider [.«其他违背诚信明显超个人使用损害公平使用或影响稳定行为»],
    express .provider .possibility .user [.«依技术特征记录识别判定»],
    express .user .effect .provider [.«同意为判定作必要技术核验»]] (sources := [789])

-- 措施 · 发现涉嫌滥用或违约时，平台应依性质情节后果影响采取相当合理措施
def paragraph_1327 : Clause :=
  clause 1327 "二" "b7c32db6c31a44cc" [
    express .provider .duty .user [.«依性质情节后果影响采取相当合理措施»] { required := [.«发现涉嫌滥用或违约»] }]

-- 警告 · 发现涉嫌滥用或违约且相当且合理时，平台有权提示警告要求说明或改变
def paragraph_1401 : Clause :=
  clause 1401 "二(1)" "852940c4a109119e" [
    express .provider .power .user [.«提示警告要求说明或改变»]
      { required := [.«发现涉嫌滥用或违约», .«相当且合理»] }] (sources := [1327])

-- 任务 · 发现涉嫌滥用或违约且相当且合理且任务超公平使用上限时，平台有权排队延后降速限流或终止当次任务
def paragraph_1427 : Clause :=
  clause 1427 "二(2)" "8a11e9c8c3802d5f" [
    express .provider .power .user [.«排队延后降速限流或终止当次任务»]
      { required := [.«发现涉嫌滥用或违约», .«相当且合理», .«任务超公平使用上限»] }] (sources := [1327])

-- 账号 · 发现涉嫌滥用或违约且相当且合理时，平台有权调低上限暂停部分功能或自动续费
def paragraph_1469 : Clause :=
  clause 1469 "二(3)" "96d4e072e0a7b60b" [
    express .provider .power .user [.«调低上限暂停部分功能或自动续费»]
      { required := [.«发现涉嫌滥用或违约», .«相当且合理»] }] (sources := [1327])

-- 终止 · 发现涉嫌滥用或违约且相当且合理时，平台有权中止终止服务或限冻注销账号
def paragraph_1502 : Clause :=
  clause 1502 "二(4)" "cc175a9f9de0be38" [
    express .provider .power .user [.«中止终止服务或限冻注销账号»] { required := [.«发现涉嫌滥用或违约», .«相当且合理»] },
    express .provider .duty .user [.«事前合理通知并说明理由»]
      { alternatives := [.«采取第三项措施», .«采取第四项措施»],
        excluded := [.«法律法规另有规定», .«情况紧急»] },
    express .user .permission .provider [.«收通知后七日内经客服提出异议»]
      { required := [.«收到措施通知»] }] (sources := [1327, 1469])

-- 费用 · 下列处理以实施上述行为导致限停为前提
def paragraph_1619 : Clause :=
  clause 1619 "三" "cc8ffb87c0a8845b" [] (reason := "下列处理以实施上述行为导致限停为前提")

-- 已用 · 实施所列行为致限停时，双方对应的效果为已实际提供部分不退款
def paragraph_1666 : Clause :=
  clause 1666 "三(1)" "407570aab23a1ebf" [
    express .parties .effect .provider [.«已实际提供部分不退款»]
      { required := [.«实施所列行为致限停»] }] (sources := [1619])

-- 余款 · 实施所列行为致限停且扣损后有正余额时，平台应扣实际损失后依剩余期限或用量比例退款
def paragraph_1689 : Clause :=
  clause 1689 "三(2)" "1055d9ba655f4dd3" [
    express .provider .duty .user [.«扣实际损失后依剩余期限或用量比例退款»]
      { required := [.«实施所列行为致限停», .«扣损后有正余额»] },
    express .parties .effect .provider [.«不再退还»]
      { required := [.«实施所列行为致限停», .«扣损后非正»] }] (sources := [1619])

-- 追偿 · 停后续扣款是随措施还是限已实施所列行为分读
def paragraph_1756 : Clause :=
  clause 1756 "三(3)" "920ee1a16279a63c" [
    express .provider .power .user [.«依法索赔»] { required := [.«平台或第三人因用户行为损失»] },
    express .provider .duty .user [.«停止后续自动续费扣款»]
      { required := [.«已采取所述措施»] } (reading := .chargeOnAction),
    express .provider .duty .user [.«停止后续自动续费扣款»]
      { required := [.«已采取所述措施», .«实施所列行为致限停»] } (reading := .chargeOnProven),
    express .parties .effect .provider [.«不构成违约»]
      { required := [.«本说明合理措施»],
        excluded := [.«平台故意致损», .«平台重大过失致损»] },
    express .provider .disclaimer .user [.«赔偿责任»]
      { required := [.«本说明合理措施»],
        excluded := [.«平台故意致损», .«平台重大过失致损»] }] (sources := [1619])

-- 企业 · 双方对应的效果为涵盖个人会员和企业指定席位、规则一致
def paragraph_1885 : Clause :=
  clause 1885 "1" "3175b061ecbbdcf7" [
    express .parties .effect .provider [.«涵盖个人会员和企业指定席位», .«规则一致»],
    express .parties .effect .provider [.«不算账号共享或交换»] { required := [.«企业管理员依规则正常分配或调整席位»] },
    express .parties .priority .provider [.«具体分配依企业购买页订单及管理端»]
      (takesPriority := ["企业购买页面订单及管理端"])]
    (needs := ["企业购买页面订单及管理端"])

-- 功能 · 双方对应的效果为含转写及智能总结等
def paragraph_2042 : Clause :=
  clause 2042 "2" "6d0822cf876b7aca" [
    express .parties .effect .provider [.«含转写及智能总结等»],
    express .parties .priority .provider [.«功能权益及适用端依购买权益页面和产品展示»]
      (takesPriority := ["购买页权益页及产品展示"])]
    (needs := ["购买页权益页及产品展示"])

-- 额度 · 平台对应的效果为每会员或席位每日一千四百四十分钟零点刷新余量不结转
def paragraph_2118 : Clause :=
  clause 2118 "3" "7d33f238a1327e68" [
    express .provider .effect .user [.«每会员或席位每日一千四百四十分钟零点刷新余量不结转»],
    express .parties .effect .provider [.«各席位单列不合并共享»]
      { required := [.«企业多席位»],
        excluded := [.«产品规则另有说明»] }]

-- 恢复 · 双方对应的效果为已用及余额仅为当日旗舰分钟、刷新恢复并非异常
def paragraph_2239 : Clause :=
  clause 2239 "4" "907761fd75f26ab9" [
    express .parties .effect .provider [.«已用及余额仅为当日旗舰分钟», .«刷新恢复并非异常»]]

-- 赠送 · 双方对应的效果为赠送等分钟与旗舰独立计算按各自有效期刷新
def paragraph_2319 : Clause :=
  clause 2319 "5" "52495aebef076ecc" [
    express .parties .effect .provider [.«赠送等分钟与旗舰独立计算按各自有效期刷新»]]

-- 用尽 · 达到当日额度时，双方适用顺序为进行中及后续任务依实际页面提示
def paragraph_2395 : Clause :=
  clause 2395 "6" "41ad60c40925d3b6" [
    express .parties .priority .provider [.«进行中及后续任务依实际页面提示»]
      { required := [.«达到当日额度»] }
      (takesPriority := ["产品实际提示"]),
    express .parties .effect .provider [.«不表示账号违规»] { required := [.«达到当日额度»] },
    express .provider .possibility .user [.«排队延后降速限流或终止当次任务»]
      { required := [.«达到当日额度», .«另触发公平使用或防滥用机制»] }]
    (needs := ["产品实际提示"])

-- 正常 · 达到当日额度时，双方对应的效果为不表示权益失效或受到处罚
def paragraph_2523 : Clause :=
  clause 2523 "7" "cad74b3cab78208f" [
    express .parties .effect .provider [.«不表示权益失效或受到处罚»] { required := [.«达到当日额度»] },
    express .user .permission .provider [.«等待刷新或使用其他可用权益»] { required := [.«达到当日额度»] }]

-- 核查 · 刷新后额度仍未恢复或认为用量有误时，用户可经客服申请核查
def paragraph_2624 : Clause :=
  clause 2624 "8" "0f13487a30306223" [
    express .user .permission .provider [.«经客服申请核查»] { alternatives := [.«刷新后额度仍未恢复», .«认为用量有误»] }]

-- 退款 · 排除法律法规另有规定或平台原因未提供中断或未完全提供或违约导致限停时，双方对应的效果为付款后原则不退款
def paragraph_2695 : Clause :=
  clause 2695 "9" "9e3eb84b4b8f9ace" [
    express .parties .effect .provider [.«付款后原则不退款»]
      { excluded := [.«法律法规另有规定», .«平台原因未提供中断或未完全提供», .«违约导致限停»] },
    express .provider .duty .user [.«按比例退还对应费用»] { required := [.«平台原因未提供中断或未完全提供»] },
    express .parties .priority .provider [.«费用依限制费用条»]
      { required := [.«违约导致限停»] }
      (takesPriority := ["本说明第三部分"]),
    express .parties .effect .provider [.«个人订阅续费取消退款还受购买渠道及协议约束»],
    express .parties .possibility .provider [.«适用应用商店规则»] { required := [.«通过应用商店购买»] },
    express .parties .priority .provider [.«企业席位变更续费取消退款依企业协议与后台»]
      { required := [.«企业购买»] }
      (takesPriority := ["企业购买协议与管理端"])]
    (needs := ["本说明第三部分", "企业购买协议与管理端"])

-- 复核 · 采取第三项措施或采取第四项措施，排除法律法规另有规定或情况紧急时，平台应事前合理通知并说明理由
def paragraph_2930 : Clause :=
  clause 2930 "10" "35ed8d86fb9908f3" [
    express .provider .duty .user [.«事前合理通知并说明理由»]
      { alternatives := [.«采取第三项措施», .«采取第四项措施»],
        excluded := [.«法律法规另有规定», .«情况紧急»] },
    express .user .permission .provider [.«收通知后七日内经客服提出异议»] { required := [.«收到措施通知»] }]

-- 核实 · 双方可能输出可能不准确不全不当
def paragraph_3064 : Clause :=
  clause 3064 "11" "7451e548f8602474" [
    express .parties .possibility .provider [.«输出可能不准确不全不当»],
    express .parties .effect .provider [.«不代表平台观点»],
    express .user .advice .provider [.«结合原始录音核实并不单靠AI决定»] { required := [.«重要信息»] }]

-- 导出 · 用户应在服务外合理安全备份所生或存储数据
def paragraph_3218 : Clause :=
  clause 3218 "12" "7fa0892b3da33dc6" [
    express .user .duty .provider [.«在服务外合理安全备份所生或存储数据»],
    express .provider .duty .user [.«提前合理期限通知»] { required := [.«依本规则或主协议采取终止措施»] },
    express .user .permission .provider [.«导出相关数据»] { required := [.«依本规则或主协议采取终止措施», .«通知期内»] },
    express .provider .possibility .user [.«删除相关数据»] { required := [.«依本规则或主协议采取终止措施», .«通知期届满»] }]

-- 无痕 · QwenNote渠道且主动选择无痕模式且转写完成且智能总结完成且已向用户展示时，平台应自动删除录音与转写文件不再长期保留
def paragraph_3336 : Clause :=
  clause 3336 "13" "8ff7a075341d651e" [
    express .provider .duty .user [.«自动删除录音与转写文件不再长期保留»]
      { required := [.«QwenNote渠道», .«主动选择无痕模式», .«转写完成», .«智能总结完成», .«已向用户展示»] }]

-- 责任 · 平台对应的效果为按现状和当前功能提供
def paragraph_3455 : Clause :=
  clause 3455 "14" "98144e6e6a24e15a" [
    express .provider .effect .user [.«按现状和当前功能提供»],
    express .provider .effort .user [.«保障连续安全»],
    express .provider .disclaimer .user [.«完全无中断无瑕疵保证»],
    express .parties .priority .provider [.«责任依听记规则渠道主协议及法律»]
      { required := [.«不可抗力意外或第三方原因致损»] }
      (takesPriority := ["听记规则@AQWNI", "所在渠道主协议", "相关法律法规"])]
    (needs := ["听记规则@AQWNI", "所在渠道主协议", "相关法律法规"])

-- 展示 · 双方适用顺序为功能价格额度有效期刷新依购买及权益页
def paragraph_3611 : Clause :=
  clause 3611 "@3611" "9d30a23c079f74b9" [
    express .parties .priority .provider [.«功能价格额度有效期刷新依购买及权益页»]
      (takesPriority := ["购买和权益页面"])]
    (needs := ["购买和权益页面"])

-- 优先 · 本说明未约定时，双方适用顺序为听记规则和渠道主协议补充
def paragraph_3654 : Clause :=
  clause 3654 "@3654" "9d1ce3157a3ecf94" [
    express .parties .priority .provider [.«听记规则和渠道主协议补充»]
      { required := [.«本说明未约定»] }
      (takesPriority := ["听记规则@AQWNI", "渠道主协议"]),
    express .parties .priority .provider [.«听记规则和渠道主协议优先»]
      { required := [.«说明与前述协议不一致»] }
      (takesPriority := ["听记规则及渠道主协议"]),
    express .parties .priority .provider [.«企业购买协议优先»]
      { required := [.«企业购买协议另约»] }
      (takesPriority := ["企业购买协议"])]
    (needs := ["听记规则@AQWNI", "渠道主协议", "听记规则及渠道主协议", "企业购买协议"])

def agreement : Agreement where
  version := "alibaba-qwennote-flagship-cn-bfd66b26f6c83da0"
  operator := "QwenNote 官方帮助中心。按听记服务、购买协议与渠道区分"
  clauses := [
    paragraph_584, paragraph_789, paragraph_822, paragraph_897,
    paragraph_967, paragraph_1057, paragraph_1141, paragraph_1214,
    paragraph_1327, paragraph_1401, paragraph_1427, paragraph_1469,
    paragraph_1502, paragraph_1619, paragraph_1666, paragraph_1689,
    paragraph_1756, paragraph_1885, paragraph_2042, paragraph_2118,
    paragraph_2239, paragraph_2319, paragraph_2395, paragraph_2523,
    paragraph_2624, paragraph_2695, paragraph_2930, paragraph_3064,
    paragraph_3218, paragraph_3336, paragraph_3455, paragraph_3611,
    paragraph_3654]

end Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26
