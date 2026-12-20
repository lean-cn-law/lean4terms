import Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.AccountBinding.Updated20260318H2b8e0d69.Agreement

namespace Lean4Terms.Analysis.Alibaba.InstantBinding
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TaobaoInstant.CN.AccountBinding.Updated20260318H2b8e0d69

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem directionalAddresses :
    let s0 := observe [.«已绑定», .«为跨平台电商基本功能», .«闪购频道使用的地址»] [.«主动点击同步地址»]
    let s1 := observe [.«已绑定», .«为跨平台电商基本功能», .«主动点击同步地址»] [.«闪购频道使用的地址»]
    paragraph_1743.scope .provider .permission .«向闪购共享收货地址» s0 = .no ∧
    paragraph_1921.scope .provider .permission .«向淘宝共享收货地址» s0 = .yes ∧
    paragraph_1743.scope .provider .permission .«向闪购共享收货地址» s1 = .yes ∧
    paragraph_1921.scope .provider .permission .«向淘宝共享收货地址» s1 = .no := by
  decide +kernel

theorem oneSidedUse :
    let s0 := observe [.«已绑定», .«修订生效日当日或之后», .«使用淘宝账户»] [.«使用闪购账户»]
    let s1 := observe [.«绑定已解除», .«修订生效日当日或之后», .«使用淘宝账户»] [.«已绑定»]
    paragraph_2631.scope .user .effect .«接受修订版» s0 = .yes ∧
    paragraph_2631.scope .user .effect .«接受修订版» s1 = .no ∧
    paragraph_2558.scope .provider .duty .«停止按绑定协议共享信息» s1 = .yes := by
  decide +kernel

theorem powerAndEvent :
    let s0 := observe [.«已绑定», .«违反淘宝基础条款»] []
    let s1 := observe [.«此前互绑», .«淘宝账户注销»] []
    let s2 := observe [.«此前互绑», .«淘宝账户注销», .«绑定已解除»] []
    paragraph_2333.scope .provider .power .«解除绑定» s0 = .yes ∧
    paragraph_2558.scope .provider .duty .«停止按绑定协议共享信息» s0 = .unknown ∧
    paragraph_2200.scope .provider .effect .«自动解除绑定» s1 = .yes ∧
    paragraph_2558.scope .provider .duty .«停止按绑定协议共享信息» s1 = .unknown ∧
    paragraph_2558.scope .provider .duty .«停止按绑定协议共享信息» s2 = .yes := by
  decide +kernel

theorem conflict :
    let s0 := observe [.«绑定事项与基础条款冲突»] []
    let s1 := observe [.«本协议未尽事项»] [.«绑定事项与基础条款冲突»]
    paragraph_558.scope .provider .priority .«绑定协议优先» s0 = .yes ∧
    paragraph_558.scope .provider .priority .«绑定协议优先» s1 = .no ∧
    paragraph_558.scope .provider .effect .«按实际适用对应基础规定» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InstantBinding
