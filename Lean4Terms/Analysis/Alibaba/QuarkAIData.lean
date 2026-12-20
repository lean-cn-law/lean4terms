import Lean4Terms.Corporations.Alibaba.Quark.CN.AIPrivacy.Observed20261220Hc056bb3a.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkAIData
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.AIPrivacy.Observed20261220Hc056bb3a

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem resume :
    let s0 := observe [.«新建或编辑简历», .«自选简历润色», .«委托技术商处理数据»] [.«主动下载后分享或发送第三方», .«用户同意»]
    paragraph_2353.scope .user .permission .«填头像姓名出生年月性别电话邮箱民族城市政治面貌婚姻状况» s0 = .yes ∧
    paragraph_2663.scope .provider .ban .«向任何个人用户展示简历信息» s0 = .yes ∧
    paragraph_2663.scope .provider .ban .«用于无关简历创建的其他用途» s0 = .yes ∧
    paragraph_2766.scope .user .permission .«输入履历意向等生成规范表述» s0 = .yes ∧
    paragraph_2871.scope .provider .duty .«监督处理确保安全和无未授权他用» s0 = .yes := by
  decide +kernel

theorem data :
    let s0 := observe [.«同意本规则», .«使用夸克智能», .«使用拍照答疑», .«使用AI写作文», .«使用CueMe»] [.«已删除历史», .«授权»]
    paragraph_195.scope .user .effect .«仅了解同意按场景实现功能处理而非启用即处理全部信息» s0 = .yes ∧
    paragraph_1230.scope .provider .effect .«处理上传资料题目文字图片生成解答并据反馈调整» s0 = .no ∧
    paragraph_1431.scope .provider .ban .«将历史主动输入用于其他目的» s0 = .yes ∧
    paragraph_1554.scope .provider .effect .«收集题目要求或待润色作文生成文章» s0 = .no ∧
    paragraph_2020.scope .user .permission .«查找管理问答历史» s0 = .yes ∧
    paragraph_3171.scope .provider .ban .«将排错信息用于其他目的» s0 = .yes := by
  decide +kernel

theorem refusal :
    let s0 := observe [.«使用扫描王智能编辑», .«拒绝授权», .«使用夸克AI»] [.«使用喵拍», .«授权»]
    paragraph_638.scope .user .duty .«注册登录并用手机完成核验» s0 = .yes ∧
    paragraph_1645.scope .user .effect .«无法使用相关功能» s0 = .no ∧
    paragraph_3008.scope .user .effect .«无法使用相关功能» s0 = .yes ∧
    paragraph_3008.scope .provider .effect .«收集处理文件照片按选择删除修改复制» s0 = .no ∧
    paragraph_3345.scope .provider .duty .«收集前详细说明目的方式范围» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkAIData
