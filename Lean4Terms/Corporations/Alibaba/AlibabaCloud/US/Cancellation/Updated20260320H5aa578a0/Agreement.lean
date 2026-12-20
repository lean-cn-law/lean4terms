import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Cancellation.Updated20260320H5aa578a0

open Lean4Terms.Agreements

-- 提交 · 用户应国际站及国际市场账号申请注销前阅读协议
def paragraph_410 : Clause :=
  clause 410 "@410" "1d64d2eb2238b172" [
    express .user .duty .provider [.«国际站及国际市场账号申请注销前阅读协议»],
    express .user .advice .provider [.«有疑问向平台咨询»]]

-- 操作 · 排除接受注销协议时，用户不得继续注销
def paragraph_969 : Clause :=
  clause 969 "@969" "5319bd02f8c85c29" [
    express .user .ban .provider [.«继续注销»] { excluded := [.«接受注销协议»] },
    express .user .ban .provider [.«继续注销»] { excluded := [.«确信能实现目的»] }]

-- 主体 · 双方对应的效果为账号持有人与会员协议指定实体约定终止条款等
def paragraph_1167 : Clause :=
  clause 1167 "1.1" "4d9c19fb812e0275" [
    express .parties .effect .provider [.«账号持有人与会员协议指定实体约定终止条款等»]] (needs := ["国际站会员协议@ACU"])

-- 引用 · 下列国际站公布条款含不时修订版本
def paragraph_1539 : Clause :=
  clause 1539 "1.1@1539" "843d27386b4c9f90" [] (reason := "下列国际站公布条款含不时修订版本")

-- 列表 · 双方对应的效果为包括网站条款产品服务条款隐私政策及其他平台规则政策
def paragraph_1711 : Clause :=
  clause 1711 "1.1.a)" "9820177a916cdc7c" [
    express .parties .effect .provider [.«包括网站条款产品服务条款隐私政策及其他平台规则政策»]] (sources := [1539])
    (needs := ["国际站使用条款@ACW", "国际站产品条款@ACUT", "国际站隐私政策@ACUP", "平台其他规则"])

-- 生效 · 收到注销申请时，平台应依指引核查账号及本人资料
def paragraph_1955 : Clause :=
  clause 1955 "1.2" "945110e5a28d6c8c" [
    express .provider .duty .user [.«依指引核查账号及本人资料»] { required := [.«收到注销申请»] },
    express .parties .effect .provider [.«注销协议生效»] { required := [.«收到注销申请», .«确认符合全部注销条件»] }]

-- 定义 · 双方对应的效果为注销系用户发起的整个流程
def paragraph_2418 : Clause :=
  clause 2418 "2.1" "8ce3b891e03761bf" [
    express .parties .effect .provider [.«注销系用户发起的整个流程»]]

-- 目的 · 终止对象见以下两项
def paragraph_2527 : Clause :=
  clause 2527 "2.1.(a)" "fde9debabc36a224" [] (sources := [2418]) (reason := "终止对象见以下两项")

-- 协议 · 双方对应的效果为注销旨在终止账号协议
def paragraph_2541 : Clause :=
  clause 2541 "2.1.(i)" "e02bc04c4c4bcdee" [
    express .parties .effect .provider [.«注销旨在终止账号协议»]] (sources := [2418, 2527])

-- 关系 · 双方对应的效果为注销旨在终止其下业务合同等所有关系
def paragraph_2591 : Clause :=
  clause 2591 "2.1.(ii)" "3d61ca818e2a17e1" [
    express .parties .effect .provider [.«注销旨在终止其下业务合同等所有关系»]] (sources := [2418, 2527])

-- 关户 · 双方对应的效果为注销旨在完全关闭合法持有的注册账号
def paragraph_2673 : Clause :=
  clause 2673 "2.1.(b)" "9c12991d4e1373e6" [
    express .parties .effect .provider [.«注销旨在完全关闭合法持有的注册账号»]] (sources := [2418])

-- 状态 · 双方对应的效果为注销旨在恢复未注册状态
def paragraph_2746 : Clause :=
  clause 2746 "2.1.(c)" "4e20bac3295acfa1" [
    express .parties .effect .provider [.«注销旨在恢复未注册状态»]] (sources := [2418])

-- 不可逆 · 用户对应的效果为注销不可逆
def paragraph_2794 : Clause :=
  clause 2794 "2.2" "4165b7f453231b22" [
    express .user .effect .provider [.«注销不可逆»],
    express .provider .effect .user [.«自动核查不能强制停止»] { required := [.«正式提交注销申请»] },
    express .provider .effect .user [.«自动删除账号»] { required := [.«正式提交注销申请», .«注销核查通过»] }]

-- 失败 · 正在自动核查，发现未履行完毕合同或发现费用未结清或发现税款未缴或发现其他法定义务未履行时，平台对应的效果为提示错误自动终止且不自动恢复
def paragraph_3148 : Clause :=
  clause 3148 "2.3" "902e40843e497ca2" [
    express .provider .effect .user [.«提示错误自动终止且不自动恢复»]
      { required := [.«正在自动核查»],
        alternatives := [.«发现未履行完毕合同», .«发现费用未结清», .«发现税款未缴», .«发现其他法定义务未履行»] },
    express .user .duty .provider [.«按提示完成准备后重新申请»] { required := [.«核查失败», .«仍想注销»] }]

-- 中止 · 注销期间，发现账号遭投诉或发现政府机关调查或发现正在诉讼或发现正在仲裁时，平台有权无须另获同意终止注销
def paragraph_3766 : Clause :=
  clause 3766 "2.4" "30e1ca31bd5accc6" [
    express .provider .power .user [.«无须另获同意终止注销»]
      { required := [.«注销期间»],
        alternatives := [.«发现账号遭投诉», .«发现政府机关调查», .«发现正在诉讼», .«发现正在仲裁»] }]

-- 迁移 · 限荷兰公司缔约，区分切换与明示或默认抹除。通知期和过渡期按不同单位
def paragraph_4095 : Clause :=
  clause 4095 "2.5" "9df397bfcb731060" [
    express .parties .priority .provider [.«特别迁移条款优先»]
      { required := [.«荷兰公司签约», .«提前一个月通过工单书面通知»],
        alternatives := [.«声明切换云商», .«声明迁至本地»] }
      (takesPriority := ["第2点3条", "第2点4条"]),
    express .user .claim .provider [.«取得迁移合理协助及过渡期后完成注销终止承诺»]
      { required := [.«荷兰公司签约», .«提前一个月通过工单书面通知»],
        alternatives := [.«声明切换云商», .«声明迁至本地»] },
    express .provider .effect .user [.«通知期满次日起通常三十自然日过渡»] { required := [.«按本条合格迁移»] },
    express .user .permission .provider [.«声明不迁移而抹除可导出数据与数字资产»] { required := [.«荷兰公司签约»] },
    express .user .effect .provider [.«推定意在抹除»]
      { required := [.«荷兰公司签约», .«已发前述书面通知»],
        excluded := [.«已声明意向»] },
    express .parties .effect .provider [.«条款于迁移成功日终止»] { required := [.«按本条合格迁移», .«切换成功»] },
    express .parties .effect .provider [.«条款于一个月通知期末终止»]
      { required := [.«荷兰公司签约», .«已发前述书面通知», .«按本条明示或推定抹除»] }]
    (needs := ["第2点3条", "第2点4条"])

-- 导出 · 按本条合格迁移且国际站工单详述请求且享有相应法定权利时，用户可请求获可导出数据及豁免类别规格退出资料支持或数据
def paragraph_5438 : Clause :=
  clause 5438 "2.6" "a8eb4f67d562b5de" [
    express .user .claim .provider [.«获可导出数据及豁免类别规格退出资料支持或数据»]
      { required := [.«按本条合格迁移», .«国际站工单详述请求», .«享有相应法定权利»] },
    express .user .claim .provider [.«适用降低的数据传输费率»]
      { required := [.«按本条合格迁移», .«产品页提供费率», .«符合用例»] }] (sources := [4095])

-- 终止 · 主动注销完成时，双方对应的效果为账号协议及有关条款协议立即终止且不再约束平台
def paragraph_6199 : Clause :=
  clause 6199 "3.1" "01dceb5ee3705fc2" [
    express .parties .effect .provider [.«账号协议及有关条款协议立即终止且不再约束平台»] { required := [.«主动注销完成»] }]

-- 不可用 · 主动注销完成时，用户对应的效果为无法登录网站论坛等、无法访问控制面板、无法进行其他账号授权操作、无法找回个人交易业务历史等资料
def paragraph_6470 : Clause :=
  clause 6470 "3.1.1" "20d5d5fe2a91517f" [
    express .user .effect .provider [.«无法登录网站论坛等», .«无法访问控制面板», .«无法进行其他账号授权操作», .«无法找回个人交易业务历史等资料»]
      { required := [.«主动注销完成»] }] (sources := [6199])

-- 既往 · 主动注销完成时，用户对应的效果为不免减此前行为义务责任
def paragraph_6898 : Clause :=
  clause 6898 "3.1.1@6898" "51cce6a15544f00e" [
    express .user .effect .provider [.«不免减此前行为义务责任»] { required := [.«主动注销完成»] }]

-- 平台 · 以下平台后果以注销完成为前提
def paragraph_7098 : Clause :=
  clause 7098 "3.2" "f55856a05232ce24" [] (reason := "以下平台后果以注销完成为前提")

-- 留存 · 主动注销完成，排除法律法规另有要求时，平台不得继续收存使用信息数据
def paragraph_7172 : Clause :=
  clause 7172 "3.2.1" "03ca3614ed1575bb" [
    express .provider .ban .user [.«继续收存使用信息数据»]
      { required := [.«主动注销完成»],
        excluded := [.«法律法规另有要求»] }] (sources := [7098])

-- 隔离 · 主动注销完成时，平台应依法保障日常业务系统中数据不可检索访问
def paragraph_7418 : Clause :=
  clause 7418 "3.2.2" "cbefcb6299899a76" [
    express .provider .duty .user [.«依法保障日常业务系统中数据不可检索访问»]
      { required := [.«主动注销完成»] }] (sources := [7098])

-- 恢复 · 主动注销完成时，平台无须展示披露相关信息或恢复找回数据或其他服务
def paragraph_7690 : Clause :=
  clause 7690 "3.2.3" "340e49dad48a47e7" [
    express .provider .noDuty .user [.«展示披露相关信息或恢复找回数据或其他服务»] { required := [.«主动注销完成»] },
    express .provider .effect .user [.«不影响依法确认注销前身份等义务»]
      { required := [.«主动注销完成»],
        alternatives := [.«主管机关要求», .«其他合法场景»] }] (sources := [7098])

-- 窗口 · 按本条合格迁移时，双方适用顺序为迁移后取回规则优先
def paragraph_8159 : Clause :=
  clause 8159 "3.3" "33536a1c73da3c19" [
    express .parties .priority .provider [.«迁移后取回规则优先»]
      { required := [.«按本条合格迁移»] }
      (takesPriority := ["第3点1条", "第3点2条"]),
    express .user .permission .provider [.«取回可导出数据及数字资产»]
      { required := [.«按本条合格迁移», .«过渡结束后三十自然日内»] },
    express .user .effect .provider [.«无法再取回数据»]
      { required := [.«按本条合格迁移», .«过渡结束超过三十自然日»] }] (sources := [4095])
    (needs := ["第3点1条", "第3点2条"])

-- 重注 · 主动注销完成时，第三方可申请注册该账号
def paragraph_8595 : Clause :=
  clause 8595 "3.4" "c4cb480469cfe455" [
    express .external .permission .provider [.«申请注册该账号»] { required := [.«主动注销完成»] },
    express .external .disclaimer .provider [.«承担注销前账号行为责任»] { required := [.«新持有人注册成功»] }]

-- 争议 · 双方对应的效果为新加坡法排除冲突规范
def paragraph_8925 : Clause :=
  clause 8925 "4.1" "054dc85d93914f91" [
    express .parties .effect .provider [.«新加坡法排除冲突规范»],
    express .parties .duty .provider [.«接受新加坡法院专属管辖»] { required := [.«注销协议争议»] }]

-- 冲突 · 与双方此前订立其他协议冲突时，双方适用顺序为注销协议优先
def paragraph_9134 : Clause :=
  clause 9134 "4.2" "ff1aa5d39fe7099c" [
    express .parties .priority .provider [.«注销协议优先»]
      { required := [.«与双方此前订立其他协议冲突»] }
      (takesPriority := ["双方此前订立的其他协议"])]
    (needs := ["双方此前订立的其他协议"])

-- 确认 · 用户对应的效果为确认完全阅读理解自愿继续并接受约束
def paragraph_9313 : Clause :=
  clause 9313 "4.2@9313" "6afa5f7241927fc0" [
    express .user .effect .provider [.«确认完全阅读理解自愿继续并接受约束»]]

def agreement : Agreement where
  version := "alibaba-alibabacloud-cancellation-us-5aa578a0bbb1d568"
  operator := "阿里云国际站会员协议指定实体（按该账号确定）。美国用户另核实际签约方，荷兰条款单列"
  clauses := [
    paragraph_410, paragraph_969, paragraph_1167, paragraph_1539,
    paragraph_1711, paragraph_1955, paragraph_2418, paragraph_2527,
    paragraph_2541, paragraph_2591, paragraph_2673, paragraph_2746,
    paragraph_2794, paragraph_3148, paragraph_3766, paragraph_4095,
    paragraph_5438, paragraph_6199, paragraph_6470, paragraph_6898,
    paragraph_7098, paragraph_7172, paragraph_7418, paragraph_7690,
    paragraph_8159, paragraph_8595, paragraph_8925, paragraph_9134,
    paragraph_9313]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Cancellation.Updated20260320H5aa578a0
