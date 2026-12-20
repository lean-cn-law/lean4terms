import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.VideoPrivacy.Updated20260805H410f6402.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudVideoCN
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.VideoPrivacy.Updated20260805H410f6402

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem permission :
    let s0 := observe
      [.«目标版本等于三十三», .«推流或实时音视频», .«接受政策并集成组件», .«维护软件及服务安全稳定所必需»]
      [.«目标版本高于三十三», .«目标版本低于三十三», .«来电权限已授权»]
    paragraph_2020.scope .provider .effect .«安卓列外部写入权限» s0 = .no ∧
    paragraph_2078.scope .provider .effect .«安卓列读媒体图片权限» s0 .atTargetThirtyThree = .yes ∧
    paragraph_2078.scope .provider .effect .«安卓列读媒体图片权限» s0 .aboveTargetThirtyThree = .no ∧
    paragraph_2691.scope .provider .effect .«不处理且不影响使用» s0 = .yes ∧
    paragraph_4072.scope .user .duty .«配置延迟初始化确保用户授权政策后才在具体场景调用» s0 = .yes ∧
    paragraph_4999.scope .provider .noDuty .«收用前取得授权同意» s0 = .yes := by
  decide +kernel

theorem copies :
    let s0 := observe [.«非直接客户最终用户», .«最终用户请求副本», .«已完成最终用户身份核验», .«需个人信息副本»] [.«收到应用提供者转来请求»]
    let s1 := observe [.«收到应用提供者转来请求», .«已核真合法», .«已响应删除请求», .«依法需保留»] []
    paragraph_7456.scope .otherUser .permission .«向视频服务方请求个人信息副本» s0 = .yes ∧
    paragraph_7456.scope .provider .duty .«返还最终用户个人信息副本» s0 (toward := some .otherUser) = .yes ∧
    paragraph_7750.scope .otherUser .advice .«向应用提供者发送个人信息请求» s0 (toward := some .external) = .yes ∧
    paragraph_7750.scope .provider .duty .«积极配合响应» s0 (toward := some .otherUser) = .no ∧
    paragraph_7750.scope .provider .duty .«积极配合响应» s1 (toward := some .otherUser) = .yes ∧
    paragraph_7048.scope .provider .duty .«删除个人信息» s1 = .no := by
  decide +kernel

theorem exceptions :
    let s0 := observe
      [.«合作方签订严格保密协议», .«直接用户明确同意»]
      [.«权利主体事先授权同意», .«依法或行政司法要求», .«适格知识产权投诉已提且被诉人要求», .«只有共享才能提供服务或处理纠纷», .«关联必要且目的受限», .«最终用户同意», .«合并收购破产清算涉及转让»]
    let s1 := observe [.«关联共享», .«共享最终用户敏感个人信息»] []
    paragraph_5094.scope .provider .ban .«向第三方共享最终用户信息» s0 .commitmentOnly (toward := some .otherUser) = .yes ∧
    paragraph_5094.scope .provider .ban .«向第三方共享最终用户信息» s0 .agreementSufficient (toward := some .otherUser) = .no ∧
    paragraph_5506.scope .provider .ban .«向第三方转让最终用户个人信息» s0 (toward := some .otherUser) = .yes ∧
    paragraph_5654.scope .provider .ban .«公开披露最终用户个人信息» s0 (toward := some .otherUser) = .no ∧
    paragraph_5382.scope .provider .duty .«再次征求最终用户授权同意» s1 (toward := some .otherUser) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudVideoCN
