import Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.SellerPrivacy.Effective20251027Hd6888925.Agreement

namespace Lean4Terms.Analysis.Alibaba.InternationalSellerPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AlibabaCom.CN.SellerPrivacy.Effective20251027Hd6888925

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem seller :
    let s0 := observe [.«境内卖家用户», .«境内卖家», .«阿里卖家客户端»] [.«国际站网页或国际站客户端»]
    paragraph_3112.scope .user .ban .«个人使用国际站» s0 = .yes ∧
    paragraph_18166.scope .user .duty .«确保取得员工代表顾问等的数据处理授权» s0 = .yes ∧
    paragraph_5730.scope .provider .effect .«收用浏览搜索设备日志推荐内容» s0 = .no ∧
    paragraph_5730.scope .provider .ban .«使用个人信息个性化推送» s0 = .yes := by
  decide +kernel

theorem separate :
    let s0 := observe [.«与买家即时通信», .«与买家音视频通信», .«用户已注销账户», .«投诉处理»] []
    let s1 := observe
      [.«与买家即时通信»]
      [.«安全风控合规管控», .«法规或国际站规则要求», .«司法协查», .«投诉处理», .«数据统计», .«提供服务», .«分析改进»]
    paragraph_8638.scope .provider .permission .«从钉钉收集聊天副本» s0 = .yes ∧
    paragraph_8638.scope .provider .ban .«处理聊天信息» s0 = .no ∧
    paragraph_8789.scope .provider .ban .«从阿里云获取用户信息» s0 = .yes ∧
    paragraph_14187.scope .provider .duty .«依法删除或匿名化个人信息» s0 = .yes ∧
    paragraph_15337.scope .provider .ban .«超目的必要期限留存» s0 = .unknown ∧
    paragraph_8638.scope .provider .ban .«处理聊天信息» s1 = .yes := by
  decide +kernel

theorem request :
    let s0 := observe [.«授权已撤回», .«已撤回同意», .«经保护邮箱联系», .«个人信息权利申请», .«法定强制留存»] []
    paragraph_13894.scope .provider .ban .«相应处理» s0 = .yes ∧
    paragraph_14576.scope .parties .effect .«不影响此前处理及基于其他合法依据处理» s0 = .yes ∧
    paragraph_14963.scope .provider .duty .«十五天内完成身份核验和处理响应» s0 = .yes ∧
    paragraph_15337.scope .provider .ban .«超目的必要期限留存» s0 = .no ∧
    paragraph_15337.scope .parties .effect .«所引商品服务及交易信息自交易完成至少三年» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.InternationalSellerPrivacy
