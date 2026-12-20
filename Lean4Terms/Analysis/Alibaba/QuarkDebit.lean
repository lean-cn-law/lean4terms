import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Renewal.Effective20231011H805bd06f.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.RenewalNotice.Effective20230606H915de272.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.ScanRenewal.Effective20250924H20d032ba.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LearningRenewal.Effective20230606Hecccbb42.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.NovelRenewal.Effective20250617Hb2b98d40.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Membership.Effective20250630Hb18c79f1.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkDebit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Renewal.Effective20231011H805bd06f
  (paragraph_2690 paragraph_2614 paragraph_1114 paragraph_1030 paragraph_1741
   paragraph_1528 paragraph_3186 paragraph_1842 paragraph_3133)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.RenewalNotice.Effective20230606H915de272
  (paragraph_2354 paragraph_1092 paragraph_1616)
open Lean4Terms.Corporations.Alibaba.Quark.CN.ScanRenewal.Effective20250924H20d032ba
  (paragraph_2659 paragraph_3103 paragraph_3209 paragraph_2852)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LearningRenewal.Effective20230606Hecccbb42
  (paragraph_2189 paragraph_514 paragraph_1920)
open Lean4Terms.Corporations.Alibaba.Quark.CN.NovelRenewal.Effective20250617Hb2b98d40
  (paragraph_2221 paragraph_1361 paragraph_2140 paragraph_1176 paragraph_2390)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406
  (paragraph_2317)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Membership.Effective20250630Hb18c79f1
  (paragraph_2434)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- No single clock is imposed on the five texts. Here the hour inputs
    are hours remaining. The two readings ask when a cancellation counts. -/
def deadline (choose finish : Truth) : Evidence
  | .«已开通续费» => .yes
  | .«至少提前二十四小时选择取消» => choose
  | .«至少提前二十四小时完成取消» => finish
  | _ => .unknown

def renew (s : Evidence) (r : Reading) :=
  both (paragraph_2690.scope .provider .effect .«按服务自动续订并扣款» s r)
    (both (paragraph_2354.scope .provider .effect .«按服务自动续订并扣款» s r)
      (both (paragraph_2659.scope .provider .effect .«按服务自动续订并扣款» s r)
        (both (paragraph_2189.scope .provider .effect .«按服务自动续订并扣款» s r)
          (paragraph_2221.scope .provider .effect .«按服务自动续订并扣款» s r))))

theorem byReceipt (choose finish : Truth) :
    renew (deadline choose finish) .cancelChosen = invert choose ∧
    renew (deadline choose finish) .cancelCompleted = invert finish := by
  cases choose <;> cases finish <;> decide +kernel

/-- d is the local calendar date gap in days and h the time of day
    in whole hours. Use a common fixed offset with 24-hour days.
    Starting on the previous date is timely under the date reading. -/
def comparison (prev exactTime : Truth) : Evidence := fun
  | .«已购小说续费套餐» | .«已开通续费» => .yes
  | .«最迟前一日已按规定取消» => prev
  | .«至少提前二十四小时完成取消» => exactTime
  | _ => .unknown

def novel (d cancelHour expiryHour : Nat) : Evidence :=
  comparison (if 0 < d then .yes else .no)
    (if cancelHour + 24 ≤ d * 24 + expiryHour then .yes else .no)

def disputed (s : Evidence) :=
  both (invert (paragraph_1361.scope .provider .effect .«继续触发自动扣费» s .previousDate))
    (both (paragraph_2221.scope .provider .effect .«按服务自动续订并扣款» s .cancelCompleted)
      (paragraph_2690.scope .provider .effect .«按服务自动续订并扣款» s .cancelCompleted))

theorem dateGap (d c e : Nat) (hc : c < 24) (he : e < 24) :
    disputed (novel d c e) = .yes ↔ d = 1 ∧ e < c := by
  have h₁ : ∀ a b : Truth, disputed (comparison a b) = both a (invert b) := by
    intro a b
    cases a <;> cases b <;> decide +kernel
  unfold novel
  rw [h₁]
  split <;> split <;> first
    | exact iff_of_false (by decide +kernel) (by omega)
    | exact iff_of_true (by decide +kernel) (by omega)

theorem overnight :
    let prior := observe [.«至少提前二十四小时选择取消», .«已开通续费»,
      .«选择终止前已委托网盘自动扣款», .«选择终止前已委托小说自动扣款»] [.«已据此扣费»]
    disputed (novel 1 18 9) = .yes ∧ disputed (novel 1 9 9) = .no ∧
    disputed (novel 2 23 0) = .no ∧
    paragraph_3103.scope .provider .permission .«扣款尝试» prior .cancelChosen = .no ∧
    paragraph_2614.scope .provider .effect .«既有指令仍有效» prior = .yes ∧
    paragraph_2317.scope .provider .effect .«既有指令仍有效» prior = .yes ∧
    paragraph_2140.scope .provider .effect .«不退基于既有指令扣取费用» prior = .no := by
  decide +kernel

theorem retry :
    let s := observe [.«余额不足等致续费失败», .«余额不足致无法使用续费», .«普通会员后再购月续费»,
      .«普通一次性会员有效期与续费并存»] [.«续费服务已变更», .«续费服务终止»]
    let ended := observe [.«余额不足等致续费失败», .«续费服务终止», .«仍有一次性会员余额»,
      .«按规定方式取消»] []
    paragraph_1114.scope .provider .duty .«到期后尝试重扣» s = .yes ∧
    paragraph_1092.scope .provider .duty .«到期后尝试重扣» s = .unknown ∧
    paragraph_514.scope .provider .power .«不另通知暂停会员» s = .yes ∧
    paragraph_3209.scope .user .liability .«余额不足所致续费失败» s = .yes ∧
    paragraph_1616.scope .provider .effect .«暂停普通会员剩余期间» s = .yes ∧
    paragraph_1176.scope .provider .effect .«暂停普通会员剩余期间» s = .yes ∧
    paragraph_1030.scope .user .effect .«属主动变更或终止» ended = .yes ∧
    paragraph_1114.scope .provider .duty .«到期后尝试重扣» ended = .no ∧
    paragraph_1741.scope .provider .duty .«继续消耗一次性会员» ended = .yes := by decide +kernel

theorem pricing :
    let s := observe [.«已开通续费», .«卸载夸克或注销账号致无法使用», .«已发送通知»,
      .«调价生效前开通», .«续费时或之前调价», .«到期续费», .«调价生效», .«扣费出问题»,
      .«授权代扣致本人损失», .«双方过错不等致损»] [.«扣款时或之前调价»]
    paragraph_1528.scope .user .effect .«无法收到提醒» s = .yes ∧
    paragraph_3186.scope .provider .effect .«发送日视为送达» s = .yes ∧
    paragraph_1842.scope .provider .duty .«按当时有效价格收下期费用» s = .yes ∧
    paragraph_3133.scope .provider .duty .«按当时有效价格收下期费用» s = .no ∧
    paragraph_2434.scope .user .effect .«原已开通服务不受调价影响» s = .yes ∧
    paragraph_2434.scope .user .duty .«按新生效收费标准支付» s = .yes ∧
    paragraph_1920.scope .user .effect .«不向公司及关联公司主张权利追责» s = .yes ∧
    Lean4Terms.Corporations.Alibaba.Quark.CN.LearningRenewal.Effective20230606Hecccbb42.paragraph_2354.scope .parties .liability .«按过错程度担责» s = .yes ∧
    paragraph_2852.scope .parties .liability .«按过错程度担责» s = .unknown ∧
    paragraph_2390.scope .user .duty .«配合查明原因» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkDebit
