import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Tmall.CN.Marketing.Observed20261220H02679041

open Lean4Terms.Agreements

-- 参与 · 用户应淘宝账号绑手机号并使所绑支付宝实名
def paragraph_170 : Clause :=
  clause 170 "1" "64ef96c5b487245d" [
    express .user .duty .provider [.«淘宝账号绑手机号并使所绑支付宝实名»]]

-- 版本 · 用户应手机淘宝天猫等应用更新最新
def paragraph_210 : Clause :=
  clause 210 "2" "7ccfda5a147f67a9" [
    express .user .duty .provider [.«手机淘宝天猫等应用更新最新»]]

-- 不当 · 参加营销或经工具获取使用权益，获利或非法获利或转让或转移权益或非本人使用或合理怀疑不当使用优惠工具权益时，平台对应的效果为取消优惠权益资格
def paragraph_247 : Clause :=
  clause 247 "1@247" "7155cdd8adb4cf0a" [
    express .provider .effect .user [.«取消优惠权益资格»]
      { required := [.«参加营销或经工具获取使用权益»],
        alternatives := [.«获利或非法获利», .«转让或转移权益», .«非本人使用», .«合理怀疑不当使用优惠工具权益»] },
    express .provider .power .user [.«撤销违规交易», .«收回已用及未用权益»]
      { required := [.«参加营销或经工具获取使用权益»],
        alternatives := [.«获利或非法获利», .«转让或转移权益», .«非本人使用», .«合理怀疑不当使用优惠工具权益»] }]

-- 诚信 · 参加营销或经工具获取使用权益，曾有或现有失信行为或合理怀疑有失信行为时，平台可能限制部分或全部优惠权益获取及使用
def paragraph_403 : Clause :=
  clause 403 "2@403" "7f6caa36bc5863b8" [
    express .provider .possibility .user [.«限制部分或全部优惠权益获取及使用»]
      { required := [.«参加营销或经工具获取使用权益»],
        alternatives := [.«曾有或现有失信行为», .«合理怀疑有失信行为»] }]

-- 活动 · 不当或失信参与营销活动时，用户对应的效果为列入失信情形
def paragraph_522 : Clause :=
  clause 522 "2(1)" "1126018bfd0819df" [
    express .user .effect .provider [.«列入失信情形»] { required := [.«不当或失信参与营销活动»] }] (sources := [403])

-- 交易 · 不当或失信达成交易时，用户对应的效果为列入失信情形
def paragraph_597 : Clause :=
  clause 597 "2(2)" "59dbf209ab80b1e0" [
    express .user .effect .provider [.«列入失信情形»] { required := [.«不当或失信达成交易»] }] (sources := [403])

-- 账号 · 同一用户且注册持有使用或控制多个淘宝账号时，用户对应的效果为列入失信情形
def paragraph_681 : Clause :=
  clause 681 "2(3)" "9fca86c83b8a9b81" [
    express .user .effect .provider [.«列入失信情形»] { required := [.«同一用户», .«注册持有使用或控制多个淘宝账号»] },
    express .provider .effect .user [.«认定同一用户»]
      { alternatives := [.«任一身份行为字段相同», .«任一身份行为字段相似», .«标记批量分析多项相似或相同»] }] (sources := [403])

-- 用途 · 合理判断商品服务非生活所需或合理判断非个人消费或使用时，用户对应的效果为列入失信情形
def paragraph_806 : Clause :=
  clause 806 "2(4)" "e4eb0d89498165f1" [
    express .user .effect .provider [.«列入失信情形»]
      { alternatives := [.«合理判断商品服务非生活所需», .«合理判断非个人消费或使用»] }] (sources := [403])

-- 意愿 · 欠缺交易意愿时，用户对应的效果为列入失信情形
def paragraph_854 : Clause :=
  clause 854 "2(5)" "812591ebc008bf06" [
    express .user .effect .provider [.«列入失信情形»] { required := [.«欠缺交易意愿»] }] (sources := [403])

-- 关联 · 被认为违反商品服务提供方规则或提供方已限制服务或购买时，用户对应的效果为列入失信情形
def paragraph_901 : Clause :=
  clause 901 "2(6)" "af516f7e3d616f8f" [
    express .user .effect .provider [.«列入失信情形»]
      { alternatives := [.«被认为违反商品服务提供方规则», .«提供方已限制服务或购买»] }] (sources := [403])
    (needs := ["实际提供人规则"])

-- 其他 · 其他违反诚信行为时，用户对应的效果为列入失信情形
def paragraph_961 : Clause :=
  clause 961 "2(7)" "24fe04b7977bde19" [
    express .user .effect .provider [.«列入失信情形»] { required := [.«其他违反诚信行为»] }] (sources := [403])

-- 处罚 · 违反所列行为规范时，平台对应的效果为按规则处罚
def paragraph_979 : Clause :=
  clause 979 "3" "933a088d94599585" [
    express .provider .effect .user [.«按规则处罚»] { required := [.«违反所列行为规范»] }] (needs := ["处罚规则"])

-- 活动 · 营销活动期间时，平台可能部分优惠不生效或新增叠加类型
def paragraph_1021 : Clause :=
  clause 1021 "1@1021" "3c42df7c1267490e" [
    express .provider .possibility .user [.«部分优惠不生效或新增叠加类型»] { required := [.«营销活动期间»] },
    express .provider .priority .user [.«优惠以订单确认页为准»]
      { required := [.«营销活动期间»] }
      (takesPriority := ["一般优惠"])]
    (needs := ["一般优惠", "订单确认页"])

-- 发放 · 平台对应的效果为通常取得后两小时内发放
def paragraph_1069 : Clause :=
  clause 1069 "2@1069" "0be16478ad60821b" [
    express .provider .effect .user [.«通常取得后两小时内发放»],
    express .provider .possibility .user [.«因拥堵等延迟»] { required := [.«营销活动期间»] }]

-- 免责 · 不可抗力或情势变更时，平台有权依法主张免责
def paragraph_1124 : Clause :=
  clause 1124 "3@1124" "cd072df343f87b77" [
    express .provider .power .user [.«依法主张免责»] { alternatives := [.«不可抗力», .«情势变更»] }]

-- 调整 · 平台有权根据实际情况调整活动规则
def paragraph_1226 : Clause :=
  clause 1226 "4" "1e1b4fc582b1f2c4" [
    express .provider .power .user [.«根据实际情况调整活动规则»],
    express .provider .duty .user [.«在活动页公布»] { required := [.«规则调整»] },
    express .provider .effect .user [.«规则依法生效»] { required := [.«已公布调整»] }] (needs := ["活动页面"])

-- 抽奖 · 平台对应的效果为浙江天猫技术等中国公司组织抽奖活动、仅向港澳及所指受限地区外用户开放所列活动
def paragraph_1285 : Clause :=
  clause 1285 "5" "1c4d70f81bdc0080" [
    express .provider .effect .user [.«浙江天猫技术等中国公司组织抽奖活动», .«仅向港澳及所指受限地区外用户开放所列活动»],
    express .user .advice .provider [.«不参与所列抽奖类活动»] { required := [.«居住港澳或受限地区»] }]

def agreement : Agreement where
  version := "alibaba-tmall-marketing-cn-026790419b601da3"
  operator := "天猫，抽奖类活动另列浙江天猫技术有限公司等组织者"
  clauses := [
    paragraph_170, paragraph_210, paragraph_247, paragraph_403,
    paragraph_522, paragraph_597, paragraph_681, paragraph_806,
    paragraph_854, paragraph_901, paragraph_961, paragraph_979,
    paragraph_1021, paragraph_1069, paragraph_1124, paragraph_1226,
    paragraph_1285]

end Lean4Terms.Corporations.Alibaba.Tmall.CN.Marketing.Observed20261220H02679041
