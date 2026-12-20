import Lean4Terms.Corporations.Alibaba.Quark.CN.LearningMembership.Effective20230606H8bf8a5a4.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkStudyMember
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.LearningMembership.Effective20230606H8bf8a5a4

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem classroom :
    let s0 := observe
      [.«已开通会员», .«成为学习会员», .«使用学习会员服务过程中产生知识产权», .«公司事先书面许可», .«优惠课程购买成功», .«有独立单项或子服务规定»]
      []
    paragraph_1612.scope .user .effect .«学习与网盘会员独立且只获学习会员权限» s0 = .yes ∧
    paragraph_3088.scope .provider .priority .«期限规则» s0 = .yes ∧
    paragraph_4287.scope .provider .effect .«享有全部商业性权利» s0 = .yes ∧
    paragraph_4533.scope .provider .effect .«不退款» s0 = .yes ∧
    paragraph_5185.scope .anyone .ban .«任意下载复制含录屏翻录改编课程等超范围使用» s0 = .no ∧
    paragraph_5666.scope .user .ban .«用会员内容片段作衍生创作贺卡屏保桌面教学研究商业开发推广» s0 = .yes := by
  decide +kernel

theorem multi :
    let s0 := observe
      [.«已开通会员», .«发现同号二十四小时内至少三设备登录使用», .«账号密码被未经授权使用»]
      [.«立即通知», .«发现同号二十四小时内超过三设备登录使用»]
    let s1 := observe [.«账号密码被未经授权使用», .«立即通知»] []
    paragraph_4168.scope .user .ban .«同一账号同时登录多个设备» s0 = .yes ∧
    paragraph_4168.scope .provider .power .«自行判断决定中止或终止并保留进一步措施» s0 .atLeastThreeDevices = .yes ∧
    paragraph_4168.scope .provider .power .«自行判断决定中止或终止并保留进一步措施» s0 .moreThanThreeDevices = .no ∧
    paragraph_4408.scope .user .effect .«视为本人行为» s0 = .yes ∧
    paragraph_4408.scope .user .effect .«视为本人行为» s1 = .no := by
  decide +kernel

theorem paid :
    let s0 := observe [.«会员变更或终止», .«在途交易», .«会员费扣款成功», .«特殊问题»] []
    paragraph_1981.scope .provider .effect .«相关费用不退» s0 = .yes ∧
    paragraph_5945.scope .user .permission .«联系客服» s0 = .yes ∧
    paragraph_6788.scope .provider .effect .«已收费用不退» s0 = .yes ∧
    paragraph_6803.scope .provider .power .«决定是否退费或扣费用为违约金» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkStudyMember
