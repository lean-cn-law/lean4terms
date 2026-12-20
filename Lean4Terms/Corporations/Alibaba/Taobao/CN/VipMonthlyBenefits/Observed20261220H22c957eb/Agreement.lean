import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthlyBenefits.Observed20261220H22c957eb

open Lean4Terms.Agreements

-- 时间 · 平台对应的效果为限时购物月卡活动调整依活动公告
def paragraph_45 : Clause :=
  clause 45 "@45" "4ce4039927687be6" [
    express .provider .effect .user [.«限时购物月卡活动调整依活动公告»]] (needs := ["活动页面"])

-- 邀请 · 被邀请且满足全部月卡条件时，用户可试点申请开卡
def paragraph_112 : Clause :=
  clause 112 "@112" "912970008326a9f8" [
    express .user .permission .provider [.«试点申请开卡»] { required := [.«被邀请», .«满足全部月卡条件»] }]

-- 资格 · 淘宝注册个人且淘气值至少一千且满足其他开通条件时，用户对应的效果为符合个人及分值要求
def paragraph_161 : Clause :=
  clause 161 "1" "3a3fa9131b3b8082" [
    express .user .effect .provider [.«符合个人及分值要求»]
      { required := [.«淘宝注册个人», .«淘气值至少一千», .«满足其他开通条件»] }] (sources := [112])

-- 支付 · 淘宝绑定支付宝且支付宝实名且支付宝绑定有效手机号且余额支付已开启时，用户对应的效果为具备付款账户条件
def paragraph_204 : Clause :=
  clause 204 "2" "2ccf9bf8483a5625" [
    express .user .effect .provider [.«具备付款账户条件»]
      { required := [.«淘宝绑定支付宝», .«支付宝实名», .«支付宝绑定有效手机号», .«余额支付已开启»] }] (sources := [112])

-- 页面 · 平台适用顺序为按活动页面判断条件与成功开通
def paragraph_262 : Clause :=
  clause 262 "2@262" "9e9493ba931d2650" [
    express .provider .priority .user [.«按活动页面判断条件与成功开通»]
      (takesPriority := ["一般开卡条件"])]
    (needs := ["一般开卡条件", "活动页面"])

-- 路径 · 被邀请且符合开通条件时，用户可按列明路径访问开通
def paragraph_321 : Clause :=
  clause 321 "@321" "525d017980d6ceea" [
    express .user .permission .provider [.«按列明路径访问开通»] { required := [.«被邀请», .«符合开通条件»] }]

-- 淘宝 · 被邀请且符合开通条件时，用户可从淘宝我的淘宝会员中心进入
def paragraph_363 : Clause :=
  clause 363 "@363" "5babeac350e42bd7" [
    express .user .permission .provider [.«从淘宝我的淘宝会员中心进入»]
      { required := [.«被邀请», .«符合开通条件»] }] (sources := [321])

-- 天猫 · 被邀请且符合开通条件时，用户可从天猫我会员中心进入
def paragraph_380 : Clause :=
  clause 380 "@380" "61b956cbbc2d8df2" [
    express .user .permission .provider [.«从天猫我会员中心进入»]
      { required := [.«被邀请», .«符合开通条件»] }] (sources := [321])

-- 阅读 · 开通月卡时，用户应先读开通相关协议权益规则及本规则
def paragraph_401 : Clause :=
  clause 401 "@401" "ed3375085ff181c6" [
    express .user .duty .provider [.«先读开通相关协议权益规则及本规则»] { required := [.«开通月卡»] },
    express .user .permission .provider [.«咨询淘宝客服»]
      { required := [.«疑问»] }]
    (needs := ["会员服务协议", "自动续费服务补充协议", "会员权益规则@AVH"])

-- 有效期 · 首次开通时，平台对应的效果为首开次日起算三十一天
def paragraph_497 : Clause :=
  clause 497 "@497" "1d2331ec27713054" [
    express .provider .effect .user [.«首开次日起算三十一天»] { required := [.«首次开通»] },
    express .provider .effect .user [.«自动续费扣费次日起算三十一天»] { required := [.«自动续费成功»] }]

-- 权益 · 购物月卡有效期内时，用户可享受折上九五折、天天红包、售后保障包、退货包运费
def paragraph_583 : Clause :=
  clause 583 "@583" "3e655a04fedeb6c2" [
    express .user .permission .provider [.«享受折上九五折», .«天天红包», .«售后保障包», .«退货包运费»]
      { required := [.«购物月卡有效期内»] }]
    (needs := ["会员权益规则@AVH"])

-- 组织 · 平台对应的效果为浙江猫享电商组织整合权益制定规则宣传
def paragraph_663 : Clause :=
  clause 663 "@663" "d875c4568c6a7174" [
    express .provider .effect .user [.«浙江猫享电商组织整合权益制定规则宣传»]]

-- 同一 · 任一身份相关字段相同或任一身份相关字段相似或标记批量信息或其他不真实有效情形时，平台对应的效果为认定同一用户
def paragraph_726 : Clause :=
  clause 726 "2@726" "2719ac5b8172950b" [
    express .provider .effect .user [.«认定同一用户»]
      { alternatives := [.«任一身份相关字段相同», .«任一身份相关字段相似», .«标记批量信息», .«其他不真实有效情形»] }]

-- 违规 · 获取使用权益违规时，平台有权终止权益资格、撤销违规交易、收回所用全部优惠
def paragraph_846 : Clause :=
  clause 846 "3" "3c5c7b4d9ac949cb" [
    express .provider .power .user [.«终止权益资格», .«撤销违规交易», .«收回所用全部优惠»]
      { required := [.«获取使用权益违规»] },
    express .provider .power .user [.«追究法律责任»] { required := [.«获取使用权益违规», .«有必要»] }]

-- 暂停 · 天猫已提前公示，不可抗力或情势变更时，平台对应的效果为权益临时中止或终止
def paragraph_959 : Clause :=
  clause 959 "4" "f8be7edc89d70d56" [
    express .provider .effect .user [.«权益临时中止或终止»]
      { required := [.«天猫已提前公示»],
        alternatives := [.«不可抗力», .«情势变更»] },
    express .provider .power .user [.«依法主张免责»]
      { required := [.«天猫已提前公示»],
        alternatives := [.«不可抗力», .«情势变更»] }]

-- 调整 · 平台对应的效果为持续更新权益
def paragraph_1070 : Clause :=
  clause 1070 "5" "ab0e094b041c1ae5" [
    express .provider .effect .user [.«持续更新权益»],
    express .provider .power .user [.«按更新调整规则»] { required := [.«法律允许范围»] },
    express .provider .duty .user [.«在会员中心公布或适时通知»] { required := [.«规则调整»] },
    express .provider .priority .user [.«依页面及实际提供人规则协议»]
      { required := [.«本规则未明确»] }
      (takesPriority := ["本规则未尽事项"]),
    express .user .duty .provider [.«先了解内容及获取使用规则»] { required := [.«获取使用联名权益前»] },
    express .user .effect .provider [.«首次开卡后三百六十五天内仅一次申领机会»]
      { required := [.«购物月卡用户», .«适用所列酒店权益»] }]
    (needs := ["本规则未尽事项", "会员中心页面", "实际权益提供方规则"])

-- 失效 · 失去会员身份时，平台对应的效果为同步失去会员权益
def paragraph_1382 : Clause :=
  clause 1382 "5@1382" "af41d723a8d8fbec" [
    express .provider .effect .user [.«同步失去会员权益»] { required := [.«失去会员身份»] }]

-- 其他 · 获取使用会员权益时，用户应同时遵守天猫官方营销通用用户规则
def paragraph_1471 : Clause :=
  clause 1471 "7" "74fcf032ccff8bb7" [
    express .user .duty .provider [.«同时遵守天猫官方营销通用用户规则»]
      { required := [.«获取使用会员权益»] }]
    (needs := ["天猫官方营销活动通用用户规则@AVU"])

def agreement : Agreement where
  version := "alibaba-taobao-vipmonthlybenefits-cn-22c957ebc487009d"
  operator := "浙江猫享电子商务有限公司组织权益整合和规则活动，具体服务者依相应协议"
  clauses := [
    paragraph_45, paragraph_112, paragraph_161, paragraph_204,
    paragraph_262, paragraph_321, paragraph_363, paragraph_380,
    paragraph_401, paragraph_497, paragraph_583, paragraph_663,
    paragraph_726, paragraph_846, paragraph_959, paragraph_1070,
    paragraph_1382, paragraph_1471]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthlyBenefits.Observed20261220H22c957eb
