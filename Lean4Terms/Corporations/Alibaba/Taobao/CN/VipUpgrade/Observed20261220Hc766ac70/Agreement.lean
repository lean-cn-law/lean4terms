import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.VipUpgrade.Observed20261220Hc766ac70

open Lean4Terms.Agreements

-- 范围 · 平台对应的效果为包括年卡升级和购物月卡转年卡
def paragraph_27 : Clause :=
  clause 27 "@27" "e28e35a049c8096a" [
    express .provider .effect .user [.«包括年卡升级和购物月卡转年卡»]]

-- 期间 · 已升级时，平台对应的效果为新期限从原开通日起算、新权益自升级生效
def paragraph_95 : Clause :=
  clause 95 "1.88" "1260afdcfbd7f095" [
    express .provider .effect .user [.«新期限从原开通日起算», .«新权益自升级生效»] { required := [.«已升级»] }]

-- 切换 · 排除升级规则另定时，用户可按页面提前续费或开通自动续费
def paragraph_158 : Clause :=
  clause 158 "2" "6dd9fa785b12eff8" [
    express .user .permission .provider [.«按页面提前续费或开通自动续费»] { excluded := [.«升级规则另定»] },
    express .user .permission .provider [.«变更切换下一周期套餐»]
      { required := [.«下一周期未生效»],
        excluded := [.«升级规则另定»] },
    express .provider .effect .user [.«按原预续或自动续费选择续下期»]
      { excluded := [.«升级规则另定», .«主动切换», .«升级前已开自动续费»],
        alternatives := [.«已提前续费», .«已开自动续费»] },
    express .provider .effect .user [.«按升级后套餐续下期»]
      { required := [.«升级前已开自动续费», .«已升级»],
        excluded := [.«升级规则另定», .«主动切换»] }]

-- 限制 · 下期续费已付或距本期到期二十四小时内时，平台对应的效果为暂不支持升级及切换下期套餐
def paragraph_340 : Clause :=
  clause 340 "3" "5089298374bb54be" [
    express .provider .effect .user [.«暂不支持升级及切换下期套餐»]
      { alternatives := [.«下期续费已付», .«距本期到期二十四小时内»] } (reading := .eitherLock),
    express .provider .effect .user [.«暂不支持升级及切换下期套餐»]
      { required := [.«下期续费已付», .«距本期到期二十四小时内»] } (reading := .bothLocks)]

-- 年升 · 本年度有效期内，开通生活卡或开通购物年卡时，用户可补差价升级全能卡
def paragraph_451 : Clause :=
  clause 451 "1" "d142295be2ff1191" [
    express .user .permission .provider [.«补差价升级全能卡»]
      { required := [.«本年度有效期内»],
        alternatives := [.«开通生活卡», .«开通购物年卡»] },
    express .provider .effect .user [.«差价按八十元乘剩余日数除三百六十五»] { required := [.«升全能卡»] },
    express .provider .priority .user [.«以页面补差实际金额为准»]
      { required := [.«升全能卡»] }
      (takesPriority := ["年卡差价公式"])]
    (needs := ["年卡差价公式", "升级页面"])

-- 切换 · 升全能卡时，平台对应的效果为原权益立即失效新权益升级日生效
def paragraph_548 : Clause :=
  clause 548 "2@548" "070afb3538338bc1" [
    express .provider .effect .user [.«原权益立即失效新权益升级日生效»] { required := [.«升全能卡»] },
    express .user .ban .provider [.«切回生活卡或购物年卡»] { required := [.«本年度有效期内», .«升全能卡»] }]

-- 月升 · 开通购物月卡且购物月卡有效期内，排除购物月卡体验卡或已用升级机会时，用户可补差价升任一年卡一次
def paragraph_626 : Clause :=
  clause 626 "1@626" "54b7300faeca2895" [
    express .user .permission .provider [.«补差价升任一年卡一次»]
      { required := [.«开通购物月卡», .«购物月卡有效期内»],
        excluded := [.«购物月卡体验卡», .«已用升级机会»] },
    express .provider .effect .user [.«按目标年费与已开月卡单月费之差»] { required := [.«月卡升年卡»] },
    express .provider .priority .user [.«以页面补差实际金额为准»]
      { required := [.«月卡升年卡»] }
      (takesPriority := ["月卡差价公式"])]
    (needs := ["月卡差价公式", "升级页面"])

-- 失效 · 月卡升年卡时，平台对应的效果为原权益立即失效新权益升级日生效
def paragraph_780 : Clause :=
  clause 780 "2@780" "03d200dccbfc2647" [
    express .provider .effect .user [.«原权益立即失效新权益升级日生效»] { required := [.«月卡升年卡»] },
    express .user .ban .provider [.«切回购物月卡»] { required := [.«本年度有效期内», .«月卡升年卡»] }]

-- 暂停 · 处于二零二五年二月十八日零时至三月二十四日十二时，排除页面另行调整暂停时间时，平台对应的效果为暂停月卡升级年卡
def paragraph_846 : Clause :=
  clause 846 "3@846" "87debd59d5b6f1b4" [
    express .provider .effect .user [.«暂停月卡升级年卡»]
      { required := [.«处于二零二五年二月十八日零时至三月二十四日十二时»],
        excluded := [.«页面另行调整暂停时间»] },
    express .provider .priority .user [.«按页面公告确定窗口»]
      { required := [.«页面另行调整暂停时间»] }
      (takesPriority := ["原暂停期间"])]
    (needs := ["原暂停期间", "暂停公告"])

-- 变动 · 平台可能调整升级规则或另定细则
def paragraph_921 : Clause :=
  clause 921 "@921" "6f934ef23868a965" [
    express .provider .possibility .user [.«调整升级规则或另定细则»],
    express .provider .duty .user [.«相关页面公示»] { required := [.«有调整或细则»] }] (needs := ["实施细则"])

def agreement : Agreement where
  version := "alibaba-taobao-vipupgrade-cn-c766ac70ff07a78c"
  operator := "淘宝所称升级服务经营者，依实际套餐服务协议"
  clauses := [
    paragraph_27, paragraph_95, paragraph_158, paragraph_340,
    paragraph_451, paragraph_548, paragraph_626, paragraph_780,
    paragraph_846, paragraph_921]

end Lean4Terms.Corporations.Alibaba.Taobao.CN.VipUpgrade.Observed20261220Hc766ac70
