import Lean4Terms.Corporations.Alibaba.Damai.CN.VIP.Effective20261201Hb419de6b.Agreement

namespace Lean4Terms.Analysis.Alibaba.DamaiStatus
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Damai.CN.VIP.Effective20261201Hb419de6b

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem signature :
    let s0 := observe [.«点击确认», .«参与消费»] [.«大麦VIP会员», .«完成全部开通程序»]
    paragraph_1196.scope .user .effect .«点击不代表即时开通» s0 = .yes ∧
    paragraph_284.scope .user .effect .«视为接受并成为会员» s0 = .no ∧
    paragraph_1481.scope .user .permission .«按规则获取积分» s0 = .yes ∧
    paragraph_1481.scope .user .permission .«使用积分兑换» s0 = .no ∧
    paragraph_1481.scope .user .effect .«无法使用积分» s0 = .yes := by
  decide +kernel

theorem withdrawal :
    let s0 := observe [.«交易共享已授权», .«已绑定大麦淘票票», .«已授权交易信息», .«计算会员进度»] [.«自首次授权起本年已授权并撤回两次»]
    let s1 := observe [.«完成撤回», .«解绑完成»] []
    paragraph_1196.scope .provider .permission .«共享交易信息» s0 = .yes ∧
    paragraph_1196.scope .provider .ban .«共享数据另用» s0 = .no ∧
    paragraph_3001.scope .user .permission .«在大麦账号安全第三方设置撤回» s0 = .yes ∧
    paragraph_3001.scope .provider .duty .«停止共享» s1 = .yes ∧
    paragraph_3001.scope .provider .duty .«各端按订单重算身份» s1 = .yes ∧
    paragraph_3001.scope .provider .duty .«按原取得渠道划分积分权益» s1 = .yes ∧
    paragraph_3001.scope .user .possibility .«含保级身份变化或失效» s1 = .yes := by
  decide +kernel

theorem waitPeriod :
    let s0 := observe [.«演出类», .«支持随时退», .«延期计入项目», .«购买场次结束», .«实付为正»] [.«计入前已退»]
    let s1 := observe [.«延期计入项目», .«购买场次结束», .«实付为正», .«计入前已退»] []
    let s2 := observe [.«成长值已入账或发放», .«部分退票», .«扣回后滚动累计变化», .«用户自身原因退票»] []
    paragraph_2278.scope .provider .effect .«延期计入» s0 = .yes ∧
    paragraph_2214.scope .provider .duty .«场次结束后第四十六日计入并发放» s0 = .yes ∧
    paragraph_2214.scope .provider .duty .«场次结束后第四十六日计入并发放» s1 = .no ∧
    paragraph_2214.scope .provider .effect .«不再计算成长值» s1 = .yes ∧
    paragraph_2334.scope .provider .effect .«相应扣回成长值» s2 = .yes ∧
    paragraph_2334.scope .provider .duty .«按规则重算等级调整身份及权益» s2 = .yes ∧
    paragraph_2334.scope .provider .effect .«退票扣回及等级变化不属违约» s2 = .yes := by
  decide +kernel

theorem sameLevel :
    let s0 := observe [.«自然购卡身份并存», .«两者同级», .«先自然后购卡»] [.«先购卡后自然»]
    let s1 := observe [.«自然购卡身份并存», .«两者同级», .«先购卡后自然»] [.«先自然后购卡»]
    paragraph_4168.scope .provider .effect .«同级有效至次年末并加卡期» s0 = .yes ∧
    paragraph_4168.scope .provider .effect .«同级有效至次年末» s0 = .no ∧
    paragraph_4168.scope .provider .effect .«同级有效至次年末并加卡期» s1 = .no ∧
    paragraph_4168.scope .provider .effect .«同级有效至次年末» s1 = .yes := by
  decide +kernel

theorem scope :
    let s0 := observe [.«交易共享已授权», .«已向第三方具体授权», .«服务必要最小»] [.«用户同意»]
    let s1 := observe [.«停用第三方服务»] [.«完成撤回»]
    paragraph_4886.scope .provider .permission .«向第三方提供有限信息» s0 = .no ∧
    paragraph_4886.scope .provider .duty .«停止向第三方传信息» s1 = .yes ∧
    paragraph_3001.scope .provider .duty .«停止共享» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DamaiStatus
