import Lean4Terms.Corporations.Alibaba.Hema.CN.GiftCard.Observed20261219H9fb05c3c.Agreement
import Lean4Terms.Corporations.Alibaba.Hema.CN.Voucher.Observed20261219H1c4ac66f.Agreement
import Lean4Terms.Corporations.Alibaba.Hema.CN.Redemption.Updated20260226Ha0c05bf4.Agreement
import Lean4Terms.Corporations.Alibaba.Hema.CN.Membership.Effective20261020Hccf936b1.Agreement
import Lean4Terms.Corporations.Alibaba.Hema.CN.Conduct.Observed20261219H3672f1fc.Agreement
import Lean4Terms.Corporations.Alibaba.Hema.CN.BasicPrivacy.Effective20240328Hfbc8b47f.Agreement
import Lean4Terms.Corporations.Alibaba.Hema.CN.XBenefits.Observed20261219He84c13ab.Agreement

namespace Lean4Terms.Analysis.Alibaba.HemaExit
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Hema.CN.GiftCard.Observed20261219H9fb05c3c
  (paragraph_2499 paragraph_753 paragraph_1740 paragraph_2031 paragraph_2761
   paragraph_2874)
open Lean4Terms.Corporations.Alibaba.Hema.CN.Voucher.Observed20261219H1c4ac66f
  (paragraph_2108 paragraph_566 paragraph_1368 paragraph_2370 paragraph_2483)
open Lean4Terms.Corporations.Alibaba.Hema.CN.Redemption.Updated20260226Ha0c05bf4
  (paragraph_91 paragraph_320)
open Lean4Terms.Corporations.Alibaba.Hema.CN.Membership.Effective20261020Hccf936b1
  (paragraph_2429 paragraph_3449 paragraph_3948 paragraph_8947 paragraph_1892)
open Lean4Terms.Corporations.Alibaba.Hema.CN.Conduct.Observed20261219H3672f1fc
  (paragraph_1364 paragraph_694)
open Lean4Terms.Corporations.Alibaba.Hema.CN.BasicPrivacy.Effective20240328Hfbc8b47f
  (paragraph_11511 paragraph_11421 paragraph_11475)
open Lean4Terms.Corporations.Alibaba.Hema.CN.XBenefits.Observed20261219He84c13ab
  (paragraph_2701 paragraph_4028 paragraph_2064)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The triple of local duties is ordered by original instrument,
    purchaser's other instrument, user's account balance. -/
def path (c : Clause) (s : Evidence) :=
  (c.scope .provider .duty .«退回使用人绑定原凭证» s,
   c.scope .provider .duty .«退到购买人其他同类凭证» s,
   c.scope .provider .duty .«退到使用人盒马账户余额» s)

def returned (present over more : Truth) : Evidence
  | .«使用本凭证购物退货» => .yes
  | .«原凭证存在» => present
  | .«退款后超单张限额» => over
  | .«购买人有其他同类凭证» => more
  | _ => .unknown

theorem sameOrder (p o m : Truth) :
    let s := returned p o m
    let other := either (invert p) o
    path paragraph_2499 s = path paragraph_2108 s ∧
    path paragraph_2499 s = (both p (invert o), both other m, both other (invert m)) := by
  cases p <;> cases o <;> cases m <;> decide +kernel

theorem differentRecipients :
    let parties := observe [.«本凭证售出», .«购买人与使用人不同»] []
    paragraph_753.scope .user .effect .«附带权益仅归购买人» parties = .yes ∧
    paragraph_566.scope .user .effect .«使用人视为已获购买人合法授权» parties = .yes ∧
    path paragraph_2499 (returned .no .unknown .yes) = (.no, .yes, .no) ∧
    path paragraph_2108 (returned .no .unknown .no) = (.no, .no, .yes) ∧
    path paragraph_2499 (returned .no .unknown .unknown) = (.no, .unknown, .unknown) := by
  decide +kernel

theorem scopeIsNotInterchangeable :
    let s := observe [.«属购买人或使用人», .«盒马主体自营», .«在列明购物渠道», .«洗衣洗鞋卡适用服务»]
        [.«活动规则排除商品», .«受政策法规限制»]
    paragraph_1740.scope .user .permission .«在门店或盒马应用使用本凭证» s = .yes ∧
    paragraph_1368.scope .user .permission .«在门店或盒马应用使用本凭证» s = .yes ∧
    paragraph_91.scope .user .permission .«以礼品卡支付自营洗衣洗鞋» s = .yes ∧
    paragraph_320.scope .user .permission .«以提货券抵扣» s = .no := by decide +kernel

theorem usedButReplaceable :
    let s := observe [.«已判定异常账户», .«任一盒马渠道已判定异常», .«已绑定本人盒马账户»,
      .«凭证因此无法使用», .«使用人盒马账户不可用», .«备齐有效身份证购买凭证及原凭证», .«符合法律法规»]
      [.«从未消费该凭证», .«公司终止该凭证业务», .«盒马服务注销完成»]
    paragraph_2429.scope .user .effect .«所有盒马渠道均不能登录及接受服务» s = .yes ∧
    paragraph_3449.scope .provider .power .«注销异常账户» s = .yes ∧
    paragraph_3948.scope .provider .effect .«清零未消费礼品卡余额或优惠券等» s .directClearance = .no ∧
    paragraph_2031.scope .user .ban .«重新绑定凭证» s = .yes ∧
    paragraph_2761.scope .user .permission .«到适用线下门店办理补发» s = .yes ∧
    paragraph_2874.scope .provider .permission .«提供免手续费退回» s = .no ∧
    paragraph_2370.scope .user .permission .«到适用线下门店办理补发» s = .yes ∧
    paragraph_2483.scope .provider .permission .«提供免手续费退回» s = .no := by decide +kernel

theorem allegationOnly :
    let s := observe [.«收到他人举报或投诉»] [.«有合理理由相信违反会员协议或规范»,
      .«主动注销账号», .«主动注销盒马服务»]
    paragraph_1364.scope .provider .power .«按情节警告限用封禁或注销» s .reportSuffices = .yes ∧
    paragraph_1364.scope .provider .power .«按情节警告限用封禁或注销» s .violationRequired = .no ∧
    paragraph_3449.scope .provider .effect .«判为异常账户» s = .unknown ∧
    paragraph_2429.scope .user .effect .«所有盒马渠道均不能登录及接受服务» s = .unknown ∧
    paragraph_11511.scope .provider .duty .«停止提供盒马产品和服务» s = .no := by decide +kernel

theorem noAutomaticClearance :
    let requested := observe [.«提交盒马注销申请», .«仍有未完结订单», .«使用本凭证购物退货»]
      [.«原凭证存在», .«购买人有其他同类凭证», .«盒马服务注销完成»]
    let viaApp := observe [.«应用路径注销申请成功»] []
    let viaSupport := observe [.«客服路径注销申请成功»] []
    path paragraph_2499 requested = (.no, .no, .yes) ∧
    paragraph_3948.scope .provider .possibility .«视为放弃有关权益» requested .remainingInterests = .yes ∧
    paragraph_3948.scope .provider .effect .«清零未消费礼品卡余额或优惠券等» requested .directClearance = .no ∧
    paragraph_11421.scope .user .effect .«申请成功即时生效» requested = .unknown ∧
    paragraph_11511.scope .provider .duty .«停止提供盒马产品和服务» requested = .unknown ∧
    paragraph_11421.scope .user .effect .«申请成功即时生效» viaApp = .yes ∧
    paragraph_11475.scope .user .effect .«申请成功后十五天内生效» viaSupport = .yes := by decide +kernel

/-- Hypothetical trace. A routing duty alone neither credits a balance
    nor establishes successful cancellation. These are separate inputs. -/
def afterCredit (credited closed waived : Truth) : Evidence
  | .«账户内有未消费卡券或余额» => credited
  | .«盒马服务注销完成» | .«主动注销盒马服务» => closed
  | .«已对该权益作放弃处理» => waived
  | .«主动注销账号» => .no
  | _ => .unknown

def clear (s : Evidence) (r : Reading) :=
  paragraph_3948.scope .provider .effect .«清零未消费礼品卡余额或优惠券等» s r

theorem twoStages (credit done waiver : Truth) :
    let s := afterCredit credit done waiver
    paragraph_11511.scope .provider .duty .«停止提供盒马产品和服务» s = done ∧
    clear s .directClearance = both done credit ∧
    clear s .followingWaiver = both (both done credit) waiver := by
  cases credit <;> cases done <;> cases waiver <;> decide +kernel

/-- Proposed safeguard: shield this particular refund from clearance
    until an independent route is verified or an informed waiver recorded.
    Other ledgers and account closure are untouched. -/
def protectedClear (s : Evidence) (reachable waived : Truth) :=
  let routed := paragraph_2499.scope .provider .duty .«退到使用人盒马账户余额» s
  both (clear s .directClearance) (either (invert routed) (either reachable waived))

theorem safeguard (s : Evidence) (reachable waived : Truth) :
    let routed := paragraph_2499.scope .provider .duty .«退到使用人盒马账户余额» s
    protectedClear s reachable waived = .yes ↔
      clear s .directClearance = .yes ∧ (routed = .no ∨ reachable = .yes ∨ waived = .yes) := by
  unfold protectedClear
  cases paragraph_2499.scope .provider .duty .«退到使用人盒马账户余额» s <;>
    cases clear s .directClearance <;> cases reachable <;> cases waived <;> decide +kernel

theorem protectedRefund :
    let s := observe [.«使用本凭证购物退货», .«账户内有未消费卡券或余额», .«盒马服务注销完成»,
      .«主动注销盒马服务», .«协议终止»] [.«购买人有其他同类凭证», .«原凭证存在», .«已对该权益作放弃处理»]
    clear s .directClearance = .yes ∧ clear s .followingWaiver = .no ∧
    protectedClear s .no .no = .no ∧ protectedClear s .unknown .no = .unknown ∧
    protectedClear s .yes .no = .yes ∧ protectedClear s .no .yes = .yes ∧
    paragraph_11511.scope .provider .duty .«停止提供盒马产品和服务» s = .yes ∧
    paragraph_8947.scope .parties .effect .«终止不影响终止前已产生的权利义务» s = .yes := by
  decide +kernel

theorem expiredPoints :
    let s := observe [.«拟开通盒马X会员», .«用积分订单退货退款», .«返还时原积分过期»,
      .«X会员有效期已终止»] [.«恶意退货退款», .«异常套现积分», .«违反X会员服务协议»]
    paragraph_1892.scope .user .duty .«先成为会员并支付开通费与关联方签约» s = .yes ∧
    paragraph_694.scope .user .ban .«开通X会员后要求退卡» s = .no ∧
    paragraph_2701.scope .user .effect .«返还到账起七天有效» s = .yes ∧
    paragraph_4028.scope .user .effect .«各项X权益无法继续使用» s = .yes ∧
    paragraph_2064.scope .provider .power .«单方终止服务» s = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.HemaExit
