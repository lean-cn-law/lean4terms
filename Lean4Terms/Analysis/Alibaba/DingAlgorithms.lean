import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Algorithms.Observed20261220Hcf2a8782.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingAlgorithms
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.Algorithms.Observed20261220Hcf2a8782

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem sampling :
    let s0 := observe [.«经客服咨询», .«已去标识化», .«无法识别用户身份», .«使用智能客服»] [.«单独授权模型训练»]
    let s1 := observe [.«经客服咨询», .«已去标识化»] [.«无法识别用户身份»]
    paragraph_2306.scope .provider .effect .«按问题抽样用于智能客服模型训练» s0 = .yes ∧
    paragraph_2306.scope .provider .permission .«将数据用于模型训练» s0 = .unknown ∧
    paragraph_2306.scope .provider .duty .«显著提示» s0 = .yes ∧
    paragraph_2306.scope .provider .effect .«按问题抽样用于智能客服模型训练» s1 = .no := by
  decide +kernel

theorem review :
    let s0 := observe [.«低置信度», .«语音转出文字违反法规»] [.«高置信度», .«图片文字违反法规»]
    let s1 := observe [.«高置信度»] [.«低置信度»]
    paragraph_1932.scope .provider .effect .«引入人工审核» s0 = .yes ∧
    paragraph_1932.scope .provider .effect .«算法直接完成审核» s0 = .no ∧
    paragraph_996.scope .provider .duty .«依法及时拦截等处置» s0 .imageLiteral = .no ∧
    paragraph_996.scope .provider .duty .«依法及时拦截等处置» s0 .convertedSpeech = .yes ∧
    paragraph_1932.scope .provider .effect .«引入人工审核» s1 = .no ∧
    paragraph_1932.scope .provider .effect .«算法直接完成审核» s1 = .yes := by
  decide +kernel

theorem functions :
    let s0 := observe [.«已生成代码», .«展示文档生成结果», .«长按图片选择识别»] []
    paragraph_2948.scope .provider .possibility .«用生成代码链接软件执行请假待办日程等任务» s0 = .yes ∧
    paragraph_3332.scope .provider .duty .«在生成内容下方标明AI生成» s0 = .yes ∧
    paragraph_612.scope .provider .effect .«云端识别提取图片文字并在框底标服务来自达摩院» s0 = .yes ∧
    paragraph_1448.scope .user .permission .«隐私设置关闭个性化内容推荐» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingAlgorithms
