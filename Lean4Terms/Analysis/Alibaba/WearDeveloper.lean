import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Developer.Effective20260715H4a6592ea.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearDeveloper
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.Developer.Effective20260715H4a6592ea

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem roles :
    let s0 := observe [.«首次登录», .«个人申请开通», .«使用平台服务»] [.«组织申请开通», .«终端用户明示同意»]
    let s1 := observe [.«终端用户明示同意», .«平台书面授权»] []
    paragraph_2159.scope .user .duty .«在线实名认证开通» s0 = .yes ∧
    paragraph_2462.scope .provider .effect .«自动创建开发者账号» s0 = .yes ∧
    paragraph_2273.scope .user .duty .«达到订约法定年龄境内年满十八» s0 = .yes ∧
    paragraph_2371.scope .organization .duty .«系合法成立独立法人或其他组织» s0 = .no ∧
    paragraph_7757.scope .user .ban .«向第三方传享售或提供平台数据» s0 = .yes ∧
    paragraph_7757.scope .user .ban .«向第三方传享售或提供平台数据» s1 = .no := by
  decide +kernel

theorem termination :
    let s0 := observe [.«已移除且不再提供», .«仅为可能的产品争议纠纷诉讼», .«协议终止», .«应诉必要保留»] [.«法规要求保留», .«开发者使用服务期间»]
    let s1 := observe [.«法规要求保留»] []
    paragraph_5352.scope .group .permission .«所选国家地区向终端用户提供产品» s0 (toward := some .user) = .no ∧
    paragraph_5352.scope .group .effect .«分发提供权立即终止» s0 (toward := some .user) = .yes ∧
    paragraph_5414.scope .group .permission .«用测分析存展复制包装产品及信息» s0 (toward := some .user) = .no ∧
    paragraph_5519.scope .group .permission .«全球留一个或多个电子副本» s0 (toward := some .user) = .yes ∧
    paragraph_6594.scope .parties .duty .«立即返还全部保密信息及副本» s0 = .no ∧
    paragraph_12019.scope .user .duty .«三十日内删除或销毁取得的SDK文档和数据» s0 = .yes ∧
    paragraph_12019.scope .user .duty .«三十日内删除或销毁取得的SDK文档和数据» s1 = .no := by
  decide +kernel

theorem funds :
    let s0 := observe [.«伙伴或人员违反廉洁附则», .«有尚未支付款», .«开发者违约», .«遇员工索贿», .«未申报»] [.«有附则赔偿», .«满足要求»]
    let s1 := observe [.«有附则赔偿», .«有尚未支付款»] []
    paragraph_15102.scope .user .duty .«拒绝并立即向内部主管部门投诉» s0 = .yes ∧
    paragraph_15102.scope .user .liability .«视作贿赂并担责» s0 = .no ∧
    paragraph_11378.scope .provider .power .«扣减冻结或不付相关分成费用» s0 = .yes ∧
    paragraph_15648.scope .provider .power .«结合严重程度配合态度按级处置并主张赔偿» s0 = .yes ∧
    paragraph_15729.scope .provider .power .«从未付费用分成代收等优先直扣赔偿» s0 = .no ∧
    paragraph_15729.scope .provider .power .«从未付费用分成代收等优先直扣赔偿» s1 = .yes := by
  decide +kernel

theorem bands :
    let s0 := observe [.«等于三万元»] [.«不足三万元», .«三万与二十万之间», .«等于二十万元»]
    let s1 := observe [.«等于二十万元»] [.«等于三万元», .«三万与二十万之间», .«二十万与百万之间», .«等于一百万元»]
    let s2 := observe [.«等于一百万元»] [.«等于二十万元», .«二十万与百万之间», .«超过一百万元»]
    paragraph_15591.scope .provider .effect .«低档» s0 .closedBands = .yes ∧
    paragraph_15605.scope .provider .effect .«较大档» s0 .closedBands = .yes ∧
    paragraph_15591.scope .provider .effect .«低档» s0 .upperBand = .no ∧
    paragraph_15605.scope .provider .effect .«较大档» s0 .upperBand = .yes ∧
    paragraph_15591.scope .provider .effect .«低档» s0 .lowerBand = .yes ∧
    paragraph_15605.scope .provider .effect .«较大档» s0 .lowerBand = .no ∧
    paragraph_15605.scope .provider .effect .«较大档» s1 .closedBands = .yes ∧
    paragraph_15623.scope .provider .effect .«巨大档» s1 .closedBands = .yes ∧
    paragraph_15605.scope .provider .effect .«较大档» s1 .upperBand = .no ∧
    paragraph_15623.scope .provider .effect .«巨大档» s1 .lowerBand = .no ∧
    paragraph_15623.scope .provider .effect .«巨大档» s2 .closedBands = .yes ∧
    paragraph_15639.scope .provider .effect .«特别巨大档» s2 .closedBands = .yes ∧
    paragraph_15623.scope .provider .effect .«巨大档» s2 .upperBand = .no ∧
    paragraph_15639.scope .provider .effect .«特别巨大档» s2 .lowerBand = .no := by
  decide +kernel

theorem offboarding :
    let s0 := observe
      [.«连续十二个月未使用平台», .«拟下架或暂停产品», .«紧急情况», .«可能发生终端用户数据泄露»]
      [.«已收到下架或暂停通知», .«协议终止»]
    let s1 := observe [.«拟下架或暂停产品», .«已收到下架或暂停通知», .«协议终止»] [.«紧急情况»]
    paragraph_7956.scope .user .duty .«二十四小时内通知受影响用户» s0 (toward := some .otherUser) = .yes ∧
    paragraph_9935.scope .provider .duty .«下架或暂停前站内信等通知开发者» s0 = .no ∧
    paragraph_9935.scope .user .permission .«申诉» s0 = .no ∧
    paragraph_11874.scope .provider .power .«单方终止协议» s0 = .yes ∧
    paragraph_11996.scope .provider .power .«下架开发者全部产品» s0 = .no ∧
    paragraph_9935.scope .provider .duty .«下架或暂停前站内信等通知开发者» s1 = .yes ∧
    paragraph_9935.scope .user .permission .«申诉» s1 = .yes ∧
    paragraph_11996.scope .provider .power .«下架开发者全部产品» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.WearDeveloper
