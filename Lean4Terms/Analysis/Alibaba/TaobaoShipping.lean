import Lean4Terms.Corporations.Alibaba.Taobao.US.OverseasShopping.Effective20250902H6706bb0e.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaobaoShipping
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.US.OverseasShopping.Effective20250902H6706bb0e

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem browsing :
    let s0 := observe [.«境外浏览»] [.«境外购买», .«收货地在境外»]
    let s1 := observe [.«收货地在境外»] [.«境外浏览», .«境外购买»]
    paragraph_191.scope .parties .effect .«落入购物特别约定» s0 .browseOrBuy = .yes ∧
    paragraph_191.scope .parties .effect .«落入购物特别约定» s0 .browseAndBuy = .no ∧
    paragraph_348.scope .parties .effect .«落入购物特别约定» s0 = .no ∧
    paragraph_191.scope .parties .effect .«落入购物特别约定» s1 .browseAndBuy = .yes ∧
    paragraph_348.scope .parties .effect .«落入购物特别约定» s1 = .yes := by
  decide +kernel

theorem assentAndTerm :
    let s0 := observe [.«订单确认页面», .«点击去支付»] [.«提交订单»]
    let s1 := observe [.«提交订单», .«购物协议期限届满»] [.«与淘宝网协议到期终止»]
    paragraph_970.scope .user .effect .«同意购物协议» s0 = .yes ∧
    paragraph_1054.scope .user .effect .«同意购物协议» s0 = .yes ∧
    paragraph_11917.scope .parties .effect .«购物协议生效并有效三年» s0 = .no ∧
    paragraph_11657.scope .parties .effect .«购物协议生效并有效三年» s1 = .yes ∧
    paragraph_11917.scope .parties .effect .«自动续约三年» s1 = .yes ∧
    paragraph_11917.scope .user .effect .«数据处理安全义务延续» s1 = .yes := by
  decide +kernel

theorem riskHandover :
    let s0 := observe [.«独立委托跨境物流运往境外», .«委托跨境物流运往境外»] [.«商家在大陆交给本人或指定第三方», .«另有约定»]
    let s1 := observe [.«商家在大陆交给本人或指定第三方», .«自行运往境外»] [.«另有约定»]
    let s2 := observe [.«商家在大陆交给本人或指定第三方», .«自行运往境外», .«另有约定»] []
    paragraph_3493.scope .parties .effect .«中国大陆交付» s0 = .yes ∧
    paragraph_3314.scope .user .effect .«承受灭失损坏风险» s0 = .no ∧
    paragraph_3493.scope .user .effect .«承受灭失损坏风险» s0 = .no ∧
    paragraph_3493.scope .user .effect .«承受灭失损坏风险» s1 = .yes ∧
    paragraph_3493.scope .user .effect .«承受灭失损坏风险» s2 = .no := by
  decide +kernel

theorem forwarding :
    let s0 := observe [.«适用法律要求»] [.«必要回寄承运商», .«确保保护水平相当»]
    let s1 := observe [.«必要回寄承运商», .«境外买家», .«为跨境回寄»] []
    let s2 := observe [.«淘宝单独授权», .«确保保护水平相当»] [.«必要回寄承运商»]
    paragraph_10742.scope .user .ban .«向境外第三人提供卖家收件信息» s0 .safeguardBoth = .yes ∧
    paragraph_10742.scope .user .ban .«向境外第三人提供卖家收件信息» s0 .safeguardConsentOnly = .no ∧
    paragraph_10841.scope .user .ban .«向境外第三人提供卖家收件信息» s0 = .yes ∧
    paragraph_10841.scope .user .ban .«向境外第三人提供卖家收件信息» s1 = .no ∧
    paragraph_7422.scope .user .permission .«向物流承运商提供收件信息» s1 = .yes ∧
    paragraph_10841.scope .user .ban .«向境外第三人提供卖家收件信息» s2 = .no ∧
    paragraph_10841.scope .user .permission .«向境外第三人提供卖家收件信息» s2 = .unknown := by
  decide +kernel

theorem retention :
    let s0 := observe [.«持有回寄信息», .«完成回寄»] [.«购物协议终止»]
    let s1 := observe [.«持有回寄信息», .«购物协议期限届满»] [.«完成回寄», .«购物协议终止»]
    let s2 := observe [.«持有回寄信息», .«购物协议终止»] [.«完成回寄»]
    paragraph_9341.scope .user .duty .«七个自然日内删除含所有备份» s0 = .yes ∧
    paragraph_9618.scope .user .duty .«七个自然日内删除含所有备份» s0 = .yes ∧
    paragraph_9618.scope .user .duty .«仅在回寄所需最短期间持有» s1 = .yes ∧
    paragraph_9618.scope .user .duty .«七个自然日内删除含所有备份» s1 = .no ∧
    paragraph_11917.scope .user .effect .«数据处理安全义务延续» s1 = .yes ∧
    paragraph_9618.scope .user .duty .«七个自然日内删除含所有备份» s2 = .yes := by
  decide +kernel


/-- Dates count elapsed calendar days from each event in a synthetic log.
    Distinct trigger dates are kept. Whether a day counts as day one and
    when necessity actually ends must be determined separately. -/
def eraseBy (s : Evidence) (returned terminated necessity : Nat) : Option Nat :=
  let duty := paragraph_9618.scope .user .duty .«七个自然日内删除含所有备份» s
  if duty == .yes then
    let fromReturn := if s .«完成回寄» == .yes then returned + 7 else necessity
    let fromExit := if s .«购物协议终止» == .yes then terminated + 7 else necessity
    some (min necessity (min fromReturn fromExit))
  else none

/-- Use the first known trigger as an upper bound, without granting
    extra retention when there is no remaining purpose. -/
theorem earlierLimit (r t n : Nat) :
    let s := observe [.«持有回寄信息», .«完成回寄», .«购物协议终止»] []
    ∃ limit, eraseBy s r t n = some limit ∧ limit ≤ n ∧ limit ≤ r + 7 ∧
      limit ≤ t + 7 ∧ (limit = n ∨ limit = r + 7 ∨ limit = t + 7) := by
  refine ⟨min n (min (r + 7) (t + 7)), rfl, ?_⟩
  omega

theorem noExtraWeek :
    let s := observe [.«持有回寄信息», .«完成回寄»] [.«购物协议终止»]
    eraseBy s 2 100 4 = some 4 ∧ eraseBy s 2 100 20 = some 9 ∧
    eraseBy (observe [.«持有回寄信息»] []) 2 100 20 = none ∧
    paragraph_9618.scope .user .duty .«仅在回寄所需最短期间持有»
      (observe [.«持有回寄信息»] []) = .yes := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaobaoShipping
