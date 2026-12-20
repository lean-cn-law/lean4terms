import Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCMember
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.CN.DriveMembership.Effective20250717H68992842

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem period :
    let s0 := observe [.«会员费扣款成功», .«业务发展需要», .«会员权益调整», .«调价生效前开通», .«已公布会员调价», .«调价生效»] [.«到期续费»]
    paragraph_1646.scope .provider .duty .«即时提供服务» s0 = .yes ∧
    paragraph_945.scope .provider .power .«变更会员权益» s0 = .yes ∧
    paragraph_945.scope .provider .duty .«更新展示权益» s0 = .yes ∧
    paragraph_1728.scope .user .effect .«原已开通服务不受调价影响» s0 = .yes ∧
    paragraph_1728.scope .user .duty .«按新生效收费标准支付» s0 = .no := by
  decide +kernel

theorem complaint :
    let s0 := observe [.«收到会员违规举报»] [.«会员确有违规», .«已采取会员违约处置»]
    let s1 := observe [.«会员处置条件成立», .«已采取会员违约处置»] [.«作弊扩容或影响威胁网盘运行»]
    paragraph_3861.scope .provider .power .«独立判断采取一项或多项措施» s0 .reportSuffices = .yes ∧
    paragraph_3861.scope .provider .power .«独立判断采取一项或多项措施» s0 .violationRequired = .no ∧
    paragraph_4040.scope .provider .noDuty .«退还任何费用» s0 = .no ∧
    paragraph_4009.scope .provider .power .«限制上传下载播放分享存储等» s1 = .yes ∧
    paragraph_4040.scope .provider .effect .«未用服务费用归公司作违约金» s1 = .yes ∧
    paragraph_4227.scope .provider .power .«封禁账号或删除文件等» s1 = .no := by
  decide +kernel

theorem differ :
    let s0 := observe [.«无法完成验证», .«基于合理事由暂停服务», .«所需时间合理», .«公司原因导致不可用»] [.«其他UC产品违规导致UC账号被封禁»]
    paragraph_2473.scope .provider .power .«合理怀疑异常被盗并中止服务或进一步处置» s0 = .yes ∧
    paragraph_4683.scope .provider .effect .«不另补偿» s0 = .yes ∧
    paragraph_5189.scope .provider .power .«不退剩余会员等增值服务费用» s0 = .no ∧
    paragraph_5505.scope .provider .effect .«赔偿最高为实际收取的相关服务费总额» s0 = .yes := by
  decide +kernel

theorem exit :
    let s0 := observe [.«会员变更或终止», .«在途交易», .«发出网盘会员通知»] []
    paragraph_5316.scope .provider .noDuty .«确保收到特别提示或通知» s0 = .yes ∧
    paragraph_5438.scope .provider .duty .«合理判断继续或终止交易» s0 = .yes ∧
    paragraph_5438.scope .provider .power .«决定是否退费或扣费用为违约金» s0 = .yes ∧
    paragraph_5597.scope .provider .effect .«发送日视为送达» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCMember
