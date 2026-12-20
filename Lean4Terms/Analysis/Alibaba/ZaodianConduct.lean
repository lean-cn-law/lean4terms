import Lean4Terms.Corporations.Alibaba.Zaodian.CN.Use.Observed20261220H4b7998cd.Agreement

namespace Lean4Terms.Analysis.Alibaba.ZaodianConduct
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Zaodian.CN.Use.Observed20261220H4b7998cd

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem exception :
    let s0 := observe [.«帮助提升特定问题认知», .«发布血腥内容»] [.«已适当打码»]
    let s1 := observe [.«已适当打码», .«媒体新闻报道»] []
    paragraph_2148.scope .user .permission .«发布血腥内容» s0 .purposeSuffices = .yes ∧
    paragraph_2148.scope .user .permission .«发布血腥内容» s0 .maskingFirst = .no ∧
    paragraph_2148.scope .user .duty .«适当打码» s0 = .yes ∧
    paragraph_2148.scope .user .ban .«发布血腥内容» s0 = .no ∧
    paragraph_1742.scope .user .ban .«恐怖暴力血腥高危险危害身心健康内容» s0 .common .publish = .yes ∧
    paragraph_2148.scope .user .permission .«发布血腥内容» s1 .maskingFirst = .yes ∧
    paragraph_2148.scope .user .permission .«发布血腥内容» s1 .purposeSuffices = .yes := by
  decide +kernel

theorem risk :
    let s0 := observe [.«继续使用存在较大风险»] [.«经用户投诉或平台发现», .«有理由认为非初始注册人»]
    let s1 := observe [.«经用户投诉或平台发现», .«有理由认为非初始注册人»] [.«继续使用存在较大风险»]
    paragraph_9955.scope .provider .power .«立即暂停或终止服务并可无限期禁用账号» s0 .bothNeedReport = .no ∧
    paragraph_9955.scope .provider .power .«立即暂停或终止服务并可无限期禁用账号» s0 .riskIndependent = .yes ∧
    paragraph_9955.scope .provider .power .«立即暂停或终止服务并可无限期禁用账号» s1 .bothNeedReport = .yes ∧
    paragraph_9955.scope .provider .power .«立即暂停或终止服务并可无限期禁用账号» s1 .riskIndependent = .yes := by
  decide +kernel

theorem posting :
    let s0 := observe [.«使用自动化手段», .«平台允许», .«具有相关资质证照», .«有法律规定的合理理由»] [.«已经平台认证», .«权利人许可»]
    paragraph_5712.scope .user .ban .«建号建群发布互动抓数据等违规操作» s0 = .no ∧
    paragraph_6337.scope .user .ban .«医疗金融等专业服务内容» s0 .common .publish = .yes ∧
    paragraph_7954.scope .user .ban .«发布曝光索取他人信息或隐私» s0 = .no ∧
    paragraph_8749.scope .user .ban .«未经许可使用平台商标标志等知识产权» s0 = .yes := by
  decide +kernel

theorem rights :
    let s0 := observe [.«应用内发现侵害自身权利内容», .«收到投诉举报», .«其他可能致混淆误认信息»] [.«发现违法或不良信息»]
    paragraph_10287.scope .user .permission .«通过生成图片上方举报按钮选择理由投诉» s0 = .yes ∧
    paragraph_10184.scope .user .permission .«应用内经我的设置客服中心按模块描述问题上传图片留联系方式投诉» s0 = .no ∧
    paragraph_10073.scope .provider .duty .«依法处理投诉举报» s0 = .yes ∧
    paragraph_1087.scope .user .duty .«主动显著标识» s0 .common .publish = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.ZaodianConduct
