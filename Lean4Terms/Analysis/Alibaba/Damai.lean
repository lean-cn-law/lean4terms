import Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af.Agreement

namespace Lean4Terms.Analysis.Alibaba.Damai
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Damai.CN.Services.Effective20250811Hd17c73af

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem purchase :
    let s0 := observe [.«确认订单», .«完成付款», .«价格争议»] [.«接到消费问题通知»]
    let s1 := observe [.«接到消费问题通知»] [.«完成付款»]
    paragraph_7266.scope .user .effect .«接受订单内容并与服务方订立购买合同» s0 = .yes ∧
    paragraph_884.scope .provider .permission .«提供必要信息协商协助» s0 = .yes ∧
    paragraph_7136.scope .provider .duty .«依法提供必要信息和协助» s0 = .no ∧
    paragraph_7136.scope .provider .duty .«依法提供必要信息和协助» s1 = .yes ∧
    paragraph_7266.scope .user .effect .«接受订单内容并与服务方订立购买合同» s1 = .no := by
  decide +kernel

theorem security :
    let s0 := observe [.«识别账号或软件信息安全风险», .«本人可信请求恢复»] [.«软件信息威胁消除»]
    let s1 := observe [.«识别账号或软件信息安全风险», .«本人可信请求恢复», .«软件信息威胁消除»] []
    paragraph_4224.scope .provider .power .«终止相关服务» s0 = .yes ∧
    paragraph_4224.scope .provider .power .«终止相关服务» s1 = .no ∧
    paragraph_4224.scope .provider .duty .«恢复账户余额» s1 = .unknown := by
  decide +kernel

theorem transfer :
    let s0 := observe [.«平台同意», .«有司法裁定»] [.«相关财产权益»]
    let s1 := observe [.«平台同意»] [.«相关财产权益», .«有司法裁定», .«有法律规定»]
    let s2 := observe [.«相关财产权益»] []
    paragraph_3693.scope .user .ban .«转让赠与继承大麦账户» s0 = .no ∧
    paragraph_4224.scope .user .ban .«提供他人使用或处分大麦账号» s0 = .yes ∧
    paragraph_3693.scope .user .ban .«转让赠与继承大麦账户» s1 = .yes ∧
    paragraph_3693.scope .user .ban .«转让赠与继承大麦账户» s2 = .no := by
  decide +kernel

theorem otherAccount :
    let s0 := observe [.«违反公示规则», .«同一用户多个大麦账号», .«用户行为引起第三方主张»] []
    let s1 := observe [.«用户行为引起第三方主张», .«已向第三方履行给付等义务»] []
    paragraph_7544.scope .provider .power .«处置同一用户其他账号» s0 = .yes ∧
    paragraph_7714.scope .group .claim .«追偿相应损失» s0 = .unknown ∧
    paragraph_7714.scope .group .claim .«追偿相应损失» s1 = .yes := by
  decide +kernel

theorem broadcast :
    let s0 := observe [.«上传内容», .«大麦推广等用途»] [.«发布内容»]
    paragraph_5383.scope .group .permission .«全球免费不可撤销无期限可转授权使用» s0 = .yes ∧
    paragraph_5600.scope .group .permission .«授权合作媒体运营商播放传播» s0 = .yes ∧
    paragraph_5744.scope .group .permission .«审查删减编辑修改» s0 = .no := by
  decide +kernel

theorem twoClocks :
    let s0 := observe [.«调整服务», .«电子书面通知发送成功»] [.«终止服务»]
    let s1 := observe [.«终止服务», .«按所供地址交邮»] []
    paragraph_2930.scope .provider .effort .«事先公告» s0 = .yes ∧
    paragraph_2930.scope .provider .duty .«提前三十日以上公示» s0 = .no ∧
    paragraph_8190.scope .provider .effect .«发送成功视为送达» s0 = .yes ∧
    paragraph_2930.scope .provider .duty .«提前三十日以上公示» s1 = .yes ∧
    paragraph_8190.scope .provider .effect .«交邮后第五个自然日视为送达» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.Damai
