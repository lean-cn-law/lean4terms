import Lean4Terms.Corporations.Alibaba.Quark.CN.PCPrivacy.Effective20250101He9e2d559.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkPCPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.PCPrivacy.Effective20250101He9e2d559

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem residue :
    let s0 := observe [.«主动注销完成», .«需要清理历史»] [.«无法自助注销»]
    paragraph_9755.scope .provider .effect .«电脑扫码登录与应用统一账号同步资产» s0 = .yes ∧
    paragraph_9862.scope .user .permission .«联系客服申请注销» s0 = .no ∧
    paragraph_9907.scope .provider .duty .«依法删除或匿名化» s0 = .yes ∧
    paragraph_10026.scope .provider .effect .«历史记录仅在电脑本地且注销不能清除» s0 = .yes ∧
    paragraph_10026.scope .user .duty .«隐私设置清除浏览数据» s0 = .yes ∧
    paragraph_8694.scope .user .permission .«清除浏览数据及Cookie并设置关闭时自动清除历史» s0 = .yes := by
  decide +kernel

theorem pointer :
    let s0 := observe [.«后台运行», .«已选文本», .«使用无痕模式»] [.«主动用划词工具», .«用户授权», .«已登录»]
    paragraph_1989.scope .provider .ban .«本地记录搜索浏览历史Cookie网站缓存和表单» s0 = .yes ∧
    paragraph_1989.scope .provider .effect .«服务器仍收集服务日志» s0 = .yes ∧
    paragraph_1989.scope .external .possibility .«目标网站或服务商仍看到活动记录» s0 = .yes ∧
    paragraph_1989.scope .provider .ban .«用于搜索浏览无关目的» s0 = .yes ∧
    paragraph_2303.scope .user .permission .«使用搜索翻译解读润色改写扩写工具» s0 = .yes ∧
    paragraph_2303.scope .provider .effect .«收集所选文本» s0 = .no ∧
    paragraph_2303.scope .provider .ban .«收集所选文本» s0 = .yes ∧
    paragraph_2489.scope .user .permission .«总结翻译文档文本» s0 = .no := by
  decide +kernel

theorem files :
    let s0 := observe [.«功能另有单独隐私政策», .«关闭自动备份», .«他人打开链接», .«使用群组», .«使用AI简历»] [.«手动备份»]
    paragraph_735.scope .provider .priority .«专门隐私政策优先» s0 = .yes ∧
    paragraph_2774.scope .provider .ban .«将简历资料用于无关用途» s0 = .yes ∧
    paragraph_3463.scope .provider .ban .«继续读取同步对应信息» s0 = .yes ∧
    paragraph_3697.scope .provider .effect .«展示文件信息头像昵称» s0 = .yes ∧
    paragraph_3697.scope .provider .effect .«保存群名简介成员昵称群设置并展示头像昵称» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkPCPrivacy
