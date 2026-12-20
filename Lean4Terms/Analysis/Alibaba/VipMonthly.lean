import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthly.Effective20240416H7df20519.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipMonthly
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.VipMonthly.Effective20240416H7df20519

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem period :
    let s0 := observe [.«首次开通», .«成功开通», .«服务有效期内»] [.«自动续费成功»]
    let s1 := observe [.«自动续费成功», .«适用该类具体权益规则», .«与本协议不一致»] [.«首次开通»]
    paragraph_2128.scope .provider .effect .«首开次日起算三十一天» s0 = .yes ∧
    paragraph_2128.scope .provider .effect .«自动续费扣费当日起算三十一天» s0 = .no ∧
    paragraph_2016.scope .provider .duty .«在评价问答消息等页以标识公开会员身份» s0 = .yes ∧
    paragraph_2128.scope .provider .effect .«首开次日起算三十一天» s1 = .no ∧
    paragraph_2128.scope .provider .effect .«自动续费扣费当日起算三十一天» s1 = .yes ∧
    paragraph_2298.scope .provider .priority .«对应具体权益使用规则优先» s1 = .yes := by
  decide +kernel

theorem partner :
    let s0 := observe [.«三方协议具体授权», .«符合隐私政策», .«服务必要且最小», .«用于联名资格判断提醒或发放»] [.«收到三方停传通知»]
    let s1 := observe [.«收到三方停传通知», .«收到验证流程»] [.«已按流程通过安全验证»]
    paragraph_3002.scope .provider .duty .«向页面所列伙伴提供开通状态和时间» s0 = .yes ∧
    paragraph_3114.scope .provider .duty .«向第三方提供有限相关信息» s0 = .yes ∧
    paragraph_3114.scope .provider .duty .«停止向第三方传递信息» s0 = .no ∧
    paragraph_3114.scope .provider .duty .«停止向第三方传递信息» s1 = .yes ∧
    paragraph_3501.scope .user .duty .«按提示用开通账号登录会员中心验证» s1 = .yes ∧
    paragraph_3501.scope .user .effect .«可正常使用相应联名权益» s1 = .no := by
  decide +kernel

theorem adjustment :
    let s0 := observe [.«调费生效前已开通», .«已公布费用调整», .«业务调整等无法继续供给», .«淘宝自身原因无法继续服务»] [.«到期续费»]
    let s1 := observe [.«已续费», .«服务有效期届满», .«合理怀疑任一所列失信情形», .«已付会员费»] []
    paragraph_1775.scope .provider .effect .«不影响本期开通» s0 = .yes ∧
    paragraph_1775.scope .user .duty .«按生效新价付费» s0 = .no ∧
    paragraph_5183.scope .provider .duty .«提前通知终止» s0 = .yes ∧
    paragraph_5183.scope .provider .duty .«按剩余天数比例退款» s0 = .yes ∧
    paragraph_4552.scope .provider .effect .«会员服务终止及对应权益失效» s1 = .no ∧
    paragraph_4201.scope .provider .possibility .«终止或中止已开通服务» s1 = .yes ∧
    paragraph_4201.scope .user .ban .«要求退还已付会员费» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.VipMonthly
