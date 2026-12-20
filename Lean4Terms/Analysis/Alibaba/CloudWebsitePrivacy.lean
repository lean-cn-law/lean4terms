import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudWebsitePrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.WebsitePrivacy.Effective20250404H019b9c71

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem face :
    let s0 := observe [.«选人脸实名»] [.«用于其他未明确授权目的»]
    paragraph_2907.scope .provider .ban .«存储实名敏感原料» s0 .noRawStorage = .yes ∧
    paragraph_2907.scope .provider .ban .«存储实名敏感原料» s0 .noOtherPurpose = .no ∧
    paragraph_2907.scope .provider .duty .«仅用于核身并记录存储结果» s0 = .yes := by
  decide +kernel

theorem identifiability :
    let s0 := observe [.«使用云AI助理», .«输入已去标识化», .«已去标识化»] [.«保证无法识别到个人», .«已匿名化»]
    paragraph_3607.scope .provider .effect .«记录留存输入及业务相关数据优化助理» s0 = .no ∧
    paragraph_3607.scope .provider .ban .«额外收集可识别特定个人的字段» s0 = .yes ∧
    paragraph_16435.scope .parties .effect .«不借助额外信息无法识别个人» s0 = .yes ∧
    paragraph_16478.scope .parties .effect .«不可识别且不能复原» s0 = .no := by
  decide +kernel

theorem assistance :
    let s0 := observe [.«多次重复», .«涉及商业秘密», .«近亲属», .«符合法律要求», .«平台已核实身份»] [.«超出合理限度», .«本人另有安排»]
    paragraph_12213.scope .provider .power .«酌情收费» s0 .repeatedExcess = .no ∧
    paragraph_12213.scope .provider .power .«酌情收费» s0 .repeatedOrExcess = .yes ∧
    paragraph_12363.scope .external .permission .«行使查阅更正删除复制等权利» s0 = .yes ∧
    paragraph_12730.scope .provider .power .«不响应行权请求» s0 = .yes := by
  decide +kernel

theorem publication :
    let s0 := observe [.«本人自行向社会公开», .«适用法允许»] [.«合理范围处理»]
    let s1 := observe [.«国家安全相关»] [.«国家安全直接相关», .«国防安全直接相关»]
    paragraph_7363.scope .provider .noDuty .«收用个资取得授权同意» s0 = .no ∧
    paragraph_9876.scope .provider .noDuty .«对外提供前获授权同意» s0 = .yes ∧
    paragraph_9753.scope .provider .noDuty .«对外提供前获授权同意» s1 = .yes ∧
    paragraph_12503.scope .provider .power .«不响应行权请求» s1 = .no := by
  decide +kernel

theorem backups :
    let s0 := observe
      [.«主动注销完成», .«本人或平台协助删除后», .«备份尚在»]
      [.«可以清除备份», .«可实现匿名化», .«法律法规另规», .«行业监管规则另规»]
    paragraph_11470.scope .provider .duty .«安全存储并限制进一步处理» s0 = .yes ∧
    paragraph_12058.scope .provider .duty .«停供并删除或匿名化个人信息» s0 = .yes := by
  decide +kernel

theorem crossBorder :
    let s0 := observe [.«为业务采购境外云资源», .«依用户指示业务数据出境», .«完全控制业务数据»] [.«跨境传输用户信息»]
    paragraph_14375.scope .user .duty .«承担相应合规义务» s0 = .yes ∧
    paragraph_14375.scope .provider .duty .«充分保护业务数据安全» s0 = .yes ∧
    paragraph_14068.scope .provider .duty .«取得单独同意» s0 = .no := by
  decide +kernel

theorem profile :
    let s0 := observe [.«使用阿里云网站», .«关闭对应权限», .«拒开相关权限»] []
    paragraph_6442.scope .provider .possibility .«跨服务合并建模画像推送信息广告» s0 = .yes ∧
    paragraph_6627.scope .provider .effect .«目前App不提供定向推送» s0 = .yes ∧
    paragraph_6034.scope .provider .ban .«继续基于对应权限收用» s0 = .yes ∧
    paragraph_5870.scope .user .effect .«App基本功能不受影响» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.CloudWebsitePrivacy
