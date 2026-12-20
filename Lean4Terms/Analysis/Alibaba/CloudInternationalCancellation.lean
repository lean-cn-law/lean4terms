import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Cancellation.Updated20260320H5aa578a0.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudInternationalCancellation
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Cancellation.Updated20260320H5aa578a0

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem standard :
    let s0 := observe [.«正式提交注销申请», .«收到注销申请», .«正在自动核查», .«发现费用未结清»] [.«注销核查通过», .«确认符合全部注销条件»]
    paragraph_1955.scope .parties .effect .«注销协议生效» s0 = .no ∧
    paragraph_2794.scope .provider .effect .«自动核查不能强制停止» s0 = .yes ∧
    paragraph_2794.scope .provider .effect .«自动删除账号» s0 = .no ∧
    paragraph_3148.scope .provider .effect .«提示错误自动终止且不自动恢复» s0 = .yes := by
  decide +kernel

theorem usParty :
    let s0 := observe [.«提前一个月通过工单书面通知», .«声明迁至本地», .«主动注销完成»] [.«荷兰公司签约», .«按本条合格迁移»]
    paragraph_4095.scope .user .claim .«取得迁移合理协助及过渡期后完成注销终止承诺» s0 = .no ∧
    paragraph_8159.scope .user .permission .«取回可导出数据及数字资产» s0 = .no ∧
    paragraph_8595.scope .external .permission .«申请注册该账号» s0 = .yes := by
  decide +kernel

theorem eligible :
    let s0 := observe
      [.«荷兰公司签约», .«提前一个月通过工单书面通知», .«声明切换云商», .«按本条合格迁移», .«过渡结束后三十自然日内», .«国际站工单详述请求», .«享有相应法定权利»]
      [.«产品页提供费率»]
    paragraph_4095.scope .parties .priority .«特别迁移条款优先» s0 = .yes ∧
    paragraph_5438.scope .user .claim .«获可导出数据及豁免类别规格退出资料支持或数据» s0 = .yes ∧
    paragraph_5438.scope .user .claim .«适用降低的数据传输费率» s0 = .no ∧
    paragraph_8159.scope .parties .priority .«迁移后取回规则优先» s0 = .yes ∧
    paragraph_8159.scope .user .permission .«取回可导出数据及数字资产» s0 = .yes := by
  decide +kernel

theorem silence :
    let s0 := observe [.«荷兰公司签约», .«已发前述书面通知»] [.«已声明意向», .«声明切换云商», .«声明迁至本地»]
    paragraph_4095.scope .user .effect .«推定意在抹除» s0 = .yes ∧
    paragraph_4095.scope .user .claim .«取得迁移合理协助及过渡期后完成注销终止承诺» s0 = .no := by
  decide +kernel

theorem forum :
    let s0 := observe [.«注销协议争议», .«与双方此前订立其他协议冲突»] []
    paragraph_8925.scope .parties .duty .«接受新加坡法院专属管辖» s0 = .yes ∧
    paragraph_9134.scope .parties .priority .«注销协议优先» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudInternationalCancellation
