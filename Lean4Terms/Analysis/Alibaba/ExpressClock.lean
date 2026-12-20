import Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3.Agreement
import Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressClock
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3
  (paragraph_57617 paragraph_56655 paragraph_53888 paragraph_58917 paragraph_51958
   paragraph_59660 paragraph_61965 paragraph_62581 paragraph_63024)
open Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3
  (paragraph_49449 paragraph_50621 paragraph_51359 paragraph_51583 paragraph_52884
   paragraph_54315 paragraph_54466 paragraph_56746 paragraph_55132 paragraph_57793
   paragraph_59081)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- D is receipt. Two possible starts of the acknowledgement clock after
    fourteen silent days. No calendar conversion or actual receipt inferred. -/
def acknowledgement (r : Reading) (d : Nat) : Option Nat :=
  let s := observe [.«十四自然日内未告缺陷», .«就C完整»] [.«选择集中审查»]
  if paragraph_57617.scope .provider .duty .«十四自然日内确认并指定代表» s == .yes then
    if paragraph_56655.scope .parties .effect .«确认期回溯收件» s r == .yes then some (d + 14)
    else if paragraph_56655.scope .parties .effect .«确认期自静默届满» s r == .yes then some (d + 14 + 14)
    else none
  else none

theorem silence (d : Nat) :
    let s := observe [.«缺必需订单详情导出», .«缺要求信息含声明不全», .«十四自然日内未告缺陷»] []
    acknowledgement .originalReceipt d = some (d + 14) ∧
    acknowledgement .silenceExpiry d = some (d + 28) ∧
    acknowledgement .common d = none ∧
    paragraph_49449.scope .parties .effect .«通知不完整» s = .yes ∧
    paragraph_50621.scope .parties .effect .«就C视为完整» s = .yes ∧
    paragraph_51359.scope .parties .effect .«不满足本节» s = .yes ∧
    paragraph_53888.scope .parties .effect .«时效及提交期限暂停至一方依E可仲裁» s = .unknown := by
  exact ⟨rfl, rfl, rfl, by decide +kernel⟩

/-- Elapsed whole days. Assume a completed individual notice, acknowledgment
    on day a and continuing silence after a demand received on day b.
    Model the first instant after a full fourteen-day period as the cut. -/
def onDemand (a b today : Nat) : Bool :=
  let s := observe [.«已确认收件», .«申请人», .«协商期满十四日仍未发», .«收催告后十四日仍未发»]
    [.«集中审查尚未完成»]
  paragraph_51583.scope .parties .duty .«确认起六十自然日诚信协商» s == .yes &&
  paragraph_58917.scope .user .permission .«书面催发完成通知» s == .yes &&
  paragraph_52884.scope .user .permission .«进入仲裁» s == .yes &&
  decide (a + 60 + 14 ≤ b) && decide (b + 14 ≤ today)

theorem completion (a today : Nat) :
    ((∃ b, onDemand a b today = true) ↔ a + 88 ≤ today) ∧
    onDemand 14 88 101 = false ∧ onDemand 14 88 102 = true ∧
    onDemand 14 90 102 = false ∧ onDemand 14 87 110 = false ∧
    (let s := observe [.«所列签约方», .«程序完成或届满未解决», .«任一方请求并通知对方»]
        [.«小额法院例外成立», .«收到完成通知», .«申请人催告例外»]
     paragraph_51958.scope .parties .permission .«进入仲裁» s .expiryAlone = .yes ∧
     paragraph_58917.scope .parties .ban .«进入仲裁» s .noticeOrDemand = .yes) := by
  refine ⟨?_, by decide +kernel⟩
  have h (b) : onDemand a b today = true ↔ a + 74 ≤ b ∧ b + 14 ≤ today := by
    change (true && decide (a + 74 ≤ b) && decide (b + 14 ≤ today)) = true ↔ _
    simp
  constructor
  · rintro ⟨b, hb⟩
    have := (h b).mp hb
    omega
  · intro ht
    exact ⟨a + 74, (h _).mpr ⟨Nat.le_refl _, ht⟩⟩

/-- One firm in a single thirty-day window. Exercise of the option
    and service of the required written notice are separate inputs. -/
def confirmedBy (count first last : Nat) (notified selected : Bool) : Nat :=
  let s : Evidence := fun
    | .«同所或协调方三十日内至少二十五项» => if count ≥ 25 then .yes else .no
    | .«已书面通知代理或协调人» => if notified then .yes else .no
    | .«申请人并非以自己身份行事的自然人» => .no
    | _ => .unknown
  if (paragraph_59660.scope .provider .power .«集中审查该三十日通知» s == .yes && selected) then
    last + 90 else first + 14

theorem batch (count first last : Nat) (notice picked : Bool) :
    (confirmedBy count first last notice picked =
      if count ≥ 25 ∧ notice ∧ picked then last + 90 else first + 14) ∧
    confirmedBy 24 0 29 true true = 14 ∧ confirmedBy 25 0 29 true false = 14 ∧
    confirmedBy 25 0 29 false true = 14 ∧ confirmedBy 25 0 29 true true = 119 ∧
    (let s := observe [.«选择集中审查», .«集中审查尚未完成», .«就C完整», .«已确认收件»] []
     paragraph_54315.scope .provider .duty .«最后一件收件起九十自然日内确认» s = .yes ∧
     paragraph_54466.scope .parties .effect .«全部审完前个案协商期不起算» s = .yes ∧
     paragraph_57617.scope .parties .duty .«确认起六十自然日诚信协商» s = .no) := by
  refine ⟨?_, by decide +kernel⟩
  unfold confirmedBy
  by_cases h : count ≥ 25
  · rw [ite_eq_left h]
    cases notice <;> cases picked <;> simp only [h, true_and, Bool.false_eq_true,
      false_and, and_true, ite_true, ite_false] <;> rfl
  · rw [ite_eq_right h]
    cases notice <;> cases picked <;> simp only [h, false_and, ite_false] <;> rfl

theorem carveOut :
    let s := observe [.«小额法院有管辖权», .«符合金额与事项», .«真正个别请求», .«已提小额»,
      .«法律允许», .«参与政府执法», .«通用分割冲突», .«争议条款与强行法冲突»]
      [.«多人协调同步提出», .«完整履行前置程序»]
    paragraph_61965.scope .user .permission .«选择小额法院» s = .yes ∧
    paragraph_62581.scope .user .ban .«自愿撤回后改提仲裁» s = .yes ∧
    paragraph_56746.scope .parties .effect .«小额例外不授权»
      (observe [.«多人协调同步提出»] []) = .yes ∧
    paragraph_55132.scope .parties .ban .«以集体合并代表等方式主张» s = .no ∧
    paragraph_63024.scope .parties .priority .«特别分割优先» s = .yes ∧
    paragraph_57793.scope .parties .effect .«仲裁仍有效并按约仲裁»
      (observe [.«集体放弃全部部分被有权机构判无效不可执行或不适用»] []) = .yes ∧
    paragraph_59081.scope .parties .effect .«冲突条文最小修改其余继续有效» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.ExpressClock
