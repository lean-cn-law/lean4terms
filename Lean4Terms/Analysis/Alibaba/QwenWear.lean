import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWear
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6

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
    paragraph_2727.scope .user .duty .«解绑前保存或备份全部数据» s0 = .yes ∧
    paragraph_2727.scope .provider .effect .«自动恢复出厂并删除原设备数据» s0 = .no ∧
    paragraph_3476.scope .user .effect .«同步注销千问账号» s0 = .no ∧
    paragraph_3627.scope .user .effect .«同步注销关联穿戴账号且不可恢复» s0 = .no ∧
    paragraph_17633.scope .provider .noDuty .«提供备份» s0 = .yes ∧
    paragraph_2727.scope .provider .effect .«自动恢复出厂并删除原设备数据» s1 = .yes ∧
    paragraph_3476.scope .user .effect .«删除关联穿戴数据权益内容» s1 = .no := by
  decide +kernel

theorem exit :
    let s0 := observe [.«已注销穿戴账号», .«已删除克隆音色», .«千问账号事项»] [.«法定强制留存», .«本协议未约定»]
    let s1 := observe [.«已注销千问账号», .«法定强制留存»] []
    paragraph_3476.scope .user .effect .«同步注销千问账号» s0 = .yes ∧
    paragraph_3842.scope .parties .priority .«依千问用户协议和夸克账号注销协议» s0 = .no ∧
    paragraph_9515.scope .provider .duty .«九十日内清相关声纹» s0 = .yes ∧
    paragraph_3627.scope .user .effect .«穿戴数据权益内容无法单独恢复» s1 = .yes ∧
    paragraph_9515.scope .provider .duty .«九十日内清相关声纹» s1 = .no := by
  decide +kernel

theorem trade :
    let s0 := observe [.«商用生成物中第三方权利元素», .«使用人工智能类服务», .«遵约守法»] [.«平台及权利人书面同意», .«平台另行书面授权»]
    let s1 := observe [.«平台及权利人书面同意»] [.«平台另行书面授权»]
    paragraph_10752.scope .user .duty .«另获权利人授权» s0 (toward := some .external) = .yes ∧
    paragraph_13399.scope .user .effect .«输入输出权益归用户或合法权利人» s0 = .yes ∧
    paragraph_13536.scope .user .ban .«商用AI生成内容» s0 = .yes ∧
    paragraph_14859.scope .user .ban .«商用产品服务» s0 = .yes ∧
    paragraph_13536.scope .user .ban .«商用AI生成内容» s1 = .no ∧
    paragraph_14859.scope .user .ban .«商用产品服务» s1 = .yes := by
  decide +kernel

theorem review :
    let s0 := observe
      [.«收到违法违规举报», .«按认定处理», .«已关闭第三方应用», .«第三方应用争议», .«无法有效行权»]
      [.«发现违法违规», .«双方另有明确约定»]
    let s1 := observe [.«双方另有明确约定», .«违反淘宝规定被淘宝终止服务»] []
    paragraph_17439.scope .provider .power .«不通知即删屏» s0 = .yes ∧
    paragraph_19159.scope .external .effect .«无法继续获取数据» s0 (toward := some .user) = .yes ∧
    paragraph_19305.scope .user .permission .«经客服请求协助转达» s0 = .yes ∧
    paragraph_20597.scope .user .ban .«撤销认可» s0 = .yes ∧
    paragraph_20597.scope .provider .noDuty .«另征同意» s0 = .yes ∧
    paragraph_20597.scope .user .ban .«撤销认可» s1 = .no ∧
    paragraph_22175.scope .provider .power .«立即终止并按平台规则惩罚» s1 = .yes := by
  decide +kernel

theorem limits :
    let s0 := observe [.«因协议或使用致损», .«因遗失损坏超期或清除等未上传或丢失», .«故意或重大过失致损», .«平台存在过错»] [.«生效司法裁判»]
    let s1 := observe [.«因协议或使用致损», .«生效司法裁判»] []
    paragraph_21595.scope .provider .disclaimer .«因协议或使用所致数据丢失泄露及各类赔偿责任» s0 = .yes ∧
    paragraph_21737.scope .provider .disclaimer .«无过错范围内无法上传或丢失责任» s0 = .no ∧
    paragraph_21839.scope .provider .liability .«依法担责» s0 = .yes ∧
    paragraph_21595.scope .provider .disclaimer .«因协议或使用所致数据丢失泄露及各类赔偿责任» s1 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenWear
