import Lean4Terms.Corporations.Alibaba.QwenWear.CN.JulyServices.Effective20251212H85120724.Agreement

namespace Lean4Terms.Analysis.Alibaba.JulyWear
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.JulyServices.Effective20251212H85120724

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem unpair :
    let s0 := observe [.«拟解绑», .«已解除绑定»] [.«再绑定其他设备», .«已注销千问账号», .«已注销穿戴账号»]
    let s1 := observe [.«已解除绑定», .«再绑定其他设备»] [.«已注销穿戴账号»]
    paragraph_2718.scope .user .duty .«解绑前保存或备份全部数据» s0 = .yes ∧
    paragraph_2718.scope .provider .effect .«自动恢复出厂并删除原设备数据» s0 = .no ∧
    paragraph_3463.scope .user .effect .«同步注销千问账号» s0 = .no ∧
    paragraph_3613.scope .user .effect .«同步注销关联穿戴账号且不可恢复» s0 = .no ∧
    paragraph_16224.scope .provider .noDuty .«提供备份» s0 = .yes ∧
    paragraph_2718.scope .provider .effect .«自动恢复出厂并删除原设备数据» s1 = .yes ∧
    paragraph_3463.scope .user .effect .«删除关联穿戴数据权益内容» s1 = .no := by
  decide +kernel

theorem exit :
    let s0 := observe [.«已注销穿戴账号», .«已删除克隆音色», .«千问账号事项»] [.«法定强制留存», .«本协议未约定»]
    let s1 := observe [.«已注销千问账号», .«法定强制留存»] []
    paragraph_3463.scope .user .effect .«同步注销千问账号» s0 = .yes ∧
    paragraph_3826.scope .parties .priority .«依千问用户协议和夸克账号注销协议» s0 = .no ∧
    paragraph_9483.scope .provider .duty .«九十日内清相关声纹» s0 = .yes ∧
    paragraph_3613.scope .user .effect .«穿戴数据权益内容无法单独恢复» s1 = .yes ∧
    paragraph_9483.scope .provider .duty .«九十日内清相关声纹» s1 = .no := by
  decide +kernel

theorem trade :
    let s0 := observe [.«商用生成物中第三方权利元素», .«使用人工智能类服务», .«遵约守法»] [.«平台及权利人书面同意», .«平台另行书面授权»]
    let s1 := observe [.«平台及权利人书面同意»] [.«平台另行书面授权»]
    paragraph_9971.scope .user .duty .«另获权利人授权» s0 (toward := some .external) = .yes ∧
    paragraph_12021.scope .user .effect .«输入输出权益归用户或合法权利人» s0 = .yes ∧
    paragraph_12158.scope .user .ban .«商用AI生成内容» s0 = .yes ∧
    paragraph_13480.scope .user .ban .«商用产品服务» s0 = .yes ∧
    paragraph_12158.scope .user .ban .«商用AI生成内容» s1 = .no ∧
    paragraph_13480.scope .user .ban .«商用产品服务» s1 = .yes := by
  decide +kernel

theorem review :
    let s0 := observe
      [.«收到违法违规举报», .«按认定处理», .«已关闭第三方应用», .«第三方应用争议», .«无法有效行权»]
      [.«发现违法违规», .«双方另有明确约定»]
    let s1 := observe [.«双方另有明确约定», .«违反淘宝规定被淘宝终止服务»] []
    paragraph_16031.scope .provider .power .«不通知即删屏» s0 = .yes ∧
    paragraph_17740.scope .external .effect .«无法继续获取数据» s0 (toward := some .user) = .yes ∧
    paragraph_17886.scope .user .permission .«经客服请求协助转达» s0 = .yes ∧
    paragraph_19172.scope .user .ban .«撤销认可» s0 = .yes ∧
    paragraph_19172.scope .provider .noDuty .«另征同意» s0 = .yes ∧
    paragraph_19172.scope .user .ban .«撤销认可» s1 = .no ∧
    paragraph_20557.scope .provider .power .«立即终止并按平台规则惩罚» s1 = .yes := by
  decide +kernel

theorem automatic :
    let s0 := observe [.«触发条件达成», .«纯自动决定», .«运动健康关闭»] [.«重大影响权益»]
    let s1 := observe [.«纯自动决定», .«重大影响权益»] []
    paragraph_9733.scope .provider .effect .«主动执行相应操作» s0 = .yes ∧
    paragraph_9733.scope .user .permission .«任务中心随时查改暂停关闭删除» s0 = .yes ∧
    paragraph_9733.scope .user .permission .«随时拒绝决定» s0 = .no ∧
    paragraph_11489.scope .provider .duty .«停为运动健康采相关信息» s0 = .yes ∧
    paragraph_9733.scope .user .permission .«联系人工介入» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.JulyWear
