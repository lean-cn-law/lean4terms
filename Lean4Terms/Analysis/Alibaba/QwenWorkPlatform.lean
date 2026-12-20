import Lean4Terms.Corporations.Alibaba.QwenWork.CN.Platform.Effective20261207Hb8472df3.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenWorkPlatform
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.QwenWork.CN.Platform.Effective20261207Hb8472df3

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem licensed :
    let s0 := observe
      [.«用户上传能力», .«开发者», .«精选能力», .«能力已下架», .«已安装», .«下架前已合法分发至使用者终端», .«经平台分享», .«使用者»]
      [.«官方能力», .«获平台或开发者相应同意»]
    paragraph_1189.scope .parties .effect .«精选仍属用户上传能力» s0 = .yes ∧
    paragraph_3074.scope .user .permission .«非独占不可转让使用» s0 = .no ∧
    paragraph_3233.scope .parties .effect .«运营许可对该副本继续有效» s0 = .yes ∧
    paragraph_8443.scope .user .ban .«再分发能力» s0 = .no ∧
    paragraph_11543.scope .provider .permission .«安排继续使用更新或其他合理处理» s0 = .yes := by
  decide +kernel

theorem auth :
    let s0 := observe
      [.«依赖连接器或第三方入口», .«连接器不可用», .«能力含可能现实影响或不可逆操作», .«终端用户知情», .«经接口使用用户数据»]
      [.«终端用户授权»]
    let s1 := observe [.«终端用户知情», .«终端用户授权»] []
    paragraph_6176.scope .user .duty .«按说明提供降级路径» s0 = .yes ∧
    paragraph_6176.scope .user .ban .«强行执行» s0 = .yes ∧
    paragraph_6176.scope .user .ban .«自动执行高风险操作» s0 = .yes ∧
    paragraph_7412.scope .user .duty .«取得用户或权利人授权同意» s0 = .yes ∧
    paragraph_8889.scope .user .ban .«自动执行高风险操作» s0 = .yes ∧
    paragraph_6176.scope .user .ban .«自动执行高风险操作» s1 = .no := by
  decide +kernel

theorem complaints :
    let s0 := observe
      [.«收到合格通知», .«投诉人收声明后十五日届满», .«十五日内起诉»]
      [.«涉及官方能力», .«十五日内行政投诉», .«同一开发者累计认定侵权至少三次»]
    let s1 := observe [.«收到不侵权声明», .«投诉人收声明后十五日届满»] [.«十五日内行政投诉», .«十五日内起诉»]
    paragraph_9734.scope .provider .duty .«依审查决定永久删除或恢复并反馈投诉人» s0 = .yes ∧
    paragraph_9851.scope .provider .duty .«及时终止所采取措施» s0 .neitherChallenge = .no ∧
    paragraph_9851.scope .provider .duty .«及时终止所采取措施» s0 .oneMissingChallenge = .yes ∧
    paragraph_9992.scope .provider .power .«限制或取消上传权限» s0 = .no ∧
    paragraph_9851.scope .provider .duty .«转送投诉人» s1 = .yes ∧
    paragraph_9851.scope .provider .duty .«及时终止所采取措施» s1 .neitherChallenge = .yes := by
  decide +kernel

theorem ending :
    let s0 := observe
      [.«重大安全风险», .«平台重大过失致损», .«法律允许», .«平台决定终止开放平台服务», .«协议终止», .«合规确需继续保存»]
      [.«强制法另定»]
    paragraph_5440.scope .provider .power .«先行必要处置» s0 = .yes ∧
    paragraph_7274.scope .user .duty .«严格限权限必要范围» s0 = .yes ∧
    paragraph_10474.scope .provider .disclaimer .«侵权恶意代码缺陷输出错误损失» s0 = .no ∧
    paragraph_10664.scope .parties .priority .«赔偿总额依主协议责任上限» s0 = .yes ∧
    paragraph_11424.scope .provider .duty .«合理期提供导出已上传能力及相关数据便利» s0 = .yes ∧
    paragraph_11665.scope .parties .effect .«知产授权数据合规保密违约责任限制与争议等继续有效» s0 = .yes := by
  decide +kernel

theorem charge :
    let s0 := observe
      [.«依赖第三方收费», .«开放平台服务», .«与通用协议冲突», .«规则与正文不一致», .«平台规则已公布»]
      [.«平台另行公示明确代收», .«强制法另定»]
    let s1 := observe [.«开通商业化功能», .«用户上传能力收费», .«平台为销售方», .«开发者»] []
    paragraph_436.scope .parties .priority .«本协议优先于通用协议» s0 = .yes ∧
    paragraph_1904.scope .parties .priority .«以规则为准» s0 = .unknown ∧
    paragraph_11737.scope .parties .effect .«目前提交发布安装使用免费» s0 = .yes ∧
    paragraph_11737.scope .provider .effect .«不参与定价结算支付» s0 = .yes ∧
    paragraph_12043.scope .provider .duty .«另行公示计费分成退款税票等并在用户开通前取得确认» s1 = .yes ∧
    paragraph_12043.scope .provider .liability .«依法承担销售者责任» s1 = .yes ∧
    paragraph_12043.scope .user .duty .«负质量保证售后等法定义务» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QwenWorkPlatform
