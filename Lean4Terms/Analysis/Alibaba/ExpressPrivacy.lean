import Lean4Terms.Corporations.Alibaba.AliExpress.US.Privacy.Effective20260730H470859ce.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AliExpress.US.Privacy.Effective20260730H470859ce

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem retention :
    let s0 := observe [.«注册会员», .«终止或删除账户», .«争议需要», .«持续正当业务需要»] []
    let s1 := observe [.«暂不能删除或匿名化»] [.«持续正当业务需要»]
    let s2 := observe [] [.«暂不能删除或匿名化», .«持续正当业务需要»]
    paragraph_23025.scope .provider .effect .«终止或删除账户后保留部分数据» s0 = .yes ∧
    paragraph_23025.scope .provider .duty .«删除或匿名化» s0 = .no ∧
    paragraph_23025.scope .provider .duty .«删除或匿名化» s1 = .no ∧
    paragraph_23025.scope .provider .duty .«安全保存隔离至可删除» s1 = .yes ∧
    paragraph_23025.scope .provider .duty .«删除或匿名化» s2 = .yes := by
  decide +kernel

theorem rights :
    let s0 := observe [.«美国居民», .«请求被拒», .«适用法例外», .«收到行权请求»] []
    paragraph_47251.scope .user .claim .«请求删除本人提供或被取得的数据» s0 = .no ∧
    paragraph_48202.scope .user .permission .«经隐私中心其他问题表单或电邮申诉» s0 = .yes ∧
    paragraph_57385.scope .provider .possibility .«有权部分或全部拒绝请求» s0 = .yes ∧
    paragraph_57197.scope .provider .permission .«要求足够身份资料含验证使用情况» s0 = .yes := by
  decide +kernel

theorem time :
    let s0 := observe [.«美国居民», .«请求已核实», .«通常情形»] [.«需要更多时间», .«适用法要求更短»]
    let s1 := observe [.«美国居民», .«需要更多时间», .«请求已核实»] [.«适用法要求更短»]
    let s2 := observe [.«美国居民», .«需要更多时间», .«请求已核实», .«适用法要求更短»] []
    paragraph_57887.scope .provider .duty .«收到起通常四十五日内答复» s0 = .yes ∧
    paragraph_57887.scope .provider .duty .«告知原因预计期限并至多再四十五日共九十日» s1 = .yes ∧
    paragraph_57887.scope .provider .duty .«告知原因预计期限并至多再四十五日共九十日» s2 = .no ∧
    paragraph_57887.scope .provider .duty .«遵循较短法定期限» s2 = .yes := by
  decide +kernel

theorem sale :
    let s0 := observe [.«加州居民», .«美国居民», .«广告跟踪披露构成出售或共享»] [.«适用法例外»]
    let s1 := observe [.«美国居民»] [.«加州居民», .«适用法例外»]
    paragraph_51149.scope .provider .effect .«不以金钱对价披露» s0 = .yes ∧
    paragraph_54193.scope .user .claim .«要求不向第三方出售共享» s0 = .yes ∧
    paragraph_52284.scope .user .permission .«随时经偏好退出相关Cookie» s0 = .yes ∧
    paragraph_56250.scope .provider .effect .«不响应浏览器禁止跟踪设置并遵循本政策» s0 = .yes ∧
    paragraph_52284.scope .user .permission .«随时经偏好退出相关Cookie» s1 = .no ∧
    paragraph_47358.scope .user .permission .«随时经Cookie或隐私中心广告偏好退出个性广告处理» s1 = .yes := by
  decide +kernel

theorem location :
    let s0 := observe [.«美国居民», .«位于美国», .«买方», .«注册买家»] []
    paragraph_44826.scope .parties .effect .«速卖通One为控制者» s0 = .yes ∧
    paragraph_44826.scope .provider .effect .«数据存于美国» s0 = .yes ∧
    paragraph_68701.scope .provider .effect .«存于美国及新加坡» s0 = .yes ∧
    paragraph_44826.scope .otherUser .effect .«卖方为购买及往来资料独立控制者» s0 (toward := some .user) = .yes := by
  decide +kernel

theorem review :
    let s0 := observe [.«仅自动处理决定», .«美国居民», .«已识别未成年人»] [.«欧洲经济区或英国地区», .«欧英居民», .«墨西哥用户»]
    paragraph_15314.scope .user .claim .«要求人工复核» s0 = .yes ∧
    paragraph_15314.scope .provider .effect .«不做行为画像和定向广告» s0 = .yes ∧
    paragraph_43812.scope .user .claim .«复核纯自动决定» s0 = .no ∧
    paragraph_68026.scope .provider .duty .«二十日内答复能否受理» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.ExpressPrivacy
