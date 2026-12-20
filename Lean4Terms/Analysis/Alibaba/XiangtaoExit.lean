import Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardPurchase.Observed20261220H6d468b00.Agreement
import Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardCharter.Effective20160328H19cec621.Agreement
import Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.Membership.Updated20230525Hf5be22c4.Agreement
import Lean4Terms.Corporations.Alibaba.Hema.CN.GiftCard.Observed20261219H9fb05c3c.Agreement

namespace Lean4Terms.Analysis.Alibaba.XiangtaoExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardPurchase.Observed20261220H6d468b00
  (paragraph_2256 paragraph_26 paragraph_818 paragraph_2130 paragraph_2042
   paragraph_1354 paragraph_2521 paragraph_2414 paragraph_2333 paragraph_2723
   paragraph_2824 paragraph_2954 paragraph_5081 paragraph_3622)
open Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.CardCharter.Effective20160328H19cec621
  (paragraph_1474 paragraph_664 paragraph_710 paragraph_776 paragraph_3636
   paragraph_923 paragraph_1369 paragraph_1303 paragraph_1241 paragraph_1975
   paragraph_1929 paragraph_1809 paragraph_1762 paragraph_2255 paragraph_2385)
open Lean4Terms.Corporations.Alibaba.TmallSupermarket.CN.Membership.Updated20230525Hf5be22c4
  (paragraph_321 paragraph_724)
open Lean4Terms.Corporations.Alibaba.Hema.CN.GiftCard.Observed20261219H9fb05c3c
  (paragraph_3271)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Assume a single indivisible return credit. An account id identifies its
    destination, independently of the user who operates it. -/
def goods := observe [.«已用卡兑付», .«退换货导致全部或部分货款返还», .«依法及按规则退货»] []

def credits (purchase card target : Nat) (s : Evidence) :=
  (paragraph_2256.scope .provider .duty .«退款至购卡原始账户» s = .yes ∧ target = purchase) ∧
  (paragraph_1474.scope .provider .duty .«直接退至所用卡对应账户» s = .yes ∧ target = card)

theorem singleCredit (purchase card : Nat) :
    (∃ target, credits purchase card target goods) ↔ purchase = card := by
  have h : paragraph_2256.scope .provider .duty .«退款至购卡原始账户» goods = .yes := by decide +kernel
  have k : paragraph_1474.scope .provider .duty .«直接退至所用卡对应账户» goods = .yes := by decide +kernel
  simp [credits, h, k]

theorem authorization :
    let s := observe [.«卡已售出», .«三类人为不同主体», .«合法授权持卡人»] []
    let exchange := observe [.«已用卡兑付», .«退换货导致全部或部分货款返还»] [.«依法及按规则退货»]
    paragraph_664.scope .user .effect .«卡附权益仅归购买人» s = .yes ∧
    paragraph_710.scope .user .effect .«激活人与持卡人使用视为合法授权» s = .yes ∧
    paragraph_776.scope .provider .liability .«对用卡承担法律和章程责任» s = .yes ∧
    paragraph_2256.scope .provider .duty .«退款至购卡原始账户» exchange = .yes ∧
    paragraph_1474.scope .provider .duty .«直接退至所用卡对应账户» exchange = .no ∧
    paragraph_2256.scope .provider .duty .«退款至购卡原始账户» goods = .yes ∧
    paragraph_1474.scope .provider .duty .«直接退至所用卡对应账户» goods = .yes := by decide +kernel

theorem incorporation :
    let s := observe [.«双方另约», .«点击确认会员协议», .«基于提供服务»]
      [.«章程未尽事宜», .«专项或附加规定与会员协议冲突»]
    paragraph_26.scope .user .effect .«已接受章程购卡流程及公示规则» s = .yes ∧
    paragraph_3636.scope .provider .priority .«按双方另约执行» s .gapOnly = .no ∧
    paragraph_3636.scope .provider .priority .«按双方另约执行» s .generalOverride = .yes ∧
    paragraph_321.scope .provider .priority .«专项或附加规定优先» s = .no ∧
    paragraph_724.scope .provider .permission .«收集使用订单频次搜索浏览加购访问偏好及享淘卡充值和超市卡账户信息» s =
      .yes := by decide +kernel

def denomination (amount : Nat) : Evidence
  | .«一次购卡至少一万元» => if 10000 ≤ amount then .yes else .no
  | .«一次购卡超一万元» => if 10000 < amount then .yes else .no
  | _ => .unknown

def threshold (s : Evidence) (r : Reading) :=
  (paragraph_818.scope .provider .power .«要求出示有效身份证件» s r,
   paragraph_923.scope .userOrThird .duty .«先出示有效身份证件» s r)

theorem exactAmount (amount : Nat) :
    (threshold (denomination amount) .thresholdInclusive ≠
       threshold (denomination amount) .thresholdStrict ↔ amount = 10000) ∧
    threshold (denomination 10000) .thresholdInclusive = (.yes, .yes) ∧
    threshold (denomination 10000) .thresholdStrict = (.no, .no) := by
  have a : ∀ x y : Truth,
      let s : Evidence := fun
        | .«一次购卡至少一万元» => x
        | .«一次购卡超一万元» => y
        | _ => .unknown
      threshold s .thresholdInclusive = (x, x) ∧ threshold s .thresholdStrict = (y, y) := by
    intro x y
    cases x <;> cases y <;> decide +kernel
  have h : threshold (denomination amount) .thresholdInclusive =
              (if 10000 ≤ amount then .yes else .no, if 10000 ≤ amount then .yes else .no) ∧
           threshold (denomination amount) .thresholdStrict =
              (if 10000 < amount then .yes else .no, if 10000 < amount then .yes else .no) :=
    a _ _
  rw [h.1, h.2]
  constructor
  · split <;> split <;> simp <;> omega
  · decide +kernel

theorem extension :
    let a := observe [.«属购买人», .«有效期已满», .«已逾期无效», .«已绑定», .«仍有余额»,
      .«购买凭证与购卡时一致»] [.«该卡已延期过», .«有效证件与购卡时一致»]
    let b := observe [.«属购买人», .«有效期已满», .«已逾期无效», .«已绑定», .«仍有余额»,
      .«有效证件与购卡时一致», .«该卡已延期过»] [.«购买凭证与购卡时一致»]
    let c := observe [.«已激活», .«激活后未满三十六个月», .«法令政策变化或另约有效期»] []
    paragraph_2130.scope .user .permission .«凭有效身份证申请续期» a = .no ∧
    paragraph_1369.scope .user .permission .«凭购买凭证申请续期» a = .yes ∧
    paragraph_1303.scope .provider .permission .«为持卡人延期六个月» a = .yes ∧
    paragraph_2130.scope .user .permission .«凭有效身份证申请续期» b = .yes ∧
    paragraph_1369.scope .user .permission .«凭购买凭证申请续期» b = .no ∧
    paragraph_1303.scope .provider .permission .«为持卡人延期六个月» b = .no ∧
    paragraph_2042.scope .user .permission .«激活后三十六个月内使用» c = .no ∧
    paragraph_1241.scope .user .permission .«激活后三十六个月内使用» c = .no := by decide +kernel

theorem missingInvoice :
    let s := observe [.«购卡时», .«申请退卡»] [.«选择开票», .«已开发票»]
    paragraph_1354.scope .user .permission .«选择是否开票» s = .yes ∧
    paragraph_2521.scope .user .duty .«提供发票原件» s .invoiceAlways = .yes ∧
    paragraph_1975.scope .user .duty .«提供发票原件» s .invoiceAlways = .yes ∧
    paragraph_2521.scope .user .duty .«提供发票原件» s .invoiceIfIssued = .no ∧
    paragraph_1975.scope .user .duty .«提供发票原件» s .invoiceIfIssued = .no := by decide +kernel

/-- Only the additional filters vary. An otherwise complete application by
    the original private buyer includes a returned card and benefits, ID,
    invoice, purchase account and order. Assume no further conditions. -/
def applications (activated empty failure importAll : Truth) :=
  let initial := observe [.«申请退卡», .«本人购卡»] []
  let status : Evidence := fun
    | .«申请退卡» => .yes
    | .«已激活» => activated
    | .«余额为零» => empty
    | _ => .unknown
  let buyer := paragraph_2414.scope .user .effect .«满足退卡人要求» initial
  let owner := paragraph_1929.scope .user .effect .«满足退卡人要求» initial
  let unopened := paragraph_1809.scope .user .effect .«满足未激活零余额要求» status
  let criteria := both owner unopened
  let extra := both criteria failure
  let s : Evidence := fun
    | .«属购买人» | .«购买成功» => .yes
    | .«违反第五点六未及时采取措施» => failure
    | .«满足第六条第一款所列全部条件» => criteria
    | .«满足第五条第一款全部条件» => both buyer (either (invert importAll) extra)
    | _ => .unknown
  (paragraph_2333.scope .user .permission .«申请退卡» s,
   paragraph_1762.scope .user .permission .«申请退卡» s)

theorem differentFilters (activated empty failure : Truth) :
    let grounds := both failure (both empty (invert activated))
    applications activated empty failure .yes = (grounds, grounds) ∧
    applications activated empty failure .no = (.yes, grounds) := by
  cases activated <;> cases empty <;> cases failure <;> decide +kernel

theorem usedUp :
    applications .yes .yes .yes .no = (.yes, .no) ∧
    applications .yes .yes .yes .yes = (.no, .no) ∧
    applications .yes .yes .yes .unknown = (.unknown, .no) ∧
    applications .no .yes .yes .yes = (.yes, .yes) ∧
    applications .no .yes .no .yes = (.no, .no) ∧
    applications .unknown .yes .yes .yes = (.unknown, .unknown) := by decide +kernel

theorem carriage :
    let s := observe [.«符合第五条第一款退卡», .«符合第六条第一款退卡», .«发生退卡运输费»,
      .«发生合理运输费», .«已垫合理运输费», .«已退卡»] []
    let t := observe [.«符合第五条第二款退卡», .«符合第六条第二款退卡», .«已退卡», .«发生退卡费用»] []
    paragraph_2723.scope .user .liability .«承担退卡运输费» s = .yes ∧
    paragraph_2824.scope .user .duty .«先垫运输费» s = .yes ∧
    paragraph_2824.scope .provider .liability .«承担合理退卡运输费» s = .yes ∧
    paragraph_2255.scope .provider .duty .«将合理垫付运费及应退购卡费一并退至购卡账户» s = .yes ∧
    paragraph_2954.scope .user .liability .«自担含运输的退卡费用» t = .yes ∧
    paragraph_2385.scope .user .liability .«自担含运输的退卡费用» t = .yes := by decide +kernel

theorem closure :
    let s := observe [.«用户账号终止注销», .«符合第五条第二款退卡», .«符合第六条第二款退卡»,
      .«已退卡», .«购买人办理退回», .«原购买银行账户已注销», .«已提供本人其他银行账户»]
      [.«发行人终止未到期卡兑付»]
    let t := observe [.«发行人终止未到期卡兑付»] [.«用户账号终止注销», .«卡账户终止注销»]
    paragraph_5081.scope .parties .effect .«协议终止» s = .yes ∧
    paragraph_5081.scope .provider .noDuty .«为本人或指定人保留披露对应账户资料» s = .yes ∧
    paragraph_3622.scope .provider .duty .«向持卡人免费退卡» s = .no ∧
    paragraph_2954.scope .provider .duty .«应退购卡费返还购卡原始账户» s = .yes ∧
    paragraph_2385.scope .provider .duty .«应退购卡费返还购卡原始账户» s = .yes ∧
    paragraph_3271.scope .provider .duty .«退至购买人提供的本人其他银行账户» s = .yes ∧
    paragraph_3622.scope .provider .duty .«向持卡人免费退卡» t = .yes ∧
    paragraph_5081.scope .parties .effect .«协议终止» t = .no := by decide +kernel

/-- Proposed reconciliation for a single goods refund covered by both texts.
    Check that the purchase and card accounts are the same and available.
    A held request can still be reviewed, with no second automatic credit. -/
def reconcile (purchase card : Nat) (available : Truth) (s : Evidence) : Option Nat :=
  let a := paragraph_2256.scope .provider .duty .«退款至购卡原始账户» s
  let b := paragraph_1474.scope .provider .duty .«直接退至所用卡对应账户» s
  if a = .yes ∧ b = .yes ∧ purchase = card ∧ available = .yes then some purchase else none

theorem safeCredit (purchase card target : Nat) (available : Truth) (s : Evidence) :
    reconcile purchase card available s = some target ↔
      credits purchase card target s ∧ available = .yes := by
  simp only [reconcile, credits]
  split <;> simp <;> grind

theorem reviewCost :
    reconcile 5 5 .yes goods = some 5 ∧
    reconcile 5 6 .yes goods = none ∧
    reconcile 5 5 .unknown goods = none ∧
    reconcile 5 5 .no goods = none ∧
    reconcile 5 5 .yes (observe [] []) = none := by decide +kernel

end Lean4Terms.Analysis.Alibaba.XiangtaoExit
