import Lean4Terms.Corporations.Alibaba.Ali1688.CN.SoftwareLicense.Updated20260104H16b39d82.Agreement

namespace Lean4Terms.Analysis.Alibaba.Ali1688License
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Ali1688.CN.SoftwareLicense.Updated20260104H16b39d82

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem transmissionEnds :
    let s0 := observe [.«有具体授权», .«符合隐私政策», .«为服务所必需»] [.«停止第三方服务»]
    let s1 := observe [.«有具体授权», .«符合隐私政策», .«为服务所必需», .«停止第三方服务»] []
    paragraph_2175.scope .provider .duty .«最小限度提供相关信息» s0 = .yes ∧
    paragraph_2175.scope .provider .duty .«停止向第三方传递信息» s0 = .no ∧
    paragraph_2175.scope .provider .duty .«最小限度提供相关信息» s1 = .no ∧
    paragraph_2175.scope .provider .duty .«停止向第三方传递信息» s1 = .yes := by
  decide +kernel

theorem maintenanceException :
    let s0 := observe [.«履行障碍瑕疵延后或变更致损», .«设备系统紧急故障维护所致»] []
    let s1 := observe [.«履行障碍瑕疵延后或变更致损», .«设备系统紧急故障维护所致»] [.«已尽善意管理»]
    let s2 := observe [.«履行障碍瑕疵延后或变更致损», .«设备系统紧急故障维护所致», .«已尽善意管理»] []
    paragraph_3028.scope .provider .disclaimer .«直接间接损失» s0 = .unknown ∧
    paragraph_3028.scope .provider .disclaimer .«直接间接损失» s1 = .no ∧
    paragraph_3028.scope .provider .disclaimer .«直接间接损失» s2 = .yes := by
  decide +kernel

theorem feeBoundary :
    let s0 := observe [.«许可方原因», .«相关服务不可用»] []
    let s1 := observe [.«相关服务不可用»] [.«许可方原因»]
    paragraph_3069.scope .provider .effect .«最高赔偿不超过本协议相关实收许可或服务费总额» s0 = .yes ∧
    paragraph_3069.scope .provider .duty .«最高赔偿不超过本协议相关实收许可或服务费总额» s0 = .unknown ∧
    paragraph_3069.scope .provider .effect .«最高赔偿不超过本协议相关实收许可或服务费总额» s1 = .no := by
  decide +kernel

theorem purpose :
    let s0 := observe [.«商业运营目的», .«商业目的»] []
    let s1 := observe [.«商业运营目的», .«商业目的», .«另获许可»] []
    let s2 := observe [] [.«商业运营目的»]
    paragraph_706.scope .user .ban .«商业运营安装» s0 = .yes ∧
    paragraph_706.scope .user .ban .«商业运营使用» s0 = .yes ∧
    paragraph_706.scope .user .ban .«商业运营运行» s0 = .yes ∧
    paragraph_706.scope .user .ban .«商业运营使用» s1 = .yes ∧
    paragraph_706.scope .user .ban .«商业运营使用» s2 = .no := by
  decide +kernel

theorem deletionAndRestriction :
    let s0 := observe [.«使用软件发布信息», .«信息涉嫌侵权»] []
    paragraph_1534.scope .provider .duty .«直接删除信息» s0 = .yes ∧
    paragraph_1473.scope .provider .power .«依认定中止或终止使用许可» s0 = .unknown := by
  decide +kernel

theorem differentTriggers :
    let s0 := observe [.«违反本协议»] [.«严重违反本协议»]
    let s1 := observe [.«使用许可已终止»] []
    paragraph_4065.scope .provider .power .«要求关联公司中止终止部分或全部服务» s0 = .yes ∧
    paragraph_3726.scope .provider .effect .«终止使用许可» s0 = .no ∧
    paragraph_4268.scope .user .duty .«销毁软件全部副本» s0 = .unknown ∧
    paragraph_4268.scope .user .duty .«停止使用许可软件» s1 = .yes ∧
    paragraph_4268.scope .user .duty .«销毁软件全部副本» s1 = .yes := by
  decide +kernel

theorem suppliers :
    let s0 := observe [.«第三方确认违约», .«第三方停供»] [.«第三方要求处理»]
    let s1 := observe [.«第三方确认违约», .«第三方停供», .«第三方要求处理»] []
    paragraph_2311.scope .provider .possibility .«中止终止许可或其他限制» s0 = .no ∧
    paragraph_2311.scope .provider .possibility .«中止终止许可或其他限制» s1 = .yes ∧
    paragraph_3817.scope .provider .power .«终止使用许可» s1 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.Ali1688License
