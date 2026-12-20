import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Station.Observed20261220Hced57cc1.Agreement
import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Pickup.Effective20220401H572a971a.Agreement
import Lean4Terms.Corporations.Alibaba.Cainiao.CN.Dispatch.Effective20230710H4c0db0e4.Agreement

namespace Lean4Terms.Analysis.Alibaba.CainiaoHandover
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.Station.Observed20261220Hced57cc1
  (paragraph_900 paragraph_1060 paragraph_1486 paragraph_2014 paragraph_2370
   paragraph_2558)
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.Pickup.Effective20220401H572a971a
  (paragraph_2841 paragraph_4727 paragraph_7483 paragraph_4205 paragraph_5775
   paragraph_6820 paragraph_7254 paragraph_7038 paragraph_8428 paragraph_8550
   paragraph_8764)
open Lean4Terms.Corporations.Alibaba.Cainiao.CN.Dispatch.Effective20230710H4c0db0e4
  (paragraph_2110 paragraph_5725 paragraph_2895 paragraph_4706 paragraph_1583
   paragraph_6659 paragraph_6777 paragraph_6994)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem differentResponsibilities :
    let s := observe [.«转交物流商之前», .«驿站故意», .«站点保管不当致丢失少件破损»,
      .«纠纷需协助», .«绕开系统另约服务»] [.«物流企业原因致丢失少件破损»]
    paragraph_900.scope .provider .effect .«菜鸟不参与寄递关系不因官方合作标识改变» s = .yes ∧
    paragraph_1060.scope .provider .disclaimer .«对驿站或物流商与用户权利义务担保或连带责任» s = .yes ∧
    paragraph_1486.scope .station .duty .«赔偿寄件损失» s = .yes ∧
    paragraph_1486.scope .carrier .duty .«赔偿寄件损失» s = .no ∧
    paragraph_2841.scope .provider .permission .«介入协调» s = .yes ∧
    paragraph_2110.scope .provider .disclaimer .«担保和连带责任» s = .yes := by decide +kernel

theorem missingProof :
    let s := observe [.«系统在线下单», .«投诉不能证明单号或运单», .«无法据此向物流商主张权利»,
      .«无法据此主张权利»] []
    let t := observe [.«系统在线下单», .«线上与线下面单一致»] [.«无法据此主张权利»]
    paragraph_2014.scope .group .disclaimer .«菜鸟或站点不担无法主张权利责任» s = .yes ∧
    paragraph_4727.scope .provider .disclaimer .«无法主张寄递履行权利所致责任» s = .yes ∧
    paragraph_7483.scope .user .claim .«适用菜鸟赔付承诺» s = .unknown ∧
    paragraph_5725.scope .user .claim .«适用菜鸟赔付承诺» s = .unknown ∧
    paragraph_7483.scope .user .claim .«适用菜鸟赔付承诺» t = .yes ∧
    paragraph_4727.scope .provider .disclaimer .«无法主张寄递履行权利所致责任» t = .no := by
  decide +kernel

theorem identityRecord :
    let s := observe [.«已认证录入», .«再次用上门服务», .«同一物流商», .«录入与预留不一致»]
      [.«同一人员»]
    paragraph_4205.scope .provider .effect .«预先脱敏显示最近一次实名供核验» s = .no ∧
    paragraph_4205.scope .user .claim .«电话要求删除预录实名» s = .yes ∧
    paragraph_2895.scope .carrier .duty .«依法采集实名信息使用线下证件实名» s = .yes ∧
    paragraph_2370.scope .user .permission .«用支付宝实名或阿里实人通行证提供实名» s = .yes ∧
    paragraph_2558.scope .provider .permission .«将预留信息脱敏展示供现场核验» s = .yes := by
  decide +kernel

theorem bills :
    let s := observe [.«获运费险垫付», .«保险另因拒付», .«因特殊支付条款实际未付»,
      .«物流商承接确认揽收»] [.«法律法规另有规定», .«未及时付清»]
    let t := observe [.«享受商家或第三方代付», .«超过代付额度», .«未及时付清»,
      .«客诉判定菜鸟应向用户赔付»] []
    paragraph_5775.scope .user .advice .«通过支付宝在线或系统其他方式支付» s = .yes ∧
    paragraph_4706.scope .user .duty .«使用支付宝在线签约代扣支付» s = .yes ∧
    paragraph_1583.scope .provider .effect .«自动代扣服务费» s = .yes ∧
    paragraph_6820.scope .provider .power .«要求用户进一步支付垫付费» s = .yes ∧
    paragraph_7254.scope .provider .noDuty .«向用户开票» s = .yes ∧
    paragraph_5775.scope .provider .power .«从应赔用户款项扣未足费用及损失» s = .no ∧
    paragraph_7038.scope .user .duty .«另付超额物流费» t = .yes ∧
    paragraph_5775.scope .provider .power .«从应赔用户款项扣未足费用及损失» t = .yes := by
  decide +kernel

theorem paymentAddress :
    let s := observe [.«投诉成立», .«合作客户要求统一赔付», .«代付场景», .«货物丢损等应赔»]
      [.«特别约定», .«特别指示仅赔用户», .«重复赔付»]
    paragraph_8428.scope .group .duty .«菜鸟及指定物流商直接向用户按标准赔付» s = .yes ∧
    paragraph_6659.scope .group .duty .«菜鸟及指定物流商直接向用户按标准赔付» s = .yes ∧
    paragraph_8550.scope .provider .duty .«优先向合作客户赔付» s = .yes ∧
    paragraph_6777.scope .provider .duty .«优先向合作客户赔付» s = .yes ∧
    paragraph_8764.scope .provider .disclaimer .«对客户处理结果承诺担保或连带责任» s = .yes ∧
    paragraph_6994.scope .provider .effect .«不介入合作客户与用户权益纠纷» s = .yes := by decide +kernel

/-- A suggested reconciliation procedure, restricted to complaints upheld on
    third-party-funded orders with no special agreement. A conflicting or
    undocumented instruction needs review. Only the second new payment is
    blocked, not the request for an accounting. -/
inductive Recipient where
  | customer | sender | review | settled
  deriving DecidableEq

def instructions (collect direct paid : Truth) : Evidence
  | .«代付场景» | .«货物丢损等应赔» | .«投诉成立» => .yes
  | .«特别约定» => .no
  | .«合作客户要求统一赔付» => collect
  | .«特别指示仅赔用户» => direct
  | .«重复赔付» => paid
  | _ => .unknown

def route (business sender paid : Truth) :=
  match paid, business, sender with
  | .yes, _, _ => Recipient.settled
  | .no, .yes, .no => .customer
  | .no, .no, .yes => .sender
  | _, _, _ => .review

def recipient (collect direct paid : Truth) :=
  let s := instructions collect direct paid
  route (paragraph_8550.scope .provider .duty .«优先向合作客户赔付» s)
    (paragraph_8550.scope .provider .duty .«依约直接赔给用户» s) paid

def recipientQ (collect direct paid : Truth) :=
  let s := instructions collect direct paid
  route (paragraph_6777.scope .provider .duty .«优先向合作客户赔付» s)
    (paragraph_6777.scope .provider .duty .«依约直接赔给用户» s) paid

theorem oneRecipient (collect direct paid : Truth) :
    recipient collect direct paid = recipientQ collect direct paid ∧
    (recipient collect direct paid = .customer ↔
       collect = .yes ∧ direct = .no ∧ paid = .no) ∧
    (recipient collect direct paid = .sender ↔
       collect = .no ∧ direct = .yes ∧ paid = .no) ∧
    (recipient collect direct paid = .settled ↔ paid = .yes) := by
  cases collect <;> cases direct <;> cases paid <;> decide +kernel

theorem costOfReview :
    recipient .no .no .no = .review ∧ recipientQ .yes .yes .no = .review ∧
    recipient .yes .no .unknown = .review ∧ recipient .unknown .yes .no = .review ∧
    recipient .yes .no .no = .customer ∧ recipient .no .yes .no = .sender ∧
    recipient .yes .no .yes = .settled := by decide +kernel

/-- When neither instruction exists, fall back to the complaint clause only
    if the claim is upheld, no payment has been made, and both absences are
    established. This is a proposed safeguard, not an assumed priority rule. -/
def fallback (result : Recipient) (collect direct paid complaint : Truth) :=
  match result, collect, direct, paid, complaint with
  | .review, .no, .no, .no, .yes => Recipient.sender
  | _, _, _, _, _ => result

def byPickup (collect direct paid : Truth) :=
  let s := instructions collect direct paid
  fallback (recipient collect direct paid) collect direct paid
    (paragraph_8428.scope .group .duty .«菜鸟及指定物流商直接向用户按标准赔付» s)

def byQianniu (collect direct paid : Truth) :=
  let s := instructions collect direct paid
  fallback (recipientQ collect direct paid) collect direct paid
    (paragraph_6659.scope .group .duty .«菜鸟及指定物流商直接向用户按标准赔付» s)

theorem defaultRoute (collect direct paid : Truth) :
    byPickup collect direct paid = byQianniu collect direct paid ∧
    (byPickup collect direct paid ≠ recipient collect direct paid ↔
      collect = .no ∧ direct = .no ∧ paid = .no) ∧
    (byPickup collect direct paid = .sender ↔
      collect = .no ∧ direct ≠ .unknown ∧ paid = .no) ∧
    (byPickup collect direct paid = .settled ↔ paid = .yes) := by
  cases collect <;> cases direct <;> cases paid <;> decide +kernel

end Lean4Terms.Analysis.Alibaba.CainiaoHandover
