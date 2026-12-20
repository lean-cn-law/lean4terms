import Lean4Terms.Corporations.Alibaba.Taobao.CN.VipBenefits.Effective20260929Hb46e961e.Agreement

namespace Lean4Terms.Analysis.Alibaba.VipBenefits
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Taobao.CN.VipBenefits.Effective20260929Hb46e961e

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem upgrade :
    let s0 := observe [.«开通购物月卡», .«购物月卡体验卡», .«服务有效期内», .«首月体验完成», .«下期续费已付»] [.«距本期到期二十四小时内»]
    let s1 := observe [.«开通生活卡», .«服务有效期内», .«升级前已开自动续费», .«已升级»] [.«升级规则另定», .«主动切换», .«购物月卡体验卡»]
    paragraph_699.scope .user .permission .«依页面补差价升级» s0 = .no ∧
    paragraph_1076.scope .provider .effect .«暂不支持升级及切换下期套餐» s0 .eitherLock = .yes ∧
    paragraph_1076.scope .provider .effect .«暂不支持升级及切换下期套餐» s0 .bothLocks = .no ∧
    paragraph_9100.scope .provider .effect .«首月后依所签续费约定续开购物年卡» s0 = .yes ∧
    paragraph_699.scope .user .permission .«依页面补差价升级» s1 = .yes ∧
    paragraph_699.scope .provider .effect .«新期限从原开通日起算» s1 = .yes ∧
    paragraph_699.scope .provider .effect .«新权益自升级生效» s1 = .yes ∧
    paragraph_884.scope .provider .effect .«按升级后套餐续下期» s1 = .yes ∧
    paragraph_2437.scope .provider .effect .«不含天天红包» s1 = .yes ∧
    paragraph_3612.scope .provider .effect .«不含售后保障包» s1 = .yes := by
  decide +kernel

theorem discount :
    let s0 := observe [.«交易成功后发起退款», .«上月折扣交易成功», .«本月发起并完成退款»] [.«交易成功前已退款成功»]
    let s1 := observe [.«交易成功前已退款成功», .«部分共享月限额商品商家», .«服务有效期内»] [.«交易成功后发起退款»]
    paragraph_2213.scope .provider .effect .«回补扣减当月额度» s0 = .no ∧
    paragraph_2213.scope .provider .effect .«不回补优惠额度» s0 = .yes ∧
    paragraph_2343.scope .provider .effect .«回补扣减当月额度» s0 = .yes ∧
    paragraph_2343.scope .provider .effect .«原月额度已过期不能再用» s0 = .yes ∧
    paragraph_2213.scope .provider .effect .«回补扣减当月额度» s1 = .yes ∧
    paragraph_2213.scope .provider .effect .«不回补优惠额度» s1 = .no ∧
    paragraph_1488.scope .provider .effect .«共用每月五百元上限» s1 = .yes ∧
    paragraph_1488.scope .provider .effect .«折扣总额无限制» s1 = .no := by
  decide +kernel

theorem packet :
    let s0 := observe [.«红包在原期限后一天内退回», .«多阶段付款», .«预售», .«与通用红包通用规则不一致»] [.«红包超过原期限一天后退回»]
    let s1 := observe [.«影视会员或车秒贷», .«红包超过原期限一天后退回»] []
    paragraph_3387.scope .provider .effect .«原期限后一天内有效» s0 = .yes ∧
    paragraph_3387.scope .provider .effect .«红包直接失效» s0 = .no ∧
    paragraph_3175.scope .provider .effect .«不支持天天红包» s0 = .unknown ∧
    paragraph_2821.scope .provider .priority .«本规则优先» s0 = .yes ∧
    paragraph_3387.scope .provider .effect .«红包直接失效» s1 = .yes ∧
    paragraph_3175.scope .provider .effect .«不支持天天红包» s1 = .yes := by
  decide +kernel

theorem assistance :
    let s0 := observe
      [.«有保障包套餐», .«商家未积极解决», .«淘宝天猫购物商品问题», .«已提供有效凭证», .«核实凭证有效», .«特殊情形», .«换修补发等无法二十四小时内实际解决»]
      [.«个别特殊类目», .«虚拟类目»]
    let s1 := observe [.«有保障包套餐», .«商家未积极解决», .«存在涂改增删编辑痕迹»] [.«特殊情形», .«核实凭证有效»]
    paragraph_3631.scope .user .claim .«专属客服跟进» s0 = .yes ∧
    paragraph_3631.scope .user .claim .«二十四小时内处理完结» s0 = .no ∧
    paragraph_3924.scope .provider .duty .«二十四小时内跟进给结果» s0 = .no ∧
    paragraph_4055.scope .provider .effect .«属时限例外» s0 = .yes ∧
    paragraph_4083.scope .provider .duty .«依场景和争议规则提供仅退款或退货退款等» s0 = .yes ∧
    paragraph_3867.scope .provider .effect .«视为无效凭证» s1 = .yes ∧
    paragraph_3924.scope .provider .duty .«二十四小时内跟进给结果» s1 = .yes ∧
    paragraph_4083.scope .provider .duty .«依场景和争议规则提供仅退款或退货退款等» s1 = .no := by
  decide +kernel

theorem shipment :
    let s0 := observe
      [.«自行寄件已垫付», .«发起退货三个月内申请», .«官方上门取件未覆盖», .«付款时失去会员身份»]
      [.«申请与退货发起同会员周期», .«符合权益条件»]
    let s1 := observe [.«官方上门取件未覆盖», .«自行寄件», .«自行寄件已垫付», .«符合权益条件», .«核实完毕», .«天猫超市退货另约»] []
    let s2 := observe [.«列明五地收货», .«大陆境外收货», .«退货»] [.«飞猪饿了么一六八八盒马闲鱼阿里拍卖等其他平台», .«淘鲜达或送礼物等特殊场景»]
    paragraph_5150.scope .user .permission .«自寄垫付后申请红包补贴» s0 = .yes ∧
    paragraph_5314.scope .provider .effect .«不支持自寄补贴» s0 = .yes ∧
    paragraph_6026.scope .provider .effect .«不可再使用运费权益» s0 = .yes ∧
    paragraph_6512.scope .provider .duty .«以购物红包返还垫付运费并以展示为期» s0 = .no ∧
    paragraph_4679.scope .user .effect .«属运费指定方式» s1 = .yes ∧
    paragraph_6512.scope .provider .duty .«以购物红包返还垫付运费并以展示为期» s1 = .yes ∧
    paragraph_6276.scope .provider .priority .«天猫超市另约优先» s1 = .yes ∧
    paragraph_6276.scope .provider .possibility .«支持使用运费权益» s2 = .yes ∧
    paragraph_6276.scope .provider .effect .«不支持使用运费权益» s2 = .no := by
  decide +kernel

theorem risk :
    let s0 := observe [.«任一身份行为字段相似», .«同一用户»] [.«合理判定现有或曾有不当行为», .«因用户不当行为采取处理措施»]
    let s1 := observe [.«合理判定现有或曾有不当行为», .«因用户不当行为采取处理措施», .«失去会员身份»] []
    paragraph_7419.scope .provider .effect .«认定同一用户» s0 = .yes ∧
    paragraph_7419.scope .user .ban .«以多个淘宝账号取得使用权益» s0 = .yes ∧
    paragraph_7763.scope .provider .power .«终止或中止服务» s0 = .no ∧
    paragraph_7902.scope .provider .effect .«不予退还已付会员费» s0 = .no ∧
    paragraph_7763.scope .provider .power .«取消或撤回已取用权益含撤销交易» s1 = .yes ∧
    paragraph_7902.scope .provider .noDuty .«就此赔偿或补偿» s1 = .yes ∧
    paragraph_8448.scope .provider .effect .«同步失去会员权益» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.VipBenefits
