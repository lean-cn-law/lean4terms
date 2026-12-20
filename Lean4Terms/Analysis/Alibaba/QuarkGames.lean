import Lean4Terms.Corporations.Alibaba.QuarkGames.CN.Services.Effective20230606He1fbcc2b.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkGames
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QuarkGames.CN.Services.Effective20230606He1fbcc2b

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem attribution :
    let s0 := observe
      [.«道具等有效期满», .«游戏技术原因», .«解封后», .«封号期间道具已过期»]
      [.«不可抗力», .«可归责夸克», .«同时归责夸克与游戏技术»]
    paragraph_4062.scope .user .effect .«期满自动失效» s0 = .yes ∧
    paragraph_4062.scope .provider .power .«拒绝退款» s0 .eitherAttribution = .no ∧
    paragraph_4062.scope .provider .power .«拒绝退款» s0 .jointAttribution = .yes ∧
    paragraph_12611.scope .user .effect .«无法使用已过期道具» s0 = .yes := by
  decide +kernel

theorem signal :
    let s0 := observe [.«游戏数据和表现异常», .«游戏数据异常», .«用户数据异常», .«合理解释»] [.«影响公平», .«充分举证»]
    paragraph_11326.scope .user .effect .«属七点四行为» s0 = .no ∧
    paragraph_12419.scope .provider .power .«依数据和表现异常判断外挂或作弊硬件» s0 = .yes ∧
    paragraph_12077.scope .provider .power .«暂时或永久封游戏账号» s0 = .unknown ∧
    paragraph_14129.scope .user .permission .«充分举证» s0 = .yes ∧
    paragraph_14129.scope .user .effect .«被认定违约» s0 .eitherResponseMissing = .yes ∧
    paragraph_14129.scope .user .effect .«被认定违约» s0 .bothResponsesMissing = .no := by
  decide +kernel

theorem expiry :
    let s0 := observe [.«七点四任一行为», .«已依约封号», .«封号期间», .«道具等有有效期»] [.«道具等有效期满»]
    let s1 := observe [.«道具等有效期满», .«可归责夸克»] [.«不可抗力»]
    paragraph_10988.scope .provider .power .«公告结果» s0 = .yes ∧
    paragraph_12077.scope .provider .power .«暂时或永久封游戏账号» s0 = .yes ∧
    paragraph_12500.scope .provider .power .«按违规情节定封号期间» s0 = .yes ∧
    paragraph_12564.scope .user .possibility .«不能使用虚拟币装备道具等» s0 = .yes ∧
    paragraph_12611.scope .user .possibility .«封号期间道具等到期» s0 = .yes ∧
    paragraph_4062.scope .user .effect .«期满自动失效» s0 = .no ∧
    paragraph_4062.scope .user .effect .«期满自动失效» s1 = .no := by
  decide +kernel

theorem pay :
    let s0 := observe
      [.«法币购买或兑换币道具物品或增值服务», .«充值购买兑换交易取消», .«虚拟币不足», .«参加营销活动», .«协议终止», .«存续期产生的订单»]
      [.«另有法律强制规定», .«后续增加», .«已注销夸克账号»]
    paragraph_3488.scope .user .effect .«不可退还或兑法币» s0 = .yes ∧
    paragraph_3763.scope .user .possibility .«获得可提现奖励» s0 = .yes ∧
    paragraph_4519.scope .provider .power .«扣除对应已发虚拟币» s0 = .yes ∧
    paragraph_4519.scope .provider .power .«后续增加时优先扣不足部分» s0 = .no ∧
    paragraph_15436.scope .provider .power .«依终止事由自行决定退回未耗费用或扣相关费用为违约金» s0 = .yes ∧
    paragraph_3065.scope .user .effect .«清除游戏数据及相关收益» s0 = .no := by
  decide +kernel

theorem verified :
    let s0 := observe [.«未通过实名验证»] [.«系统判断未成年», .«已纳入防沉迷»]
    paragraph_5505.scope .user .noDuty .«再提供身份资料» s0 = .unknown ∧
    paragraph_5866.scope .provider .power .«纳入防沉迷并采取措施» s0 = .no ∧
    paragraph_5904.scope .provider .power .«纳入防沉迷并采取措施» s0 = .yes ∧
    paragraph_6258.scope .provider .power .«注销或删除游戏账号及数据» s0 = .no := by
  decide +kernel

theorem visitor :
    let s0 := observe [.«已尽善意管理», .«设备系统故障所致», .«第三方所致», .«第三方服务争议»] [.«夸克书面许可», .«相反证明»]
    let s1 := observe [.«设备系统故障所致»] [.«已尽善意管理»]
    paragraph_6905.scope .provider .disclaimer .«第三方内容服务保证及争议损失责任» s0 = .yes ∧
    paragraph_7112.scope .provider .liability .«在法律约定范围内承担相应责任» s0 = .yes ∧
    paragraph_7395.scope .provider .disclaimer .«中断数据丢失等履约障碍违约责任» s0 = .yes ∧
    paragraph_8794.scope .userOrThird .ban .«用自动化等工具接入» s0 = .yes ∧
    paragraph_12911.scope .provider .permission .«全球免费非独家多层再许可» s0 .common .upload = .yes ∧
    paragraph_7395.scope .provider .disclaimer .«中断数据丢失等履约障碍违约责任» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkGames
