import Lean4Terms.Corporations.Alibaba.Quark.CN.CarbonPrivacy.Effective20230606Hed29f6af.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkCarbonPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Quark.CN.CarbonPrivacy.Effective20230606Hed29f6af

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem unbind :
    let s0 := observe [.«已登录», .«取得用户授权», .«首次第三方授权登录», .«拒供手机号»] [.«单独同意», .«主动注销完成»]
    paragraph_1693.scope .provider .possibility .«向第三方提供账户信息供注册登录» s0 = .no ∧
    paragraph_1693.scope .provider .possibility .«取得第三方账户信息绑定碳账户» s0 = .yes ∧
    paragraph_1693.scope .user .permission .«经碳账户更多我的绑定账号解绑第三方» s0 = .yes ∧
    paragraph_1693.scope .user .effect .«登录失败仍可浏览» s0 = .yes ∧
    paragraph_6903.scope .user .permission .«经夸克我的头像账号与安全提交注销申请» s0 = .yes ∧
    paragraph_6989.scope .provider .duty .«依法删除或匿名化» s0 = .no := by
  decide +kernel

theorem collect :
    let s0 := observe [.«登录碳账户», .«开启低碳空间», .«参与减碳», .«分享信息», .«已撤回授权»] [.«本地识别分享组队等指令»]
    paragraph_2177.scope .provider .effect .«收集开通日起日志含时间状态减碳量供发放统计展示» s0 = .yes ∧
    paragraph_3182.scope .provider .ban .«上传剪贴板内容» s0 = .yes ∧
    paragraph_6710.scope .provider .ban .«继续处理对应个人信息» s0 = .yes ∧
    paragraph_6710.scope .user .effect .«不影响此前获授权处理» s0 = .yes := by
  decide +kernel

theorem copies :
    let s0 := observe [.«已请求副本», .«符合法律要求», .«单独同意», .«不满意回复»] [.«技术可行», .«已履行法定义务»]
    let s1 := observe [.«技术可行», .«已履行法定义务», .«已请求副本», .«符合法律要求», .«单独同意»] []
    paragraph_6083.scope .provider .duty .«提供副本» s0 = .no ∧
    paragraph_7863.scope .provider .effect .«向可能的境外实体提供信息» s0 = .no ∧
    paragraph_9647.scope .user .permission .«向广州互联网法院起诉» s0 = .yes ∧
    paragraph_6083.scope .provider .duty .«提供副本» s1 = .yes ∧
    paragraph_7863.scope .provider .effect .«向可能的境外实体提供信息» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.QuarkCarbonPrivacy
