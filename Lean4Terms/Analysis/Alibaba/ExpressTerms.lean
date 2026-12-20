import Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressTerms
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AliExpress.US.Terms.Effective20260926H1d1d57d3

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem seller :
    let s0 := observe [.«来自美国», .«买方»] [.«俄等指定地区用户»]
    let s1 := observe [.«来自美国», .«卖方»] [.«俄等指定地区用户», .«买方», .«访客»]
    let s2 := observe [.«来自美国», .«访客», .«俄等指定地区用户»] []
    paragraph_3785.scope .parties .effect .«速卖通One签约» s0 .expressUSContext = .yes ∧
    paragraph_3785.scope .parties .effect .«速卖通One签约» s0 .expressUSLiteral = .unknown ∧
    paragraph_3785.scope .parties .effect .«速卖通One签约» s1 .expressUSContext = .no ∧
    paragraph_3785.scope .parties .effect .«速卖通美国公司签约» s1 = .yes ∧
    paragraph_3785.scope .parties .effect .«速卖通One签约» s2 .expressUSContext = .no ∧
    paragraph_4582.scope .parties .effect .«CIS控股签约» s2 = .yes := by
  decide +kernel

theorem derivative :
    let s0 := observe
      [.«法律允许», .«发布展示用户内容», .«直接间接有利平台运营服务推广或用户业务», .«平台或关联方依约用用户内容创作衍生», .«受数据保护法保护»]
      []
    paragraph_11476.scope .provider .permission .«移除部分含水印标记» s0 = .yes ∧
    paragraph_48368.scope .provider .permission .«自由转让许可授予第三方或关联方» s0 = .yes ∧
    paragraph_13394.scope .provider .duty .«仅依法使用保存» s0 = .yes := by
  decide +kernel

theorem discipline :
    let s0 := observe [.«合理怀疑退款退货欺诈滥用», .«会员违约», .«按6条2款处分», .«依法享有消费者权利»] []
    let s1 := observe [.«收到关联协议违约通知»] [.«涉及不诚实欺诈», .«合理怀疑涉及不诚实欺诈»]
    paragraph_30726.scope .user .effect .«视为会员违约» s0 = .yes ∧
    paragraph_29019.scope .provider .power .«取消或关闭会员订单» s0 = .yes ∧
    paragraph_29428.scope .provider .ban .«妨碍限制行使法定消费者权利» s0 = .yes ∧
    paragraph_32633.scope .provider .power .«合理裁量无责限制暂停或终止网站服务» s1 = .no ∧
    paragraph_32633.scope .provider .noDuty .«调查或要求会员确认» s1 = .yes := by
  decide +kernel

theorem silence :
    let s0 := observe [.«缺必需订单详情导出», .«缺要求信息含声明不全», .«十四自然日内未告缺陷»] []
    paragraph_55483.scope .parties .effect .«通知不完整» s0 = .yes ∧
    paragraph_56655.scope .parties .effect .«就C视为完整» s0 = .yes ∧
    paragraph_57393.scope .parties .effect .«不满足本节» s0 = .yes ∧
    paragraph_53888.scope .parties .effect .«时效及提交期限暂停至一方依E可仲裁» s0 = .unknown ∧
    paragraph_56655.scope .parties .effect .«确认期回溯收件» s0 .originalReceipt = .yes ∧
    paragraph_56655.scope .parties .effect .«确认期自静默届满» s0 .silenceExpiry = .yes := by
  decide +kernel

theorem completion :
    let s0 := observe
      [.«所列签约方», .«程序完成或届满未解决», .«任一方请求并通知对方», .«协商期满未解», .«申请人»]
      [.«小额法院例外成立», .«收到完成通知», .«申请人催告例外»]
    let s1 := observe [.«申请人», .«收催告后十四日仍未发»] []
    paragraph_51958.scope .parties .permission .«进入仲裁» s0 .expiryAlone = .yes ∧
    paragraph_58917.scope .parties .ban .«进入仲裁» s0 .noticeOrDemand = .yes ∧
    paragraph_58917.scope .provider .duty .«发未解决书面完成通知» s0 = .yes ∧
    paragraph_58917.scope .user .permission .«进入仲裁» s1 = .yes := by
  decide +kernel

theorem individual :
    let s0 := observe [.«小额法院有管辖权», .«符合金额与事项», .«真正个别请求», .«争议条款与强行法冲突»] [.«多人协调同步提出»]
    let s1 := observe [.«小额法院有管辖权», .«符合金额与事项», .«多人协调同步提出»] []
    paragraph_61965.scope .user .permission .«选择小额法院» s0 = .yes ∧
    paragraph_65429.scope .parties .effect .«冲突条文最小修改其余继续有效» s0 = .yes ∧
    paragraph_61965.scope .user .permission .«选择小额法院» s1 = .no ∧
    paragraph_62788.scope .parties .effect .«小额例外不授权» s1 = .yes := by
  decide +kernel

theorem collective :
    let s0 := observe [.«同所或协调方三十日内至少二十五项», .«已书面通知代理或协调人», .«选择集中审查», .«就C完整», .«集中审查尚未完成»] []
    paragraph_59660.scope .provider .power .«集中审查该三十日通知» s0 = .yes ∧
    paragraph_60352.scope .provider .duty .«最后一件收件起九十自然日内确认» s0 = .yes ∧
    paragraph_57617.scope .provider .duty .«十四自然日内确认并指定代表» s0 = .no ∧
    paragraph_60503.scope .parties .effect .«全部审完前个案协商期不起算» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.ExpressTerms
