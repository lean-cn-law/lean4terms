import Lean4Terms.Corporations.Alibaba.Amap.CN.Privacy.Effective20261105H3e237054.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapPrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.Amap.CN.Privacy.Effective20261105H3e237054

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem unpaidRide :
    let s0 := observe [.«有未付叫车订单»] []
    let s1 := observe [.«账号内有信息服务跳转订单»] [.«该跳转订单尚未完成», .«有未付叫车订单», .«第三方账号解绑或服务关闭未处理»]
    let s2 := observe [.«账号内有信息服务跳转订单», .«该跳转订单尚未完成»] [.«有未付叫车订单», .«第三方账号解绑或服务关闭未处理»]
    paragraph_13276.scope .provider .effect .«不立即支持注销» s0 .pendingLinkedOrder = .yes ∧
    paragraph_13276.scope .provider .effect .«不立即支持注销» s0 .anyLinkedOrder = .yes ∧
    paragraph_13276.scope .provider .effect .«不立即支持注销» s1 .anyLinkedOrder = .yes ∧
    paragraph_13276.scope .provider .effect .«不立即支持注销» s1 .pendingLinkedOrder = .no ∧
    paragraph_13276.scope .provider .effect .«不立即支持注销» s1 = .unknown ∧
    paragraph_13276.scope .provider .effect .«不立即支持注销» s2 .pendingLinkedOrder = .yes := by
  decide +kernel

theorem requestTime :
    let s0 := observe [.«收到权利请求», .«收到反馈», .«收到副本请求»] [.«完成身份核验»]
    let s1 := observe [.«收到权利请求», .«收到反馈», .«完成身份核验»] []
    paragraph_12213.scope .provider .duty .«十五日内回复副本请求» s0 = .yes ∧
    paragraph_13637.scope .provider .duty .«自收到起十五日内答复» s0 .requestClock = .yes ∧
    paragraph_13637.scope .provider .duty .«自收件验身均完成起十五日内答复» s0 .verificationClock = .no ∧
    paragraph_16955.scope .provider .duty .«自收件验身均完成起十五日内答复» s0 = .no ∧
    paragraph_13637.scope .provider .duty .«自收件验身均完成起十五日内答复» s1 .verificationClock = .yes ∧
    paragraph_16955.scope .provider .duty .«自收件验身均完成起十五日内答复» s1 = .yes := by
  decide +kernel

theorem video :
    let s0 := observe
      [.«使用AI会话», .«输入视频画面», .«退出AI会话», .«提及或要求记住有用细节», .«记忆功能开启», .«已去标识化»]
      [.«确保无法重识别»]
    let s1 := observe [.«使用AI会话», .«提及或要求记住有用细节», .«已去标识化», .«确保无法重识别», .«不希望输入用于模型优化»] [.«记忆功能开启»]
    paragraph_3148.scope .provider .duty .«删除视频画面» s0 = .yes ∧
    paragraph_3148.scope .provider .effect .«记住总结有用细节供回复参考» s0 = .yes ∧
    paragraph_3148.scope .user .permission .«通过会话指令查阅管理记忆» s0 = .yes ∧
    paragraph_3613.scope .provider .effect .«会话评价反馈用于产品分析模型测评优化» s0 = .no ∧
    paragraph_3148.scope .provider .effect .«记住总结有用细节供回复参考» s1 = .no ∧
    paragraph_3148.scope .user .permission .«通过会话指令查阅管理记忆» s1 = .no ∧
    paragraph_3613.scope .provider .effect .«会话评价反馈用于产品分析模型测评优化» s1 = .yes ∧
    paragraph_3613.scope .user .advice .«按第九条联系» s1 = .yes := by
  decide +kernel

theorem notAllOrNothing :
    let s0 := observe [.«拒绝非必要信息», .«拒绝扩展信息», .«关闭权限», .«已撤回授权»] [.«拒绝必要信息»]
    paragraph_1503.scope .user .effect .«无法正常使用» s0 = .no ∧
    paragraph_1503.scope .user .effect .«达不到拟有效果但基本功能仍可用» s0 = .yes ∧
    paragraph_8157.scope .user .effect .«不能正常使用相应扩展或未达效果且不影响基本功能» s0 = .yes ∧
    paragraph_5962.scope .provider .duty .«不再依该权限继续收用» s0 = .yes ∧
    paragraph_13028.scope .parties .effect .«不影响此前依授权处理» s0 = .yes := by
  decide +kernel

theorem controller :
    let s0 := observe [.«决定响应删除请求», .«接收者独立取得授权», .«已自行或协助删除», .«备份未能立即删除»] []
    let s1 := observe [.«决定响应删除请求»] [.«接收者独立取得授权», .«法规另有规定»]
    paragraph_12576.scope .provider .effort .«同时通知接收者要求及时删除» s0 = .no ∧
    paragraph_12654.scope .provider .duty .«安全存储并限制进一步处理直至清除或匿名化» s0 = .yes ∧
    paragraph_12576.scope .provider .effort .«同时通知接收者要求及时删除» s1 = .yes := by
  decide +kernel

theorem newTerms :
    let s0 := observe [.«变更削减权利», .«修订后继续使用»] [.«取得明确同意»]
    let s1 := observe [.«变更削减权利», .«取得明确同意»] []
    paragraph_15807.scope .provider .ban .«削减政策权利» s0 = .yes ∧
    paragraph_15879.scope .provider .duty .«更显著通知» s0 = .yes ∧
    paragraph_15879.scope .user .effect .«视为同意修订» s0 = .yes ∧
    paragraph_15807.scope .provider .ban .«削减政策权利» s1 = .no := by
  decide +kernel

theorem thirdParty :
    let s0 := observe [.«已授权机构向第三方查询», .«自动决定影响合法权益», .«第三方回传订单»] []
    paragraph_10422.scope .provider .effect .«向查询机构提供特征信息综合统计分析加工结果» s0 = .yes ∧
    paragraph_10422.scope .provider .ban .«提供原始信息» s0 = .yes ∧
    paragraph_12098.scope .user .effect .«高德内不能更改订单» s0 = .yes ∧
    paragraph_13550.scope .user .permission .«经第九条联系» s0 = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.AmapPrivacy
