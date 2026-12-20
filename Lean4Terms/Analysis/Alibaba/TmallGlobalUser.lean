import Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Services.Observed20261219H62b98792.Agreement

namespace Lean4Terms.Analysis.Alibaba.TmallGlobalUser
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallGlobal.CN.Services.Observed20261219H62b98792

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem duration :
    let s0 := observe [.«连续三年未登录天猫国际»] [.«连续三十年未登录天猫国际», .«天猫国际登录名实际注销»]
    let s1 := observe [.«连续三年未登录天猫国际», .«连续三十年未登录天猫国际», .«天猫国际登录名实际注销»] []
    paragraph_8710.scope .provider .possibility .«注销天猫国际登录名» s0 = .yes ∧
    paragraph_8761.scope .provider .possibility .«注销天猫国际登录名» s0 .wordDuration = .yes ∧
    paragraph_8761.scope .provider .possibility .«注销天猫国际登录名» s0 .digitDuration = .no ∧
    paragraph_8710.scope .user .effect .«无法再登录天猫国际且服务终止» s0 = .no ∧
    paragraph_8761.scope .provider .possibility .«注销天猫国际登录名» s1 .digitDuration = .yes ∧
    paragraph_8710.scope .user .effect .«无法再登录天猫国际且服务终止» s1 = .yes := by
  decide +kernel

theorem mailProvider :
    let s0 := observe [.«邮箱不存在或无法收信»] [.«无其他联系方式»]
    let s1 := observe [.«邮箱不存在或无法收信», .«其他方式已通知更改邮箱»] [.«无其他联系方式», .«三工作日内未换有效邮箱»]
    let s2 := observe [.«邮箱不存在或无法收信», .«其他方式已通知更改邮箱», .«三工作日内未换有效邮箱»] [.«无其他联系方式»]
    let s3 := observe [.«邮箱不存在或无法收信», .«无其他联系方式»] [.«其他方式已通知更改邮箱»]
    paragraph_29168.scope .provider .power .«直接解约及永久冻结网站权限» s0 = .unknown ∧
    paragraph_29168.scope .provider .power .«直接解约及永久冻结网站权限» s1 = .no ∧
    paragraph_28287.scope .provider .power .«暂冻或永久注销站内权限» s1 = .yes ∧
    paragraph_29168.scope .provider .power .«直接解约及永久冻结网站权限» s2 = .yes ∧
    paragraph_29168.scope .provider .power .«直接解约及永久冻结网站权限» s3 = .yes := by
  decide +kernel

theorem suspicion :
    let s0 := observe [.«涉嫌违反法律协议或规则», .«因此致公司损失被索赔或受罚»] [.«实际违反法律协议或规则»]
    let s1 := observe [.«涉嫌违反法律协议或规则»] [.«因此致公司损失被索赔或受罚»]
    paragraph_17321.scope .user .liability .«赔偿公司损失或费用含合理律师费» s0 = .yes ∧
    paragraph_17418.scope .user .liability .«赔偿公司损失或费用含合理律师费» s0 = .no ∧
    paragraph_17321.scope .user .liability .«赔偿公司损失或费用含合理律师费» s1 = .no ∧
    paragraph_17418.scope .user .liability .«赔偿公司损失或费用含合理律师费» s1 = .no := by
  decide +kernel

theorem dispute :
    let s0 := observe [.«公司或获授权或双方同意第三方», .«用户不可撤销授权», .«会员间网站交易争议», .«对方提交调处»] [.«调处决定已作出且未在限期内执行»]
    let s1 := observe [.«已作调处决定», .«调处决定已作出且未在限期内执行», .«因调处受损»] []
    paragraph_10188.scope .provider .power .«单方判断并作调处决定» s0 = .yes ∧
    paragraph_24771.scope .group .power .«调整订单状态或指令支付机构向一方或双方支付全部或部分争议款» s0 = .yes ∧
    paragraph_24771.scope .provider .power .«直接动用支付账户款项执行» s0 = .no ∧
    paragraph_24771.scope .provider .power .«直接动用支付账户款项执行» s1 = .yes ∧
    paragraph_24771.scope .provider .noDuty .«直接动用支付账户款项执行» s1 = .yes ∧
    paragraph_24771.scope .provider .duty .«直接动用支付账户款项执行» s1 = .unknown ∧
    paragraph_25789.scope .user .duty .«自行向受益人索偿» s1 = .yes := by
  decide +kernel

theorem accountNotContract :
    let s0 := observe [.«账户已终止»] [.«双方合同关系已终止»]
    let s1 := observe [.«双方合同关系已终止»] [.«账户已终止», .«天猫国际站内权限已永久冻结»]
    let s2 := observe [.«双方合同关系已终止», .«天猫国际站内权限已永久冻结»] []
    paragraph_30053.scope .provider .noDuty .«为用户保留或披露账户信息» s0 = .yes ∧
    paragraph_30633.scope .provider .power .«继续保存用户信息及使用期间全部交易信息» s0 = .no ∧
    paragraph_30053.scope .provider .noDuty .«为用户保留或披露账户信息» s1 = .no ∧
    paragraph_30633.scope .provider .power .«继续保存用户信息及使用期间全部交易信息» s1 = .yes ∧
    paragraph_30053.scope .provider .noDuty .«为用户保留或披露账户信息» s2 = .yes ∧
    paragraph_30633.scope .provider .power .«继续保存用户信息及使用期间全部交易信息» s2 = .yes ∧
    paragraph_30633.scope .provider .duty .«继续保存用户信息及使用期间全部交易信息» s2 = .unknown := by
  decide +kernel

theorem performance :
    let s0 := observe [.«公司停终服务», .«此前与会员订立买卖合同», .«已部分履行»] [.«尚未实际履行»]
    let s1 := observe [.«公司停终服务», .«此前与会员订立买卖合同», .«尚未实际履行»] [.«已部分履行»]
    let s2 := observe [.«本协议所涉争议纠纷索赔含效力违约终止»] []
    paragraph_31967.scope .provider .power .«删除买卖合同及物品信息» s0 = .no ∧
    paragraph_32332.scope .provider .permission .«不删除该项交易» s0 = .yes ∧
    paragraph_32332.scope .provider .duty .«不删除该项交易» s0 = .unknown ∧
    paragraph_32332.scope .provider .power .«同时通知交易对方» s0 = .yes ∧
    paragraph_31967.scope .provider .power .«删除买卖合同及物品信息» s1 = .yes ∧
    paragraph_32332.scope .provider .permission .«不删除该项交易» s1 = .no ∧
    paragraph_33056.scope .parties .duty .«采用三名仲裁员及英语» s2 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.TmallGlobalUser
