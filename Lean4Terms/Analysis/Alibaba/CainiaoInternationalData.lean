import Lean4Terms.Corporations.Alibaba.Cainiao.US.Privacy.Effective20230403H6a2f7b0d.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoInternationalData
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Cainiao.US.Privacy.Effective20230403H6a2f7b0d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem territory :
    let s0 := observe
      [.«使用门户或服务», .«国际淘宝天猫等客户平台消费者», .«直接与杭州菜鸟签物流合同»]
      [.«从大陆使用», .«从另列地区使用», .«居住大陆», .«居住所列其他地区», .«加州居民», .«欧洲经济区或英国居民», .«从欧洲经济区或英国使用»]
    let s1 := observe [.«从大陆使用», .«使用门户或服务», .«加州居民»] [.«数据依据CCPA处理»]
    paragraph_1747.scope .parties .effect .«使用地落入国际政策范围» s0 = .yes ∧
    paragraph_2265.scope .parties .effect .«国际政策适用» s0 = .yes ∧
    paragraph_2501.scope .parties .effect .«居住地落入国际政策范围» s0 = .yes ∧
    paragraph_2501.scope .parties .effect .«相应地域附录并入适用» s0 = .no ∧
    paragraph_21168.scope .provider .duty .«依适用法律响应全部权利请求» s0 = .no ∧
    paragraph_21882.scope .parties .effect .«加州补充披露适用» s0 = .no ∧
    paragraph_24865.scope .user .permission .«每自然年一次请求为营销披露特定数据的第三方名单» s0 = .no ∧
    paragraph_1747.scope .parties .effect .«使用地落入国际政策范围» s1 = .no ∧
    paragraph_2501.scope .parties .effect .«相应地域附录并入适用» s1 = .yes ∧
    paragraph_21882.scope .parties .effect .«加州补充披露适用» s1 = .no := by
  decide +kernel

theorem consent :
    let s0 := observe [.«提供他人个人数据», .«已告知相关信息», .«确有必要», .«为清关»] [.«有效合法基础»]
    let s1 := observe [.«已告知相关信息», .«确有必要», .«有效合法基础», .«与已披露目的相容», .«实际进行其他目的使用»] [.«数据保护法允许»]
    paragraph_4531.scope .provider .possibility .«直接收集最终用户必要身份信息» s0 = .yes ∧
    paragraph_5427.scope .provider .ban .«处理族裔政见信仰工会基因生物识别等敏感信息» s0 = .yes ∧
    paragraph_5868.scope .user .duty .«事先取得同意或完成其他合法基础所需手续» s0 = .yes ∧
    paragraph_5427.scope .provider .ban .«处理族裔政见信仰工会基因生物识别等敏感信息» s1 = .no ∧
    paragraph_7375.scope .provider .possibility .«其他目的使用» s1 = .no ∧
    paragraph_7375.scope .provider .duty .«另行告知» s1 = .yes := by
  decide +kernel

theorem isolation :
    let s0 := observe [.«已无处理必要», .«删除匿名均暂不可行», .«收到权利请求», .«存在法定不能答复理由»] [.«从欧洲经济区或英国使用»]
    let s1 := observe [.«法定保存期满», .«收到权利请求»] [.«删除匿名均暂不可行», .«存在法定不能答复理由»]
    paragraph_10782.scope .provider .duty .«删除或匿名化» s0 = .no ∧
    paragraph_10782.scope .provider .duty .«安全存储隔离进一步处理直至能删除» s0 = .yes ∧
    paragraph_12107.scope .provider .possibility .«无法响应» s0 = .yes ∧
    paragraph_12107.scope .provider .possibility .«要求额外信息核验身份» s0 = .yes ∧
    paragraph_18293.scope .provider .duty .«安全存储隔离进一步处理直至能删除» s0 = .no ∧
    paragraph_10782.scope .provider .duty .«删除或匿名化» s1 = .yes ∧
    paragraph_12107.scope .provider .duty .«依法答复» s1 = .yes := by
  decide +kernel

theorem california :
    let s0 := observe
      [.«加州居民», .«数据依据CCPA处理», .«选择退出追踪», .«申请营销第三方名单»]
      [.«本自然年已请求», .«从欧洲经济区或英国使用», .«差异与信息相关», .«法律另行允许»]
    let s1 := observe [.«加州居民», .«数据依据CCPA处理», .«本自然年已请求», .«差异与信息相关», .«满足相应删除条件»] []
    paragraph_21882.scope .parties .effect .«加州补充披露适用» s0 = .yes ∧
    paragraph_23207.scope .user .claim .«请求披露收用情况及访问» s0 = .yes ∧
    paragraph_23207.scope .user .claim .«请求删除» s0 = .unknown ∧
    paragraph_23207.scope .provider .ban .«区别定价或区别服务质量» s0 = .yes ∧
    paragraph_23616.scope .user .effect .«退出不保证无广告或无第三方兴趣广告» s0 = .yes ∧
    paragraph_24865.scope .user .permission .«每自然年一次请求为营销披露特定数据的第三方名单» s0 = .yes ∧
    paragraph_24865.scope .user .advice .«预留至多三十日等待回复» s0 = .yes ∧
    paragraph_21168.scope .provider .duty .«依适用法律响应全部权利请求» s0 = .no ∧
    paragraph_24865.scope .user .permission .«每自然年一次请求为营销披露特定数据的第三方名单» s1 = .no ∧
    paragraph_23207.scope .user .claim .«请求删除» s1 = .yes ∧
    paragraph_23207.scope .provider .ban .«区别定价或区别服务质量» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CainiaoInternationalData
