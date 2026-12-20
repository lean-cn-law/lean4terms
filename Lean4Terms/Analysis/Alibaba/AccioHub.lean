import Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce.Agreement

namespace Lean4Terms.Analysis.Alibaba.AccioHub
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Accio.CN.AgentHub.Updated20260709H1929f1ce

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem entry :
    let s0 := observe [.«个人用户», .«办理实名»] [.«已实名», .«持有工作端账号», .«平台书面同意»]
    let s1 := observe [.«已实名», .«平台书面同意», .«重新核验»] []
    paragraph_705.scope .user .effect .«无法正常使用Hub服务» s0 = .yes ∧
    paragraph_1122.scope .user .permission .«浏览Hub内容» s0 = .yes ∧
    paragraph_1122.scope .user .ban .«上传或发布技能» s0 = .yes ∧
    paragraph_1438.scope .user .ban .«商用Hub服务» s0 = .yes ∧
    paragraph_3024.scope .user .duty .«提供真实姓名证件号码联系并通过验证» s0 = .yes ∧
    paragraph_3123.scope .provider .power .«随时重新核验» s0 = .no ∧
    paragraph_1122.scope .user .ban .«上传或发布技能» s1 = .no ∧
    paragraph_1438.scope .user .ban .«商用Hub服务» s1 = .no ∧
    paragraph_3123.scope .user .duty .«配合提供材料» s1 = .yes := by
  decide +kernel

theorem skill :
    let s0 := observe
      [.«上传技能», .«含开源组件», .«审核通过», .«因投诉下架删除技能», .«提交反通知及证据»]
      [.«上传技能违反协议», .«上传技能违法»]
    paragraph_1685.scope .user .ban .«上传侵犯知产商业秘密隐私等技能» s0 .common .assist = .yes ∧
    paragraph_2748.scope .user .duty .«确保合规且文档标明组件及许可» s0 = .yes ∧
    paragraph_3698.scope .provider .power .«随时任意理由下架删除限制访问» s0 = .yes ∧
    paragraph_3698.scope .parties .effect .«通过审核不构成内容质量合法性认可» s0 = .yes ∧
    paragraph_3863.scope .provider .power .«下架删除违规技能» s0 = .no ∧
    paragraph_5695.scope .user .permission .«提交反通知及不侵权证据» s0 = .yes ∧
    paragraph_5695.scope .provider .power .«决定是否恢复» s0 = .yes := by
  decide +kernel

theorem endUse :
    let s0 := observe [.«用户已注销账户», .«协议终止», .«上传内容»] [.«他人已合法引用或使用», .«依法须继续保留», .«技术上需要合理删除时间»]
    let s1 := observe [.«用户已删除相关内容», .«他人已合法引用或使用»] []
    let s2 := observe [.«用户已删除相关内容»] [.«他人已合法引用或使用», .«依法须继续保留»]
    paragraph_2240.scope .parties .effect .«本款许可终止» s0 = .yes ∧
    paragraph_2873.scope .user .effect .«同意授予第四条第二款许可» s0 = .yes ∧
    paragraph_6020.scope .user .duty .«立即停止使用» s0 = .yes ∧
    paragraph_6020.scope .parties .effect .«依性质存续条款继续有效含知产免责赔偿争议» s0 = .yes ∧
    paragraph_2240.scope .parties .effect .«本款许可终止» s1 = .no ∧
    paragraph_2270.scope .parties .effect .«属许可终止例外» s1 = .yes ∧
    paragraph_2240.scope .parties .effect .«本款许可终止» s2 = .unknown := by
  decide +kernel

theorem scopeCap :
    let s0 := observe [.«法律允许», .«曾付费»] [.«事发前十二个月曾付费»]
    let s1 := observe [.«法律允许»] [.«曾付费», .«事发前十二个月曾付费»]
    paragraph_4420.scope .provider .effect .«累责上限为事发前十二个月所付总额» s0 .noPaymentEver = .yes ∧
    paragraph_4420.scope .provider .effect .«累责不超五百元» s0 .noPaymentEver = .no ∧
    paragraph_4420.scope .provider .effect .«累责不超五百元» s0 .noRecentPayment = .yes ∧
    paragraph_4420.scope .provider .effect .«累责不超五百元» s1 .noPaymentEver = .yes ∧
    paragraph_4420.scope .provider .effect .«累责不超五百元» s1 .noRecentPayment = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AccioHub
