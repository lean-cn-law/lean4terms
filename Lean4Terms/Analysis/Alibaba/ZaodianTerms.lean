import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3.Agreement

namespace Lean4Terms.Analysis.Alibaba.ZaodianTerms
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Zaodian.CN.Services.Effective20250916H238c6fb3

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem exit :
    let s0 := observe [.«本人账号», .«申请注销», .«收到注销申请», .«符合注销条件»] [.«账号注销删除», .«从造点页面注销账户»]
    let s1 := observe [.«从造点页面注销账户», .«符合注销条件», .«账号注销删除», .«协议终止»] [.«法规或规范另定保存时间或处理方式», .«法律明确规定»]
    paragraph_2720.scope .user .permission .«在手机我的账号与安全在线申请注销» s0 = .yes ∧
    paragraph_2720.scope .provider .duty .«及时处理» s0 = .yes ∧
    paragraph_2720.scope .user .effect .«无法登录找回内容信息» s0 = .no ∧
    paragraph_11246.scope .user .power .«终止本协议» s0 = .no ∧
    paragraph_11246.scope .user .power .«终止本协议» s1 = .yes ∧
    paragraph_2720.scope .provider .duty .«删除或匿名化账号内信息» s1 = .yes ∧
    paragraph_11441.scope .provider .noDuty .«向用户或指定第三方披露账户信息» s1 = .yes ∧
    paragraph_11489.scope .provider .power .«追究违约责任» s1 = .unknown := by
  decide +kernel

theorem change :
    let s0 := observe [.«实质影响用户权义的变更», .«协议更新», .«变更生效前», .«停止使用»] [.«明示不接受变更»]
    let s1 := observe [.«变更生效前», .«停止使用», .«明示不接受变更»] [.«符合使用终止条件»]
    paragraph_610.scope .provider .effort .«至少提前七日公告或其他合理通知» s0 = .yes ∧
    paragraph_13759.scope .provider .duty .«客户端发布更新并生效前以公告等适当提醒» s0 = .yes ∧
    paragraph_11276.scope .user .power .«终止本协议» s0 = .no ∧
    paragraph_11276.scope .user .power .«终止本协议» s1 = .yes ∧
    paragraph_11308.scope .user .power .«终止本协议» s1 = .no := by
  decide +kernel

theorem nonpublic :
    let s0 := observe
      [.«已上传», .«优化产品服务及模型», .«法律允许», .«存在相应权益»]
      [.«已发布», .«上传且发布», .«取得造点同意», .«造点及相关权利方同意»]
    paragraph_8656.scope .user .effect .«输出知识产权及其他财产权益归用户» s0 = .yes ∧
    paragraph_9077.scope .provider .permission .«免费全球永久非独占可转让分许可再许可使用信息» s0 .common .output = .yes ∧
    paragraph_9234.scope .otherUser .permission .«用上传发布内容在造点创作发布» s0 (toward := some .user) = .no ∧
    paragraph_9400.scope .provider .permission .«跨产品自行或许可第三方宣传营销研究使用开发» s0 .postedOnly = .no ∧
    paragraph_9400.scope .provider .permission .«跨产品自行或许可第三方宣传营销研究使用开发» s0 .followsUpload = .yes ∧
    paragraph_6488.scope .user .ban .«生图结果用于商业» s0 = .yes ∧
    paragraph_6562.scope .user .ban .«用生成内容优化训练模型» s0 = .yes := by
  decide +kernel

theorem brand :
    let s0 := observe [.«其他条款明确允许该用途», .«造点事先书面许可»] [.«造点书面同意或授权», .«造点允许»]
    paragraph_8449.scope .user .advice .«使用造点品牌标识» s0 .literalRequest = .yes ∧
    paragraph_8449.scope .user .ban .«使用造点品牌标识» s0 .omittedNegation = .yes ∧
    paragraph_8449.scope .user .ban .«单独组合使用标识或申请商标域名» s0 = .yes ∧
    paragraph_5772.scope .user .ban .«将输出作为专业意见商业用途或其他目的» s0 .directReference = .yes ∧
    paragraph_5772.scope .user .ban .«将输出作为专业意见商业用途或其他目的» s0 .limitedUse = .no ∧
    paragraph_4950.scope .user .ban .«使用租借复制修改链接转载汇编发表出版镜像平台享权或他人发布内容» s0 .common .assist = .no := by
  decide +kernel

theorem mark :
    let s0 := observe [.«生成图片或视频», .«申请无显式标识内容», .«取得无显式标识内容», .«保存内容», .«平台场景要求标识», .«造点默认标识»] []
    paragraph_7338.scope .provider .duty .«文件元数据嵌入隐式标识» s0 = .yes ∧
    paragraph_7500.scope .user .ban .«移除遮挡篡改隐藏或试图规避默认显隐标识» s0 = .yes ∧
    paragraph_7761.scope .user .duty .«自行按要求加标识使最终用户知晓AI生成» s0 = .yes ∧
    paragraph_8067.scope .provider .duty .«依法记录申请人信息与相关操作日志并至少保存六个月» s0 = .yes ∧
    paragraph_8155.scope .provider .effect .«文件元数据仍含溯源隐式标识» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.ZaodianTerms
