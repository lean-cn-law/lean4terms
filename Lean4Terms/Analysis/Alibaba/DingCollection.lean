import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Collection.Updated20260120H6466a970.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingCollection
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.CN.Collection.Updated20260120H6466a970

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem communications :
    let s0 := observe [.«即时通信», .«音视频通信», .«语言版本不一致»] [.«管理日程»]
    paragraph_141.scope .provider .priority .«简体中文版本优先» s0 = .yes ∧
    paragraph_355.scope .provider .possibility .«收聊天信息语音通话状态及位置» s0 = .yes ∧
    paragraph_355.scope .parties .effect .«所列语音通话状态不含通话内容» s0 = .yes ∧
    paragraph_410.scope .provider .possibility .«收无线网络名强度与传感信息» s0 = .yes ∧
    paragraph_538.scope .provider .possibility .«收日历日程会议时间参与人位置» s0 = .no := by
  decide +kernel

theorem support :
    let s0 := observe [.«客服沟通», .«浏览网页或信息», .«广告展示»] []
    paragraph_618.scope .provider .possibility .«收陀螺仪信息» s0 = .yes ∧
    paragraph_768.scope .provider .possibility .«收应用设备网络关注推荐评论分享点赞等日志基本信息及组织行业角色» s0 = .yes ∧
    paragraph_900.scope .provider .possibility .«收账号工单内容联系方式沟通记录» s0 = .yes ∧
    paragraph_927.scope .provider .permission .«将数据用于模型训练» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingCollection
