import Lean4Terms.Corporations.Alibaba.Amap.CN.Information.Effective20251128Hf0b0d4b3.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.Tickets.Effective20251128Hfd4bb261.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.Travel.Observed20261220H498d2998.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapBookings
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Amap.CN.Information.Effective20251128Hf0b0d4b3
  (paragraph_133 paragraph_393 paragraph_3820 paragraph_4012 paragraph_4767
   paragraph_5000 paragraph_5093 paragraph_5301 paragraph_5350)
open Lean4Terms.Corporations.Alibaba.Amap.CN.Tickets.Effective20251128Hfd4bb261
  (paragraph_142 paragraph_314 paragraph_2654 paragraph_5251 paragraph_2901
   paragraph_3135 paragraph_3262 paragraph_3370 paragraph_3419)
open Lean4Terms.Corporations.Alibaba.Amap.CN.Services.Effective20261007Hce6efe17
  (paragraph_915 paragraph_20246)
open Lean4Terms.Corporations.Alibaba.Amap.CN.Travel.Observed20261220H498d2998
  (paragraph_61 paragraph_176)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Assume the identified pair applies. A missing chronology remains missing. -/
def mainTerms (start : Nat) (covered : Truth) : Binding :=
  ⟨start, "高德服务条款@AGD", "alibaba-amap-services-cn-ce6efe1706361d99", covered⟩

theorem publicationOrder :
    let tied := observe [.«两组条款冲突», .«发布时间相同»]
      [.«主条款发布更晚», .«信息服务条款发布更晚», .«门票条款发布更晚»]
    let undated := observe [.«两组条款冲突»] []
    let newer := observe [.«两组条款冲突», .«主条款发布更晚»]
      [.«信息服务条款发布更晚», .«门票条款发布更晚», .«发布时间相同»]
    paragraph_133.preference .«信息服务条款优先» tied (mainTerms 133 .yes) = .yes ∧
    paragraph_142.preference .«门票条款优先» tied (mainTerms 142 .yes) = .yes ∧
    paragraph_142.preference .«门票条款优先» tied (mainTerms 142 .unknown) = .unknown ∧
    paragraph_133.preference .«信息服务条款优先» undated (mainTerms 133 .yes) = .unknown ∧
    paragraph_142.preference .«门票条款优先» undated (mainTerms 142 .yes) = .unknown ∧
    paragraph_133.preference .«信息服务条款优先» newer (mainTerms 133 .yes) = .no ∧
    paragraph_142.preference .«门票条款优先» newer (mainTerms 142 .yes) = .no := by decide +kernel

theorem publicNotice :
    let s := observe [.«修订本条款», .«修订相关条款规则», .«依约公布通知»]
      [.«依约发送通知»]
    paragraph_915.scope .provider .noDuty .«单独事先通知» s = .yes ∧
    paragraph_915.scope .provider .duty .«通过产品服务或网站公布修订» s = .yes ∧
    paragraph_915.scope .parties .effect .«修订有溯及力» s = .yes ∧
    paragraph_393.scope .provider .duty .«经公告界面邮件短信信件等合理醒目提前通知» s = .yes ∧
    paragraph_314.scope .provider .duty .«经公告界面邮件短信信件等合理醒目提前通知» s = .yes ∧
    paragraph_20246.scope .provider .effect .«公布或发送日视为送达» s = .yes := by decide +kernel

theorem failedBooking :
    let s := observe [.«部分预订订单», .«下单», .«点击提交订单», .«系统确认成功»,
      .«合同成立», .«支付成功», .«已支付价款», .«订单未生效»] []
    let other := observe [.«第三方票务发生问题»] []
    paragraph_3820.scope .user .effect .«另须服务方确认才生效» s = .yes ∧
    paragraph_4012.scope .user .effect .«支付成功方可生效» s = .yes ∧
    paragraph_3820.scope .provider .effect .«已付款项原路退回» s = .yes ∧
    paragraph_2654.scope .user .effect .«另须商家确认才生效» s = .yes ∧
    paragraph_5251.scope .user .effect .«视为与商家合同成立» s = .yes ∧
    paragraph_2901.scope .user .effect .«支付成功方可生效» s = .yes ∧
    paragraph_2654.scope .provider .effect .«已付款项原路退回» s = .yes ∧
    paragraph_61.scope .provider .effect .«仅提供查询及订票链接接口且结果仅供参考» other = .yes ∧
    paragraph_176.scope .user .duty .«按第三方规则协商» other = .yes := by decide +kernel

def used (serious proof : Truth) : Evidence
  | .«已实际消费后要求退款» | .«已消费» => .yes
  | .«提供服务时违法» => .no
  | .«严重质量问题» => serious
  | .«充分证据证明实质瑕疵或不符» => proof
  | _ => .unknown

theorem evidenceFrontier (serious proof : Truth) :
    let s := used serious proof
    paragraph_4767.scope .external .power .«原则上拒绝退款» s = invert serious ∧
    paragraph_5000.scope .provider .effect .«排除一般原路退款条款» s = invert proof ∧
    paragraph_3135.scope .provider .effect .«排除一般原路退款条款» s = invert proof := by
  cases serious <;> cases proof <;> decide +kernel

theorem defectAndDelay :
    let s := used .yes .no
    let t := used .no .yes
    let r := observe [.«存在高频大额退款等异常»] []
    paragraph_4767.scope .external .power .«原则上拒绝退款» s = .no ∧
    paragraph_5000.scope .provider .effect .«排除一般原路退款条款» s = .yes ∧
    paragraph_4767.scope .external .power .«原则上拒绝退款» t = .yes ∧
    paragraph_3135.scope .provider .effect .«排除一般原路退款条款» t = .no ∧
    paragraph_5093.scope .provider .power .«排查并基于交易风控延长退款时间等» r = .yes ∧
    paragraph_3262.scope .provider .power .«视情要求解释及充分抗辩证据» r = .yes := by decide +kernel

/-- Full cancellation with a single voucher, before fees. Refund basis must be
    supplied. Unknown inputs and inconsistent records do not produce a zero. -/
def balance (c : Clause) (s : Evidence) (basis : Option Nat) (voucher : Nat) : Option Nat :=
  match c.scope .provider .effect .«退款总额先扣券额余下依流程退» s, basis with
  | .yes, some amount => if voucher ≤ amount then some (amount - voucher) else none
  | _, _ => none

def returned := observe [.«使用优惠券支付», .«发生退款»] []

theorem conflictingBases :
    paragraph_5301.scope .provider .priority .«依页面确认券能否退回重用» returned = .yes ∧
    paragraph_3370.scope .provider .priority .«依页面确认券能否退回重用» returned = .yes ∧
    balance paragraph_5350 returned (some 100) 30 = some 70 ∧
    balance paragraph_5350 returned (some 70) 30 = some 40 ∧
    balance paragraph_3419 returned (some 100) 30 = some 70 ∧
    balance paragraph_3419 returned (some 70) 30 = some 40 ∧
    balance paragraph_3419 returned none 30 = none ∧
    balance paragraph_5350 returned (some 20) 30 = none ∧
    balance paragraph_3419 (observe [] []) (some 100) 30 = none := by decide +kernel

/-- Proposed gross-basis convention and the cost of subtracting twice. -/
theorem fullReversal (cash voucher : Nat) :
    balance paragraph_5350 returned (some (cash + voucher)) voucher = some cash ∧
    balance paragraph_3419 returned (some (cash + voucher)) voucher = some cash ∧
    (balance paragraph_3419 returned (some cash) voucher = some cash ↔ voucher = 0) := by
  have hi : paragraph_5350.scope .provider .effect .«退款总额先扣券额余下依流程退» returned = .yes :=
    by decide +kernel
  have ht : paragraph_3419.scope .provider .effect .«退款总额先扣券额余下依流程退» returned = .yes :=
    by decide +kernel
  by_cases h : voucher ≤ cash
  · simp [balance, hi, ht, h] <;> omega
  · simp [balance, hi, ht, h] <;> omega

end Lean4Terms.Analysis.Alibaba.AmapBookings
