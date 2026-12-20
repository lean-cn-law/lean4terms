import Lean4Terms.Corporations.Alibaba.QwenNote.CN.AfterSales.Observed20261220Hb341cf86.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff.Agreement
import Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb.Agreement

namespace Lean4Terms.Analysis.Alibaba.NoteHardware
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.AfterSales.Observed20261220Hb341cf86
  (paragraph_2589 paragraph_189 paragraph_395 paragraph_2484 paragraph_774
   paragraph_1145 paragraph_2394 paragraph_1657 paragraph_1774 paragraph_1900)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Subscription.Observed20261220Hf068afa9
  (paragraph_7421 paragraph_7981 paragraph_7496)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Services.Observed20261220Hbf5a74f4
  (paragraph_6480)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Privacy.Effective20260817H815c43ff
  (paragraph_7547 paragraph_7732)
open Lean4Terms.Corporations.Alibaba.QwenNote.CN.Minutes.Effective20260911Heeee21cb
  (paragraph_822)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem noFault (domestic : Truth) :
    let s : Evidence := fun
      | .«境内销售的QwenNoteA2» => domestic
      | .«总览七天内» | .«退货» => .yes
      | .«签收次日起七日内出现故障或质量问题» |
        .«技术支持确认非人为质量问题» => .no
      | _ => .unknown
    paragraph_2589.scope .parties .effect .«适用售后说明» s = domestic ∧
    paragraph_189.scope .user .permission .«七天内无理由退货» s .independentReturn = domestic ∧
    paragraph_189.scope .user .permission .«七天内无理由退货» s .qualityDetailOnly = .unknown ∧
    paragraph_395.scope .provider .duty .«免费退货» s = .no ∧
    (domestic = .yes → paragraph_2484.scope .user .duty .«连同配件包装附件赠品一并退回» s = .yes) ∧
    paragraph_7421.scope .parties .effect .«付费权益绑定个人账号不绑特定设备» s = .yes ∧
    paragraph_7981.scope .parties .effect .«停止后续扣款且当期已付权益持续至期末» s = .unknown := by
  cases domestic <;> decide +kernel

/-- Fix the day of occurrence as an offset since confirmed delivery. The day of
    inspection, the shipping date, and the warranty start are separate. -/
def qualify (day : Nat) (confirmed : Truth) : Evidence := fun
  | .«境内销售的QwenNoteA2» | .«一年保修内出现故障或质量问题» => .yes
  | .«签收次日起七日内出现故障或质量问题» =>
      if 1 ≤ day ∧ day ≤ 7 then .yes else .no
  | .«签收次日起十五日内出现故障或质量问题» =>
      if 1 ≤ day ∧ day ≤ 15 then .yes else .no
  | .«技术支持确认非人为质量问题» => confirmed
  | _ => .unknown

theorem windows (confirmed : Truth) :
    paragraph_395.scope .provider .duty .«免费退货» (qualify 7 confirmed) = confirmed ∧
    paragraph_395.scope .provider .duty .«免费退货» (qualify 8 confirmed) = .no ∧
    paragraph_774.scope .provider .duty .«排查质量问题» (qualify 8 confirmed) = .yes ∧
    paragraph_774.scope .provider .duty .«免费换货» (qualify 15 confirmed) = confirmed ∧
    paragraph_774.scope .provider .duty .«免费换货» (qualify 16 confirmed) = .no ∧
    paragraph_1145.scope .provider .duty .«免费换良品» (qualify 16 confirmed) = confirmed ∧
    paragraph_2394.scope .user .advice .«申请售后前备份个人数据» (qualify 8 confirmed) = .yes ∧
    paragraph_6480.scope .user .duty .«在服务外合理安全备份所生或存储数据» (qualify 8 confirmed) =
      .yes := by
  cases confirmed <;> decide +kernel

theorem returnDevice :
    let s := observe [.«境内销售的QwenNoteA2», .«寄回产品», .«获硬件额外赠时», .«权益归属个人»]
      [.«主动注销账号», .«售后完成检测», .«维修或换货完成»]
    paragraph_1657.scope .user .duty .«按指引寄回并提供清单物流号» s = .yes ∧
    paragraph_1774.scope .provider .duty .«反馈方案及预计时间» s = .no ∧
    paragraph_1900.scope .provider .duty .«寄回产品» s = .no ∧
    paragraph_7547.scope .user .permission .«在我的设备解绑撤回授权» s = .yes ∧
    paragraph_7732.scope .provider .duty .«停止服务并依法删除或匿名化个人信息» s = .no ∧
    paragraph_7496.scope .provider .effect .«发给设备所绑个人账号» s = .yes ∧
    paragraph_822.scope .user .ban .«转让出借共享或重新分配» s = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Alibaba.NoteHardware
