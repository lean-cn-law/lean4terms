import Lean4Terms.Corporations.Alibaba.Taobao.CN.SoftwareLicense.Updated20251204H741fdeeb.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaobaoLicense
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.SoftwareLicense.Updated20251204H741fdeeb

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem installationAndUse :
    let s0 := observe [.«商业运营目的», .«商业目的»] [.«另获许可»]
    let s1 := observe [.«商业运营目的», .«商业目的», .«另获许可»] []
    let s2 := observe [.«个人消费合理自用»] [.«商业运营目的», .«商业目的»]
    paragraph_666.scope .user .ban .«商业运营安装» s0 = .yes ∧
    paragraph_666.scope .user .ban .«商业运营运行» s0 = .yes ∧
    paragraph_666.scope .user .ban .«超出非商业合理自用范围» s0 .permitOnlySpecificUse = .yes ∧
    paragraph_666.scope .user .ban .«商业运营使用» s1 = .no ∧
    paragraph_666.scope .user .ban .«超出非商业合理自用范围» s1 .permitOnlySpecificUse = .yes ∧
    paragraph_666.scope .user .permission .«个人消费合理自用软件» s1 = .no ∧
    paragraph_666.scope .user .permission .«个人消费合理自用软件» s2 = .yes ∧
    paragraph_666.scope .user .ban .«商业运营使用» s2 = .no ∧
    paragraph_666.scope .user .ban .«超出非商业合理自用范围» s2 .permitOnlySpecificUse = .no := by
  decide +kernel

theorem transmissionEnds :
    let s0 := observe [.«有具体授权», .«符合隐私政策», .«为服务所必需»] [.«停止第三方服务»]
    let s1 := observe [.«有具体授权», .«符合隐私政策», .«为服务所必需», .«停止第三方服务»] []
    paragraph_2090.scope .provider .duty .«最小限度提供相关信息» s0 = .yes ∧
    paragraph_2090.scope .provider .duty .«停止向第三方传递信息» s0 = .no ∧
    paragraph_2090.scope .provider .duty .«最小限度提供相关信息» s1 = .no ∧
    paragraph_2090.scope .provider .duty .«停止向第三方传递信息» s1 = .yes := by
  decide +kernel

theorem maintenanceException :
    let s0 := observe [.«履行障碍瑕疵延后或变更致损», .«设备系统紧急故障维护所致»] []
    let s1 := observe [.«履行障碍瑕疵延后或变更致损», .«设备系统紧急故障维护所致»] [.«已尽善意管理»]
    let s2 := observe [.«履行障碍瑕疵延后或变更致损», .«设备系统紧急故障维护所致», .«已尽善意管理»] []
    paragraph_2833.scope .provider .disclaimer .«直接间接损失» s0 = .unknown ∧
    paragraph_2833.scope .provider .disclaimer .«直接间接损失» s1 = .no ∧
    paragraph_2833.scope .provider .disclaimer .«直接间接损失» s2 = .yes := by
  decide +kernel

theorem affiliateDependency :
    let s0 := observe [.«违反关联方约定»] []
    let s1 := observe [.«违反关联方约定», .«关联方因此终止服务»] []
    let s2 := observe [.«向许可方或关联方承诺», .«相关公司确认违诺», .«保护交易秩序及消费者权益»] [.«已通知许可方按约处理»]
    paragraph_3590.scope .provider .power .«视违约中止终止或解除本协议» s0 = .unknown ∧
    paragraph_3590.scope .provider .power .«视违约中止终止或解除本协议» s1 = .yes ∧
    paragraph_3717.scope .provider .power .«中止或终止软件服务» s1 = .unknown ∧
    paragraph_3717.scope .provider .power .«中止或终止软件服务» s2 = .no := by
  decide +kernel

theorem feeBoundary :
    let s0 := observe [.«许可方原因», .«相关服务不可用»] []
    let s1 := observe [.«相关服务不可用»] [.«许可方原因»]
    paragraph_2874.scope .provider .effect .«最高赔偿不超过本协议相关实收许可或服务费总额» s0 = .yes ∧
    paragraph_2874.scope .provider .duty .«最高赔偿不超过本协议相关实收许可或服务费总额» s0 = .unknown ∧
    paragraph_2874.scope .provider .effect .«最高赔偿不超过本协议相关实收许可或服务费总额» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaobaoLicense
