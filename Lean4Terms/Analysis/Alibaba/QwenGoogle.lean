import Lean4Terms.Corporations.Alibaba.Qwen.US.GoogleConnector.Updated20261217H0b6f5261.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenGoogle
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.US.GoogleConnector.Updated20261217H0b6f5261

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem operation :
    let s0 := observe [.«发或转邮件», .«有用户指令», .«已获所需权限», .«动作可能实质影响账号数据或他人»] [.«需要确认», .«取得必要附加权限»]
    paragraph_4441.scope .provider .permission .«在所连服务执行操作» s0 = .yes ∧
    paragraph_4791.scope .provider .possibility .«涉实质影响» s0 = .yes ∧
    paragraph_4564.scope .provider .duty .«提供适当拟操作信息» s0 .confirmIfRequired = .yes ∧
    paragraph_4564.scope .provider .duty .«提供适当拟操作信息» s0 .bothIfRequired = .no ∧
    paragraph_4564.scope .provider .duty .«取得确认» s0 = .no ∧
    paragraph_5047.scope .provider .ban .«扩大授权范围» s0 = .yes := by
  decide +kernel

theorem content :
    let s0 := observe
      [.«来自该接口数据的衍生数据», .«经谷歌连接器取得数据», .«与隐私政策不一致», .«授权任务», .«进入已存任务输出»]
      [.«谷歌政策允许的有限情形», .«谷歌适用政策许可»]
    paragraph_261.scope .parties .priority .«连接须知仅在不一致范围优先» s0 = .yes ∧
    paragraph_3643.scope .provider .possibility .«模型推理理解生成与执行» s0 = .yes ∧
    paragraph_3884.scope .provider .ban .«用于创建训练微调评测改进通用模型» s0 = .yes ∧
    paragraph_5381.scope .provider .ban .«分享谷歌数据» s0 = .yes ∧
    paragraph_6323.scope .group .ban .«查阅谷歌数据内容» s0 = .yes ∧
    paragraph_7224.scope .provider .possibility .«依保留设置删除机制及谷歌要求保存» s0 = .yes := by
  decide +kernel

theorem stop :
    let s0 := observe [.«已断开谷歌服务»] [.«已删千问留存数据», .«收谷歌数据删除请求»]
    paragraph_8558.scope .provider .duty .«停止经该授权取新数据» s0 = .yes ∧
    paragraph_8887.scope .provider .possibility .«旧对话或输出仍在» s0 = .yes ∧
    paragraph_9180.scope .provider .effect .«不删除谷歌原始数据» s0 = .yes ∧
    paragraph_9180.scope .provider .duty .«依适用法谷歌政策与保留要求删除或另处理» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenGoogle
