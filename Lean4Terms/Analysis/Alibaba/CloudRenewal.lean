import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85.Agreement
import Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e.Agreement

namespace Lean4Terms.Analysis.Alibaba.CloudRenewal
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.ProductServices.Effective20261203He3ba8c85
  (paragraph_16228 paragraph_3788 paragraph_20741 paragraph_4651 paragraph_5020
   paragraph_34735 paragraph_34277 paragraph_34931 paragraph_35202 paragraph_36421
   paragraph_36526 paragraph_36673 paragraph_66120 paragraph_15090 paragraph_65817
   paragraph_65956 paragraph_66028 paragraph_13896 paragraph_4844 paragraph_55409
   paragraph_24481)
open Lean4Terms.Corporations.Alibaba.AlibabaCloud.CN.UserAgreement.Effective20250603H77f88e1e
  (paragraph_1722 paragraph_8301 paragraph_8141 paragraph_2663 paragraph_7924)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Whole natural days before expiry. The boundaries are explicit
    interpretations of the payment wording, separate from auto-debit. -/
def minimumLead (days : Nat) : Prop := 7 ≤ days
def lastWeek (days : Nat) : Prop := 0 < days ∧ days ≤ 7

theorem calendar (days : Nat) :
    let s := observe [.«先付费», .«双方愿意续期», .«图形工作站», .«包年包月», .«需继续使用»,
      .«自动续费扣款», .«调价前已购», .«调整付费服务价格», .«不同意变更后任一条款»]
      [.«另有明确约定», .«另有说明»]
    paragraph_16228.scope .parties .effect .«本文附件日天为自然日» s = .yes ∧
    paragraph_3788.scope .user .duty .«至少提前七日支付续费» s .renewBySeventh = .yes ∧
    paragraph_3788.scope .user .duty .«到期前七日内支付续费» s .renewWithinSeven = .yes ∧
    paragraph_20741.scope .user .advice .«到期七日前续费» s = .yes ∧
    paragraph_4651.scope .provider .duty .«提前三十日合理通知» s = .yes ∧
    paragraph_4651.scope .user .effect .«已购服务不受影响» s = .yes ∧
    paragraph_5020.scope .parties .effect .«自动续费按扣费时价格» s = .yes ∧
    paragraph_1722.scope .user .ban .«继续购买或使用相关云服务» s = .yes ∧
    (minimumLead days ∧ lastWeek days ↔ days = 7) ∧
    (minimumLead days ∧ ¬lastWeek days ↔ 7 < days) ∧
    (lastWeek days ∧ ¬minimumLead days ↔ 0 < days ∧ days < 7) ∧
    minimumLead 8 ∧ lastWeek 6 ∧ (¬ minimumLead 0 ∧ ¬ lastWeek 0) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_, ?_, ?_, ?_⟩ <;>
    unfold minimumLead lastWeek <;> omega

/-- Test the cited targets in their own scope without silently changing
    paragraph numbers. A reference alone does not identify two products. -/
theorem oneService (written : Truth) :
    let dw := observe [.«DataWorks», .«先付费», .«独享资源», .«到期前未续费»] [.«专属钉钉»]
    let db : Evidence := fun
      | .«CDDC» | .«独享资源» | .«到期前未续费» | .«服务到期» => .yes
      | .«DataWorks» => .no
      | .«到期前书面通知不再使用» => written
      | _ => .unknown
    paragraph_8301.scope .parties .effect .«条款网页规范服务说明操作文档及点击确认条件共同约束且可互释» dw =
      .yes ∧
    paragraph_34735.scope .parties .effect .«包年包月先付费到期自动释放» dw = .yes ∧
    paragraph_34277.scope .parties .effect .«钉钉中国或关联方有所有权知识产权并保留未授权益» dw = .no ∧
    paragraph_34931.scope .user .permission .«设置自动不续或手动续费» dw = .yes ∧
    paragraph_35202.scope .provider .duty .«提前七三一日向主账号手机邮箱等发到期通知» dw = .yes ∧
    paragraph_35202.scope .provider .effect .«到期立即停订单资源服务并保留七日» dw = .yes ∧
    paragraph_35202.scope .provider .duty .«提前七三一日向主账号手机邮箱等发到期通知» db = .no ∧
    paragraph_36421.scope .parties .effect .«预付到期自动释放» db = .yes ∧
    paragraph_36526.scope .provider .effect .«暂停冻结仍存储计费» db .clusterParallel = .yes ∧
    paragraph_36526.scope .provider .effect .«暂停冻结仍存储计费» db .writtenSwitch = invert written ∧
    paragraph_36673.scope .provider .effect .«到期后不存不计费并终止不可逆清空数据» db = written := by
  cases written <;> decide +kernel

/-- Assume a notified account freeze restricting login. Separate the
    reason for a service interruption from departure after a change. -/
theorem change (objection interruption : Truth) :
    let s : Evidence := fun
      | .«DataV» | .«服务期内» | .«条款或规则变更» | .«本服务协议内容变更» |
        .«注册方限制登录» | .«冻结账号» | .«通知发送成功» | .«有服务费» => .yes
      | .«注册方永久禁登» => .no
      | .«因不同意变更停用» => objection
      | .«因登录限制暂停或终止» => interruption
      | _ => .unknown
    paragraph_8141.scope .provider .duty .«公告或通知» s = .yes ∧
    paragraph_2663.scope .provider .duty .«邮件站内信短信电话等通知» s = .yes ∧
    paragraph_7924.scope .provider .effect .«通知视为送达» s = .yes ∧
    paragraph_66120.scope .provider .duty .«提前三十天在数加网站公告修改» s = .yes ∧
    paragraph_66120.scope .user .effect .«视为接受修改» s = .unknown ∧
    paragraph_15090.scope .user .duty .«通知终止并自行迁出业务数据» s = objection ∧
    paragraph_66120.scope .provider .duty .«结算服务费» s = objection ∧
    paragraph_65817.scope .provider .effect .«限用且服务期不中断» s = .yes ∧
    paragraph_65956.scope .provider .effect .«随之终止服务» s = .no ∧
    paragraph_66028.scope .provider .effect .«不退已收服务费» s = interruption := by
  cases objection <;> cases interruption <;> decide +kernel

/-- Still silent. Separate possible starting events and compare dates in
    elapsed working days. Assume the ordinary five-day window includes day 5. -/
def late (start today : Nat) : Truth := if start + 5 < today then .yes else .no

theorem disagreement (sent received today : Nat) :
    let s : Evidence := fun
      | .«通知发送成功» | .«电子书面通知» | .«发送成功» | .«对账单有异议» |
        .«专家技术服务» | .«已发起验收» | .«另有说明» => .yes
      | .«另有约定» => .no
      | .«逾期未提出» => late received today
      | _ => .unknown
    paragraph_7924.scope .provider .effect .«通知视为送达» s = .yes ∧
    paragraph_13896.scope .provider .effect .«成功发送即视为送达» s = .yes ∧
    paragraph_16228.scope .parties .effect .«本文附件日天为自然日» s = .no ∧
    paragraph_4844.scope .user .duty .«收到账单后五工作日内提出异议» s = .yes ∧
    paragraph_55409.scope .parties .effect .«视为验收通过» s = .unknown ∧
    (paragraph_4844.scope .user .effect .«视为无异议» s = .no ∧ late sent today = .yes ↔
      sent + 5 < today ∧ today ≤ received + 5) ∧
    late 0 6 = .yes ∧ late 1 6 = .no := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, ?_, rfl, rfl⟩
  by_cases hr : received + 5 < today
  · have hr' : late received today = .yes := ite_eq_left hr
    simp only [hr']
    exact ⟨fun ⟨no, _⟩ => by contradiction, fun ⟨_, lt⟩ => (Nat.not_le_of_gt hr lt).elim⟩
  · have hr' : late received today = .no := ite_eq_right hr
    simp only [hr']
    by_cases hs : sent + 5 < today
    · exact ⟨fun _ => ⟨hs, Nat.le_of_not_gt hr⟩, fun _ => ⟨rfl, ite_eq_left hs⟩⟩
    · have hs' : late sent today = .no := ite_eq_right hs
      rw [hs']
      exact ⟨fun ⟨_, no⟩ => by contradiction, fun ⟨lt, _⟩ => (hs lt).elim⟩

/-- Only the still queued reading excludes the double handling of
    a discarded item when its disappearance is established. -/
theorem restoration (remaining resumedUse : Truth) :
    let s : Evidence := fun
      | .«DataLakeAnalytics» | .«充值恢复服务» | .«欠费时异步排队» | .«请求被丢弃» |
        .«不同意变更后任一条款» => .yes
      | .«恢复时仍在队列» => remaining
      | .«继续使用云服务» => resumedUse
      | _ => .unknown
    paragraph_24481.scope .provider .effect .«丢弃请求» s = .yes ∧
    paragraph_24481.scope .user .effect .«丢弃后须重交方能续执行» s = .yes ∧
    paragraph_24481.scope .provider .effect .«恢复后续执行» s .queueAtArrears = .yes ∧
    paragraph_24481.scope .provider .effect .«恢复后续执行» s .queueAtRecovery = remaining ∧
    paragraph_1722.scope .user .ban .«继续购买或使用相关云服务» s = .yes ∧
    paragraph_15090.scope .user .effect .«视为接受修改» s = resumedUse := by
  cases remaining <;> cases resumedUse <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CloudRenewal
