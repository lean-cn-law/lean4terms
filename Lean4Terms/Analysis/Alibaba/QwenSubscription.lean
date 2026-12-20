import Lean4Terms.Corporations.Alibaba.Qwen.US.Services.Effective20260910Hfa721aaa.Agreement
import Lean4Terms.Corporations.Alibaba.UC.CN.DriveRenewal.Effective20250718Hab15008c.Agreement
import Lean4Terms.Corporations.Alibaba.Qwen.US.Privacy.Effective20261217H6294bd3c.Agreement
import Lean4Terms.Corporations.Alibaba.Youku.US.Services.Effective20231116H80e5d12e.Agreement
import Lean4Terms.Corporations.Alibaba.UC.US.Terms.Effective20250911Hfe7b8f92.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenSubscription
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Qwen.US.Services.Effective20260910Hfa721aaa
  (paragraph_16481 paragraph_22831 paragraph_16098 paragraph_16673 paragraph_18803
   paragraph_14936 paragraph_20409 paragraph_20680 paragraph_20953 paragraph_22110
   paragraph_22406 paragraph_26268 paragraph_26949)
open Lean4Terms.Corporations.Alibaba.UC.CN.DriveRenewal.Effective20250718Hab15008c
  (paragraph_3060)
open Lean4Terms.Corporations.Alibaba.Qwen.US.Privacy.Effective20261217H6294bd3c
  (paragraph_25625 paragraph_22168)
open Lean4Terms.Corporations.Alibaba.Youku.US.Services.Effective20231116H80e5d12e
  (paragraph_4565 paragraph_5679)
open Lean4Terms.Corporations.Alibaba.UC.US.Terms.Effective20250911Hfe7b8f92
  (paragraph_24476)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Integer hours in a single time zone. A hypothetical last day lasts
    d hours. No clock or rounding assumption for the purchase interface. -/
def reached (cut dayStart : Nat) (duration : Nat) :=
  let s := observe [.«欲避免续费及下期计费»] []
  (paragraph_16481.scope .user .duty .«至少早于末日起点二十四小时取消» s .lastDayStart == .yes &&
      decide (cut + 24 ≤ dayStart),
   paragraph_16481.scope .user .duty .«至少早于到期时刻二十四小时取消» s .termExpiry == .yes &&
      decide (cut + 24 ≤ dayStart + duration))

def chargedAtEnd (cut expiry : Nat) :=
  let s : Evidence := fun
    | .«已开通续费» => .yes
    | .«至少提前二十四小时完成取消» => if cut + 24 ≤ expiry then .yes else .no
    | _ => .unknown
  paragraph_3060.scope .provider .effect .«按服务自动续订并扣款» s .cancelCompleted

/-- The UC example uses its own contract, with completed cancellation.
    Only the hypothetical timeline is shared. -/
theorem window (cut dayStart duration : Nat) :
    (reached cut dayStart duration = (false, true) ↔
      dayStart < cut + 24 ∧ cut + 24 ≤ dayStart + duration) ∧
    (chargedAtEnd cut (dayStart + duration) = .no ↔
      cut + 24 ≤ dayStart + duration) ∧
    reached 672 696 24 = (true, true) ∧ reached 684 696 24 = (false, true) ∧
    reached 696 696 24 = (false, true) ∧ reached 697 696 24 = (false, false) ∧
    chargedAtEnd 684 720 = .no := by
  refine ⟨?_, ?_, by decide +kernel⟩
  · have h : ∀ a b d, reached a b d =
        (decide (a + 24 ≤ b), decide (a + 24 ≤ b + d)) := by
      intro a b d
      unfold reached
      change (true && decide (a + 24 ≤ b), true && decide (a + 24 ≤ b + d)) = _
      simp
    rw [h]
    simp
  · unfold chargedAtEnd
    by_cases h : cut + 24 ≤ dayStart + duration
    · rw [ite_eq_left h]
      exact iff_of_true (by decide +kernel) h
    · rw [ite_eq_right h]
      exact iff_of_false (by decide +kernel) h

theorem exitFirst :
    let s := observe [.«申请注销», .«曾开启自动续费», .«本人账号», .«无待处理交易»,
      .«无未决争议或程序», .«网站订阅», .«订阅期满», .«涨价», .«不同意涨价»]
      [.«未开续费», .«已关闭续费», .«适用法规限制», .«本协议另约», .«另有说明»]
    paragraph_22831.scope .user .permission .«随时停用关闭账户» s = .yes ∧
    paragraph_25625.scope .user .permission .«设置页自行删除账号» s = .yes ∧
    paragraph_16098.scope .user .permission .«设置订阅管理或联系客服» s = .yes ∧
    paragraph_16673.scope .user .permission .«访问至已付期末» s = .unknown ∧
    paragraph_18803.scope .user .effect .«视为同意支付涨价» s = .unknown ∧
    paragraph_14936.scope .provider .effect .«额度重置未用不结转» s = .yes ∧
    paragraph_4565.scope .user .permission .«随时无因邮件注销» s = .no ∧
    paragraph_5679.scope .user .duty .«事先关闭续费» s = .yes := by decide +kernel

theorem notice :
    let s := observe [.«已取消订阅», .«网站订阅», .«已收用户通知», .«当地强制法赋予相关权利»,
      .«约定冲突», .«行权前实际使用», .«依法有退款权», .«邮件附件提交», .«提交该表»,
      .«已删除账号», .«投诉诉讼监管事项»] [.«苹果谷歌内购»]
    let store := observe [.«苹果谷歌内购», .«依商店退款政策行使撤回»] [.«网站订阅»]
    paragraph_16673.scope .user .effect .«取消已付费用不退» s = .yes ∧
    paragraph_20409.scope .parties .priority .«强制法冲突范围优先» s = .yes ∧
    paragraph_20680.scope .provider .duty .«按余期或点数计划余益比例退款» s = .yes ∧
    paragraph_20953.scope .provider .duty .«不无故拖延并自收通知十四日内免费原路退款» s = .yes ∧
    paragraph_22110.scope .user .duty .«签名» s = .yes ∧
    paragraph_22406.scope .user .duty .«直接通知苹果或谷歌» s = .no ∧
    paragraph_22406.scope .user .duty .«直接通知苹果或谷歌» store = .yes ∧
    paragraph_20953.scope .provider .duty .«不无故拖延并自收通知十四日内免费原路退款» store = .no ∧
    paragraph_22168.scope .provider .effect .«仍保留» s = .yes := by decide +kernel

def limit (paid : Nat) : Option Nat :=
  if paragraph_26268.scope .provider .effect .«累计赔偿上限取已付与百美元较大者»
      (observe [.«法律允许范围»] []) = .yes then some (max paid 100) else none

theorem noPayment (paid : Nat) :
    (limit paid = some 100 ↔ paid ≤ 100) ∧ limit 0 = some 100 ∧ limit 150 = some 150 ∧
    paragraph_26949.scope .parties .effect .«仅适用至法律所容许程度» (observe [] []) = .yes ∧
    paragraph_24476.scope .provider .effect .«累计责任上限五百美元»
      (observe [] [.«付过费用», .«付过相关软件费»]) .anyPayment = .yes ∧
    paragraph_24476.scope .provider .effect .«累计责任上限五百美元»
      (observe [] [.«付过费用», .«付过相关软件费»]) .sameSoftware = .yes := by
  refine ⟨?_, by decide +kernel⟩
  change some (max paid 100) = some 100 ↔ paid ≤ 100
  rw [Option.some.injEq]
  omega

end Lean4Terms.Analysis.Alibaba.QwenSubscription
