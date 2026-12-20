import Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.ServiceRules.Effective20250929H70aa173d.Agreement
import Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Services.Observed20261219H62b98792.Agreement

namespace Lean4Terms.Analysis.Alibaba.TmallRefund
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.ServiceRules.Effective20250929H70aa173d
  (paragraph_19198 paragraph_19541 paragraph_24410)
open Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Services.Observed20261219H62b98792
  (paragraph_24771 paragraph_16328 paragraph_30053 paragraph_30633)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A seller refusing repayment need not have acknowledged receipt.
    Neither decision, notice nor debit is a bank statement. -/
theorem clocksNotSettlement :
    let s := observe [.«适用退货流程», .«快递退货», .«买家已退货», .«买家已填退货信息»,
      .«填写起二百四十小时内商家未确认收货», .«商家拒绝退款», .«拒绝起一百二十小时内未修改退款协议»,
      .«站内交易纠纷», .«用户申请处理»] [.«调处决定已作出且未在限期内执行»]
    paragraph_19198.scope .provider .duty .«通知支付宝向买家退款» s = .yes ∧
    paragraph_19541.scope .provider .effect .«关闭退款流程并正常交易» s = .yes ∧
    paragraph_24410.scope .provider .permission .«提供依争议规范的处理服务» s = .yes ∧
    paragraph_24771.scope .provider .power .«直接动用支付账户款项执行» s = .no := by
  decide +kernel

theorem retentionNotProof :
    let s := observe [.«双方合同关系已终止», .«天猫国际站内权限已永久冻结»,
      .«适用退货流程», .«快递退货», .«买家已退货», .«商家拒绝退款»] []
    paragraph_16328.scope .user .duty .«自存全部行为相关证据» s = .yes ∧
    paragraph_30053.scope .provider .noDuty .«为用户保留或披露账户信息» s = .yes ∧
    paragraph_30633.scope .provider .power .«继续保存用户信息及使用期间全部交易信息» s = .yes ∧
    paragraph_19198.scope .provider .duty .«通知支付宝向买家退款» s = .unknown ∧
    paragraph_19541.scope .provider .effect .«关闭退款流程并正常交易» s = .unknown := by
  decide +kernel

/-- A proposed hold on this closure branch only. Release once the notice
    issue was decided and the decision was made accessible. An explicit
    absence of a qualifying refund trigger also allows the closure. -/
def release (s : Evidence) (decided access : Truth) :=
  let closure := paragraph_19541.scope .provider .effect .«关闭退款流程并正常交易» s
  let notice := paragraph_19198.scope .provider .duty .«通知支付宝向买家退款» s
  let frozen := paragraph_30053.scope .provider .noDuty .«为用户保留或披露账户信息» s
  let disclosed := both decided (either (invert frozen) access)
  both closure (either (invert notice) disclosed)

def ready (untouched seller : Truth) : Evidence
  | .«拒绝起一百二十小时内未修改退款协议» => untouched
  | .«填写起二百四十小时内商家未确认收货» => seller
  | .«账户已终止» | .«适用退货流程» | .«买家已退货» | .«商家拒绝退款»
  | .«买家已填退货信息» | .«平邮退货» => .yes
  | _ => .unknown

theorem heldForAccess (untouched decided access : Truth) :
    (release (ready untouched .yes) decided access = .yes ↔
      untouched = .yes ∧ decided = .yes ∧ access = .yes) ∧
    release (ready untouched .no) decided access = untouched := by
  cases untouched <;> cases decided <;> cases access <;> decide +kernel

theorem costOfReview :
    release (ready .yes .yes) .no .yes = .no ∧
    release (ready .yes .yes) .yes .no = .no ∧
    release (ready .yes .yes) .yes .yes = .yes ∧
    release (ready .yes .unknown) .no .no = .unknown ∧
    release (ready .yes .no) .no .no = .yes ∧
    release (ready .no .yes) .yes .yes = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.TmallRefund
