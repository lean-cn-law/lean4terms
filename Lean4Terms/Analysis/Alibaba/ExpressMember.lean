import Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3.Agreement

namespace Lean4Terms.Analysis.Alibaba.ExpressMember
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AliExpress.US.FreeMembership.Effective20260926H3cb35ac3

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem silence :
    let s0 := observe [.«缺必需订单详情导出», .«缺要求信息含声明不全», .«十四自然日内未告缺陷»] []
    paragraph_49449.scope .parties .effect .«通知不完整» s0 = .yes ∧
    paragraph_50621.scope .parties .effect .«就C视为完整» s0 = .yes ∧
    paragraph_51359.scope .parties .effect .«不满足本节» s0 = .yes ∧
    paragraph_47857.scope .parties .effect .«时效及提交期限暂停至一方依E可仲裁» s0 = .unknown ∧
    paragraph_50621.scope .parties .effect .«确认期回溯收件» s0 .originalReceipt = .yes ∧
    paragraph_50621.scope .parties .effect .«确认期自静默届满» s0 .silenceExpiry = .yes := by
  decide +kernel

theorem completion :
    let s0 := observe
      [.«所列签约方», .«程序完成或届满未解决», .«任一方请求并通知对方», .«协商期满未解», .«申请人»]
      [.«小额法院例外成立», .«收到完成通知», .«申请人催告例外»]
    let s1 := observe [.«申请人», .«收催告后十四日仍未发»] []
    paragraph_45857.scope .parties .permission .«进入仲裁» s0 .expiryAlone = .yes ∧
    paragraph_52884.scope .parties .ban .«进入仲裁» s0 .noticeOrDemand = .yes ∧
    paragraph_52884.scope .provider .duty .«发未解决书面完成通知» s0 = .yes ∧
    paragraph_52884.scope .user .permission .«进入仲裁» s1 = .yes := by
  decide +kernel

theorem individual :
    let s0 := observe [.«小额法院有管辖权», .«符合金额与事项», .«真正个别请求», .«争议条款与强行法冲突»] [.«多人协调同步提出»]
    let s1 := observe [.«小额法院有管辖权», .«符合金额与事项», .«多人协调同步提出»] []
    paragraph_55925.scope .user .permission .«选择小额法院» s0 = .yes ∧
    paragraph_59081.scope .parties .effect .«冲突条文最小修改其余继续有效» s0 = .yes ∧
    paragraph_55925.scope .user .permission .«选择小额法院» s1 = .no ∧
    paragraph_56746.scope .parties .effect .«小额例外不授权» s1 = .yes := by
  decide +kernel

theorem collective :
    let s0 := observe [.«同所或协调方三十日内至少二十五项», .«已书面通知代理或协调人», .«选择集中审查», .«就C完整», .«集中审查尚未完成»] []
    paragraph_53625.scope .provider .power .«集中审查该三十日通知» s0 = .yes ∧
    paragraph_54315.scope .provider .duty .«最后一件收件起九十自然日内确认» s0 = .yes ∧
    paragraph_51583.scope .provider .duty .«十四自然日内确认并指定代表» s0 = .no ∧
    paragraph_54466.scope .parties .effect .«全部审完前个案协商期不起算» s0 = .yes := by
  decide +kernel

theorem activation :
    let s0 := observe [.«完成注册», .«使用服务»] [.«已激活账户»]
    paragraph_3467.scope .user .effect .«表示接受下列条件» s0 = .yes ∧
    paragraph_3639.scope .user .effect .«同意会员使用上架隐私各条款» s0 = .yes ∧
    paragraph_3945.scope .parties .effect .«免费会员协议尚不生效» s0 = .yes := by
  decide +kernel

theorem login :
    let s0 := observe [.«完成注册», .«注册时大陆IP»] [.«早于2013年3月18日注册», .«邮箱已注册其他阿里站»]
    let s1 := observe [.«完成注册», .«注册时大陆IP», .«邮箱已注册其他阿里站»] []
    paragraph_9569.scope .provider .effect .«加发支付宝用户名» s0 = .yes ∧
    paragraph_9569.scope .provider .effect .«加发支付宝用户名» s1 = .no ∧
    paragraph_9761.scope .provider .effect .«不加发支付宝用户名» s1 = .yes := by
  decide +kernel

theorem retention :
    let s0 := observe [.«退出平台», .«受数据保护法保护», .«访问使用索赔»] []
    paragraph_30033.scope .provider .power .«退出后保留身份信息» s0 = .yes ∧
    paragraph_42863.scope .provider .duty .«仅依法使用保存» s0 = .yes ∧
    paragraph_41845.scope .provider .effect .«每会员每自然年总责上限港币一百» s0 = .yes := by
  decide +kernel

theorem productRecall :
    let s0 := observe [.«召回», .«厂商或机关召回», .«临时或永久禁令»] []
    paragraph_27809.scope .user .duty .«及时移除全部上架» s0 = .yes ∧
    paragraph_28301.scope .user .duty .«协助退回并随后销毁召回商品等» s0 = .yes ∧
    paragraph_28527.scope .user .liability .«自身平台及关联方全部相关成本含退销退款仓储维修清算配送» s0 = .yes ∧
    paragraph_15421.scope .user .ban .«上架销售所涉产品» s0 = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.ExpressMember
