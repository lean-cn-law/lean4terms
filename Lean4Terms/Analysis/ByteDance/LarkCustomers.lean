import Lean4Terms.Corporations.ByteDance.Lark.US.CustomerServices.Effective20260122Hf903186f.Agreement

namespace Lean4Terms.Analysis.ByteDance.LarkCustomers
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Lark.US.CustomerServices.Effective20260122Hf903186f

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem separatePayments :
    let s0 := observe [.«提供分期», .«选择分期», .«已付订阅款»] [.«已选择可用自动续订», .«条款明示退款例外», .«适用法律明示例外»]
    let s1 := observe [.«已选择可用自动续订», .«取消已生效», .«提供分期», .«选择分期»] []
    paragraph_9568.scope .group .permission .«每个分期间隔开始前自动扣款» s0 = .yes ∧
    paragraph_9568.scope .user .duty .«支付整个承诺期费用» s0 = .yes ∧
    paragraph_12367.scope .group .permission .«储存付款方式及续费扣款» s0 = .no ∧
    paragraph_15054.scope .provider .effect .«订阅款不退且不给抵扣» s0 = .yes ∧
    paragraph_12367.scope .provider .effect .«服务持续至已付期末后停止且不自动续订» s1 = .yes ∧
    paragraph_9568.scope .user .duty .«支付整个承诺期费用» s1 = .yes := by
  decide +kernel

theorem storeRules :
    let s0 := observe [.«经商店自动续订», .«续订条款冲突», .«拟取消续订», .«另示取消期限»] [.«退款条款冲突»]
    let s1 := observe [.«拟取消续订»] [.«另示取消期限»]
    paragraph_12367.scope .user .duty .«至少提前三十日取消» s0 = .no ∧
    paragraph_12367.scope .user .duty .«按另示期限取消» s0 = .yes ∧
    paragraph_12367.scope .provider .priority .«商店续订条件优先» s0 = .yes ∧
    paragraph_15054.scope .provider .priority .«商店退款条件优先» s0 = .no ∧
    paragraph_12367.scope .user .duty .«至少提前三十日取消» s1 = .yes := by
  decide +kernel

theorem downgrade :
    let s0 := observe [.«未按时支付订阅费»] [.«账号已降级»]
    let s1 := observe [.«未按时支付订阅费», .«账号已降级»] []
    paragraph_15997.scope .provider .power .«降至标准免费版» s0 = .yes ∧
    paragraph_16384.scope .group .possibility .«失去部分客户数据访问» s0 = .no ∧
    paragraph_16384.scope .group .possibility .«失去部分客户数据访问» s1 = .yes ∧
    paragraph_16384.scope .group .effect .«客户与两类用户失去部分功能» s1 = .yes ∧
    paragraph_38274.scope .provider .power .«无预告删除控制范围内客户数据» s1 = .unknown := by
  decide +kernel

theorem warranty :
    let s0 := observe [.«无法修复重大保证违反», .«有预付费»] [.«免费订阅», .«试用订阅», .«测试产品», .«已依本节保证实际终止»]
    let s1 := observe [.«无法修复重大保证违反», .«有预付费», .«已依本节保证实际终止»] [.«免费订阅», .«试用订阅», .«测试产品», .«适用法另定»]
    let s2 := observe [.«无法修复重大保证违反», .«试用订阅»] []
    paragraph_32492.scope .parties .power .«终止受影响服务» s0 = .yes ∧
    paragraph_32492.scope .provider .duty .«按未用期限比例退还预付费» s0 = .no ∧
    paragraph_32492.scope .provider .duty .«按未用期限比例退还预付费» s1 = .yes ∧
    paragraph_32492.scope .parties .power .«终止受影响服务» s2 = .no := by
  decide +kernel

theorem termination :
    let s0 := observe [.«已电邮通知客户», .«重大违约»] [.«多次违约», .«收到列明违约通知后三十日未补救», .«无法补救»]
    let s1 := observe [.«已电邮通知客户», .«多次违约»] [.«重大违约»]
    let s2 := observe
      [.«至少提前三十日电邮通知», .«协议终止», .«终止前已获服务并欠费»]
      [.«本协议另定», .«商店强制要求», .«适用法另定», .«法定维护义务»]
    let s3 := observe [.«协议终止», .«法定维护义务», .«本协议另定»] []
    paragraph_37156.scope .provider .power .«电邮通知立即终止» s0 = .no ∧
    paragraph_37156.scope .provider .power .«电邮通知立即终止» s1 = .yes ∧
    paragraph_37156.scope .user .power .«终止协议» s2 = .yes ∧
    paragraph_37749.scope .provider .effect .«预付不退且不按比例退款» s2 = .yes ∧
    paragraph_38631.scope .user .duty .«支付生效前已收服务所欠费用» s2 = .yes ∧
    paragraph_38274.scope .provider .power .«无预告删除控制范围内客户数据» s2 = .yes ∧
    paragraph_38274.scope .provider .duty .«无预告删除控制范围内客户数据» s2 = .unknown ∧
    paragraph_38274.scope .provider .power .«无预告删除控制范围内客户数据» s3 = .no ∧
    paragraph_37749.scope .provider .effect .«预付不退且不按比例退款» s3 = .no := by
  decide +kernel

theorem usageLimits :
    let s0 := observe [.«条款范围内», .«其他目的», .«客户同意», .«符合法律协议附录及隐私政策», .«处理客户数据», .«同一客户工作区其他用户»] []
    let s1 := observe [.«条款范围内», .«其他目的», .«客户同意», .«运营维护改进服务»] [.«符合法律协议附录及隐私政策»]
    paragraph_21413.scope .provider .duty .«仅依客户指示和法律处理客户数据» s0 = .yes ∧
    paragraph_22809.scope .group .permission .«使用复制下载修改展示客户数据» s0 = .yes ∧
    paragraph_23181.scope .otherUser .permission .«免费无限制使用含评论编辑客户数据» s0 = .yes ∧
    paragraph_22809.scope .group .permission .«使用复制下载修改展示客户数据» s1 = .no ∧
    paragraph_22321.scope .group .permission .«使用复制下载修改展示客户数据» s1 = .yes := by
  decide +kernel

theorem availability :
    let s0 := observe [.«预先通知计划维护», .«收到邮件咨询»] []
    paragraph_25195.scope .provider .effort .«商业合理努力全天候提供服务» s0 = .no ∧
    paragraph_25717.scope .provider .effort .«商业合理努力一个工作日内初复» s0 = .yes ∧
    paragraph_25717.scope .provider .duty .«商业合理努力一个工作日内初复» s0 = .unknown := by
  decide +kernel

theorem defense :
    let s0 := observe
      [.«第三人主张合约使用侵犯已知专利著作权或商业秘密»]
      [.«客户应向平台赔偿事项», .«外部组合系侵权必要原因», .«因测试产品使用», .«因试用订阅»]
    let s1 := observe [.«第三人主张合约使用侵犯已知专利著作权或商业秘密», .«因试用订阅», .«服务面临第三人请求»] []
    paragraph_30440.scope .provider .duty .«为客户抗辩» s0 = .yes ∧
    paragraph_30440.scope .provider .duty .«为客户抗辩» s1 = .no ∧
    paragraph_31186.scope .provider .noDuty .«为客户抗辩及赔偿» s1 = .yes ∧
    paragraph_31911.scope .provider .power .«终止订阅并退还剩余期预付费» s1 = .yes ∧
    paragraph_31911.scope .provider .duty .«退还终止后剩余订阅期预付款» s1 = .unknown := by
  decide +kernel

theorem filing :
    let s0 := observe [.«事实发生已逾十二个月», .«法律禁止限制», .«约定争议»] []
    let s1 := observe [.«事实发生已逾十二个月»] [.«法律禁止限制»]
    paragraph_34731.scope .user .ban .«提出相关请求» s0 = .no ∧
    paragraph_44371.scope .parties .duty .«事件或事实发生起一年内启动程序» s0 = .yes ∧
    paragraph_34731.scope .user .ban .«提出相关请求» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.LarkCustomers
