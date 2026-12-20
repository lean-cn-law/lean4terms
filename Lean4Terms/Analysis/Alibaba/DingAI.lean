import Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingAI
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.AI.Effective20251229Hf9cc37da

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem billing :
    let s0 := observe
      [.«开始收费», .«不同意变更或付费», .«服务终止»]
      [.«重大瑕疵致完全无法用», .«其他平台重大违约», .«本协议另约», .«法律要求退款»]
    let s1 := observe [.«重大瑕疵致完全无法用»] []
    paragraph_1901.scope .provider .duty .«提前在服务页通知公告» s0 = .yes ∧
    paragraph_1901.scope .user .permission .«停用» s0 = .yes ∧
    paragraph_2023.scope .user .ban .«要求退款» s0 = .yes ∧
    paragraph_1667.scope .provider .duty .«法定及另签约定期内保存相关数据» s0 = .yes ∧
    paragraph_2023.scope .user .ban .«要求退款» s1 = .no := by
  decide +kernel

theorem labels :
    let s0 := observe [.«生成内容», .«生成图片等内容», .«另行申请移除显式标识», .«可能致公众混淆误认»] [.«申请并取得无显式内容»]
    let s1 := observe [.«申请并取得无显式内容», .«行业要求标识»] []
    paragraph_3685.scope .provider .duty .«默认添加显式标识» s0 = .no ∧
    paragraph_3685.scope .provider .duty .«元数据加隐式标识» s0 = .yes ∧
    paragraph_3944.scope .user .ban .«技术删除篡改隐匿深度合成标识» s0 = .yes ∧
    paragraph_3944.scope .user .duty .«合理位置显著提示合成» s0 = .yes ∧
    paragraph_4181.scope .user .duty .«自行标识确保最终用户知情» s0 = .no ∧
    paragraph_4181.scope .user .duty .«自行标识确保最终用户知情» s1 = .yes := by
  decide +kernel

theorem report :
    let s0 := observe [.«收到举报», .«经炼丹炉委托定制AI»] [.«核实认定违规或违反本规则», .«使用规范所列违法信息», .«使用规范所列不良信息»]
    let s1 := observe
      [.«收到举报»]
      [.«核实认定违规或违反本规则», .«使用规范所列违法信息», .«使用规范所列不良信息», .«市场第三方AI», .«经炼丹炉自建AI», .«经炼丹炉委托定制AI»]
    let s2 := observe [.«收到举报», .«核实认定违规或违反本规则»] []
    paragraph_416.scope .parties .effect .«本规则不适用» s0 = .yes ∧
    paragraph_416.scope .parties .effect .«本规则不适用» s1 = .no ∧
    paragraph_4803.scope .provider .power .«处置账号» s1 = .no ∧
    paragraph_4803.scope .provider .power .«屏蔽断开删除内容» s1 = .no ∧
    paragraph_5161.scope .provider .noDuty .«处理违法违规内容» s1 = .yes ∧
    paragraph_4803.scope .provider .power .«处置账号» s2 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingAI
