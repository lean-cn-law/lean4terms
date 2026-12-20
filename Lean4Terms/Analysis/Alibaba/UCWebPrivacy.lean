import Lean4Terms.Corporations.Alibaba.UC.US.Privacy.Updated20261029H389ed5a6.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCWebPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.US.Privacy.Updated20261029H389ed5a6

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem notes :
    let s0 := observe [.«自选使用AI笔记», .«受托处理AI笔记», .«受托语音识别», .«服务商获资料»] []
    paragraph_1434.scope .provider .effect .«收集录制上传音频和生成文本用于转写摘要等» s0 = .yes ∧
    paragraph_9362.scope .provider .possibility .«与受托服务商共享姓名联系等资料» s0 = .yes ∧
    paragraph_9584.scope .external .ban .«为向平台提供服务以外目的分享使用» s0 = .yes ∧
    paragraph_10058.scope .provider .effect .«委托新加坡阿里云在新加坡处理录音内容» s0 = .yes ∧
    paragraph_10058.scope .provider .ban .«使用笔记信息训练AI模型» s0 = .yes ∧
    paragraph_13109.scope .external .ban .«使用笔记信息训练AI模型» s0 = .yes := by
  decide +kernel

theorem website :
    let s0 := observe [.«访问位置类网站», .«网站直发权限请求», .«使用无痕模式»] [.«已授权定位»]
    paragraph_3023.scope .provider .possibility .«收集位置信息» s0 = .no ∧
    paragraph_5334.scope .provider .effect .«不接收网站直接请求的信息» s0 = .yes ∧
    paragraph_3170.scope .provider .effect .«设备不记搜索史和访问网站» s0 = .yes ∧
    paragraph_3170.scope .external .possibility .«运营商仍可见IP及浏览史» s0 = .yes := by
  decide +kernel

theorem oldAccount :
    let s0 := observe [.«长期未使用服务», .«已终止使用»] [.«技术上无法判断是否停用», .«移动应用技术上无法判断是否卸载»]
    let s1 := observe [.«长期未使用服务», .«技术上无法判断是否停用», .«不满意回复»] []
    paragraph_13444.scope .provider .possibility .«依法仍需存储信息» s0 = .yes ∧
    paragraph_13768.scope .provider .power .«移除账号与提交资料» s0 = .no ∧
    paragraph_13768.scope .provider .power .«移除账号与提交资料» s1 = .yes ∧
    paragraph_15739.scope .user .permission .«向有关隐私监管机关投诉» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCWebPrivacy
