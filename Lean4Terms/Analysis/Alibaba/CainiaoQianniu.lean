import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Dispatch.Effective20230710H4c0db0e4.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoQianniu
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Cainiao.CN.Dispatch.Effective20230710H4c0db0e4

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem evidence :
    let s0 := observe [.«系统在线下单», .«二手平台交易», .«线下交易凭证等充分证明», .«支付在先与回传相差至多一百八十天», .«菜鸟确认»] [.«特别约定»]
    let s1 := observe [.«系统在线下单», .«线下交易凭证等充分证明», .«支付在先与回传相差至多一百八十天», .«菜鸟确认»] [.«特别约定», .«二手平台交易»]
    let s2 := observe [.«系统在线下单», .«电商平台可核实成交价», .«菜鸟确认»] [.«特别约定», .«二手平台交易», .«支付在先与回传相差至多一百八十天»]
    paragraph_1337.scope .user .effect .«成交价可作有效货值» s0 .excludePlatformProof = .yes ∧
    paragraph_1337.scope .user .effect .«成交价可作有效货值» s0 .excludeTransaction = .no ∧
    paragraph_1337.scope .user .effect .«成交价可作有效货值» s1 .excludePlatformProof = .yes ∧
    paragraph_1337.scope .user .effect .«成交价可作有效货值» s1 .excludeTransaction = .yes ∧
    paragraph_1337.scope .user .effect .«成交价可作有效货值» s2 .excludePlatformProof = .no := by
  decide +kernel

theorem fees :
    let s0 := observe [.«物流商承接确认揽收», .«线下交服务人员转付», .«综合调查后仍无法认定已付», .«寄递贵重物品»] [.«有效足额支付证明»]
    let s1 := observe [.«未及时付清»] [.«客诉判定菜鸟应向用户赔付»]
    paragraph_1583.scope .provider .effect .«自动代扣服务费» s0 = .yes ∧
    paragraph_4706.scope .user .duty .«使用支付宝在线签约代扣支付» s0 = .yes ∧
    paragraph_4706.scope .provider .power .«视为未支付» s0 = .yes ∧
    paragraph_5160.scope .user .duty .«事先声明» s0 = .yes ∧
    paragraph_5160.scope .user .liability .«自担损失» s0 = .unknown ∧
    paragraph_4706.scope .provider .power .«从应赔用户款项扣未足费用及损失» s1 = .no := by
  decide +kernel

theorem delay :
    let s0 := observe [.«首条物流后节点停更十四天», .«应签收时效加七天后仍无签收信息»] [.«双方核实未实际丢失»]
    let s1 := observe [.«首条物流后节点停更十四天», .«双方核实未实际丢失»] []
    let s2 := observe [.«应签收时效加七天后仍无签收信息»] [.«双方核实未实际丢失», .«首条物流后节点停更十四天»]
    paragraph_6092.scope .provider .effect .«视为丢失» s0 .eitherDelay = .yes ∧
    paragraph_6092.scope .provider .effect .«视为丢失» s0 .combinedDelay = .yes ∧
    paragraph_6092.scope .provider .effect .«视为丢失» s1 .eitherDelay = .no ∧
    paragraph_6092.scope .provider .effect .«视为丢失» s2 .eitherDelay = .yes ∧
    paragraph_6092.scope .provider .effect .«视为丢失» s2 .combinedDelay = .no := by
  decide +kernel

theorem differentLoss :
    let s0 := observe [.«系统在线下单», .«线上与线下面单一致», .«少件丢失»] [.«保价», .«淘系逆向件», .«能证明有效货值»]
    let s1 := observe [.«系统在线下单», .«线上与线下面单一致», .«整件丢失», .«淘系逆向件»] [.«保价», .«能证明有效货值»]
    let s2 := observe [.«系统在线下单», .«线上与线下面单一致», .«属条款破损»] [.«保价», .«影响主要功能», .«能证明有效货值»]
    paragraph_6439.scope .user .claim .«少件按三倍运费赔且最高三百元» s0 .ordinaryUnproven = .yes ∧
    paragraph_6242.scope .user .claim .«整件按最多三倍运费且最高三百元赔» s0 .ordinaryUnproven = .unknown ∧
    paragraph_6242.scope .user .claim .«整件按最多三倍运费且最高三百元赔» s1 .allUnproven = .yes ∧
    paragraph_6242.scope .user .claim .«整件按最多三倍运费且最高三百元赔» s1 .ordinaryUnproven = .no ∧
    paragraph_5872.scope .provider .duty .«按至多三倍服务费赔且最高三百元» s2 = .yes := by
  decide +kernel

theorem specialNotice :
    let s0 := observe [.«协议内容或执行争议», .«协商不成», .«代付场景», .«货物丢损等应赔», .«特别指示仅赔用户»] [.«重复赔付»]
    let s1 := observe [.«以第三方平台身份下单», .«法律有更高要求», .«拒绝单独授权申请», .«服务依赖必要信息»] []
    paragraph_6777.scope .provider .duty .«依约直接赔给用户» s0 = .yes ∧
    paragraph_6994.scope .provider .effect .«不介入合作客户与用户权益纠纷» s0 = .yes ∧
    paragraph_7999.scope .parties .duty .«向菜鸟住所地法院起诉» s0 = .yes ∧
    paragraph_3815.scope .provider .noDuty .«再征单独授权» s1 = .no ∧
    paragraph_3815.scope .user .effect .«无法继续使用相应服务» s1 = .yes := by
  decide +kernel

theorem volume :
    let s0 := observe [.«重货», .«体积过大», .«商家超四米»] []
    paragraph_10381.scope .provider .effect .«体积过大按体积折算重量计费» s0 = .unknown ∧
    paragraph_10390.scope .provider .effect .«异常货物列入限制拒收目录» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CainiaoQianniu
