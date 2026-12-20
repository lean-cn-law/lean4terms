import Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Purchase.Observed20261219Hbdad34f3.Agreement

namespace Lean4Terms.Analysis.Alibaba.TmallImport
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Purchase.Observed20261219Hbdad34f3

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem logIn :
    let s0 := observe [.«点击购买接受»] []
    paragraph_11.scope .user .effect .«愿受本须知约束» s0 = .yes ∧
    paragraph_128.scope .user .effect .«同意使用淘宝账号密码登录天猫国际» s0 = .yes ∧
    paragraph_128.scope .provider .effect .«与天猫分站且分主体天猫规则不当然适用» s0 = .yes ∧
    paragraph_568.scope .user .ban .«二次销售所购商品» s0 = .yes ∧
    paragraph_766.scope .user .possibility .«交易可能无法完成» s0 = .unknown := by
  decide +kernel

theorem prerequisites :
    let s0 := observe [.«为顺利交易»] [.«完成四份文件审阅签署»]
    let s1 := observe [.«所供资料违法不实不全等造成», .«完成四份文件审阅签署»] []
    paragraph_766.scope .user .duty .«审阅理解签署用户服务和隐私及服务规则和购汇协议» s0 = .yes ∧
    paragraph_766.scope .user .possibility .«交易可能无法完成» s0 = .yes ∧
    paragraph_608.scope .user .duty .«足额支付应缴进口税费» s0 = .yes ∧
    paragraph_684.scope .user .liability .«独自承担阻断等法律责任及损失» s0 = .unknown ∧
    paragraph_684.scope .user .liability .«独自承担阻断等法律责任及损失» s1 = .yes ∧
    paragraph_766.scope .user .possibility .«交易可能无法完成» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TmallImport
