import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Pickup.Effective20220401H572a971a.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoPickup
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Cainiao.CN.Pickup.Effective20220401H572a971a

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem route :
    let s0 := observe
      [.«系统在线下单», .«阿里自有或合法运营平台可核实成交价», .«支付在先与回传相差至多一百八十天», .«菜鸟确认», .«闲鱼交易», .«以第三方平台身份下单», .«法律有更高要求»]
      [.«特别约定»]
    let s1 := observe
      [.«系统在线下单», .«阿里自有或合法运营平台可核实成交价», .«支付在先与回传相差至多一百八十天», .«菜鸟确认», .«退货功能外下单»]
      [.«特别约定», .«闲鱼交易»]
    paragraph_1719.scope .user .effect .«成交价可作有效货值» s0 = .no ∧
    paragraph_1922.scope .user .effect .«属淘系逆向件» s0 = .no ∧
    paragraph_4988.scope .provider .power .«自第三方取账号资质联络地址订单交易保险理赔信息» s0 = .yes ∧
    paragraph_4988.scope .provider .noDuty .«再征单独授权» s0 = .no ∧
    paragraph_4988.scope .provider .duty .«另行获得单独授权» s0 = .yes ∧
    paragraph_1719.scope .user .effect .«成交价可作有效货值» s1 = .yes ∧
    paragraph_1922.scope .user .effect .«属淘系逆向件» s1 = .no := by
  decide +kernel

theorem pickup :
    let s0 := observe [.«已认证录入», .«再次用上门服务», .«同一物流商»] [.«同一人员»]
    let s1 := observe [.«预显实名», .«现场核验不符», .«核验不一致», .«人员到达»] []
    let s2 := observe [.«无法据此主张权利», .«投诉不能证明单号或运单», .«系统在线下单»] [.«线上与线下面单一致»]
    paragraph_4205.scope .provider .effect .«预先脱敏显示最近一次实名供核验» s0 = .no ∧
    paragraph_4205.scope .user .claim .«电话要求删除预录实名» s0 = .yes ∧
    paragraph_4205.scope .carrier .duty .«当场核对» s1 = .yes ∧
    paragraph_4205.scope .user .duty .«配合采集正确信息» s1 = .yes ∧
    paragraph_3462.scope .user .permission .«拒交» s1 = .yes ∧
    paragraph_4727.scope .provider .disclaimer .«无法主张寄递履行权利所致责任» s2 = .yes ∧
    paragraph_7483.scope .user .claim .«适用菜鸟赔付承诺» s2 = .no := by
  decide +kernel

theorem deposit :
    let s0 := observe
      [.«运费险被保险人», .«垫付额度内», .«符合适用资格», .«获运费险垫付», .«保险另因拒付», .«因特殊支付条款实际未付»]
      [.«违反寄递法律», .«保险认定符合理赔标准», .«法律法规另有规定»]
    let s1 := observe [.«被选定享受代付权益», .«享受商家或第三方代付», .«超过代付额度», .«用户实际支付物流费»] [.«另有开票义务人»]
    paragraph_6619.scope .user .noDuty .«预付垫付范围内物流费» s0 = .yes ∧
    paragraph_6820.scope .provider .power .«代用户直接领取理赔款» s0 = .no ∧
    paragraph_6820.scope .provider .power .«要求用户进一步支付垫付费» s0 = .yes ∧
    paragraph_6820.scope .user .effect .«需否支付依菜鸟通知» s0 = .yes ∧
    paragraph_7254.scope .provider .noDuty .«向用户开票» s0 = .yes ∧
    paragraph_7038.scope .user .duty .«另付超额物流费» s1 = .yes ∧
    paragraph_6430.scope .user .claim .«按实付额要求开票» s1 = .yes := by
  decide +kernel

theorem damage :
    let s0 := observe [.«系统在线下单», .«线上与线下面单一致», .«属条款破损», .«能证明有效货值»] [.«保价», .«影响主要功能»]
    let s1 := observe [.«系统在线下单», .«线上与线下面单一致», .«属条款破损», .«影响主要功能»] [.«保价»]
    let s2 := observe [.«系统在线下单», .«线上与线下面单一致», .«保价», .«有保价约定», .«属条款破损»] []
    paragraph_7632.scope .provider .duty .«按有效货值两成赔且最高三百元» s0 = .yes ∧
    paragraph_7773.scope .provider .effect .«适用无保价丢失标准» s0 = .no ∧
    paragraph_7632.scope .provider .duty .«按至多十倍服务费赔且最高三百元» s1 = .no ∧
    paragraph_7773.scope .provider .effect .«适用无保价丢失标准» s1 = .yes ∧
    paragraph_7820.scope .provider .effect .«按保价协议赔付» s2 = .yes ∧
    paragraph_7773.scope .provider .effect .«适用无保价丢失标准» s2 = .no := by
  decide +kernel

theorem loss :
    let s0 := observe [.«系统在线下单», .«线上与线下面单一致», .«整件丢失», .«淘系逆向件»] [.«保价», .«能证明有效货值»]
    let s1 := observe [.«系统在线下单», .«线上与线下面单一致», .«少件丢失»] [.«保价», .«淘系逆向件», .«能证明有效货值»]
    let s2 := observe [.«首条物流后节点停更四天»] [.«双方核实未实际丢失», .«应签收时效加三天后仍无签收信息»]
    let s3 := observe [.«双方核实未实际丢失», .«首条物流后节点停更四天», .«应签收时效加三天后仍无签收信息»] []
    paragraph_8004.scope .user .claim .«按整件有效货值赔» s0 = .no ∧
    paragraph_8004.scope .user .claim .«整件按最多十倍运费且最高六百元赔» s0 .allUnproven = .yes ∧
    paragraph_8004.scope .user .claim .«整件按最多十倍运费且最高六百元赔» s0 .ordinaryUnproven = .no ∧
    paragraph_8204.scope .user .claim .«少件按十倍运费赔且最高六百元» s1 .ordinaryUnproven = .yes ∧
    paragraph_7855.scope .provider .effect .«视为丢失» s2 .eitherDelay = .yes ∧
    paragraph_7855.scope .provider .effect .«视为丢失» s2 .combinedDelay = .no ∧
    paragraph_7855.scope .provider .effect .«视为丢失» s3 .eitherDelay = .no ∧
    paragraph_7855.scope .provider .effect .«视为丢失» s3 .combinedDelay = .no := by
  decide +kernel

theorem recipient :
    let s0 := observe [.«代付场景», .«货物丢损等应赔», .«合作客户要求统一赔付», .«投诉成立»] [.«特别约定», .«特别指示仅赔用户»]
    let s1 := observe [.«代付场景», .«货物丢损等应赔», .«特别指示仅赔用户», .«重复赔付»] []
    let s2 := observe [.«代付场景», .«货物丢损等应赔», .«特别指示仅赔用户»] [.«重复赔付»]
    paragraph_8428.scope .group .duty .«菜鸟及指定物流商直接向用户按标准赔付» s0 = .yes ∧
    paragraph_8550.scope .provider .duty .«优先向合作客户赔付» s0 = .yes ∧
    paragraph_8550.scope .provider .duty .«依约直接赔给用户» s0 = .no ∧
    paragraph_8764.scope .provider .disclaimer .«对客户处理结果承诺担保或连带责任» s0 = .yes ∧
    paragraph_8550.scope .provider .duty .«依约直接赔给用户» s1 = .no ∧
    paragraph_8550.scope .provider .duty .«依约直接赔给用户» s2 = .yes := by
  decide +kernel

theorem payment :
    let s0 := observe
      [.«线下交服务人员转付», .«综合调查后仍无法认定已付», .«尚未付清欠费», .«未及时付清», .«客诉判定菜鸟应向用户赔付»]
      [.«有效足额支付证明»]
    let s1 := observe [.«有应付物流费», .«发现体系内有资金账号», .«避免菜鸟损失», .«线下交服务人员转付», .«有效足额支付证明»] []
    paragraph_5775.scope .provider .power .«视为未支付» s0 = .yes ∧
    paragraph_5775.scope .provider .power .«从应赔用户款项扣未足费用及损失» s0 = .yes ∧
    paragraph_5775.scope .provider .power .«限冻下单权限或暂停部分全部服务» s0 = .yes ∧
    paragraph_7305.scope .provider .power .«从阿里体系内发现的有资金账号抵扣用户应付物流费» s0 = .unknown ∧
    paragraph_5775.scope .provider .power .«视为未支付» s1 = .no ∧
    paragraph_7305.scope .provider .power .«从阿里体系内发现的有资金账号抵扣用户应付物流费» s1 = .yes := by
  decide +kernel

theorem packaging :
    let s0 := observe [.«重货», .«生活器皿类», .«出厂包装», .«所列三类显示设备», .«体积过大»] [.«内部缓冲完整»]
    let s1 := observe [.«重货», .«非原厂包装液晶设备», .«单票保价五千元以上»] []
    paragraph_11827.scope .provider .effect .«纯玻璃制品列入限制拒收目录» s0 = .no ∧
    paragraph_12327.scope .provider .effect .«原厂包装条件满足» s0 = .no ∧
    paragraph_12136.scope .provider .effect .«体积过大按体积折算重量计费» s0 = .yes ∧
    paragraph_11966.scope .user .duty .«使用蜂窝纸箱» s1 = .yes ∧
    paragraph_11645.scope .carrier .effect .«拒收列明工艺品» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CainiaoPickup
