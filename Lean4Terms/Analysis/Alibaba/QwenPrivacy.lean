import Lean4Terms.Corporations.Alibaba.Qwen.US.Privacy.Effective20261217H6294bd3c.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.US.Privacy.Effective20261217H6294bd3c

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem twice :
    let s0 := observe [.«使用AI功能», .«发起AI请求», .«生成完成», .«模型接口推理», .«云基础设施托管», .«点击赞踩评价输出»] []
    let s1 := observe [.«生成完成», .«云基础设施托管»] [.«模型接口推理»]
    paragraph_13853.scope .external .effect .«作为受托人在新加坡按指示处理输入» s0 = .yes ∧
    paragraph_16398.scope .provider .effect .«用阿里云新加坡存处理用户输入账户等» s0 = .yes ∧
    paragraph_16644.scope .external .duty .«及时删除相关输入» s0 = .yes ∧
    paragraph_16644.scope .external .duty .«不单独存储» s0 = .yes ∧
    paragraph_3253.scope .provider .effect .«存相关对话作为反馈组成» s0 = .yes ∧
    paragraph_16644.scope .external .duty .«不单独存储» s1 = .no := by
  decide +kernel

theorem limits :
    let s0 := observe [.«已去标识», .«模型训练改进», .«调试必要», .«连接谷歌服务»] [.«无法合理关联个人»]
    paragraph_7706.scope .provider .possibility .«使用去标识内容与反馈训练改进» s0 = .no ∧
    paragraph_11062.scope .provider .effect .«列准确可靠有用服务与开发先进模型正当利益» s0 = .yes ∧
    paragraph_15052.scope .provider .ban .«原始输入直接训练» s0 = .yes ∧
    paragraph_15052.scope .provider .ban .«人工审查输入» s0 = .no ∧
    paragraph_29808.scope .parties .effect .«接口数据适用额外处理条款和限制» s0 = .yes := by
  decide +kernel

theorem leave :
    let s0 := observe
      [.«已删除账号», .«投诉诉讼监管事项», .«法律理由», .«权利请求», .«授权代表行权», .«已撤回同意»]
      [.«用户位于印尼», .«用户位于巴西», .«用户位于菲律宾», .«用户位于新加坡»]
    paragraph_22168.scope .provider .effect .«仍保留» s0 = .yes ∧
    paragraph_22820.scope .provider .duty .«安全删除或匿名化至不能关联» s0 = .no ∧
    paragraph_27057.scope .provider .duty .«仍核本人身份» s0 = .yes ∧
    paragraph_27057.scope .provider .duty .«法定期内回应» s0 = .yes ∧
    paragraph_27057.scope .user .permission .«据第十一节行权» s0 .contactAsPrinted = .yes ∧
    paragraph_27057.scope .user .permission .«据第十二节联系行权» s0 .complaintByAnalogy = .yes ∧
    paragraph_27821.scope .provider .possibility .«协议终止或用户违约» s0 = .yes ∧
    paragraph_35182.scope .provider .possibility .«为监管保留部分数据五年» s0 = .no ∧
    paragraph_32434.scope .provider .duty .«解释法律或事实依据» s0 = .no ∧
    paragraph_36401.scope .provider .duty .«处理前要求核身或账号资料» s0 = .no ∧
    paragraph_36778.scope .user .permission .«依法撤回同意» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenPrivacy
