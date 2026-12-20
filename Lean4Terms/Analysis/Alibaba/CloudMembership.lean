import Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudMembership
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.US.Membership.Updated20260910Hce079a7c

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem region :
    let s0 := observe [.«居于美国», .«注册账单地址在欧洲经济区»] [.«欧洲公司签约», .«位于澳洲»]
    paragraph_500.scope .parties .effect .«美国公司签约» s0 = .yes ∧
    paragraph_500.scope .parties .effect .«荷兰公司签约» s0 = .yes ∧
    paragraph_41957.scope .user .ban .«个人消费使用» s0 = .no ∧
    paragraph_43360.scope .parties .effect .«澳洲附录适用» s0 = .no := by
  decide +kernel

theorem processor :
    let s0 := observe [.«平台作为处理者», .«个人数据在会员内容中或由其产生»] [.«数据保护法要求»]
    let s1 := observe [.«数据保护法要求», .«平台作为处理者», .«个人数据在会员内容中或由其产生», .«处理附录适用», .«与协议或条款冲突»] []
    paragraph_38060.scope .parties .effect .«数据处理附录候选涵盖全部用户» s0 = .yes ∧
    paragraph_39680.scope .parties .effect .«处理附录补充或替代会员约定» s0 = .no ∧
    paragraph_39680.scope .parties .effect .«处理附录补充或替代会员约定» s1 = .yes ∧
    paragraph_40186.scope .parties .priority .«处理附录仅冲突范围优先» s1 = .yes := by
  decide +kernel

theorem loss :
    let s0 := observe [.«会员协议终止», .«该服务终止», .«遵守适用法规必要»] [.«另有第四点一条所述授权», .«适用法要求保留»]
    paragraph_19468.scope .provider .ban .«访问或使用会员内容» s0 = .no ∧
    paragraph_19468.scope .provider .permission .«访问或使用会员内容» s0 .continuationOnly = .unknown ∧
    paragraph_19468.scope .provider .permission .«访问或使用会员内容» s0 .impliedLimitedLicense = .yes ∧
    paragraph_28013.scope .user .effect .«因使用服务获得的许可权立即终止» s0 = .yes ∧
    paragraph_28454.scope .user .effect .«失去会员内容访问权» s0 = .yes ∧
    paragraph_28638.scope .provider .effect .«使用会员内容许可继续» s0 .continuationOnly = .no ∧
    paragraph_28638.scope .provider .effect .«使用会员内容许可继续» s0 .impliedLimitedLicense = .yes ∧
    paragraph_28792.scope .parties .effect .«第二点七及第四五八九十十一十三章继续有效» s0 = .yes := by
  decide +kernel

theorem credits :
    let s0 := observe [.«额度余额不足», .«未依约及时付款», .«服务暂停期间», .«发生服务使用权暂停», .«仍有权使用该服务»] [.«仍可访问该服务»]
    paragraph_24882.scope .provider .power .«暂停订阅或使用至余额恢复» s0 = .yes ∧
    paragraph_24882.scope .provider .noDuty .«暂停订阅或使用至余额恢复» s0 = .yes ∧
    paragraph_25675.scope .provider .power .«取消购买额度» s0 = .yes ∧
    paragraph_25675.scope .provider .noDuty .«取消购买额度» s0 = .yes ∧
    paragraph_27595.scope .user .effect .«暂停期无SLA抵扣资格» s0 = .yes ∧
    paragraph_27595.scope .user .duty .«承担仍可访问或有权使用服务的费用» s0 = .yes := by
  decide +kernel

theorem contents :
    let s0 := observe [.«附加协议明许该用途», .«相关软件明许»] [.«条款明许该用途»]
    paragraph_11499.scope .user .ban .«为未明许用途使用材料» s0 = .yes ∧
    paragraph_18750.scope .user .ban .«修改篡改修复或衍生软件» s0 .common .direct = .no ∧
    paragraph_18947.scope .user .ban .«逆向汇编反编译任何服务部分» s0 .common .allow = .yes ∧
    paragraph_19201.scope .user .ban .«转售或再许可服务» s0 .common .direct = .yes := by
  decide +kernel

theorem fees :
    let s0 := observe
      [.«重大修订», .«费用税款条款更新», .«不利SLA修订», .«向账号发通知邮件»]
      [.«适用新服务», .«适用新功能», .«遵法需要», .«另有说明»]
    paragraph_3040.scope .provider .effect .«发布十五天后生效» s0 = .yes ∧
    paragraph_23266.scope .provider .effect .«更新发布即生效» s0 = .yes ∧
    paragraph_8772.scope .provider .duty .«至少提前十五日书面通知» s0 = .yes ∧
    paragraph_33869.scope .provider .effect .«邮件发出时视为生效» s0 = .yes ∧
    paragraph_3040.scope .user .effect .«接受修订重述» s0 = .unknown := by
  decide +kernel

theorem buyer :
    let s0 := observe [.«第三方供应商市场产品», .«与第三方厂商就市场产品争议», .«友好协商未解»] [.«申请镜像发布»]
    let s1 := observe [.«申请镜像发布», .«曾使用或部署该镜像», .«ECS功能允许», .«镜像条款允许»] [.«终端许可允许»]
    paragraph_52604.scope .user .duty .«核查使用中数据保护合规» s0 = .yes ∧
    paragraph_52912.scope .user .duty .«提交平台决定» s0 = .yes ∧
    paragraph_58012.scope .user .duty .«为当地合法有效注册经营实体» s0 = .no ∧
    paragraph_58012.scope .user .duty .«为当地合法有效注册经营实体» s1 = .yes ∧
    paragraph_67706.scope .user .permission .«经ECS非独占访问使用部署镜像» s1 (toward := some .organization) = .no := by
  decide +kernel

theorem publisher :
    let s0 := observe
      [.«镜像条款终止», .«已通知发布商», .«认定违反镜像或平台条款», .«适用法要求保留», .«ECS或镜像功能使用等相关索赔»]
      [.«已另行排除或限制»]
    paragraph_68535.scope .provider .power .«即时停终或限制镜像账号» s0 (toward := some .organization) = .yes ∧
    paragraph_69486.scope .provider .power .«酌情删除镜像内容» s0 (toward := some .organization) = .no ∧
    paragraph_69703.scope .provider .effect .«第十条所赋使用镜像许可继续» s0 (toward := some .organization) = .yes ∧
    paragraph_74133.scope .provider .effect .«平台及代表方合计上限一百美元» s0 (toward := some .organization) = .yes := by
  decide +kernel

theorem cap :
    let s0 := observe
      [.«服务或使用不能用相关索赔», .«适用一般合计限额», .«对第十一点五条事项主张»]
      [.«已另行排除或限制», .«有相关SLA金额», .«澳洲附录适用»]
    paragraph_32698.scope .provider .effect .«平台及代表方合计责任上限取三者最高» s0 = .yes ∧
    paragraph_33487.scope .provider .effect .«比较一百美元» s0 = .yes ∧
    paragraph_33501.scope .provider .effect .«比较具体服务SLA约定额» s0 = .no ∧
    paragraph_33501.scope .user .duty .«自诉因发生起一年内提出» s0 = .yes ∧
    paragraph_46474.scope .provider .effect .«比较一百美元» s0 = .no := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudMembership
