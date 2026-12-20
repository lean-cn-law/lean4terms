import Lean4Terms.Corporations.Alibaba.Accio.CN.Subscription.Effective20261015H2886b01d.Agreement
import Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioRenewal
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Accio.CN.Subscription.Effective20261015H2886b01d
  (paragraph_2509 paragraph_6525 paragraph_7958 paragraph_6119 paragraph_7317
   paragraph_6274 paragraph_5849 paragraph_8945 paragraph_9204 paragraph_5139
   paragraph_5795 paragraph_5933 paragraph_7753 paragraph_8543)
open Lean4Terms.Corporations.Alibaba.Accio.US.Subscription.Observed20261220H990a2126
  (paragraph_7267 paragraph_6540)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Whole hours before expiry. A channel collection at lead hours has
    not yet happened precisely when h > lead. Simultaneous events are
    conservatively outside the guarantee. No business-day convention. -/
def onTime (r : Reading) (h : Nat) : Prop :=
  let s := observe [.«欲免续期扣费»] []
  (paragraph_2509.scope .user .duty .«末日起点前至少二十四小时取消» s r = .yes ∧ 48 ≤ h) ∨
  (paragraph_7267.scope .user .duty .«到期前至少二十四小时取消» s r = .yes ∧ 24 ≤ h)

theorem cutoff (h lead : Nat) :
    ((onTime .lastDayStart h ∧ onTime .termExpiry h ∧ lead < h) ↔ max 48 (lead + 1) ≤ h) ∧
    (onTime .termExpiry h ∧ ¬ onTime .lastDayStart h ↔ 24 ≤ h ∧ h < 48) ∧
    (let s := observe [.«受渠道规则限制», .«苹果订阅», .«届满前二十四小时内取消»,
       .«渠道已成功扣下期款», .«续订按年»] [.«续订按月»]
     paragraph_6525.scope .external .possibility .«可能已代扣下期费用» s = .yes ∧
     paragraph_6525.scope .parties .effect .«延至下一期期末» s = .yes ∧
     paragraph_7958.scope .external .effect .«通常到期前二十四小时自动扣费以苹果规则为准» s = .yes ∧
     paragraph_6119.scope .provider .duty .«扣费日前三十日以短信邮件等提醒» s = .yes ∧
     paragraph_6119.scope .provider .duty .«扣费日前五日以短信邮件等提醒» s = .no) := by
  have early : onTime .lastDayStart h ↔ 48 ≤ h := by
    change ((Truth.yes = .yes ∧ _) ∨ (Truth.unknown = .yes ∧ _)) ↔ _
    simp
  have late : onTime .termExpiry h ↔ 24 ≤ h := by
    change ((Truth.unknown = .yes ∧ _) ∨ (Truth.yes = .yes ∧ _)) ↔ _
    simp
  rw [early, late]
  exact ⟨by omega, by omega, by decide +kernel⟩

theorem mandate (specific : Truth) :
    let s : Evidence := fun
      | .«取消前授权具体指令» => specific
      | .«取消前已有持续委托» | .«渠道按该指令扣款» | .«主动按期退订» | .«主动退订» |
        .«选择自动续订» | .«终止扣款服务» | .«取消付费订阅» |
        .«自动续订规则与订阅协议冲突» | .«扣款授权与订阅协议冲突» | .«涉及扣款授权» => .yes
      | _ => .unknown
    paragraph_7317.scope .parties .effect .«不退对应扣款» s .directInstruction = specific ∧
    paragraph_7317.scope .parties .effect .«不退对应扣款» s .recurringMandate = .yes ∧
    paragraph_6274.scope .parties .effect .«委托扣款不可撤销» s = .no ∧
    paragraph_5849.scope .provider .permission .«依渠道规则到期后一定期内重试含余额不足» s = .no ∧
    paragraph_8945.scope .parties .effect .«不影响既有扣款及已提供服务结算» s = .yes ∧
    paragraph_9204.scope .parties .priority .«扣款事项本授权协议优先» s = .yes ∧
    paragraph_5139.scope .parties .priority .«自动续订规则优先» s = .yes ∧
    paragraph_7267.scope .parties .effect .«不退费且已付期内保持访问» s = .yes := by
  cases specific <;> decide +kernel

/-- Proposed acknowledgement contains a stop flag for future orders and
    records whether an order had already been released to the channel. -/
def carry (cancelled sent : Bool) : Bool :=
  let s := observe [.«取消前已有持续委托», .«渠道按该指令扣款»] []
  (paragraph_7317.scope .parties .effect .«不退对应扣款» s .recurringMandate == .yes) &&
    (!cancelled || sent)

theorem receipt (cancelled sent : Bool) :
    (carry cancelled sent = true ↔ cancelled = false ∨ sent = true) ∧
      (let current := observe [.«选择自动续订», .«付费订阅», .«已建立扣款授权»,
        .«上期到期前扣费期内不可抗力致不能正常扣费», .«平台指令错误»]
        [.«主动退订», .«平台取消自动续订», .«已取消订阅»]
       paragraph_5795.scope .parties .effect .«持续自动续费不限次» current = .yes ∧
       paragraph_5849.scope .provider .permission .«依渠道规则到期后一定期内重试含余额不足» current = .yes ∧
       paragraph_5933.scope .parties .effect .«扣费日顺延至成功» current = .yes ∧
       paragraph_7753.scope .external .noDuty .«逐笔验证» current = .yes ∧
       paragraph_8543.scope .provider .disclaimer .«正确指令执行损失责任» current = .no ∧
       paragraph_6540.scope .parties .effect .«平台或经销商预定日扣费等长连续续订» current = .yes) := by
  cases cancelled <;> cases sent <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.AccioRenewal
