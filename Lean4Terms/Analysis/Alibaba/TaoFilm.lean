import Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaReturns.Effective20260113H81c6d8ab.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaoFilm
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TaoPiaoPiao.CN.CinemaReturns.Effective20260113H81c6d8ab

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem mini :
    let s0 := observe
      [.«淘票票抖音小程序», .«需改签», .«符合影院政策», .«符合本协议条件», .«电影票已购», .«不能前往或需改期», .«影院规定时限内»]
      [.«已取票», .«已经改签»]
    paragraph_587.scope .provider .effect .«暂不支持线上改签» s0 = .yes ∧
    paragraph_587.scope .provider .duty .«提供线上自助退票服务» s0 = .yes ∧
    paragraph_587.scope .provider .duty .«提供线上自助改签服务» s0 = .no ∧
    paragraph_587.scope .user .advice .«咨询客服处理改签» s0 = .yes ∧
    paragraph_1154.scope .user .effect .«每月快速自助退票最多两次» s0 = .yes ∧
    paragraph_2483.scope .user .permission .«每人每单快速自助改签一次» s0 = .no := by
  decide +kernel

theorem monthly :
    let s0 := observe [.«同一淘票票账号», .«超过渠道次数», .«淘麦VIP会员»] []
    paragraph_1356.scope .user .effect .«跨渠道按同一用户合计月次数» s0 = .yes ∧
    paragraph_1154.scope .user .permission .«请求客服协助沟通» s0 = .yes ∧
    paragraph_1154.scope .provider .priority .«会员升级权益» s0 = .yes ∧
    paragraph_1154.scope .provider .duty .«提供线上自助退票服务» s0 = .unknown := by
  decide +kernel

theorem single :
    let s0 := observe [.«影院规定时限内», .«快速自助», .«单座部分申请»] [.«已取票»]
    let s1 := observe [.«符合影院政策», .«符合本协议条件»] [.«已经改签», .«淘票票抖音小程序», .«淘票票微信小程序»]
    let s2 := observe [.«已经改签», .«符合影院政策», .«符合本协议条件»] []
    paragraph_1696.scope .provider .effect .«不支持单座退改» s0 = .yes ∧
    paragraph_1601.scope .provider .effect .«具备退改时间取票前提» s0 = .yes ∧
    paragraph_2483.scope .user .permission .«每人每单快速自助改签一次» s1 = .yes ∧
    paragraph_2483.scope .provider .effect .«不支持再次改签或退票» s2 = .yes ∧
    paragraph_2483.scope .user .permission .«每人每单快速自助改签一次» s2 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaoFilm
