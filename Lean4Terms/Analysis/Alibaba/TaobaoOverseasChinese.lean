import Lean4Terms.Corporations.Alibaba.Taobao.CN.OverseasReference.Effective20250902Hb506b247.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaobaoOverseasChinese
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.OverseasReference.Effective20250902Hb506b247

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem inactivityAndName :
    let s0 := observe [.«连续六个月未登录淘宝及约定关联平台», .«无未到期有效业务», .«会员名被回收»] [.«实际回收账户»]
    let s1 := observe [.«实际回收账户», .«依协议实际回收账户»] []
    paragraph_2639.scope .provider .power .«回收账户» s0 = .yes ∧
    paragraph_2639.scope .provider .effect .«相应服务终止» s0 = .no ∧
    paragraph_2868.scope .provider .effect .«保留邮箱手机号登录与服务使用» s0 = .yes ∧
    paragraph_2639.scope .provider .effect .«相应服务终止» s1 = .yes ∧
    paragraph_10448.scope .provider .power .«通知终止协议» s1 = .yes := by
  decide +kernel

theorem transactionReview :
    let s0 := observe [.«已作调处决定», .«对调处决定不满»] [.«外部途径已获终局决定»]
    let s1 := observe [.«外部途径已获终局决定»] []
    paragraph_4958.scope .user .duty .«先履行调处决定» s0 = .yes ∧
    paragraph_4958.scope .user .permission .«另选所列外部途径» s0 = .yes ∧
    paragraph_4958.scope .user .duty .«先履行调处决定» s1 = .no := by
  decide +kernel

theorem noTransfer :
    let s0 := observe [.«非个人信息», .«提供发布或服务中形成», .«法律允许»] [.«另有说明»]
    let s1 := observe [.«非个人信息», .«提供发布或服务中形成», .«法律允许», .«另有说明»] []
    paragraph_7005.scope .user .effect .«信息权利不因上传发布转移» s0 = .yes ∧
    paragraph_7005.scope .group .permission .«再许可第三方» s0 = .yes ∧
    paragraph_7005.scope .group .permission .«再许可第三方» s1 = .no := by
  decide +kernel

theorem outboundAndInbound :
    let s0 := observe [.«因严重违约淘宝已终止本协议», .«保护平台秩序和消费者权益»] [.«收到指令»]
    let s1 := observe [.«相关协议明确关联约定», .«维护平台秩序», .«收到指令»] []
    paragraph_8654.scope .group .power .«中止或终止其他协议合作» s0 = .yes ∧
    paragraph_8754.scope .provider .power .«中止或终止本协议» s0 = .no ∧
    paragraph_8754.scope .provider .power .«中止或终止本协议» s1 = .yes := by
  decide +kernel

theorem orderAndDisclosure :
    let s0 := observe [.«协议终止», .«存续期间订单», .«相对方要求继续履行»] [.«法律另有明确规定»]
    let s1 := observe [.«协议终止», .«存续期间订单»] [.«相对方要求继续履行»]
    paragraph_10551.scope .provider .noDuty .«向用户或其指定方披露账户信息» s0 = .yes ∧
    paragraph_10708.scope .user .duty .«继续履行协议及订单» s0 = .yes ∧
    paragraph_10708.scope .user .liability .«承担由此损失或额外费用» s0 = .yes ∧
    paragraph_10708.scope .user .duty .«继续履行协议及订单» s1 = .no ∧
    paragraph_10708.scope .provider .power .«依相对方意愿决定是否关闭订单» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TaobaoOverseasChinese
