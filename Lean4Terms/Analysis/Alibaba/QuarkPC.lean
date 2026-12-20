import Lean4Terms.Corporations.Alibaba.Quark.CN.Desktop.Effective20231215H8ec4158d.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkPC
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.Desktop.Effective20231215H8ec4158d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem account :
    let s0 := observe
      [.«连续六月未用夸克账号», .«关联会员资产», .«电脑端网盘», .«电脑端网盘设备限制», .«发现未授权使用»]
      [.«连续六月未以认可其他方式登录»]
    paragraph_1753.scope .provider .power .«注销闲置账号» s0 .anyIdle = .yes ∧
    paragraph_1753.scope .provider .power .«注销闲置账号» s0 .neitherActive = .no ∧
    paragraph_1753.scope .provider .duty .«合理范围协助处理» s0 = .yes ∧
    paragraph_1905.scope .user .duty .«立即通知公司» s0 = .yes ∧
    paragraph_1905.scope .user .ban .«累计绑定超过四台两系统合计» s0 = .yes ∧
    paragraph_1905.scope .provider .effect .«不限制其他产品正常使用» s0 = .yes := by
  decide +kernel

theorem devices :
    let s0 := observe [.«换机删除», .«第六次及以后», .«七日窗口已有任意删除»] [.«属于前五次», .«七日窗口已有受限删除», .«服务取消»]
    let s1 := observe [.«停止使用»] [.«服务终止», .«服务取消»]
    paragraph_2123.scope .user .permission .«删除设备» s0 .fromSixth = .yes ∧
    paragraph_2123.scope .user .ban .«删除设备» s0 .rollingWeek = .yes ∧
    paragraph_5319.scope .user .effect .«服务使用权立即终止» s0 = .no ∧
    paragraph_5664.scope .provider .power .«永久删除服务器数据» s1 = .yes ∧
    paragraph_5664.scope .provider .noDuty .«返还任何数据» s1 = .yes := by
  decide +kernel

theorem personal :
    let s0 := observe
      [.«使用人工智能类服务», .«遵约守法», .«公开上传发布作品», .«使用AI服务输入或上传»]
      [.«夸克及相关权利人书面同意», .«双方另有约定»]
    paragraph_1287.scope .user .permission .«个人不可转让非排他使用软件» s0 = .yes ∧
    paragraph_1387.scope .user .ban .«超出个人非商业使用» s0 = .yes ∧
    paragraph_3503.scope .user .effect .«输入输出权益归用户或依法享权人» s0 = .yes ∧
    paragraph_3639.scope .user .ban .«商业使用夸克AI生成内容» s0 = .yes ∧
    paragraph_4212.scope .user .effect .«有权且授公司及合作第三方全球免费永久在相关产品服务使用» s0 = .no := by
  decide +kernel

theorem loss :
    let s0 := observe [.«违反本协议或相关服务条款», .«致第三方损失», .«维护等致付费服务短期不可用»] [.«第三方发起投诉索赔维权»]
    let s1 := observe [.«违反本协议或相关服务条款», .«致第三方损失», .«第三方发起投诉索赔维权»] []
    paragraph_4878.scope .user .liability .«相应责任» s0 = .no ∧
    paragraph_5414.scope .provider .disclaimer .«短期不能使用责任» s0 = .yes ∧
    paragraph_4878.scope .user .liability .«相应责任» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkPC
