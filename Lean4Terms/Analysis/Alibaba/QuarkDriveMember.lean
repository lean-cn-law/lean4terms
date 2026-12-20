import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Membership.Effective20250630Hb18c79f1.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkDriveMember
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Membership.Effective20250630Hb18c79f1

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem phones :
    let s0 := observe
      [.«已开通会员», .«发现同号二十四小时内至少两手机登录使用»]
      [.«同时用多个设备», .«发现同号二十四小时内超过两手机登录使用», .«超出同时两手机»]
    let s1 := observe [.«已开通会员», .«超出同时两手机», .«发现同号二十四小时内超过两手机登录使用»] []
    paragraph_3682.scope .user .ban .«同一账号同时登录多个设备» s0 .multiLogin = .yes ∧
    paragraph_3682.scope .user .ban .«同一账号同时登录多个设备» s0 .oneDeviceOneSession = .no ∧
    paragraph_3682.scope .provider .power .«自行判断决定中止或终止并保留进一步措施» s0 .atLeastTwoPhones = .yes ∧
    paragraph_3682.scope .provider .power .«自行判断决定中止或终止并保留进一步措施» s0 .moreThanTwoPhones = .no ∧
    paragraph_4464.scope .provider .effect .«视情况限制服务» s0 = .no ∧
    paragraph_4464.scope .provider .effect .«视情况限制服务» s1 = .yes ∧
    paragraph_3682.scope .provider .power .«自行判断决定中止或终止并保留进一步措施» s1 .moreThanTwoPhones = .yes := by
  decide +kernel

theorem orders :
    let s0 := observe [.«会员变更或终止», .«会员费扣款成功», .«确需退费», .«在途交易»] []
    let s1 := observe [.«会员变更或终止»] [.«在途交易»]
    paragraph_2027.scope .provider .duty .«即时提供服务» s0 = .yes ∧
    paragraph_2027.scope .provider .effect .«相关费用不退» s0 = .yes ∧
    paragraph_2027.scope .user .advice .«联系客服» s0 = .yes ∧
    paragraph_6011.scope .provider .power .«决定是否退费或扣费用为违约金» s0 = .yes ∧
    paragraph_5888.scope .provider .noDuty .«确保收到提示通知» s0 = .yes ∧
    paragraph_6011.scope .provider .power .«决定是否退费或扣费用为违约金» s1 = .no := by
  decide +kernel

theorem evidence :
    let s0 := observe
      [.«发现违反使用规范», .«无法完成验证», .«凭据泄露遗失被盗等», .«夸克法定过错导致», .«合法夸克账号», .«已开网盘», .«已充值或受赠»]
      [.«依本节处理»]
    paragraph_1359.scope .user .effect .«成为会员按记录活动享权益» s0 = .yes ∧
    paragraph_1791.scope .user .liability .«凭据泄露遗失被盗等损失» s0 = .no ∧
    paragraph_1876.scope .provider .power .«合理怀疑异常或被盗并中止服务或进一步处理» s0 = .yes ∧
    paragraph_4789.scope .provider .power .«扣除违约期间会员时长» s0 = .yes ∧
    paragraph_4836.scope .provider .effect .«未用费用作为违约金» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkDriveMember
