import Lean4Terms.Corporations.Alibaba.DingTalk.US.Privacy.Updated20260330Hf7d350ca.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingInternationalPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.DingTalk.US.Privacy.Updated20260330Hf7d350ca

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem leaving :
    let s0 := observe
      [.«手机号或邮箱注册个人账号», .«加入组织», .«使用普通群», .«离开组织», .«已是群成员», .«外群», .«企业账号终止», .«组织管理员决定终止服务»]
      []
    paragraph_3337.scope .parties .effect .«不影响普通群使用» s0 = .yes ∧
    paragraph_3807.scope .provider .effect .«仍为个人账号数据控制者» s0 = .yes ∧
    paragraph_7610.scope .user .effect .«自动移出群» s0 = .yes ∧
    paragraph_16335.scope .provider .duty .«保留个人账号» s0 = .yes ∧
    paragraph_16335.scope .provider .duty .«删除或匿名化相关组织控制数据» s0 = .yes ∧
    paragraph_17281.scope .parties .effect .«不影响独立个人账号» s0 = .yes := by
  decide +kernel

theorem sameInstruction :
    let s0 := observe
      [.«组织分配企业账号登录», .«企业账号且企业同意或指令», .«本节列明的共享场合»]
      [.«本人已同意共享», .«本人已同意出售», .«提供服务必要», .«适用法律要求»]
    paragraph_12000.scope .provider .ban .«向第三方共享个人数据» s0 .allThirdParties = .yes ∧
    paragraph_12000.scope .provider .ban .«向第三方共享个人数据» s0 .listedSharingExceptions = .no ∧
    paragraph_12000.scope .provider .ban .«向第三方出售个人数据» s0 .listedSharingExceptions = .yes ∧
    paragraph_12566.scope .provider .possibility .«向服务商承包商等第三方共享并依政策使用» s0 = .yes ∧
    paragraph_14301.scope .provider .ban .«独立决定向第三方共享» s0 (toward := some .organization) = .yes := by
  decide +kernel

theorem enterprise :
    let s0 := observe [.«组织分配企业账号登录», .«请求导出或删除», .«企业无法解决», .«平台优先法定留存义务»] []
    paragraph_15967.scope .user .duty .«向企业提出导出或删除请求» s0 (toward := some .organization) = .yes ∧
    paragraph_17281.scope .user .effect .«无法独立终止企业账号» s0 = .yes ∧
    paragraph_24106.scope .user .permission .«联系平台» s0 = .yes ∧
    paragraph_26412.scope .provider .duty .«依企业指令保留或删除» s0 (toward := some .organization) = .no ∧
    paragraph_26412.scope .provider .priority .«法定留存优先» s0 = .yes := by
  decide +kernel

theorem territory :
    let s0 := observe [.«加州居民»] [.«位于加州», .«位于泰国»]
    let s1 := observe [.«加州居民», .«位于加州», .«位于相应地区», .«附件与一般条款冲突»] []
    paragraph_34158.scope .parties .effect .«附件二适用» s0 .californiaResidence = .yes ∧
    paragraph_34158.scope .parties .effect .«附件二适用» s0 .residenceAndPresence = .no ∧
    paragraph_52418.scope .provider .duty .«收到请求三十日内处理» s0 = .no ∧
    paragraph_34158.scope .parties .effect .«附件二适用» s1 .residenceAndPresence = .yes ∧
    paragraph_28390.scope .parties .priority .«附件优先» s1 = .yes := by
  decide +kernel

theorem acknowledge :
    let s0 := observe
      [.«附件二适用», .«收到知情或删除请求», .«无法核实身份或代理权限», .«知情或删除请求»]
      [.«收到可核验知情或删除请求», .«已收并核验删除请求»]
    let s1 := observe [.«附件二适用», .«收到知情或删除请求», .«收到可核验知情或删除请求», .«已收并核验删除请求»] [.«加州列举的必要留存例外»]
    paragraph_43520.scope .provider .duty .«十五工作日内确认收件» s0 = .yes ∧
    paragraph_43689.scope .provider .effort .«收到起四十五日内实质答复» s0 = .no ∧
    paragraph_43106.scope .provider .effect .«无法回应或提供个人数据» s0 = .yes ∧
    paragraph_42029.scope .provider .duty .«删除或去标识并指示服务商采取类似行动» s0 = .no ∧
    paragraph_43520.scope .provider .duty .«十五工作日内确认收件» s1 = .yes ∧
    paragraph_43689.scope .provider .effort .«收到起四十五日内实质答复» s1 = .yes ∧
    paragraph_43689.scope .provider .duty .«收到起四十五日内实质答复» s1 = .unknown ∧
    paragraph_42029.scope .provider .duty .«删除或去标识并指示服务商采取类似行动» s1 = .yes := by
  decide +kernel

theorem research :
    let s0 := observe
      [.«附件二适用», .«平台或服务商保留必要», .«公开或同行评议的公益科学历史统计研究», .«遵守伦理和隐私法», .«删除可能致无法完成或严重损害研究», .«此前已有知情同意»]
      []
    let s1 := observe
      [.«附件二适用», .«平台或服务商保留必要», .«公开或同行评议的公益科学历史统计研究», .«遵守伦理和隐私法», .«删除可能致无法完成或严重损害研究»]
      [.«此前已有知情同意»]
    let s2 := observe [.«附件二适用», .«平台或服务商保留必要», .«公开或同行评议的公益科学历史统计研究», .«遵守伦理和隐私法», .«此前已有知情同意»] []
    let s3 := observe
      [.«附件二适用», .«公开或同行评议的公益科学历史统计研究», .«遵守伦理和隐私法», .«删除可能致无法完成或严重损害研究», .«此前已有知情同意»]
      [.«平台或服务商保留必要»]
    paragraph_41551.scope .parties .effect .«加州列举的必要留存例外» s0 = .yes ∧
    paragraph_41551.scope .parties .effect .«加州列举的必要留存例外» s1 = .no ∧
    paragraph_41551.scope .parties .effect .«加州列举的必要留存例外» s2 = .unknown ∧
    paragraph_41551.scope .parties .effect .«加州列举的必要留存例外» s3 = .no := by
  decide +kernel

theorem sale :
    let s0 := observe [.«附件二适用», .«本人», .«此前选择加入销售»] [.«本人已同意出售»]
    paragraph_38567.scope .provider .ban .«出售个人数据» s0 = .yes ∧
    paragraph_44685.scope .user .permission .«随时退出未来销售» s0 = .yes ∧
    paragraph_45034.scope .user .permission .«通过第十四节提出退出请求» s0 = .yes ∧
    paragraph_39252.scope .provider .effect .«应用销售栏标不适用» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.DingInternationalPrivacy
