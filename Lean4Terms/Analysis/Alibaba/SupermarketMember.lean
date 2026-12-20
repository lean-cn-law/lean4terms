import Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.Membership.Updated20230525Hf5be22c4.Agreement

namespace Lean4Terms.Analysis.Alibaba.SupermarketMember
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.Membership.Updated20230525Hf5be22c4

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem twoApps :
    let s0 := observe [] []
    paragraph_1884.scope .user .permission .«经淘宝应用超市页联系在线客服» s0 = .yes ∧
    paragraph_1909.scope .user .permission .«经手机天猫应用超市页联系在线客服» s0 = .yes ∧
    paragraph_1541.scope .user .power .«随时联系客服取消个人信息授权» s0 = .yes := by
  decide +kernel

theorem cardAndMarketing :
    let s0 := observe [.«点击确认会员协议», .«基于提供服务», .«会员用途授权有效»] []
    let s1 := observe [.«已取消本会员协议授权», .«通知类短信电话或邮件», .«有相关法律依据», .«为履约所必需»] [.«会员用途授权有效»]
    paragraph_724.scope .provider .permission .«收集使用订单频次搜索浏览加购访问偏好及享淘卡充值和超市卡账户信息» s0 = .yes ∧
    paragraph_964.scope .provider .permission .«经短信邮件电话客服等推送个性化商品品牌及营销促销信息» s0 = .yes ∧
    paragraph_1541.scope .user .effect .«不影响此前经授权收集使用» s1 = .yes ∧
    paragraph_964.scope .provider .permission .«经短信邮件电话客服等推送个性化商品品牌及营销促销信息» s1 = .no ∧
    paragraph_1608.scope .provider .effect .«通知服务触达不受影响» s1 .lawfulAndNecessary = .yes ∧
    paragraph_1608.scope .provider .effect .«通知服务触达不受影响» s1 .lawfulOrNecessary = .yes := by
  decide +kernel

theorem noticeOnly :
    let s0 := observe [.«已取消本会员协议授权», .«为履约所必需», .«通知类短信电话或邮件»] [.«有相关法律依据»]
    let s1 := observe [.«已取消本会员协议授权», .«为履约所必需», .«有相关法律依据»] [.«通知类短信电话或邮件»]
    paragraph_1608.scope .provider .effect .«通知服务触达不受影响» s0 .lawfulAndNecessary = .no ∧
    paragraph_1608.scope .provider .effect .«通知服务触达不受影响» s0 .lawfulOrNecessary = .yes ∧
    paragraph_1608.scope .provider .effect .«通知服务触达不受影响» s1 .lawfulOrNecessary = .no ∧
    paragraph_1608.scope .provider .effect .«通知服务触达不受影响» s1 .lawfulAndNecessary = .no := by
  decide +kernel

theorem retention :
    let s0 := observe [.«会员另有授权», .«提供商品服务需延期保存»] []
    let s1 := observe [.«会员协议或专项附加争议», .«协商不成»] [.«法规另有规定»]
    paragraph_490.scope .provider .duty .«采取相应安全措施保护信息» s0 = .no ∧
    paragraph_1369.scope .provider .duty .«依法采取必要适当技术保存管理确保准确完好防止篡改泄露灭失» s0 = .yes ∧
    paragraph_1452.scope .provider .duty .«依法限目的所需期限保留» s0 = .no ∧
    paragraph_1682.scope .parties .permission .«向杭州互联网法院起诉» s1 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.SupermarketMember
