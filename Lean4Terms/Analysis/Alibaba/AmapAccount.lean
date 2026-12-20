import Lean4Terms.Corporations.Alibaba.Amap.CN.AccountPrivacy.Effective20260907Hd6769f45.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapAccount
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.AccountPrivacy.Effective20260907Hd6769f45

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem thirdParty :
    let s0 := observe [.«绑定第三方账号»] [.«用户授权»]
    let s1 := observe [.«第三方账号登录», .«用户授权», .«需登录或绑定高德的第三方服务»] [.«一键登录»]
    paragraph_940.scope .provider .effect .«收集第三方注册资料含部分昵称头像供登录找回及预订» s0 = .no ∧
    paragraph_1154.scope .provider .permission .«按授权提供昵称头像及约定信息» s0 = .no ∧
    paragraph_940.scope .provider .effect .«收集第三方注册资料含部分昵称头像供登录找回及预订» s1 = .yes ∧
    paragraph_1154.scope .provider .permission .«按授权提供昵称头像及约定信息» s1 = .yes ∧
    paragraph_883.scope .provider .effect .«收集手机号掩码» s1 = .no := by
  decide +kernel

theorem identify :
    let s0 := observe [.«使用申诉找回», .«拒绝提供验证信息»] [.«用户明示授权»]
    paragraph_2175.scope .provider .permission .«以手机号实名信息经第三方认证核实身份号码» s0 = .yes ∧
    paragraph_1932.scope .provider .ban .«用于实名及法定用途以外目的» s0 = .yes ∧
    paragraph_1932.scope .user .possibility .«无法使用需实名功能» s0 = .yes ∧
    paragraph_1932.scope .user .effect .«不影响使用其他功能» s0 = .yes := by
  decide +kernel

theorem publicProfile :
    let s0 := observe [.«高德账号跨设备或应用登录»] []
    paragraph_1228.scope .user .permission .«自选同步兴趣点规划路线等» s0 = .yes ∧
    paragraph_1819.scope .provider .effect .«默认公开资料及部分记录含注册日期贡献评论指南路况问答» s0 = .yes ∧
    paragraph_1819.scope .user .power .«修改默认公开状态» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapAccount
