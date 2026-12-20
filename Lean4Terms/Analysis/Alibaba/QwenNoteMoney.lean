import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteMoney
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4
  (paragraph_5361 paragraph_6519)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb
  (paragraph_218 paragraph_1066 paragraph_2760 paragraph_2783 paragraph_2850
   paragraph_3062 paragraph_2911 paragraph_658)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26
  (paragraph_1689 paragraph_2695 paragraph_3654)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9
  (paragraph_7723 paragraph_7905 paragraph_7981 paragraph_8058 paragraph_8098)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Three candidate accounting instructions, using integer minor units.
    Rounding down at each division is an explicit test convention. -/
def deductionFirst (paid loss left total : Nat) := (paid - loss) * left / total
def unusedFirst (paid loss left total : Nat) := paid * left / total - loss
def prorateAgain (paid loss left total : Nat) := unusedFirst paid loss left total * left / total

theorem order (paid loss left total : Nat) (range : left ≤ total) (pos : 0 < total) :
    let s := observe [.«违反第七条», .«实施所列行为致限停», .«违约导致限停»,
      .«与所在渠道主协议冲突», .«扣损后有正余额»] [.«扣损后非正»]
    paragraph_5361.scope .provider .noDuty .«退还已收费用» s = .yes ∧
    paragraph_218.scope .parties .priority .«听记规则优先» s = .yes ∧
    paragraph_1066.scope .parties .effect .«已提供服务费用不退未消费部分按规则其他条款处理» s = .yes ∧
    paragraph_2760.scope .parties .effect .«已实际提供部分不退款» s = .yes ∧
    paragraph_2783.scope .provider .duty .«扣实际损失后依剩余期限或用量比例退款» s = .yes ∧
    paragraph_1689.scope .provider .duty .«扣实际损失后依剩余期限或用量比例退款» s = .yes ∧
    prorateAgain paid loss left total ≤ unusedFirst paid loss left total ∧
    unusedFirst paid loss left total ≤ deductionFirst paid loss left total ∧
    deductionFirst paid loss left total ≤ paid * left / total ∧
    deductionFirst 12000 2000 6 12 = 5000 ∧
    unusedFirst 12000 2000 6 12 = 4000 ∧
    prorateAgain 12000 2000 6 12 = 2000 := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, ?_, ?_, ?_, by decide, by decide, by decide⟩
  · unfold prorateAgain
    exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left _ range))
      (Nat.le_of_eq (Nat.mul_div_cancel _ pos))
  · unfold unusedFirst deductionFirst
    rw [Nat.sub_mul]
    apply (Nat.le_div_iff_mul_le pos).2
    rw [Nat.sub_mul]
    have h₁ := Nat.div_mul_le_self (paid * left) total
    have h₂ := Nat.mul_le_mul_left loss range
    omega
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.sub_le _ _))

/-- No obligation to refund a non-positive amount. The two schedules
    use the same payment and actual loss with different units of service. -/
theorem thresholds :
    let used := observe [.«实施所列行为致限停», .«扣损后非正»] [.«扣损后有正余额»]
    let fault := observe [.«平台原因未提供中断或未完全提供»] [.«实施所列行为致限停»]
    paragraph_2783.scope .parties .effect .«不再退还» used = .yes ∧
    paragraph_1689.scope .provider .duty .«扣实际损失后依剩余期限或用量比例退款» used = .no ∧
    paragraph_2850.scope .provider .power .«依法索赔» used = .unknown ∧
    paragraph_2695.scope .provider .duty .«按比例退还对应费用» fault = .yes ∧
    paragraph_1066.scope .provider .duty .«按比例退还对应费用» fault = .yes ∧
    paragraph_2783.scope .provider .duty .«扣实际损失后依剩余期限或用量比例退款» fault = .no ∧
    unusedFirst 12000 3000 6 12 = 3000 ∧ unusedFirst 12000 3000 25 100 = 0 ∧
    deductionFirst 12000 3000 25 100 = 2250 := by
  decide +kernel

theorem caps (gross : Truth) :
    let s : Evidence := fun
      | .«本条合理措施» => .yes
      | .«平台故意致损» => .no
      | .«平台重大过失致损» => gross
      | _ => .unknown
    let paid := paragraph_6519.scope .parties .effect .«赔偿总额上限为相关服务实际支付总额» s
    let received := paragraph_3062.scope .parties .effect .«听记赔偿限于平台提供本服务实际收取费用总额» s
    paid = invert gross ∧ received = invert gross ∧
    paragraph_2911.scope .provider .disclaimer .«赔偿责任» s = invert gross ∧
    withinCap paid (some 12000) (some 11000) =
      (if gross == .no then .yes else .unknown) ∧
    withinCap received (some 10000) (some 11000) =
      (if gross == .no then .no else .unknown) ∧
    withinCap received none (some 11000) = .unknown := by
  cases gross <;> decide +kernel

theorem channels :
    let personal := observe [.«苹果商店购买», .«变更套餐», .«连续包月», .«拟停续费»,
      .«关闭自动续费», .«拟申请退款», .«申请退款», .«通过应用商店购买»] [.«企业购买»]
    let org := observe [.«企业购买», .«企业购买协议另约»] []
    paragraph_658.scope .parties .priority .«以购买时页面有效说明为准» personal = .yes ∧
    paragraph_7723.scope .user .duty .«通过原购买渠道变更» personal = .yes ∧
    paragraph_7905.scope .user .duty .«下次扣款前关闭自动续费» personal = .yes ∧
    paragraph_7981.scope .parties .effect .«停止后续扣款且当期已付权益持续至期末» personal = .yes ∧
    paragraph_8058.scope .provider .effect .«按申请时有效退款政策审核» personal = .yes ∧
    paragraph_8098.scope .external .effect .«苹果负责退款处理» personal = .yes ∧
    paragraph_2695.scope .parties .possibility .«适用应用商店规则» personal = .yes ∧
    paragraph_2695.scope .parties .priority .«企业席位变更续费取消退款依企业协议与后台» org = .yes ∧
    paragraph_3654.scope .parties .priority .«企业购买协议优先» org = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenNoteMoney
