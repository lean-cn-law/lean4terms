import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNotePrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem activation :
    let s0 := observe [.«手机登录并完成验证», .«仅获未激活账号»] [.«此前已注册钉钉»]
    paragraph_1207.scope .provider .effect .«注册未激活钉钉账号» s0 = .yes ∧
    paragraph_1207.scope .parties .effect .«不自动成为钉钉应用用户且不获服务外账号权益» s0 = .yes ∧
    paragraph_7732.scope .provider .duty .«停止服务并依法删除或匿名化个人信息» s0 = .unknown := by
  decide +kernel

theorem synced :
    let s0 := observe [.«经配套硬件录入», .«QwenNote品牌硬件录入», .«主动开启声纹», .«转写完成»] [.«主动选择无痕模式»]
    paragraph_2583.scope .provider .effect .«仅同步转写纪要及发言人标注» s0 = .yes ∧
    paragraph_2583.scope .provider .ban .«双端同步原始录音» s0 = .yes ∧
    paragraph_2119.scope .provider .effect .«不随原始录音删除声纹» s0 = .yes ∧
    paragraph_1758.scope .provider .duty .«物理删除原始录音» s0 = .yes := by
  decide +kernel

theorem purposes :
    let s0 := observe [.«按用户要求处理录音», .«使用原始录音», .«接受钉钉委托处理», .«用户单独同意训练», .«使用生成式智能服务»] []
    paragraph_1758.scope .provider .effect .«按要求用原始录音转写分享纪要问答» s0 .rawUseBroad = .yes ∧
    paragraph_1758.scope .provider .effect .«按要求用原始录音转写分享纪要问答» s0 .derivedOnly = .unknown ∧
    paragraph_1758.scope .provider .duty .«原始录音仅供转写及生成纪要» s0 = .yes ∧
    paragraph_2418.scope .provider .ban .«使用内容数据进行模型训练» s0 = .no ∧
    paragraph_6072.scope .external .ban .«使用输入内容训练优化模型» s0 = .yes ∧
    paragraph_6072.scope .provider .effect .«传录音转写纪要指令至通义云启杭州用通义千问处理» s0 = .yes := by
  decide +kernel

theorem withdraw :
    let s0 := observe [.«撤回同意», .«技术删除困难», .«撤回授权», .«关闭系统权限»] []
    let s1 := observe [.«撤回同意», .«主动注销账号»] [.«技术删除困难», .«法定保存期未满»]
    paragraph_7336.scope .provider .duty .«主动删除个人信息» s0 = .no ∧
    paragraph_7471.scope .provider .ban .«存储及必要安全措施以外处理» s0 = .yes ∧
    paragraph_7572.scope .provider .ban .«继续处理对应个人信息» s0 = .yes ∧
    paragraph_4056.scope .provider .ban .«基于该权限继续收用» s0 = .yes ∧
    paragraph_7336.scope .provider .duty .«主动删除个人信息» s1 = .yes ∧
    paragraph_7732.scope .provider .duty .«停止服务并依法删除或匿名化个人信息» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenNotePrivacy
