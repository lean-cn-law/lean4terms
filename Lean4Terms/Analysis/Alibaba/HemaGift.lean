import Lean4Terms.Corporations.Alibaba.Hema.CN.GiftCard.Observed20261219H9fb05c3c.Agreement

namespace Lean4Terms.Analysis.Alibaba.HemaGift
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Hema.CN.GiftCard.Observed20261219H9fb05c3c

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem threeRoutes :
    let s0 := observe [.«使用本凭证购物退货», .«原凭证存在», .«购买人有其他同类凭证»] [.«退款后超单张限额»]
    let s1 := observe [.«使用本凭证购物退货», .«原凭证存在», .«退款后超单张限额», .«购买人有其他同类凭证»] []
    let s2 := observe [.«使用本凭证购物退货»] [.«原凭证存在», .«购买人有其他同类凭证»]
    let s3 := observe [.«使用本凭证购物退货»] [.«原凭证存在»]
    paragraph_2499.scope .provider .duty .«退回使用人绑定原凭证» s0 = .yes ∧
    paragraph_2499.scope .provider .duty .«退到购买人其他同类凭证» s0 = .no ∧
    paragraph_2499.scope .provider .duty .«退到使用人盒马账户余额» s0 = .no ∧
    paragraph_2499.scope .provider .duty .«退到购买人其他同类凭证» s1 = .yes ∧
    paragraph_2499.scope .provider .duty .«退回使用人绑定原凭证» s1 = .no ∧
    paragraph_2499.scope .provider .duty .«退到使用人盒马账户余额» s2 = .yes ∧
    paragraph_2499.scope .provider .duty .«退到使用人盒马账户余额» s3 = .unknown ∧
    paragraph_2499.scope .provider .duty .«退到购买人其他同类凭证» s3 = .unknown := by
  decide +kernel

theorem ownerAndUser :
    let s0 := observe [.«本凭证售出», .«购买人与使用人不同», .«购买人办理退回», .«申请退回凭证», .«虚拟凭证»] []
    let s1 := observe [.«购买人办理退回», .«原购买银行账户已注销», .«已提供本人其他银行账户»] []
    paragraph_753.scope .user .effect .«附带权益仅归购买人» s0 = .yes ∧
    paragraph_753.scope .user .effect .«使用人视为已获购买人合法授权» s0 = .yes ∧
    paragraph_2931.scope .user .duty .«提交使用人签字同意书及有效身份证复印件» s0 = .yes ∧
    paragraph_3013.scope .user .duty .«出示交还原始发票原件及付款凭证» s0 = .yes ∧
    paragraph_3271.scope .provider .duty .«银行转账至原购买银行账户» s0 = .unknown ∧
    paragraph_3271.scope .provider .duty .«退至购买人提供的本人其他银行账户» s1 = .yes ∧
    paragraph_3271.scope .provider .duty .«银行转账至原购买银行账户» s1 = .no := by
  decide +kernel

theorem reissue :
    let s0 := observe [.«已激活», .«已绑定本人盒马账户», .«凭证因此无法使用», .«备齐有效身份证购买凭证及原凭证», .«使用人盒马账户不可用»] []
    let s1 := observe [.«凭证因此无法使用», .«使用人盒马账户不可用»] [.«备齐有效身份证购买凭证及原凭证»]
    paragraph_2031.scope .user .ban .«重新绑定凭证» s0 = .yes ∧
    paragraph_2761.scope .user .permission .«到适用线下门店办理补发» s0 = .yes ∧
    paragraph_2649.scope .provider .effect .«不受理挂失且遗失不补» s0 = .yes ∧
    paragraph_2761.scope .user .permission .«到适用线下门店办理补发» s1 = .no := by
  decide +kernel

theorem fees :
    let s0 := observe
      [.«符合法律法规», .«留存身份相符», .«已交原票及付款凭证», .«从未消费该凭证», .«满足身份证明及留存要求», .«符合相应实体或虚拟办理条件», .«已满足异人同意条件或同一人»]
      []
    let s1 := observe [.«符合法律法规»] [.«从未消费该凭证», .«公司终止该凭证业务»]
    let s2 := observe [.«符合法律法规», .«公司终止该凭证业务»] [.«从未消费该凭证»]
    paragraph_2874.scope .provider .permission .«提供免手续费退回» s0 = .yes ∧
    paragraph_2874.scope .provider .duty .«提供免手续费退回» s0 = .unknown ∧
    paragraph_2874.scope .provider .permission .«提供免手续费退回» s1 = .no ∧
    paragraph_2874.scope .provider .permission .«提供免手续费退回» s2 = .yes := by
  decide +kernel

theorem twoMoneyThresholds :
    let s0 := observe [.«单次购买至少一万元», .«购买人为个人»] [.«单位单次至少五千元», .«个人单次至少五万元», .«非现场购买»]
    let s1 := observe [.«非现场购买»] [.«单次购买至少一万元»]
    paragraph_966.scope .user .duty .«购买人及代理人出具有效身份证件并留姓名或单位名证件号及联系方式» s0 = .yes ∧
    paragraph_1215.scope .provider .effect .«不收现金» s0 = .no ∧
    paragraph_966.scope .user .duty .«购买人及代理人出具有效身份证件并留姓名或单位名证件号及联系方式» s1 = .no ∧
    paragraph_1215.scope .provider .effect .«不收现金» s1 = .yes := by
  decide +kernel

theorem changes :
    let s0 := observe [.«拟调整使用范围», .«因调整范围要求退回», .«不接受修改», .«因修改要求退回»] []
    paragraph_1850.scope .provider .duty .«调整前在应用规则中心公示» s0 = .yes ∧
    paragraph_1850.scope .user .effect .«仍适用通常退回条款» s0 = .yes ∧
    paragraph_3712.scope .user .power .«选择是否继续购买使用» s0 = .yes ∧
    paragraph_3712.scope .user .effect .«仍适用通常退回条款» s0 = .yes ∧
    paragraph_2874.scope .provider .permission .«提供免手续费退回» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.HemaGift
