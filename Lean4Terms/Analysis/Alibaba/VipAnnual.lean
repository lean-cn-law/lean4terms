import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipAnnual.Effective20221220H51b9a703.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipAnnual
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.VipAnnual.Effective20221220H51b9a703

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem early :
    let s0 := observe [.«当期届满前提前完成续费», .«下一周期未正式生效», .«申请开通», .«收到淘宝扣款指令», .«获得本次授权»] []
    let s1 := observe [.«当期届满前提前完成续费», .«到期续费», .«新价已生效»] [.«下一周期未正式生效»]
    paragraph_1985.scope .user .permission .«随时申请续费部分退款» s0 = .yes ∧
    paragraph_1687.scope .provider .power .«指示收取服务费» s0 = .yes ∧
    paragraph_1687.scope .external .permission .«依指示自支付账户扣至指定账户» s0 = .yes ∧
    paragraph_1985.scope .user .permission .«随时申请续费部分退款» s1 = .no ∧
    paragraph_1687.scope .user .duty .«按生效新价付费» s1 = .yes := by
  decide +kernel

theorem thirdParty :
    let s0 := observe
      [.«该权益须激活或绑定», .«未操作导致无法使用», .«获取资格有疑问或需求», .«已联系淘宝», .«不愿三方取得资料»]
      [.«收到三方停传通知»]
    let s1 := observe [.«收到三方停传通知», .«成功开通», .«服务有效期内», .«三方协议具体授权», .«符合隐私政策»] [.«服务必要且最小»]
    paragraph_2518.scope .provider .effect .«未操作致不能享受不视为淘宝违约» s0 = .yes ∧
    paragraph_2518.scope .provider .noDuty .«退费或服务补偿» s0 = .yes ∧
    paragraph_2637.scope .provider .effort .«积极协调解决» s0 = .yes ∧
    paragraph_3109.scope .user .permission .«停用第三方服务» s0 = .yes ∧
    paragraph_3109.scope .provider .duty .«停止向第三方传递信息» s0 = .no ∧
    paragraph_3109.scope .provider .duty .«停止向第三方传递信息» s1 = .yes ∧
    paragraph_3109.scope .provider .duty .«向第三方提供有限相关信息» s1 = .no ∧
    paragraph_2053.scope .provider .duty .«在评价问答消息等页以标识公开会员身份» s1 = .yes := by
  decide +kernel

theorem loss :
    let s0 := observe [.«业务调整等无法继续供给», .«淘宝自身原因无法继续服务», .«淘宝原因», .«会员服务不可用»] [.«所列情形导致会员服务终止或中止»]
    let s1 := observe [.«自身原因未及时使用», .«所列情形导致会员服务终止或中止», .«协议终止»] [.«淘宝自身原因无法继续服务»]
    paragraph_5290.scope .provider .duty .«至少提前三十天通知终止» s0 = .yes ∧
    paragraph_5290.scope .provider .duty .«按剩余整月比例退款» s0 = .yes ∧
    paragraph_5840.scope .provider .effect .«赔偿上限为本约实际收取相关服务费总额» s0 = .yes ∧
    paragraph_4834.scope .user .ban .«要求退还部分或全部会员费» s0 = .no ∧
    paragraph_5010.scope .user .effect .«所列不退费事由» s1 = .yes ∧
    paragraph_4834.scope .user .ban .«要求退还部分或全部会员费» s1 = .yes ∧
    paragraph_5389.scope .parties .effect .«不影响终止前权利义务» s1 = .yes ∧
    paragraph_5290.scope .provider .duty .«按剩余整月比例退款» s1 = .no := by
  decide +kernel

theorem abuse :
    let s0 := observe [.«合理怀疑任一所列失信情形», .«已付会员费»] [.«有合理理由怀疑不当使用»]
    let s1 := observe [.«有合理理由怀疑不当使用»] [.«不当使用»]
    paragraph_4203.scope .provider .possibility .«拒绝申请» s0 = .yes ∧
    paragraph_4203.scope .user .ban .«要求退换已付会员费» s0 = .yes ∧
    paragraph_3949.scope .provider .effect .«取消资格并回收已发权益» s0 = .no ∧
    paragraph_3949.scope .provider .effect .«取消资格并回收已发权益» s1 = .yes ∧
    paragraph_3949.scope .provider .claim .«追偿» s1 = .no := by
  decide +kernel

theorem trial :
    let s0 := observe [.«试用用户», .«具体服务另有说明», .«试用或临时服务»] []
    let s1 := observe [.«已开通», .«已善意管理», .«网络信息数据安全事件», .«所列原因导致履行障碍瑕疵延迟或变更»] [.«因此致损»]
    paragraph_6087.scope .user .power .«随时经账户选择试用期满不入会» s0 = .yes ∧
    paragraph_6087.scope .provider .effect .«试用临时服务适用本协议» s0 = .no ∧
    paragraph_2165.scope .provider .effect .«开通当日起算三百六十五天» s1 = .yes ∧
    paragraph_5795.scope .provider .effect .«属所列免责原因» s1 = .yes ∧
    paragraph_5543.scope .provider .disclaimer .«直接或间接损失» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.VipAnnual
