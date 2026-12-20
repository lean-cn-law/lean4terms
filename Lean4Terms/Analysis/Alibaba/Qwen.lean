import Lean4Terms.Corporations.Alibaba.Qwen.US.Services.Effective20260910Hfa721aaa.Agreement

namespace Lean4Terms.Analysis.Alibaba.Qwen
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Qwen.US.Services.Effective20260910Hfa721aaa

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem consent :
    let s0 := observe [.«已退出训练», .«提供内容反馈», .«对特定输出反馈», .«提供反馈»] []
    paragraph_944.scope .parties .effect .«隐私政策不组成协议» s0 = .yes ∧
    paragraph_36624.scope .parties .effect .«使用政策模块条款及单独规则组成协议并同效» s0 = .yes ∧
    paragraph_8960.scope .provider .ban .«普通内容用于训练» s0 = .yes ∧
    paragraph_8960.scope .provider .effect .«内容反馈仍用于训练» s0 = .yes ∧
    paragraph_8960.scope .provider .effect .«对应对话随反馈用于训练» s0 .feedbackIncludesConversation = .yes ∧
    paragraph_8960.scope .provider .ban .«对应对话随反馈用于训练» s0 .feedbackOnly = .yes ∧
    paragraph_9648.scope .provider .effect .«保留对应对话并作为反馈组成存储» s0 = .yes ∧
    paragraph_9648.scope .provider .permission .«自行选择方式使用反馈» s0 = .yes := by
  decide +kernel

theorem switch :
    let s0 := observe
      [.«网站订阅», .«网页原渠道升价升档», .«当前初期或续期内», .«调费增加应付金额», .«不同意涨价», .«欲避免续费及下期计费»]
      [.«iOS原渠道升价升档», .«安卓谷歌升价升档»]
    paragraph_16857.scope .user .effect .«获原档余期比例退款» s0 = .no ∧
    paragraph_17521.scope .external .effect .«按计费规则将余值抵新费或调下账单日» s0 (toward := some .user) = .no ∧
    paragraph_18294.scope .user .effect .«余权益入账自动抵未来付款» s0 = .yes ∧
    paragraph_18803.scope .provider .ban .«调整当期费用» s0 = .yes ∧
    paragraph_18803.scope .provider .duty .«合理提前通知» s0 = .yes ∧
    paragraph_18803.scope .user .permission .«生效前取消拒绝涨价» s0 = .yes ∧
    paragraph_16481.scope .user .duty .«至少早于末日起点二十四小时取消» s0 .lastDayStart = .yes ∧
    paragraph_16481.scope .user .duty .«至少早于到期时刻二十四小时取消» s0 .termExpiry = .yes := by
  decide +kernel

theorem recover :
    let s0 := observe [.«已取消订阅», .«网站订阅», .«已收用户通知», .«提交该表», .«邮件附件提交»] [.«苹果谷歌内购»]
    let s1 := observe [.«网站订阅», .«依法有退款权», .«已收用户通知», .«当地强制法赋予相关权利», .«行权前实际使用», .«约定冲突»] []
    paragraph_16673.scope .user .effect .«取消已付费用不退» s0 = .yes ∧
    paragraph_16673.scope .user .permission .«访问至已付期末» s0 = .yes ∧
    paragraph_20953.scope .provider .duty .«不无故拖延并自收通知十四日内免费原路退款» s0 = .unknown ∧
    paragraph_22110.scope .user .duty .«签名» s0 = .yes ∧
    paragraph_22406.scope .user .duty .«直接通知苹果或谷歌» s0 = .no ∧
    paragraph_20409.scope .parties .priority .«强制法冲突范围优先» s1 = .yes ∧
    paragraph_20680.scope .provider .duty .«按余期或点数计划余益比例退款» s1 = .yes ∧
    paragraph_20953.scope .provider .duty .«不无故拖延并自收通知十四日内免费原路退款» s1 = .yes := by
  decide +kernel

theorem switchOff :
    let s0 := observe [.«自行认定使用或致己方用户他人风险损害», .«认为账号误停或误终止»] [.«决定停服»]
    let s1 := observe [.«决定停服»] []
    paragraph_23231.scope .provider .power .«无须预告暂停终止访问或删号» s0 = .yes ∧
    paragraph_23325.scope .user .permission .«经客服邮箱申诉» s0 = .yes ∧
    paragraph_23458.scope .provider .duty .«提供通知» s0 = .no ∧
    paragraph_23458.scope .provider .duty .«提供通知» s1 = .yes := by
  decide +kernel

theorem forum :
    let s0 := observe
      [.«协商期满未决», .«相关争议», .«适用法授予相关选择权等», .«与强制消费者保护冲突»]
      [.«地区补充另有明约», .«地区补充另定协商», .«地区补充另定争议机制», .«在印尼使用»]
    paragraph_28101.scope .parties .effect .«新加坡法排除冲突规范» s0 = .yes ∧
    paragraph_28287.scope .parties .duty .«经客服渠道发送争议通知起三十日先友好协商» s0 = .yes ∧
    paragraph_28771.scope .parties .duty .«提交新加坡国际仲裁中心依届时规则终局仲裁» s0 = .yes ∧
    paragraph_29472.scope .parties .priority .«冲突范围强制优先且最小调整» s0 = .yes ∧
    paragraph_29952.scope .user .permission .«依法选择渠道撤回或行使其他权利» s0 = .yes ∧
    paragraph_32353.scope .parties .duty .«提交印尼法院或依法设立的消费者争议机制» s0 = .no := by
  decide +kernel

theorem useOfData :
    let s0 := observe
      [.«为他人或实体建号使用», .«遵守本协议», .«书面版权主张», .«法律允许范围», .«第三方索赔损失等与输入或提供材料相关», .«需政府许可»]
      [.«已获事前许可», .«适用法律禁止此限制»]
    paragraph_1338.scope .user .duty .«有权代为接受协议» s0 = .yes ∧
    paragraph_2562.scope .user .permission .«访问使用服务» s0 = .yes ∧
    paragraph_2976.scope .user .ban .«尝试逆向反编译或查找源代码组件» s0 .common .assist = .yes ∧
    paragraph_27741.scope .user .duty .«抗辩补偿使免受损» s0 (toward := some .group) = .yes ∧
    paragraph_34818.scope .user .duty .«描述材料网站具体位置» s0 = .yes ∧
    paragraph_39215.scope .user .ban .«向受限地区主体或用途出口转移提供技术材料衍生物等» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.Qwen
