import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.NotesServices.Effective20240703H3442823b.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9.Agreement

namespace Lean4Terms.Analysis.Alibaba.QwenNoteNotice
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb
  (paragraph_218 paragraph_981 paragraph_3319 paragraph_2609 paragraph_1707
   paragraph_2576 paragraph_2850 paragraph_2783)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.NotesServices.Effective20240703H3442823b
  (paragraph_6935 paragraph_7014 paragraph_12381)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54
  (paragraph_6928 paragraph_7090)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4
  (paragraph_6759 paragraph_7001 paragraph_7272)
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Certified.Updated20240702Hc5708741
  (paragraph_2372)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Flagship.Observed20261220Hbfd66b26
  (paragraph_2930 paragraph_3218 paragraph_3654 paragraph_1756)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9
  (paragraph_7981)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem entry (charge : Truth) :
    let update : Evidence := fun
      | .«为保证软件服务安全及功能一致» | .«服务调整» |
        .«钉钉渠道» | .«听记规则未约定» => .yes
      | _ => .unknown
    let price : Evidence := fun
      | .«调整收费标准或方式» | .«调整收费» => charge
      | _ => .unknown
    paragraph_218.scope .parties .priority .«钉钉主协议补充» update = .yes ∧
    paragraph_6935.scope .provider .power .«无需特别通知更新软件或改变限制部分功能效果» update =
      .yes ∧
    paragraph_7014.scope .provider .noDuty .«特别通知软件更新» update = .yes ∧
    paragraph_6928.scope .provider .noDuty .«单独特别通知更新» update = .yes ∧
    paragraph_7090.scope .provider .duty .«官网客户端后台等公告或经管理员告知» update = .yes ∧
    paragraph_7090.scope .provider .effect .«自公告所载时间生效» update = .unknown ∧
    paragraph_7014.scope .provider .duty .«官网客户端后台等公告或经管理员告知» update = .unknown ∧
    paragraph_12381.scope .provider .duty .«公告通知» price = charge ∧
    paragraph_981.scope .provider .duty .«经网站页面消息或邮件等提前告知» price = charge := by
  cases charge <;> decide +kernel

theorem amendment (web : Truth) :
    let s : Evidence := fun
      | .«变更协议或规则» | .«协议或规则变更» | .«已修改规则» | .«客户端通知» => .yes
      | .«官网公告» => web
      | .«变更服务» | .«中止或终止服务» => .no
      | _ => .unknown
    paragraph_6759.scope .provider .duty .«提前七天通知» s .advanceOnBoth = .yes ∧
    paragraph_6759.scope .provider .duty .«提前七天通知» s .noticeOnWeb = web ∧
    paragraph_7001.scope .provider .duty .«官网或官方渠道等公告通知» s = .no ∧
    paragraph_3319.scope .provider .duty .«在服务页公示» s = .yes ∧
    paragraph_2372.scope .provider .duty .«工作台客户端或官网提前七天公告» s = .yes := by
  cases web <;> decide +kernel

theorem urgent (emergency receipt : Truth) :
    let s : Evidence := fun
      | .«采取第四项措施» | .«依本规则或主协议采取终止措施» |
        .«通知期届满» | .«违反第七条» | .«说明与前述协议不一致» => .yes
      | .«法律法规另有规定» | .«通知期内» => .no
      | .«情况紧急» => emergency
      | .«收到措施通知» => receipt
      | _ => .unknown
    paragraph_7272.scope .provider .power .«立即中止终止并要求赔偿» s = .yes ∧
    paragraph_2930.scope .provider .duty .«事前合理通知并说明理由» s = invert emergency ∧
    paragraph_2609.scope .provider .duty .«事前合理通知并说明理由» s = invert emergency ∧
    paragraph_2609.scope .user .permission .«收通知后七日内经客服提出异议» s = receipt ∧
    paragraph_1707.scope .provider .duty .«提前合理期限通知» s = .yes ∧
    paragraph_1707.scope .user .permission .«导出相关数据» s = .no ∧
    paragraph_1707.scope .provider .duty .«删除相关数据» s = .yes ∧
    paragraph_3218.scope .provider .possibility .«删除相关数据» s = .yes ∧
    paragraph_3654.scope .parties .priority .«听记规则和渠道主协议优先» s = .yes := by
  cases emergency <;> cases receipt <;> decide +kernel

/-- Relative days. Require the requested copy to finish strictly before
    deletion. The assumed lag includes any time spent restoring access.
    No statutory clock or automatic suspension is assumed. -/
theorem lastObjection (received lag erase : Nat) :
    let s := observe [.«收到措施通知», .«依本规则或主协议采取终止措施», .«通知期内»] []
    paragraph_2609.scope .user .permission .«收通知后七日内经客服提出异议» s = .yes ∧
    paragraph_1707.scope .user .permission .«导出相关数据» s = .yes ∧
    paragraph_3218.scope .provider .duty .«提前合理期限通知» s = .yes ∧
    ((∀ d, received ≤ d → d ≤ received + 7 → d + lag < erase) ↔
      received + 7 + lag < erase) ∧
    ¬ (received + 7 + lag < received + 7) ∧
    received + 7 + lag < max erase (received + 8 + lag) ∧
    (received + 7 + lag < erase → max erase (received + 8 + lag) = erase) := by
  refine ⟨rfl, rfl, rfl, ⟨fun h => h (received + 7) (by omega) (Nat.le_refl _), ?_⟩, ?_, ?_, ?_⟩
  all_goals intros; omega

theorem suspension (established : Truth) :
    let s : Evidence := fun
      | .«发现涉嫌滥用或违约» | .«相当且合理» | .«已采取所述措施» |
        .«扣损后有正余额» => .yes
      | .«实施所列行为致限停» => established
      | _ => .unknown
    paragraph_2576.scope .provider .power .«调低上限暂停部分功能或自动续费» s = .yes ∧
    paragraph_2850.scope .provider .duty .«停止后续自动续费扣款» s .chargeOnAction = .yes ∧
    paragraph_1756.scope .provider .duty .«停止后续自动续费扣款» s .chargeOnProven =
      established ∧
    paragraph_2783.scope .provider .duty .«扣实际损失后依剩余期限或用量比例退款» s =
      established ∧
    paragraph_7981.scope .parties .effect .«停止后续扣款且当期已付权益持续至期末» s = .unknown := by
  cases established <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.QwenNoteNotice
