import Lean4Terms.Corporations.Alibaba.DingTalk.US.PrivacyLinked.Effective20260120H838e6f4c.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingLinkedPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.US.PrivacyLinked.Effective20260120H838e6f4c

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem recordings :
    let s0 := observe [.«联席主持人», .«本地录制»] [.«会议发起人»]
    let s1 := observe [.«会议发起人», .«本地录制»] []
    paragraph_10634.scope .user .permission .«发起会议录制» s0 = .yes ∧
    paragraph_10634.scope .user .effect .«会议发起人拥有录制文件» s0 = .no ∧
    paragraph_10634.scope .user .effect .«会议发起人拥有录制文件» s1 = .yes := by
  decide +kernel

theorem departure :
    let s0 := observe [.«组织付费开启相关专属安全服务», .«与同组织成员在职期间单聊», .«已经离职», .«交叉域最终用户所生数据»] [.«最终用户授权同意»]
    paragraph_43653.scope .user .effect .«离职后在职同事单聊相关通信信息不可见» s0 = .yes ∧
    paragraph_45772.scope .provider .ban .«向组织或管理员共享上述数据» s0 (toward := some .organization) = .yes ∧
    paragraph_43653.scope .provider .duty .«依法删除或匿名化个人信息» s0 = .unknown := by
  decide +kernel

theorem scope :
    let s0 := observe [.«平台使用转移或披露», .«订立履行合同所必需», .«经指定渠道提出上述请求», .«撤回同意», .«技术上无法删除»] []
    let s1 := observe [.«撤回同意»] [.«技术上无法删除», .«法定保存期未满»]
    paragraph_38804.scope .external .noDuty .«取得授权同意» s0 (toward := some .user) = .yes ∧
    paragraph_38804.scope .provider .noDuty .«取得授权同意» s0 = .unknown ∧
    paragraph_54374.scope .provider .duty .«十五天内联系» s0 = .yes ∧
    paragraph_51025.scope .provider .duty .«主动删除个人信息» s0 = .no ∧
    paragraph_51597.scope .provider .ban .«存储及必要安全措施以外处理» s0 = .yes ∧
    paragraph_51025.scope .provider .duty .«主动删除个人信息» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingLinkedPrivacy
