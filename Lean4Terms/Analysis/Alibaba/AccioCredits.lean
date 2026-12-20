import Lean4Terms.Corporations.Alibaba.Accio.CN.Subscription.Effective20261015H2886b01d.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AccioAuthorization.Observed20261220He9467bd7.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.CN.Authorization.Observed20261220He5fa7e0c.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioCredits
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Accio.CN.Subscription.Effective20261015H2886b01d
  (paragraph_1978 paragraph_4764 paragraph_4685 paragraph_4479 paragraph_4872
   paragraph_1590 paragraph_4940 paragraph_5039 paragraph_5050 paragraph_4606)
open Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126
  (paragraph_5271 paragraph_11277 paragraph_10970 paragraph_10231 paragraph_11851
   paragraph_3702 paragraph_12175 paragraph_12457 paragraph_12471 paragraph_10699)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.AIMode.Observed20261220H302b384c
  (paragraph_15177)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AIMode.Observed20261220H2be0ff3b
  (paragraph_53377)
open Lean4Terms.Corporations.Alibaba.AlibabaCom.US.AccioAuthorization.Observed20261220He9467bd7
  (paragraph_4274)
open Lean4Terms.Corporations.Alibaba.Accio.CN.Authorization.Observed20261220He5fa7e0c
  (paragraph_1351)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- One modelling period before the add-on expires. Aggregate usage of
    a single plan only. The base is available, there are no daily credits
    and the user has no side agreement changing the priority. -/
def unused (base pack usage : Nat) : Nat :=
  let s := observe [] [.«另有约定»]
  if paragraph_1978.scope .provider .effect .«先用月度积分耗尽再用加购» s == .yes &&
     paragraph_5271.scope .provider .effect .«先用月度积分耗尽再用加购» s == .yes then
    pack - (usage - base)
  else pack

theorem loss (b p u : Nat) :
    (0 < unused b p u ↔ p > 0 ∧ u < b + p) ∧
    (u ≤ b → unused b p u = p) ∧
    (u ≤ b + p → unused b p u + (u - b) = p) ∧
    (let s := observe [.«月度过期», .«超过加购六个月», .«加购有余额»] [.«月度耗尽»]
     paragraph_4764.scope .provider .effect .«自动启用加购» s = .yes ∧
     paragraph_11277.scope .provider .effect .«自动启用加购» s = .yes ∧
     paragraph_4685.scope .parties .effect .«清零且不延长恢复» s = .yes ∧
     paragraph_10970.scope .parties .effect .«清零且不延长恢复» s = .yes) := by
  have h : unused b p u = p - (u - b) := rfl
  rw [h]
  exact ⟨by omega, by omega, by omega, by decide +kernel⟩

/-- Compare with spending the earlier-expiring add-on first. Both
    balances are still valid over this interval. -/
theorem alternative (b p u : Nat) :
    p - u ≤ unused b p u ∧
    (p - u < unused b p u ↔ 0 < b ∧ 0 < p ∧ 0 < u ∧ u < b + p) ∧
    b - u + unused b p u = b - (u - p) + (p - u) ∧
    unused 100 20 10 = 20 ∧
    paragraph_4479.scope .parties .effect .«月度积分限本周期有效未用期末清零不结转» (observe [] []) = .yes ∧
    paragraph_10231.scope .user .ban .«月度积分兑现金或抵费» (observe [] []) = .yes ∧
    paragraph_4872.scope .parties .effect .«加购仅限本账户» (observe [] []) = .yes ∧
    paragraph_11851.scope .user .ban .«加购兑现金转让或换外部等值凭证» (observe [] []) = .yes := by
  have h : unused b p u = p - (u - b) := rfl
  rw [h]
  exact ⟨by omega, by omega, by omega, by decide +kernel⟩

theorem links (login registration : Truth) :
    let s : Evidence := fun
      | .«用国际站凭据登录Accio» => login
      | .«用国际站凭据注册Accio» => registration
      | .«订阅已修改» | .«同意互联授权» | .«任一端用点或查余额» | .«已撤回互联授权» => .yes
      | _ => .unknown
    paragraph_1590.scope .parties .effect .«修改自动同时适用于AI模式与Accio» s = login ∧
    paragraph_15177.scope .parties .effect .«共享套餐总量» s = login ∧
    paragraph_3702.scope .parties .effect .«修改自动同时适用于Accio与关联的国际站人工智能功能含AI模式和智能助手» s =
      registration ∧
    paragraph_53377.scope .parties .effect .«共享套餐总量» s = registration ∧
    paragraph_4274.scope .provider .permission .«同步展示点数信息» s = .no ∧
    paragraph_1351.scope .provider .permission .«同步展示点数信息» s = .no := by
  cases login <;> cases registration <;> decide +kernel

theorem quote :
    let s := observe [] []
    paragraph_4940.scope .parties .priority .«资费优惠以下单页面实时展示为准» s = .yes ∧
    paragraph_5039.scope .parties .effect .«轻量两万积分» s = .yes ∧
    paragraph_5050.scope .parties .effect .«轻量基准一千零九十九元» s = .yes ∧
    paragraph_12175.scope .parties .priority .«资费优惠以下单页面实时展示为准» s = .yes ∧
    paragraph_12457.scope .parties .effect .«轻量两千积分» s = .yes ∧
    paragraph_12471.scope .parties .effect .«轻量基准十四美元九十九美分» s = .yes ∧
    paragraph_4606.scope .parties .effect .«每日登录积分自发放起二十四小时有效逾期失效» s = .yes ∧
    paragraph_10699.scope .parties .effect .«每日积分自发放起二十四小时有效逾期失效» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.AccioCredits
