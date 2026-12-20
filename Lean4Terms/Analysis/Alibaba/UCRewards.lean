import Lean4Terms.Corporations.Alibaba.UC.CN.Rewards.Effective20251002H59fa208c.Agreement

namespace Lean4Terms.Analysis.Alibaba.UCRewards
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.UC.CN.Rewards.Effective20251002H59fa208c

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem identity :
    let s0 := observe [.«任一身份相关信息相同或相似», .«同设备多账号»] [.«不正当或舞弊参与»]
    let s1 := observe [.«同账号多设备», .«同账号设备超量»] [.«同设备多账号», .«同设备账号超量»]
    paragraph_761.scope .user .effect .«视为同一用户» s0 = .yes ∧
    paragraph_761.scope .user .effect .«新用户» s0 = .unknown ∧
    paragraph_940.scope .provider .effect .«视为敏感行为» s0 .countMany = .yes ∧
    paragraph_940.scope .provider .effect .«视为敏感行为» s0 .countExcess = .unknown ∧
    paragraph_940.scope .provider .duty .«撤销参与资格» s0 = .no ∧
    paragraph_3426.scope .user .effect .«属不正当或舞弊» s0 = .unknown ∧
    paragraph_940.scope .provider .effect .«视为敏感行为» s1 .countMany = .yes ∧
    paragraph_940.scope .provider .effect .«视为敏感行为» s1 .countExcess = .yes := by
  decide +kernel

theorem zero :
    let s0 := observe
      [.«无门槛奖励», .«在可申请时间已申请», .«提现有效期内», .«已绑支付宝»]
      [.«已按指示向好友分享链接», .«税前金额达要求», .«有门槛奖励»]
    let s1 := observe [.«无门槛奖励», .«在可申请时间已申请», .«提现有效期内», .«已绑支付宝», .«已按指示向好友分享链接»] []
    paragraph_1389.scope .user .permission .«一次性提至支付宝» s0 = .no ∧
    paragraph_1540.scope .user .permission .«一次性提至支付宝» s0 .noThresholdAmount = .no ∧
    paragraph_1540.scope .user .permission .«一次性提至支付宝» s0 .noExtraSteps = .yes ∧
    paragraph_1540.scope .user .permission .«一次性提至支付宝» s1 .noThresholdAmount = .yes ∧
    paragraph_1540.scope .user .permission .«一次性提至支付宝» s1 .noExtraSteps = .yes := by
  decide +kernel

theorem timing :
    let s0 := observe [.«总则已更新公布», .«公布具体规则调整», .«已发起提现申请», .«发生特殊延迟»] []
    paragraph_435.scope .provider .effect .«公布之日起七日后生效» s0 = .yes ∧
    paragraph_4027.scope .organizer .effect .«公布后生效» s0 = .yes ∧
    paragraph_1705.scope .provider .duty .«两至七工作日内到账周末法定假日顺延» s0 = .yes := by
  decide +kernel

theorem host :
    let s0 := observe [.«第三方主办», .«经公司或关联方许可», .«具体规则声明适用», .«参与活动作品», .«发现活动作品违法违策或侵权»] []
    let s1 := observe [.«第三方主办», .«经公司或关联方许可»] [.«具体规则声明适用», .«公司主办», .«关联公司主办»]
    paragraph_93.scope .parties .effect .«适用活动总则» s0 = .yes ∧
    paragraph_2840.scope .organizer .power .«删除作品» s0 = .yes ∧
    paragraph_3089.scope .user .effect .«有权并同意授予主办方和关联方全球永久不可撤销免费可转授权使用存储发布传播表演展示等» s0 .common .upload = .yes ∧
    paragraph_93.scope .parties .effect .«适用活动总则» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.UCRewards
