import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.Membership.Updated20230525Hf5be22c4

open Lean4Terms.Agreements

-- 接受 · 用户应确认前理解全文重点阅读突出条款且接受后再确认
def paragraph_9 : Clause :=
  clause 9 "@9" "4c3717bac85f4b67" [
    express .user .duty .provider [.«确认前理解全文重点阅读突出条款且接受后再确认»],
    express .user .permission .provider [.«联系反馈疑问意见建议»]]

-- 主体 · 相关主体对应的效果为浙江天猫供应链管理有限公司及关联方制定本协议并说明活动服务中的信息处理
def paragraph_165 : Clause :=
  clause 165 "@165" "5f09e25c102652ec" [
    express .group .effect .provider [.«浙江天猫供应链管理有限公司及关联方制定本协议并说明活动服务中的信息处理»]]

-- 构成 · 平台对应的效果为按活动设专项规则和附加条款
def paragraph_321 : Clause :=
  clause 321 "1" "d4e37fe1585c7f98" [
    express .provider .effect .user [.«按活动设专项规则和附加条款»],
    express .parties .effect .provider [.«专项规则及附加条款纳入协议»],
    express .provider .priority .user [.«专项或附加规定优先»]
      { required := [.«专项或附加规定与会员协议冲突»] }
      (takesPriority := ["天猫超市会员协议"])]
    (needs := ["天猫超市会员协议", "具体活动规则及附加条款"])

-- 变更 · 在法律允许范围内时，平台有权依实际情况不时变更会员协议
def paragraph_425 : Clause :=
  clause 425 "2" "baf1668ee2aa906d" [
    express .provider .power .user [.«依实际情况不时变更会员协议»] { required := [.«在法律允许范围内»] }]

-- 保护 · 依本段保留授权及法律程序措辞，不推定解除法定义务
def paragraph_490 : Clause :=
  clause 490 "@490" "68b975c7963fab03" [
    express .provider .duty .user [.«采取相应安全措施保护信息»] { excluded := [.«会员另有授权», .«法律及程序要求»] }]

-- 收集 · 点击确认会员协议时，用户对应的效果为视为同意服务所需个人信息收集使用
def paragraph_593 : Clause :=
  clause 593 "@593" "ac4caf5548e91152" [
    express .user .effect .provider [.«视为同意服务所需个人信息收集使用»] { required := [.«点击确认会员协议»] }]

-- 资料 · 点击确认会员协议且基于提供服务时，平台可收集使用姓名电话地址邮箱支付及淘宝ID昵称头像两种会员身份等
def paragraph_639 : Clause :=
  clause 639 "1(1)" "27b9147966845444" [
    express .provider .permission .user [.«收集使用姓名电话地址邮箱支付及淘宝ID昵称头像两种会员身份等»]
      { required := [.«点击确认会员协议», .«基于提供服务»] }] (sources := [593])

-- 统计 · 点击确认会员协议且基于提供服务时，平台可收集使用订单频次搜索浏览加购访问偏好及享淘卡充值和超市卡账户信息
def paragraph_724 : Clause :=
  clause 724 "1(2)" "0cb8f016b1dbad9c" [
    express .provider .permission .user [.«收集使用订单频次搜索浏览加购访问偏好及享淘卡充值和超市卡账户信息»]
      { required := [.«点击确认会员协议», .«基于提供服务»] }] (sources := [593])

-- 互动 · 点击确认会员协议且基于提供服务时，平台可收集使用直播间社交账号小程序客服等互动主动提供信息
def paragraph_823 : Clause :=
  clause 823 "1(3)" "d9820f6f4adb7f1a" [
    express .provider .permission .user [.«收集使用直播间社交账号小程序客服等互动主动提供信息»]
      { required := [.«点击确认会员协议», .«基于提供服务»] }] (sources := [593])

-- 用途 · 以下六种用途均针对上列个人信息且以该授权仍适用为解释前提
def paragraph_906 : Clause :=
  clause 906 "@906" "df1d87e1ec154414" [] (reason := "以下六种用途均针对上列个人信息且以该授权仍适用为解释前提")

-- 交易 · 会员用途授权有效时，平台可为提供商品和交易基本服务处理
def paragraph_935 : Clause :=
  clause 935 "2(1)" "0c70f81cce3df5c4" [
    express .provider .permission .user [.«为提供商品和交易基本服务处理»]
      { required := [.«会员用途授权有效»] }] (sources := [906])

-- 营销 · 会员用途授权有效时，平台可经短信邮件电话客服等推送个性化商品品牌及营销促销信息
def paragraph_964 : Clause :=
  clause 964 "2(2)" "47c6002d4473c104" [
    express .provider .permission .user [.«经短信邮件电话客服等推送个性化商品品牌及营销促销信息»]
      { required := [.«会员用途授权有效»] }] (sources := [906])

-- 礼品 · 会员用途授权有效时，平台可提供寄送个性化商品和活动礼品
def paragraph_1029 : Clause :=
  clause 1029 "2(3)" "5a2c0a41b3bfa159" [
    express .provider .permission .user [.«提供寄送个性化商品和活动礼品»]
      { required := [.«会员用途授权有效»] }] (sources := [906])

-- 分析 · 会员用途授权有效时，平台可整合分析分群兴趣要求需求以开发改进服务
def paragraph_1052 : Clause :=
  clause 1052 "2(4)" "e94cf4c1c8ac59f3" [
    express .provider .permission .user [.«整合分析分群兴趣要求需求以开发改进服务»]
      { required := [.«会员用途授权有效»] }] (sources := [906])

-- 账单 · 会员用途授权有效时，平台可提供超市年度账单服务
def paragraph_1097 : Clause :=
  clause 1097 "2(5)" "d8ac9c1916b16cb1" [
    express .provider .permission .user [.«提供超市年度账单服务»]
      { required := [.«会员用途授权有效»] }] (sources := [906])

-- 权益 · 会员用途授权有效时，平台可提供其他权益服务
def paragraph_1117 : Clause :=
  clause 1117 "2(6)" "67556d04c53b7003" [
    express .provider .permission .user [.«提供其他权益服务»] { required := [.«会员用途授权有效»] },
    express .provider .priority .user [.«按具体活动规则定其他权益»]
      (takesPriority := ["一般权益说明"])] (sources := [906])
    (needs := ["一般权益说明", "天猫超市各活动规则"])

-- 委托 · 平台可能委托授权伙伴处理信息以提供技术物流会员分析支付等服务
def paragraph_1155 : Clause :=
  clause 1155 "@1155" "7e98e488a6ce6270" [
    express .provider .possibility .user [.«委托授权伙伴处理信息以提供技术物流会员分析支付等服务»],
    express .provider .duty .user [.«仅限合法正当必要明确目的», .«签保护保密协议要求遵守并采取安全措施»]
      { required := [.«委托处理»] },
    express .external .duty .provider [.«仅接触履职所需信息»] { required := [.«委托处理»] }]

-- 安全 · 平台应依法采取必要适当技术保存管理确保准确完好防止篡改泄露灭失
def paragraph_1369 : Clause :=
  clause 1369 "3(1)" "8a2cc514106b6008" [
    express .provider .duty .user [.«依法采取必要适当技术保存管理确保准确完好防止篡改泄露灭失»]]

-- 保留 · 排除提供商品服务需延期保存或法律允许延长时，平台应依法限目的所需期限保留
def paragraph_1452 : Clause :=
  clause 1452 "3(2)" "bea6bbb11f9f1dac" [
    express .provider .duty .user [.«依法限目的所需期限保留»] { excluded := [.«提供商品服务需延期保存», .«法律允许延长»] }]

-- 撤回 · 用户有权随时联系客服取消个人信息授权
def paragraph_1541 : Clause :=
  clause 1541 "@1541" "a34a6ecb1323a7ec" [
    express .user .power .provider [.«随时联系客服取消个人信息授权»],
    express .user .effect .provider [.«不影响此前经授权收集使用»] { required := [.«已取消本会员协议授权»] }]

-- 通知 · 仅限通知类短信电话邮件。法律与履约必要作累计条件或并列依据
def paragraph_1608 : Clause :=
  clause 1608 "@1608" "32a708bad955d83b" [
    express .provider .effect .user [.«通知服务触达不受影响»]
      { required := [.«已取消本会员协议授权», .«通知类短信电话或邮件», .«有相关法律依据», .«为履约所必需»] } (reading := .lawfulAndNecessary),
    express .provider .effect .user [.«通知服务触达不受影响»]
      { required := [.«已取消本会员协议授权», .«通知类短信电话或邮件»],
        alternatives := [.«有相关法律依据», .«为履约所必需»] } (reading := .lawfulOrNecessary)]

-- 争议 · 原文国名写作中国人民共和国，不补写字样或推定裁判结果
def paragraph_1682 : Clause :=
  clause 1682 "@1682" "e41732fddd7d008c" [
    express .parties .effect .provider [.«订立执行解释按原文所称中国相关法律»],
    express .parties .effort .provider [.«尽力友好协商»]
      { required := [.«会员协议或专项附加争议»],
        excluded := [.«法规另有规定»] },
    express .parties .permission .authority [.«向杭州互联网法院起诉»]
      { required := [.«会员协议或专项附加争议», .«协商不成»],
        excluded := [.«法规另有规定»] }]

-- 联系 · 协议或规则疑问建议或营销或服务异议投诉时，用户可联系反馈咨询投诉
def paragraph_1806 : Clause :=
  clause 1806 "@1806" "621b928a56b7aa38" [
    express .user .permission .provider [.«联系反馈咨询投诉»]
      { alternatives := [.«协议或规则疑问建议», .«营销或服务异议投诉»] }]

-- 在线 · 下两项为在线客服入口
def paragraph_1871 : Clause :=
  clause 1871 "1@1871" "e3729089c3ea29f4" [] (reason := "下两项为在线客服入口")

-- 淘宝 · 用户可经淘宝应用超市页联系在线客服
def paragraph_1884 : Clause :=
  clause 1884 "1@1884" "87be29b011e4281e" [
    express .user .permission .provider [.«经淘宝应用超市页联系在线客服»]] (sources := [1871])

-- 天猫 · 用户可经手机天猫应用超市页联系在线客服
def paragraph_1909 : Clause :=
  clause 1909 "1@1909" "e464fb27964f8ce5" [
    express .user .permission .provider [.«经手机天猫应用超市页联系在线客服»]] (sources := [1871])

-- 热线 · 用户可通过超市官方客服热线联系
def paragraph_1934 : Clause :=
  clause 1934 "2@1934" "1087963ee1a88240" [
    express .user .permission .provider [.«通过超市官方客服热线联系»]]

def agreement : Agreement where
  version := "alibaba-tmallsupermarket-membership-cn-f5be22c4589b74b3"
  operator := "浙江天猫供应链管理有限公司及其关联公司"
  clauses := [
    paragraph_9, paragraph_165, paragraph_321, paragraph_425,
    paragraph_490, paragraph_593, paragraph_639, paragraph_724,
    paragraph_823, paragraph_906, paragraph_935, paragraph_964,
    paragraph_1029, paragraph_1052, paragraph_1097, paragraph_1117,
    paragraph_1155, paragraph_1369, paragraph_1452, paragraph_1541,
    paragraph_1608, paragraph_1682, paragraph_1806, paragraph_1871,
    paragraph_1884, paragraph_1909, paragraph_1934]

end Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.Membership.Updated20230525Hf5be22c4
