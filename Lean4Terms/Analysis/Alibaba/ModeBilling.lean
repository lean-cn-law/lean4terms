import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b.Agreement

namespace Lean4Terms.Analysis.Alibaba.ModeBilling
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c
  (paragraph_17114 paragraph_16655 paragraph_16708 paragraph_16773 paragraph_15910
   paragraph_16530 paragraph_16850 paragraph_16981 paragraph_14990 paragraph_16074
   paragraph_15177)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b
  (paragraph_60700 paragraph_59005 paragraph_59354 paragraph_59575 paragraph_56080
   paragraph_58458 paragraph_58250 paragraph_53377 paragraph_56687 paragraph_53971
   paragraph_54738)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- n/d is the exact nonnegative price in hundredths of the currency.
    The quotient is rounded once per item. No exchange or tax assumption. -/
def nearest (n d : Nat) : Nat :=
  if paragraph_17114.scope .provider .effect .«四舍五入至两位小数» (observe [.«按比例计价»] []) == .yes
  then n / d + (if d ≤ 2 * (n % d) then 1 else 0) else 0

def upwards (n d : Nat) : Nat :=
  if paragraph_60700.scope .provider .effect .«向上取整至两位小数» (observe [.«按比例计价»] []) == .yes
  then n / d + (if n % d = 0 then 0 else 1) else 0

theorem priceDifference (n d : Nat) (positive : 0 < d) :
    upwards n d = nearest n d + (if 0 < n % d ∧ 2 * (n % d) < d then 1 else 0) ∧
    (nearest 21 10, upwards 21 10) = (2, 3) ∧
    (nearest 25 10, upwards 25 10) = (3, 3) ∧
    (nearest 20 10, upwards 20 10) = (2, 2) := by
  refine ⟨?_, by decide +kernel⟩
  change n / d + (if n % d = 0 then 0 else 1) =
    n / d + (if d ≤ 2 * (n % d) then 1 else 0) + _
  split <;> split <;> split <;> omega

/-- Model the credit and debit individually, using signed differences. -/
def due (rounding : Nat → Nat → Nat) (hi lo d : Nat) : Int :=
  (rounding hi d : Int) - rounding lo d

theorem net (hi lo d : Nat) (positive : 0 < d) :
    -1 ≤ due upwards hi lo d - due nearest hi lo d ∧
    due upwards hi lo d - due nearest hi lo d ≤ 1 ∧
    (due nearest 21 16 10, due upwards 21 16 10) = (0, 1) ∧
    (due nearest 26 11 10, due upwards 26 11 10) = (2, 1) ∧
    (let same := observe [.«同订阅期升档»] [.«月转年»]
     let year := observe [.«月转年»] [.«同订阅期升档»]
     paragraph_59005.scope .provider .effect .«依本期剩余天数收高档比例价抵低档比例价» same = .yes ∧
     paragraph_16655.scope .provider .effect .«依本期剩余天数收高档比例价抵低档比例价» year = .no ∧
     paragraph_16708.scope .provider .duty .«补入搜索权限差额» same = .yes ∧
     paragraph_59354.scope .parties .effect .«升级日起重算计费周期» year = .yes ∧
     paragraph_16773.scope .provider .effect .«收年度全价抵本期剩余天数月度比例价» year = .yes ∧
     paragraph_59575.scope .provider .duty .«重置AI模式搜索量至套餐上限» year = .yes) := by
  have h := (priceDifference hi d positive).1
  have l := (priceDifference lo d positive).1
  refine ⟨?_, ?_, by decide +kernel⟩ <;> unfold due <;>
    split at h <;> split at l <;> omega

def inTime (r : Reading) (hoursLeft : Nat) : Bool :=
  let s := observe [.«欲免续期扣费»] []
  (paragraph_15910.scope .user .duty .«末日起点前至少二十四小时取消» s r == .yes &&
     decide (48 ≤ hoursLeft)) ||
  (paragraph_56080.scope .user .duty .«到期前至少二十四小时取消» s r == .yes &&
     decide (24 ≤ hoursLeft))

theorem day (h : Nat) :
    (inTime .lastDayStart h ≠ inTime .termExpiry h ↔ 24 ≤ h ∧ h < 48) ∧
    inTime .lastDayStart 24 = false ∧ inTime .termExpiry 24 = true ∧
    inTime .lastDayStart 48 = true ∧ inTime .termExpiry 23 = false ∧
    (let s := observe [.«需改变当前套餐», .«想要降级», .«到期前取消», .«已取消旧版»] []
     paragraph_16530.scope .user .advice .«到期前一天取消再订新套餐» s = .yes ∧
     paragraph_58458.scope .user .advice .«本期末日前至少一天取消再订新套餐» s = .yes ∧
     paragraph_58250.scope .parties .effect .«剩余不退款» s = .yes ∧
     paragraph_16850.scope .user .ban .«重订原旧版» s = .yes ∧
     paragraph_16981.scope .parties .effect .«订阅立即终止未用权限没收»
        (observe [.«试用中退免费»] []) = .yes) := by
  refine ⟨?_, by decide +kernel⟩
  change (decide (48 ≤ h) || false) ≠ (false || decide (24 ≤ h)) ↔ _
  simp only [Bool.or_false, Bool.false_or]
  by_cases h1 : 48 ≤ h <;> by_cases h2 : 24 ≤ h <;> simp [h1, h2] <;> omega

theorem plans :
    let s := observe [.«经销商订阅», .«拟取消订阅», .«经销商渠道取消», .«用国际站凭据注册Accio»,
      .«订阅已修改», .«涨价», .«不接受附加费»] [.«涨价续期前依第十一项取消»]
    paragraph_14990.scope .parties .priority .«经销商支付账单退款规则取代本条款» s = .yes ∧
    paragraph_53377.scope .user .ban .«经站外修改含取消» s .siteOnly = .yes ∧
    paragraph_53377.scope .user .ban .«经站外修改含取消» s .resellerRoute = .no ∧
    paragraph_56687.scope .user .duty .«依经销商条款经经销商取消» s = .yes ∧
    paragraph_16074.scope .user .duty .«依经销商条款经经销商取消» s = .yes ∧
    paragraph_53377.scope .parties .effect .«修改自动同时适用于AI模式与Accio» s = .yes ∧
    paragraph_15177.scope .parties .effect .«修改自动同时适用于AI模式与Accio» s = .unknown ∧
    paragraph_53971.scope .user .effect .«同意涨价» s = .yes ∧
    paragraph_54738.scope .provider .power .«终止服务功能访问» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.ModeBilling
