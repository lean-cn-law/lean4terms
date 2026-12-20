import Lean4Terms.Corporations.Alibaba.Qwen.CN.Sharing.Updated20260206Hc3dd471c.Agreement

namespace Lean4Terms.Analysis.Alibaba.QianwenInterfaces
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.CN.Sharing.Updated20260206Hc3dd471c

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem channels :
    let s0 := observe [.«识别外卖意图调用闪购下单»] [.«识别购物意图调用淘宝查询», .«识别盒马购物意图调用下单»]
    paragraph_784.scope .provider .effect .«在线传手机号账号标识位置下单提示与意图至上海拉扎斯» s0 = .yes ∧
    paragraph_655.scope .provider .effect .«在线传手机号账号标识商品提示与意图至浙江淘宝» s0 = .no ∧
    paragraph_1509.scope .provider .effect .«在线传手机号账号标识位置外卖下单提示与意图至上海盒礼» s0 = .no := by
  decide +kernel

theorem flight :
    let s0 := observe [.«识别机酒火车票等意图调用飞猪»] [.«识别东航购票意图调用»]
    paragraph_1074.scope .provider .effect .«在线传手机号账号标识酒店机票提示与意图至杭州淘美» s0 = .yes ∧
    paragraph_1660.scope .provider .effect .«在线传手机号与机票需求意图至东方航空» s0 = .no ∧
    paragraph_931.scope .provider .effect .«在线传位置提示与意图至北京高德图强» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QianwenInterfaces
