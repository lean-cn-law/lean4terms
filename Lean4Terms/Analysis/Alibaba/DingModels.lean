import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Models.Observed20261220H4a2a0a49.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingModels
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.Models.Observed20261220H4a2a0a49

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem trial :
    let s0 := observe [.«自己输入生成», .«法律允许范围», .«试用模型服务»] [.«钉钉另行书面同意»]
    let s1 := observe [.«自己输入生成», .«法律允许范围», .«钉钉另行书面同意»] [.«试用模型服务»]
    paragraph_4243.scope .user .effect .«享有生成内容所有权和相关权益» s0 = .yes ∧
    paragraph_7078.scope .user .permission .«测试模型训练效果» s0 = .yes ∧
    paragraph_7078.scope .user .ban .«测试训练效果以外使用输出» s0 = .yes ∧
    paragraph_1407.scope .user .ban .«用服务及成果开发与平台及平台内模型竞争的产品服务» s0 = .yes ∧
    paragraph_4243.scope .user .effect .«享有生成内容所有权和相关权益» s1 = .yes ∧
    paragraph_7078.scope .user .ban .«测试训练效果以外使用输出» s1 = .no ∧
    paragraph_1407.scope .user .ban .«用服务及成果开发与平台及平台内模型竞争的产品服务» s1 = .no := by
  decide +kernel

theorem review :
    let s0 := observe [.«收到他人举报或投诉», .«收到下列反映»] [.«确认违反本协议»]
    let s1 := observe [.«收到他人举报或投诉», .«确认违反本协议», .«确定侵权陈述属实»] []
    paragraph_7710.scope .provider .duty .«及时受理处理并反馈结果» s0 (toward := some .anyone) = .yes ∧
    paragraph_8035.scope .provider .power .«随时无通知删除» s0 = .no ∧
    paragraph_4775.scope .provider .duty .«删除或禁用相关内容» s0 = .unknown ∧
    paragraph_8035.scope .provider .power .«随时无通知删除» s1 = .yes ∧
    paragraph_4775.scope .provider .duty .«删除或禁用相关内容» s1 = .yes := by
  decide +kernel

theorem storage :
    let s0 := observe [.«训练数据经前述处理», .«排查故障», .«数据或模型在授权范围»] [.«已单独授权»]
    let s1 := observe [.«涉及免费功能», .«功能取消», .«配置维护升级需短时间中断»] []
    paragraph_3756.scope .provider .duty .«存至用户指定服务器» s0 = .yes ∧
    paragraph_3756.scope .provider .ban .«留存相关训练数据» s0 = .yes ∧
    paragraph_3857.scope .provider .permission .«查看下载编辑授权模型或数据» s0 = .no ∧
    paragraph_6769.scope .provider .noDuty .«通知变更中断或终止» s1 = .yes ∧
    paragraph_6769.scope .user .possibility .«存储信息无法恢复» s1 = .yes ∧
    paragraph_6890.scope .provider .effort .«事先通告» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingModels
