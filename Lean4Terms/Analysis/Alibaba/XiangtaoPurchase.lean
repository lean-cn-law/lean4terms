import Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardPurchase.Observed20261220H6d468b00.Agreement

namespace Lean4Terms.Analysis.Alibaba.XiangtaoPurchase
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardPurchase.Observed20261220H6d468b00

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem purchase :
    let s0 := observe
      [.«一次购卡至少一万元», .«非现场购卡», .«购卡时»]
      [.«一次购卡超一万元», .«单位单次至少五千元», .«个人单次至少五万元», .«选择开票»]
    let s1 := observe [.«个人单次至少五万元», .«达到查验标准», .«无法出示所需资料»] [.«非现场购卡»]
    paragraph_818.scope .provider .power .«要求出示有效身份证件» s0 .thresholdInclusive = .yes ∧
    paragraph_818.scope .provider .power .«要求出示有效身份证件» s0 .thresholdStrict = .no ∧
    paragraph_1068.scope .user .duty .«银行转账» s0 = .yes ∧
    paragraph_1068.scope .user .ban .«现金支付» s0 = .yes ∧
    paragraph_1068.scope .provider .duty .«逐笔登记双方账户名称号码金额等» s0 = .yes ∧
    paragraph_1354.scope .user .permission .«选择是否开票» s0 = .yes ∧
    paragraph_1354.scope .provider .duty .«提供增值税普通电子发票» s0 = .no ∧
    paragraph_1068.scope .user .duty .«银行转账» s1 = .yes ∧
    paragraph_818.scope .provider .power .«拒绝购卡» s1 = .yes := by
  decide +kernel

theorem recovery :
    let s0 := observe
      [.«本人或经授权第三方», .«不能正常激活或使用», .«发行人重大过失所致», .«申请退卡», .«证实使用权瑕疵», .«属购买人»]
      [.«已开发票»]
    let s1 := observe [.«购买成功», .«满足第五条第一款全部条件», .«提交购卡订单», .«购卡已付款», .«协议章程另有规定»] []
    let s2 := observe [.«提交购卡订单», .«购卡已付款»] [.«协议章程另有规定»]
    paragraph_2184.scope .userOrThird .claim .«要求立即采取措施直至恢复» s0 = .yes ∧
    paragraph_3766.scope .user .claim .«要求更换或补救» s0 = .yes ∧
    paragraph_2521.scope .user .duty .«提供发票原件» s0 .invoiceAlways = .yes ∧
    paragraph_2521.scope .user .duty .«提供发票原件» s0 .invoiceIfIssued = .no ∧
    paragraph_2333.scope .user .permission .«申请退卡» s1 = .yes ∧
    paragraph_1539.scope .provider .effect .«不接受退换卡和取消订单» s1 = .no ∧
    paragraph_1539.scope .provider .effect .«不接受退换卡和取消订单» s2 = .yes := by
  decide +kernel

theorem refund :
    let s0 := observe
      [.«发行人终止未到期卡兑付», .«已用卡兑付», .«退换货导致全部或部分货款返还», .«已退卡», .«符合第五条第二款退卡», .«发生退卡费用»]
      []
    let s1 := observe [.«符合第五条第一款退卡», .«已退卡», .«已垫合理运输费», .«发生合理运输费»] []
    paragraph_3622.scope .provider .duty .«向持卡人免费退卡» s0 = .yes ∧
    paragraph_3622.scope .provider .duty .«至少提前三十个自然日在指定媒体公示» s0 = .yes ∧
    paragraph_2256.scope .provider .duty .«退款至购卡原始账户» s0 = .yes ∧
    paragraph_2954.scope .provider .duty .«应退购卡费返还购卡原始账户» s0 = .yes ∧
    paragraph_2954.scope .user .liability .«自担含运输的退卡费用» s0 = .yes ∧
    paragraph_2824.scope .user .duty .«先垫运输费» s1 = .yes ∧
    paragraph_2824.scope .provider .duty .«将合理垫付运费及应退购卡费一并退至购卡账户» s1 = .yes := by
  decide +kernel

theorem change :
    let s0 := observe [.«卡账户终止注销», .«违反购卡协议», .«不同意公示变更»] [.«变更时明示并通知不接受», .«违反享淘卡章程»]
    let s1 := observe [.«购卡信息不实或不全», .«其他方式通知后三工作日仍未更正»] [.«无其他联系途径»]
    let s2 := observe [.«购卡信息不实或不全»] [.«其他方式通知后三工作日仍未更正», .«无其他联系途径»]
    paragraph_159.scope .user .duty .«立即停止购卡» s0 = .yes ∧
    paragraph_5048.scope .parties .effect .«协议终止» s0 = .no ∧
    paragraph_5081.scope .parties .effect .«协议终止» s0 = .yes ∧
    paragraph_5081.scope .provider .noDuty .«为本人或指定人保留披露对应账户资料» s0 = .yes ∧
    paragraph_3146.scope .provider .power .«暂停或终止使用功能» s0 .anyViolation = .yes ∧
    paragraph_3146.scope .provider .power .«暂停或终止使用功能» s0 .jointViolation = .no ∧
    paragraph_4961.scope .parties .effect .«协议终止» s1 = .yes ∧
    paragraph_4961.scope .parties .effect .«协议终止» s2 = .no := by
  decide +kernel

theorem remedy :
    let s0 := observe [.«未依协议或法律提供服务», .«购售卡争议», .«协商不成»] [.«协议章程另有约定»]
    let s1 := observe [.«未依协议或法律提供服务», .«协议章程另有约定», .«当事人同意»] []
    paragraph_4080.scope .user .claim .«要求及时补救» s0 = .yes ∧
    paragraph_4224.scope .parties .duty .«提交天猫供应链所在地法院诉讼» s0 = .yes ∧
    paragraph_4080.scope .user .claim .«要求及时补救» s1 = .no ∧
    paragraph_3559.scope .provider .ban .«擅自披露购买人资料» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.XiangtaoPurchase
