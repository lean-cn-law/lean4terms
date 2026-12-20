import Lean4Terms.Corporations.Alibaba.Amap.CN.Cancellation.Observed20261220H9b5b3d57.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.Privacy.Effective20261105H3e237054.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.US.Privacy.Effective20260102Hc66007c0.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.MiniMap.Observed20261220H01b0d0f6.Agreement
import Lean4Terms.Corporations.Alibaba.Amap.CN.OverseasReference.Effective20250702H46d17efd.Agreement

namespace Lean4Terms.Analysis.Alibaba.AmapExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Amap.CN.Cancellation.Observed20261220H9b5b3d57
  (paragraph_301 paragraph_1032 paragraph_2077 paragraph_2036 paragraph_635
   paragraph_63)
open Lean4Terms.Corporations.Alibaba.Amap.CN.Privacy.Effective20261105H3e237054
  (paragraph_13276 paragraph_12098 paragraph_13432 paragraph_12576 paragraph_12654
   paragraph_15688 paragraph_13637 paragraph_16955)
open Lean4Terms.Corporations.Alibaba.Amap.US.Privacy.Effective20260102Hc66007c0
  (paragraph_43313 paragraph_51863 paragraph_52075 paragraph_52337 paragraph_44261
   paragraph_56263)
open Lean4Terms.Corporations.Alibaba.Amap.CN.MiniMap.Observed20261220H01b0d0f6
  (paragraph_2544 paragraph_6742 paragraph_2492 paragraph_6181 paragraph_2328
   paragraph_8532)
open Lean4Terms.Corporations.Alibaba.Amap.CN.OverseasReference.Effective20250702H46d17efd
  (paragraph_1426)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Keep a completed linked order visible (or its presence unknown)
    while checking the individually listed cancellation conditions. -/
def paid (visible renewal : Truth) : Evidence
  | .«账号内有信息服务跳转订单» => visible
  | .«从未开通或已先取消自动续费» => renewal
  | .«通过账号安全验证» | .«交易已完成» | .«关联资产权益均已结清退款清空或自愿放弃»
  | .«打车订单全部完结» | .«未绑定任何车企账号» | .«未开通或已关闭智慧停车»
  | .«两处均未绑定商户» | .«账号无任何纠纷» | .«全部服务完成或已自愿放弃»
  | .«申请注销高德账号» | .«是否支持注销待定» => .yes
  | .«有未付叫车订单» | .«第三方账号解绑或服务关闭未处理» | .«该跳转订单尚未完成»
  | .«有待处理订单» | .«高德账号注销完成» => .no
  | _ => .unknown

def eligible (s : Evidence) := paragraph_301.scope .user .effect .«满足须知第一部分所列注销条件» s

def delayed (s : Evidence) (v : Reading) :=
  paragraph_13276.scope .provider .effect .«不立即支持注销» s v

theorem paidRecord (visible renewal : Truth) :
    let s := paid visible renewal
    eligible s = renewal ∧ delayed s .anyLinkedOrder = visible ∧
    delayed s .pendingLinkedOrder = .no ∧
    paragraph_43313.scope .provider .possibility .«不处理注销» s = .no := by
  cases visible <;> cases renewal <;> decide +kernel

theorem eligibleButDelayed :
    let s := paid .yes .yes
    let openRide := observe [.«申请注销高德账号», .«有未付叫车订单»] [.«打车订单全部完结»]
    eligible s = .yes ∧ delayed s .anyLinkedOrder = .yes ∧
    paragraph_1032.scope .user .effect .«放弃全部资产权益含未用和未来预期收益» s = .no ∧
    eligible openRide = .no ∧ delayed openRide .pendingLinkedOrder = .yes ∧
    paragraph_43313.scope .provider .possibility .«不处理注销» openRide = .yes := by decide +kernel

/-- Proposed referral for checking the final account statement, never a
    command to cancel. Require a separate outcome for late accruals. -/
def canRefer (s : Evidence) (reconciled : Truth) :=
  both (eligible s) (both (invert (delayed s .pendingLinkedOrder)) reconciled)

theorem noShortcut (s : Evidence) (reconciled : Truth) :
    canRefer s reconciled = .yes ↔
    eligible s = .yes ∧ delayed s .pendingLinkedOrder = .no ∧ reconciled = .yes := by
  unfold canRefer
  cases eligible s <;> cases delayed s .pendingLinkedOrder <;> cases reconciled <;> decide

theorem changedCases :
    let withRecord := paid .yes .yes
    let empty := paid .no .yes
    let pending := observe [.«账号内有信息服务跳转订单», .«该跳转订单尚未完成»] []
    delayed withRecord .anyLinkedOrder = .yes ∧ canRefer withRecord .yes = .yes ∧
    canRefer empty .yes = .yes ∧ canRefer empty .unknown = .unknown ∧
    canRefer withRecord .no = .no ∧ canRefer (paid .no .no) .yes = .no ∧
    canRefer pending .yes = .no := by decide +kernel

theorem lateEarnings :
    let sent := observe [.«已提交高德账号注销申请», .«注销完成前取得财产性利益»,
      .«第三方回传订单»] [.«高德账号注销完成»]
    let closed := observe [.«高德账号注销完成», .«注销完成前取得财产性利益»]
      [.«法规另有规定», .«注销须知另有说明»]
    paragraph_2077.scope .user .ban .«要求高德撤销申请» sent = .yes ∧
    paragraph_12098.scope .user .effect .«高德内不能更改订单» sent = .yes ∧
    paragraph_2036.scope .provider .priority .«按确认注销弹窗确定处理及信息释放时间» sent = .yes ∧
    paragraph_1032.scope .user .effect .«视为放弃且不得继续提现使用处分» sent = .no ∧
    paragraph_1032.scope .user .effect .«视为放弃且不得继续提现使用处分» closed = .yes ∧
    paragraph_13432.scope .provider .duty .«依法删除匿名化或仅存储并采取必要安全保护» closed = .yes := by
  decide +kernel

theorem survivingCopies :
    let s := observe [.«高德账号注销完成», .«成员注销高德账号», .«原内容被他人可见且已在其账号存副本»,
      .«决定响应删除请求», .«接收者独立取得授权», .«已自行或协助删除», .«备份未能立即删除»] []
    paragraph_635.scope .user .effect .«账号内及相关信息无法找回» s = .yes ∧
    paragraph_2544.scope .provider .effect .«删除高德处理的地图小程序基础服务数据» s = .yes ∧
    paragraph_2544.scope .provider .effect .«不影响成员虚拟账号和项下数据» s = .yes ∧
    paragraph_6742.scope .otherUser .possibility .«继续使用或允许他人使用» s = .yes ∧
    paragraph_12576.scope .provider .effort .«同时通知接收者要求及时删除» s = .no ∧
    paragraph_12654.scope .provider .duty .«安全存储并限制进一步处理直至清除或匿名化» s = .yes := by
  decide +kernel

theorem organizationExit :
    let left := observe [.«成员退出地图小程序»]
      [.«高德账号注销完成», .«组织超管经授权删除地图小程序», .«组织超管删除小程序»,
       .«地图超管删除单图», .«获删除权限成员自行删除», .«另定存储期满»]
    let removed := observe [.«组织超管经授权删除地图小程序», .«组织超管删除小程序»,
      .«成员虚拟账号注销», .«删除起三十六个月内», .«维护双方权益»]
      [.«法规另有规定», .«高德账号注销完成»]
    paragraph_2492.scope .provider .effect .«不因此注销成员虚拟账号» left = .yes ∧
    paragraph_6181.scope .provider .duty .«及时从业务系统删除使不可检索访问» left = .no ∧
    paragraph_2328.scope .provider .effect .«删除两类虚拟账号下专有服务产生的数据» removed = .yes ∧
    paragraph_2328.scope .provider .effect .«不影响成员高德账号及高德处理的基础服务数据» removed = .yes ∧
    paragraph_6181.scope .provider .duty .«及时从业务系统删除使不可检索访问» removed = .yes ∧
    paragraph_8532.scope .provider .power .«在单独系统继续保存订单作证据» removed = .yes ∧
    paragraph_63.scope .user .effect .«操作不可恢复且不能再登录使用或找回信息和权益» removed = .no := by
  decide +kernel

theorem venueReadings :
    let s := observe [.«政策内容或执行争议», .«中国境外用户», .«使用条款或执行争议», .«协商不成»] []
    let domestic := observe [.«政策内容或执行争议», .«协商不成»] [.«中国境外用户»]
    paragraph_15688.scope .parties .duty .«提交被告住所地法院» domestic = .yes ∧
    paragraph_51863.scope .parties .effect .«香港法且不考虑冲突规范» s = .yes ∧
    paragraph_52075.scope .parties .duty .«提交被告住所地法院» s .cumulativeVenues = .yes ∧
    paragraph_52075.scope .parties .duty .«提交被告住所地法院» s .overseasCarveout = .no ∧
    paragraph_52337.scope .parties .duty .«提交香港有管辖权法院» s = .yes ∧
    paragraph_1426.scope .parties .duty .«提交香港有管辖权法院» s = .yes := by decide +kernel

def clock (c : Clause) (basis : Reading) (verified : Truth) (elapsed lag : Nat) :=
  let s : Evidence := fun
    | .«收到权利请求» => .yes
    | .«完成身份核验» => verified
    | _ => .unknown
  let due := if basis == .requestClock then
      c.scope .provider .duty .«自收到起十五日内答复» s basis
    else c.scope .provider .duty .«自收件验身均完成起十五日内答复» s basis
  both due (if elapsed ≤ (if basis == .requestClock then 0 else lag) + 15 then .yes else .no)

/-- Fixed verification at or after receipt. Both clocks compare a response
    made at the same elapsed time, measured in completed days. -/
theorem responseGap (elapsed lag : Nat) :
    (clock paragraph_13637 .requestClock .yes elapsed lag = .no ∧
     clock paragraph_44261 .verificationClock .yes elapsed lag = .yes) ↔
     15 < elapsed ∧ elapsed ≤ lag + 15 := by
  change (both .yes (if elapsed ≤ 0 + 15 then .yes else .no) = .no ∧
          both .yes (if elapsed ≤ lag + 15 then .yes else .no) = .yes) ↔ _
  split <;> split <;> simp [both] <;> omega

theorem verifiedOnDayFive :
    let s := observe [.«收到反馈», .«完成身份核验»] []
    paragraph_16955.scope .provider .duty .«自收件验身均完成起十五日内答复» s = .yes ∧
    paragraph_56263.scope .provider .duty .«验身后十五日内答复» s = .yes ∧
    clock paragraph_13637 .requestClock .yes 18 5 = .no ∧
    clock paragraph_13637 .verificationClock .yes 18 5 = .yes ∧
    clock paragraph_44261 .requestClock .yes 18 5 = .no ∧
    clock paragraph_44261 .verificationClock .yes 18 5 = .yes := by decide +kernel

end Lean4Terms.Analysis.Alibaba.AmapExit
