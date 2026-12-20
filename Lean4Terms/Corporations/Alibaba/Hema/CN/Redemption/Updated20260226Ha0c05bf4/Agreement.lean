import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Hema.CN.Redemption.Updated20260226Ha0c05bf4

open Lean4Terms.Agreements

-- 版本 · 最近更新二〇二六年二月二十六日
def paragraph_28 : Clause :=
  clause 28 "@28" "9f5535b9d08d70ff" [] (reason := "最近更新二〇二六年二月二十六日")

-- 渠道 · 用户对应的效果为列明盒马应用鲜生迷你奥莱及超盒算NB等门店渠道
def paragraph_44 : Clause :=
  clause 44 "@44" "1f1da42e1df6c012" [
    express .user .effect .provider [.«列明盒马应用鲜生迷你奥莱及超盒算NB等门店渠道»]]

-- 礼品卡 · 盒马主体自营且在列明购物渠道，排除盒马优惠券礼品卡提货券或茅台五粮液酒或指定苹果品牌数码或投资类金银或香烟或活动规则排除商品或跨境购或天猫国际或其他第三方或受政策法规限制时，用户可以礼品卡抵扣
def paragraph_91 : Clause :=
  clause 91 "@91" "ba42092e3f21d874" [
    express .user .permission .provider [.«以礼品卡抵扣»]
      { required := [.«盒马主体自营», .«在列明购物渠道»],
        excluded := [.«盒马优惠券礼品卡提货券», .«茅台五粮液酒», .«指定苹果品牌数码», .«投资类金银», .«香烟», .«活动规则排除商品», .«跨境购», .«天猫国际或其他第三方», .«受政策法规限制»] },
    express .user .permission .provider [.«以礼品卡支付自营洗衣洗鞋»]
      { required := [.«盒马主体自营», .«在列明购物渠道», .«洗衣洗鞋卡适用服务»],
        excluded := [.«活动规则排除商品», .«受政策法规限制»] }]
    (needs := ["具体营销活动规则"])

-- 洗护 · 盒马主体自营且在列明购物渠道且洗衣洗鞋卡适用服务时，用户可以洗衣洗鞋卡抵扣
def paragraph_272 : Clause :=
  clause 272 "@272" "12253f79b0564aff" [
    express .user .permission .provider [.«以洗衣洗鞋卡抵扣»]
      { required := [.«盒马主体自营», .«在列明购物渠道», .«洗衣洗鞋卡适用服务»] },
    express .user .effect .provider [.«洗衣洗鞋卡排除其他商品服务»]]

-- 提货券 · 盒马主体自营且在列明购物渠道，排除洗衣洗鞋卡适用服务或盒马优惠券礼品卡提货券或茅台五粮液酒或指定苹果品牌数码或投资类金银或香烟或活动规则排除商品或跨境购或天猫国际或其他第三方或受政策法规限制时，用户可以提货券抵扣
def paragraph_320 : Clause :=
  clause 320 "@320" "ed457416380095c7" [
    express .user .permission .provider [.«以提货券抵扣»]
      { required := [.«盒马主体自营», .«在列明购物渠道»],
        excluded := [.«洗衣洗鞋卡适用服务», .«盒马优惠券礼品卡提货券», .«茅台五粮液酒», .«指定苹果品牌数码», .«投资类金银», .«香烟», .«活动规则排除商品», .«跨境购», .«天猫国际或其他第三方», .«受政策法规限制»] }]
    (needs := ["具体营销活动规则"])

-- 额度 · 用户对应的效果为按等额人民币即时抵扣余额、同单一次最多九十九张且未限单张抵用额
def paragraph_507 : Clause :=
  clause 507 "@507" "ad4b6d7b72f86755" [
    express .user .effect .provider [.«按等额人民币即时抵扣余额», .«同单一次最多九十九张且未限单张抵用额»],
    express .user .duty .provider [.«以认可方式补差»] { required := [.«余额不足抵商品价款»] }]

def agreement : Agreement where
  version := "alibaba-hema-redemption-cn-a0c05bf47030d05d"
  operator := "盒马主体（范围页未单列运营公司）"
  clauses := [
    paragraph_28, paragraph_44, paragraph_91, paragraph_272,
    paragraph_320, paragraph_507]

end Lean4Terms.Corporations.Alibaba.Hema.CN.Redemption.Updated20260226Ha0c05bf4
