import Lean4Terms.Corporations.Alibaba.Quark.CN.NovelMembership.Effective20230606H50e67d6a.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.MembershipNotice.Effective20230606Hea345455.Agreement
import Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Membership.Effective20250630Hb18c79f1.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.LearningMembership.Effective20230606H8bf8a5a4.Agreement
import Lean4Terms.Corporations.Alibaba.Quark.CN.ScanMembership.Effective20241203Hb85f4366.Agreement

namespace Lean4Terms.Analysis.Alibaba.QuarkFunds
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Quark.CN.NovelMembership.Effective20230606H50e67d6a
  (paragraph_1985 paragraph_1898 paragraph_3366 paragraph_3432)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LinkedClosure.Observed20261220H7861d406
  (paragraph_1652)
open Lean4Terms.Corporations.Alibaba.Quark.CN.Closure.Effective20250926Hf6301d5a
  (paragraph_1919 paragraph_1140)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.MembershipNotice.Effective20230606Hea345455
  (paragraph_4492 paragraph_4509)
open Lean4Terms.Corporations.Alibaba.QuarkDrive.CN.Membership.Effective20250630Hb18c79f1
  (paragraph_2027 paragraph_6011 paragraph_6078 paragraph_5705 paragraph_4789
   paragraph_4836)
open Lean4Terms.Corporations.Alibaba.Quark.CN.LearningMembership.Effective20230606H8bf8a5a4
  (paragraph_6788 paragraph_6803 paragraph_4915)
open Lean4Terms.Corporations.Alibaba.Quark.CN.ScanMembership.Effective20241203Hb85f4366
  (paragraph_4489)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A request concerns the unspent portion only. The account is a
    regular subscription account closing under the linked terms.
    A refund request precedes any request to close. -/
def approved (decision : Truth) :=
  let s : Evidence := fun
    | .«未耗书豆» | .«申请书豆退款» => .yes
    | .«非官方渠道获得书豆» | .«违规获取书豆» | .«已耗书豆» => .no
    | .«退款审核通过» => decision
    | _ => .unknown
  both (paragraph_1985.scope .provider .duty .«按未耗现金价值扣渠道费退至原支付账户» s)
    (invert (paragraph_1985.scope .provider .disclaimer .«书豆退款责任» s))

/-- Units are the smallest common currency unit of the payment record.
    There is no implied refund of a negative balance or a missing fee. -/
def remittance (decision : Truth) (cash fee : Option Nat) : Option Nat :=
  match approved decision, cash, fee with
  | .yes, some c, some f => if f ≤ c then some (c - f) else none
  | _, _, _ => none

/-- At closure a settlement check is still needed. Compare a known
    complete payment line with one for which the amount is undetermined. -/
def knownAtClosure (d : Truth) (cash fee amount : Nat) : Prop :=
  paragraph_1652.scope .user .duty .«确保财产权益结清或妥处» (observe [.«申请注销»] []) = .yes ∧
  remittance d (some cash) (some fee) = some amount

theorem net (c f n : Nat) (decision : Truth) :
    knownAtClosure decision c f n ↔
      decision = .yes ∧ n + f = c := by
  have h : approved decision = decision := by cases decision <;> decide +kernel
  have req : paragraph_1652.scope .user .duty .«确保财产权益结清或妥处» (observe [.«申请注销»] []) = .yes := by decide +kernel
  unfold knownAtClosure remittance
  rw [h, req]
  cases decision <;> simp
  omega

theorem coin :
    let s := observe [.«单项付费服务», .«未耗书豆», .«申请书豆退款», .«申请退手续费»,
      .«申请注销», .«财产权益未处理»] [.«退款审核通过»]
    remittance .yes (some 1000) (some 30) = some 970 ∧
    remittance .unknown (some 1000) (some 30) = none ∧
    remittance .yes (some 1000) none = none ∧
    remittance .yes (some 10) (some 30) = none ∧
    paragraph_1898.scope .provider .effect .«不退已付费用» s = .yes ∧
    paragraph_1985.scope .user .effect .«书豆不支持提现转赠抵押或商业交易» s = .yes ∧
    paragraph_1985.scope .provider .duty .«审核退款申请» s = .yes ∧
    paragraph_1985.scope .user .duty .«直接联系原渠道» s = .yes ∧
    paragraph_1919.scope .user .effect .«视为自愿放弃财产权» s = .yes ∧
    paragraph_1140.scope .user .effect .«同意放弃未耗权益和未来预期利益» s = .yes := by
  decide +kernel

def trade (pending : Truth) : Evidence
  | .«会员变更或终止» | .«会员费扣款成功» => .yes
  | .«在途交易» => pending
  | _ => .unknown

theorem refund (pending : Truth) :
    let s := trade pending
    paragraph_4492.scope .provider .effect .«已收费用不退» s = .yes ∧
    paragraph_4509.scope .provider .power .«决定是否退费或扣费用为违约金» s = pending ∧
    paragraph_2027.scope .provider .effect .«相关费用不退» s = .yes ∧
    paragraph_6011.scope .provider .power .«决定是否退费或扣费用为违约金» s = pending ∧
    paragraph_6788.scope .provider .effect .«已收费用不退» s = .yes ∧
    paragraph_6803.scope .provider .power .«决定是否退费或扣费用为违约金» s = pending ∧
    paragraph_3366.scope .provider .power .«决定是否退费或扣费用为违约金» s = pending := by
  cases pending <;> decide +kernel

theorem unitOfAccount :
    let s := observe [.«公司原因导致不正常中断或不可用», .«发现违反使用规范»]
      [.«依本节处理», .«违约违法致公司或第三方损失»]
    let paid := paragraph_6078.scope .provider .effect .«赔偿最高为实际收取的相关服务费总额» s
    let personal := paragraph_3432.scope .provider .effect .«赔偿最高为对本人实际收取的相关服务费总额» s
    withinCap paid (some 9) (some 10) = .no ∧
    withinCap personal none (some 10) = .unknown ∧
    withinCap personal (some 0) (some 1) = .no ∧
    paragraph_5705.scope .provider .effect .«故障维修升级第三方侵权处理等合理时间计期不补偿» s = .yes ∧
    paragraph_4789.scope .provider .power .«扣除违约期间会员时长» s = .yes ∧
    paragraph_4836.scope .provider .effect .«未用费用作为违约金» s = .no ∧
    paragraph_4489.scope .provider .power .«封禁账号» s = .yes ∧
    paragraph_4915.scope .provider .power .«追偿含律师诉讼费» s = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.QuarkFunds
