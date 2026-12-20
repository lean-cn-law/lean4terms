import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.MembershipNotice.Effective20230606Hea345455.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkDriveNotice
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.MembershipNotice.Effective20230606Hea345455

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem conflict :
    let s0 := observe [.«会员费扣款成功», .«会员变更或终止», .«在途交易», .«公司原因导致不正常中断或不可用»] []
    let s1 := observe [.«会员变更或终止»] [.«在途交易»]
    paragraph_1478.scope .provider .effect .«相关费用不退» s0 = .yes ∧
    paragraph_4492.scope .provider .effect .«已收费用不退» s0 = .yes ∧
    paragraph_4509.scope .provider .duty .«合理判断继续或终止交易» s0 = .yes ∧
    paragraph_4509.scope .provider .power .«决定是否退费或扣费用为违约金» s0 = .yes ∧
    paragraph_4577.scope .provider .effect .«赔偿最高为实际收取的相关服务费总额» s0 = .yes ∧
    paragraph_4492.scope .provider .effect .«已收费用不退» s1 = .yes ∧
    paragraph_4509.scope .provider .power .«决定是否退费或扣费用为违约金» s1 = .no := by
  decide +kernel

theorem irregular :
    let s0 := observe [.«发现违反会员协议», .«满足公司其他条件»] [.«依本节处理», .«已支付指定金额或受赠»]
    paragraph_855.scope .user .permission .«在应用内享会员权益» s0 = .yes ∧
    paragraph_3370.scope .provider .power .«扣除违约期间会员时长» s0 = .yes ∧
    paragraph_3396.scope .provider .power .«限制上传下载播放分享存储等权益» s0 = .yes ∧
    paragraph_3425.scope .provider .effect .«未用费用作为违约金» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkDriveNotice
