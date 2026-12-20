import Lean4Terms.Corporations.Alibaba.UC.US.Terms.Effective20250911Hfe7b8f92.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCGlobal
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.US.Terms.Effective20250911Hfe7b8f92

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem trial :
    let s0 := observe [.«遵守协议», .«个人非商业目的», .«下载软件»] [.«明确同意费用和条款», .«用户事先选择加入»]
    paragraph_814.scope .user .effect .«属用户» s0 = .yes ∧
    paragraph_2209.scope .user .permission .«有限非独占不可转让不可再许可可撤销使用» s0 = .yes ∧
    paragraph_8800.scope .provider .power .«对继续使用云加速收费» s0 = .no ∧
    paragraph_9249.scope .provider .effect .«提供免费二十GB空间» s0 = .yes ∧
    paragraph_9249.scope .provider .ban .«提供付费会员服务» s0 = .yes ∧
    paragraph_14232.scope .user .permission .«截取浏览内容» s0 = .yes ∧
    paragraph_17511.scope .user .ban .«任何目的反向工程» s0 = .yes := by
  decide +kernel

theorem identity :
    let s0 := observe [.«头像», .«向平台提供材料», .«社交登录», .«停用或终止账号», .«认为账号安全受损»] [.«属于保密信息»]
    paragraph_2959.scope .provider .permission .«依设置和指示收集认证及其他可用资料» s0 = .yes ∧
    paragraph_4293.scope .provider .power .«立即无限期停用或终止账号» s0 = .yes ∧
    paragraph_4293.scope .provider .noDuty .«通知» s0 = .yes ∧
    paragraph_4590.scope .provider .effect .«不属保密信息» s0 = .yes ∧
    paragraph_4590.scope .provider .effect .«不视为保密个人敏感或专有资料» s0 = .yes := by
  decide +kernel

theorem notice :
    let s0 := observe [.«收到合格侵权通知», .«已给合格侵权通知», .«已给充分删除机会», .«合理期内未移除»] [.«平台应本人通知移除»]
    let s1 := observe [.«已给合格侵权通知», .«平台应本人通知移除»] [.«随后拒绝删除», .«合理期内未移除»]
    paragraph_16071.scope .provider .duty .«评估合格通知» s0 = .yes ∧
    paragraph_16071.scope .provider .power .«自行决定行动含移除» s0 = .yes ∧
    paragraph_16071.scope .user .ban .«就侵权材料向公司寻求法律救济» s0 = .no ∧
    paragraph_16071.scope .user .effect .«放弃就移除前出现的该材料诉权» s0 = .no ∧
    paragraph_16071.scope .user .ban .«就侵权材料向公司寻求法律救济» s1 = .yes ∧
    paragraph_16071.scope .user .effect .«放弃就移除前出现的该材料诉权» s1 = .yes := by
  decide +kernel

theorem cloud :
    let s0 := observe [.«已开启云加速», .«安全连接网页», .«使用AI角色聊天», .«收到聊天举报»] []
    paragraph_8517.scope .provider .effect .«经代理请求普通网页» s0 = .no ∧
    paragraph_8517.scope .provider .effect .«排除加速» s0 = .yes ∧
    paragraph_11474.scope .provider .effect .«不授予输出任何权利» s0 .noGrant = .yes ∧
    paragraph_11474.scope .provider .possibility .«不授予输出任何权利» s0 .uncertainGrant = .yes ∧
    paragraph_11474.scope .provider .effect .«不授予输出任何权利» s0 .uncertainGrant = .unknown ∧
    paragraph_11886.scope .provider .duty .«合理期处理» s0 = .yes ∧
    paragraph_11172.scope .user .ban .«虚假欺诈垃圾内容» s0 .common .induce = .yes := by
  decide +kernel

theorem fees :
    let s0 := observe [.«协议相关争议», .«三十日内协商未果»] [.«付过费用», .«付过相关软件费»]
    let s1 := observe [.«付过费用»] [.«付过相关软件费»]
    paragraph_24476.scope .provider .effect .«累计责任上限五百美元» s0 .anyPayment = .yes ∧
    paragraph_24476.scope .provider .effect .«累计责任上限五百美元» s0 .sameSoftware = .yes ∧
    paragraph_24476.scope .provider .effect .«累计责任上限为向公司就引发请求的软件所付金额» s0 = .no ∧
    paragraph_22857.scope .parties .duty .«依现行SIAC规则新加坡单人英文仲裁» s0 = .yes ∧
    paragraph_24476.scope .provider .effect .«累计责任上限五百美元» s1 .anyPayment = .no ∧
    paragraph_24476.scope .provider .effect .«累计责任上限五百美元» s1 .sameSoftware = .yes ∧
    paragraph_24476.scope .provider .effect .«累计责任上限为向公司就引发请求的软件所付金额» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCGlobal
