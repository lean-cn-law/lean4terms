import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea

open Lean4Terms.Agreements

-- 提交 · 用户应提交申请前阅读注销协议
def paragraph_20 : Clause :=
  clause 20 "@20" "716939ec53faf2b4" [
    express .user .duty .provider [.«提交申请前阅读注销协议»],
    express .user .advice .provider [.«有疑问向平台咨询»]]

-- 操作 · 用户应接受并确认能实现目的再继续注销
def paragraph_71 : Clause :=
  clause 71 "@71" "0b0189a7a73f8702" [
    express .user .duty .provider [.«接受并确认能实现目的再继续注销»]]

-- 范围 · 双方对应的效果为约定解除特定账号的网站条款等
def paragraph_131 : Clause :=
  clause 131 "1.1" "557dcbc4699933e1" [
    express .parties .effect .provider [.«约定解除特定账号的网站条款等»]] (needs := ["阿里云网站服务条款@ACL"])

-- 生效 · 正式提交注销申请时，平台应依注销提示逐一核查用户及账号
def paragraph_221 : Clause :=
  clause 221 "1.2" "f0e486a30866e24b" [
    express .provider .duty .user [.«依注销提示逐一核查用户及账号»] { required := [.«正式提交注销申请»] },
    express .parties .effect .provider [.«注销协议生效»] { required := [.«正式提交注销申请», .«核查确认符合注销条件»] }]

-- 定义 · 双方对应的效果为注销覆盖主动解除网站条款及下属关系并完全关户直至恢复未注册状态
def paragraph_326 : Clause :=
  clause 326 "2.1" "f2017bcfd367857c" [
    express .parties .effect .provider [.«注销覆盖主动解除网站条款及下属关系并完全关户直至恢复未注册状态»]]

-- 不可逆 · 用户对应的效果为注销不可逆
def paragraph_430 : Clause :=
  clause 430 "2.2" "4c5e01d62123081b" [
    express .user .effect .provider [.«注销不可逆»],
    express .provider .effect .user [.«自动核查不能强制停止»] { required := [.«正式提交注销申请»] },
    express .provider .effect .user [.«自动删除账号»] { required := [.«正式提交注销申请», .«核查确认符合注销条件»] }]

-- 失败 · 正在自动核查，发现未履行完毕合同或发现费用未结清或发现税款未缴或发现其他法定义务未履行时，平台对应的效果为提示错误自动终止且不自动恢复
def paragraph_493 : Clause :=
  clause 493 "2.3" "18285caf0fbe6613" [
    express .provider .effect .user [.«提示错误自动终止且不自动恢复»]
      { required := [.«正在自动核查»],
        alternatives := [.«发现未履行完毕合同», .«发现费用未结清», .«发现税款未缴», .«发现其他法定义务未履行»] },
    express .user .duty .provider [.«按提示完成准备后重新申请»] { required := [.«核查失败», .«仍想注销»] }]

-- 中止 · 注销期间，发现账号遭投诉或发现国家机关调查或发现正在诉讼或发现正在仲裁时，平台有权无须另获同意终止注销
def paragraph_642 : Clause :=
  clause 642 "2.4" "8d5152ff8a32ff22" [
    express .provider .power .user [.«无须另获同意终止注销»]
      { required := [.«注销期间»],
        alternatives := [.«发现账号遭投诉», .«发现国家机关调查», .«发现正在诉讼», .«发现正在仲裁»] }]

-- 解除 · 主动注销完成时，双方对应的效果为解除账户协议及该账号下所有服务条款协议合同
def paragraph_731 : Clause :=
  clause 731 "3.1" "8dd9b78164598ce6" [
    express .parties .effect .provider [.«解除账户协议及该账号下所有服务条款协议合同»] { required := [.«主动注销完成»] }]

-- 登录 · 主动注销完成时，用户对应的效果为无法登录网站论坛和App等
def paragraph_780 : Clause :=
  clause 780 "3.1.1" "23feb68f04211543" [
    express .user .effect .provider [.«无法登录网站论坛和App等»]
      { required := [.«主动注销完成»] }] (sources := [731])

-- 控制 · 主动注销完成时，用户对应的效果为无法访问控制面板
def paragraph_809 : Clause :=
  clause 809 "3.1.2" "acfe6e68de9880c0" [
    express .user .effect .provider [.«无法访问控制面板»] { required := [.«主动注销完成»] }] (sources := [731])

-- 操作 · 主动注销完成时，用户对应的效果为无法进行依赖账户权限的其他操作
def paragraph_835 : Clause :=
  clause 835 "3.1.3" "a0bae756f65f3bae" [
    express .user .effect .provider [.«无法进行依赖账户权限的其他操作»]
      { required := [.«主动注销完成»] }] (sources := [731])

-- 取回 · 主动注销完成时，用户对应的效果为无法找回个人交易业务历史等资料
def paragraph_863 : Clause :=
  clause 863 "3.1.4" "265903b882713295" [
    express .user .effect .provider [.«无法找回个人交易业务历史等资料»]
      { required := [.«主动注销完成»] }] (sources := [731])

-- 旧责 · 主动注销完成时，用户对应的效果为不当然免减此前账户行为及责任
def paragraph_902 : Clause :=
  clause 902 "3.1.4@902" "886175ef1aded1b6" [
    express .user .effect .provider [.«不当然免减此前账户行为及责任»]
      { required := [.«主动注销完成»] }] (sources := [731])

-- 平台 · 下列处理以账号已经注销为前提
def paragraph_942 : Clause :=
  clause 942 "3.2" "3522b7a12c2e7eed" [] (reason := "下列处理以账号已经注销为前提")

-- 留存 · 主动注销完成，排除法律法规另有要求时，平台不得继续收存使用信息数据
def paragraph_964 : Clause :=
  clause 964 "3.2.1" "34bfb4946298b6ef" [
    express .provider .ban .user [.«继续收存使用信息数据»]
      { required := [.«主动注销完成»],
        excluded := [.«法律法规另有要求»] }] (sources := [942])

-- 隔离 · 主动注销完成时，平台应依法保障日常业务系统中数据不可检索访问
def paragraph_1032 : Clause :=
  clause 1032 "3.2.2" "2b5492ef2cd1cb3d" [
    express .provider .duty .user [.«依法保障日常业务系统中数据不可检索访问»]
      { required := [.«主动注销完成»] }] (sources := [942])

-- 恢复 · 主动注销完成时，平台无须展示披露相关信息或恢复找回数据或其他服务
def paragraph_1096 : Clause :=
  clause 1096 "3.2.3" "48356485f294e6dd" [
    express .provider .noDuty .user [.«展示披露相关信息或恢复找回数据或其他服务»]
      { required := [.«主动注销完成»] }] (sources := [942])

-- 核身 · 主动注销完成，主管机关要求或其他合法场景时，平台对应的效果为不影响依法确认注销前身份等义务
def paragraph_1149 : Clause :=
  clause 1149 "3.2.3@1149" "13e340128909d556" [
    express .provider .effect .user [.«不影响依法确认注销前身份等义务»]
      { required := [.«主动注销完成»],
        alternatives := [.«主管机关要求», .«其他合法场景»] }] (sources := [942])

-- 重注 · 主动注销完成且注销保护期已过时，第三方可申请注册该账号
def paragraph_1204 : Clause :=
  clause 1204 "3.3" "2ffa97bb12f1b79e" [
    express .external .permission .provider [.«申请注册该账号»] { required := [.«主动注销完成», .«注销保护期已过»] },
    express .external .disclaimer .provider [.«承担注销前账号行为责任»] { required := [.«新持有人注册成功»] }]

-- 法律 · 双方对应的效果为订立执行解释及争议适用中国法
def paragraph_1288 : Clause :=
  clause 1288 "4.1" "0df457aadc61b8b8" [
    express .parties .effect .provider [.«订立执行解释及争议适用中国法»],
    express .parties .effect .provider [.«抵触条款无约束力»] { required := [.«与法律不一致或冲突»] }]

-- 争议 · 注销协议内容或执行争议时，双方应友好协商
def paragraph_1365 : Clause :=
  clause 1365 "4.2" "f4e10ea41cbdacd8" [
    express .parties .duty .provider [.«友好协商»] { required := [.«注销协议内容或执行争议»] },
    express .parties .permission .provider [.«向平台所在地有管辖权法院起诉»]
      { required := [.«注销协议内容或执行争议», .«协商不成»] }]

-- 冲突 · 与以前签署的有关条款冲突或与此前平台有关陈述冲突时，双方适用顺序为注销协议优先
def paragraph_1428 : Clause :=
  clause 1428 "4.3" "8f5d7a516119515a" [
    express .parties .priority .provider [.«注销协议优先»]
      { alternatives := [.«与以前签署的有关条款冲突», .«与此前平台有关陈述冲突»] }
      (takesPriority := ["以前签署的有关条款", "平台有关陈述"])]
    (needs := ["以前签署的有关条款", "平台有关陈述"])

-- 确认 · 用户应保证已完全阅读理解自愿继续并接受条款
def paragraph_1478 : Clause :=
  clause 1478 "4.3@1478" "e0544eea8873e103" [
    express .user .duty .provider [.«保证已完全阅读理解自愿继续并接受条款»]]

def agreement : Agreement where
  version := "alibaba-alibabacloud-cancellation-cn-24e249ea21e56502"
  operator := "阿里云计算有限公司（大陆站特定账号持有人主动注销）"
  clauses := [
    paragraph_20, paragraph_71, paragraph_131, paragraph_221,
    paragraph_326, paragraph_430, paragraph_493, paragraph_642,
    paragraph_731, paragraph_780, paragraph_809, paragraph_835,
    paragraph_863, paragraph_902, paragraph_942, paragraph_964,
    paragraph_1032, paragraph_1096, paragraph_1149, paragraph_1204,
    paragraph_1288, paragraph_1365, paragraph_1428, paragraph_1478]

end Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.Cancellation.Observed20261220H24e249ea
