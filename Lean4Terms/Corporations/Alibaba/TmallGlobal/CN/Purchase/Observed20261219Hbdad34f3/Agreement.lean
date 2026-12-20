import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Purchase.Observed20261219Hbdad34f3

open Lean4Terms.Agreements

-- 开始 · 点击确认接受或点击购买接受或其他方式接受时，用户对应的效果为愿受本须知约束
def paragraph_11 : Clause :=
  clause 11 "@11" "2347cc87f16f6aae" [
    express .user .effect .provider [.«愿受本须知约束»]
      { alternatives := [.«点击确认接受», .«点击购买接受», .«其他方式接受»] },
    express .user .duty .provider [.«事先认真阅读»],
    express .user .advice .provider [.«不再继续操作»] { alternatives := [.«有条款疑问», .«不同意任一条款»] }]

-- 分站 · 平台对应的效果为天猫国际在香港设立运营、与天猫分站且分主体天猫规则不当然适用
def paragraph_128 : Clause :=
  clause 128 "@128" "32d7352aff10cebc" [
    express .provider .effect .user [.«天猫国际在香港设立运营», .«与天猫分站且分主体天猫规则不当然适用»],
    express .user .effect .provider [.«同意使用淘宝账号密码登录天猫国际»]] (needs := ["淘宝平台服务协议@T"])

-- 标准 · 用户对应的效果为按原产地或原销售地标准生产销售
def paragraph_346 : Clause :=
  clause 346 "1" "20f3814dcdce5916" [
    express .user .effect .provider [.«按原产地或原销售地标准生产销售»],
    express .user .possibility .provider [.«遇到质量安全卫生环保标识等差异»],
    express .user .duty .provider [.«知悉差异与风险»]]

-- 标签 · 用户可能遇到无中文标签或跨境分批延迟
def paragraph_451 : Clause :=
  clause 451 "2" "e32aa192284cdd62" [
    express .user .possibility .provider [.«遇到无中文标签或跨境分批延迟»],
    express .user .permission .provider [.«在网站查看中文电子标签»],
    express .user .advice .provider [.«关注商品详情页配送特别说明»]] (needs := ["商品配送说明"])

-- 自用 · 用户应仅限个人自用
def paragraph_568 : Clause :=
  clause 568 "3" "312f0306d74aa77e" [
    express .user .duty .provider [.«仅限个人自用»],
    express .user .ban .provider [.«二次销售所购商品»],
    express .user .advice .provider [.«按合理需求下单»]]

-- 监管 · 用户应遵守相关法律法规接受监管、提供必要身份及收货信息、足额支付应缴进口税费
def paragraph_608 : Clause :=
  clause 608 "4" "cf80ea0011bf6969" [
    express .user .duty .provider [.«遵守相关法律法规接受监管», .«提供必要身份及收货信息», .«足额支付应缴进口税费»],
    express .user .liability .provider [.«承担相关法律责任»]]

-- 资料 · 用户应确保所供信息合法真实准确完整有效
def paragraph_684 : Clause :=
  clause 684 "5" "81594cc1a29b56f0" [
    express .user .duty .provider [.«确保所供信息合法真实准确完整有效»],
    express .user .liability .provider [.«独自承担阻断等法律责任及损失»] { required := [.«所供资料违法不实不全等造成»] }]

-- 文件 · 为顺利交易时，用户应审阅理解签署用户服务和隐私及服务规则和购汇协议
def paragraph_766 : Clause :=
  clause 766 "6" "88b0344d4547911b" [
    express .user .duty .provider [.«审阅理解签署用户服务和隐私及服务规则和购汇协议»] { required := [.«为顺利交易»] },
    express .user .possibility .provider [.«交易可能无法完成»]
      { excluded := [.«完成四份文件审阅签署»] }]
    (needs := ["用户服务协议@ATX", "天猫国际隐私权政策", "天猫国际服务条款规则@ATR", "支付宝代理购汇服务协议"])

def agreement : Agreement where
  version := "alibaba-tmallglobal-purchase-cn-bdad34f314595776"
  operator := "天猫国际（香港运营平台，所链用户协议列 Taobao China Holding Limited）"
  clauses := [
    paragraph_11, paragraph_128, paragraph_346, paragraph_451,
    paragraph_568, paragraph_608, paragraph_684, paragraph_766]

end Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Purchase.Observed20261219Hbdad34f3
