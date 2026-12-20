import Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54.Agreement
import Lean4Terms.Corporations.Alibaba.DingTalk.US.Services.Effective20260108H43ed63cf.Agreement

namespace Lean4Terms.Analysis.Alibaba.DingControls
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.DingTalk.CN.Services.Effective20240703H404c7b54
  (paragraph_7615 paragraph_10168 paragraph_4931 paragraph_5985 paragraph_7514
   paragraph_12502 paragraph_12620 paragraph_15072)
open Lean4Terms.Corporations.Alibaba.DingTalk.US.Services.Effective20260108H43ed63cf
  (paragraph_22855 paragraph_23217 paragraph_1569 paragraph_44082 paragraph_20325
   paragraph_19033 paragraph_37352 paragraph_38182 paragraph_38429 paragraph_63869
   paragraph_63634)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Compare the same duration under two separate registrations. The two
    login records need not be shared between platforms. -/
def lapse (months : Nat) : Evidence
  | .«手机注册钉钉账号» | .«已注册账号» => .yes
  | .«连续超过十二个月未登录钉钉» => if 12 < months then .yes else .no
  | .«连续十二个月未登录应用» => if 12 ≤ months then .yes else .no
  | _ => .unknown

theorem twelfthMonth (m : Nat) :
    (paragraph_7615.scope .provider .power .«回收钉钉账号» (lapse m) = .no ∧
     paragraph_22855.scope .provider .power .«终止账户» (lapse m) = .yes) ↔ m = 12 := by
  have a : paragraph_7615.scope .provider .power .«回收钉钉账号» (lapse m) =
      (if 12 < m then Truth.yes else Truth.no) := by
    change either .no (both (both (both (both .yes .yes)
      (if 12 < m then .yes else .no)) .yes) .yes) = _
    split <;> rfl
  have b : paragraph_22855.scope .provider .power .«终止账户» (lapse m) =
      (if 12 ≤ m then Truth.yes else Truth.no) := by
    change either .no (both (both (both (both .yes .yes)
      (if 12 ≤ m then .yes else .no)) .yes) .yes) = _
    split <;> rfl
  rw [a, b]
  split <;> split <;> simp_all <;> omega

theorem notYetDeleted :
    paragraph_7615.scope .provider .power .«回收钉钉账号» (lapse 13) = .yes ∧
    paragraph_10168.scope .provider .power .«删除账号相关内容信息» (lapse 13) = .unknown ∧
    paragraph_22855.scope .provider .power .«终止账户» (lapse 13) = .yes ∧
    paragraph_23217.scope .provider .power .«永久删除全部账号内容数据» (lapse 13) = .unknown := by
  decide +kernel

theorem acrossBoundary :
    let s := observe [.«邮箱注册并使用», .«与大陆钉钉用户互动», .«交叉域最终用户所生数据»,
      .«管理员同意»] [.«最终用户授权同意», .«以加86号码注册»]
    paragraph_1569.scope .parties .effect .«适用国际版服务条款» s = .yes ∧
    paragraph_44082.scope .provider .duty .«必要限度向钉钉共享信息» s = .yes ∧
    paragraph_4931.scope .provider .ban .«向组织或管理员共享上述数据» s = .yes ∧
    paragraph_5985.scope .provider .ban .«共享组织控制数据» s = .no := by decide +kernel

theorem referenceIsMaterial :
    let s := observe [.«转让或交他人使用标准账号», .«违反国际版第五条第七款», .«违反服务条款»]
      [.«违反国际版第五条第八款»]
    paragraph_7514.scope .provider .power .«不经通知立即收回账号» s = .yes ∧
    paragraph_20325.scope .provider .power .«无需另行通知立即收回账号» s .printedReference = .no ∧
    paragraph_20325.scope .provider .power .«无需另行通知立即收回账号» s .currentParagraph = .yes ∧
    paragraph_19033.scope .provider .power .«终止账户或访问» s = .yes := by decide +kernel

theorem priceAndExit :
    let free := observe [.«原免费服务»] []
    let s := observe [.«涨价», .«不同意涨价», .«调整收费标准或方式»]
      [.«平台已允许取消»]
    paragraph_12502.scope .provider .power .«官网或应用提前七天公告收费标准及方式» s = .yes ∧
    paragraph_12620.scope .provider .noDuty .«事先取得用户同意» s = .yes ∧
    paragraph_37352.scope .provider .power .«官网或应用提前七日告知收费与支付方式» free = .yes ∧
    paragraph_38182.scope .provider .duty .«至少提前十五天通知» s = .yes ∧
    paragraph_38182.scope .user .power .«取消收费服务» s .rightOnIncrease = .yes ∧
    paragraph_38429.scope .user .power .«随时取消收费服务» s = .no := by decide +kernel

/-- Proposed receipt rule for objections to a notified increase. Notice
    dispatch, delivery to a designated channel and actual opening differ. -/
def objection (opened delivered : Truth) :=
  let log : Evidence := fun f =>
    if f == .«平台打开用户电子通知» then opened else .unknown
  let old := paragraph_63869.scope .user .effect .«平台视为收到电子通知» log
  (old, either old delivered)

theorem unopenable :
    let s := observe [.«平台已发出通知», .«平台电子通知已交付»] [.«平台打开用户电子通知»]
    paragraph_15072.scope .provider .effect .«发送日起七天内视为送达或生效» s = .yes ∧
    paragraph_63634.scope .provider .effect .«用户视为收到电子通知» s = .yes ∧
    paragraph_63869.scope .user .effect .«平台视为收到电子通知» s = .no ∧
    objection .no .yes = (.no, .yes) ∧ objection .unknown .no = (.unknown, .unknown) ∧
    objection .no .no = (.no, .no) ∧ objection .yes .unknown = (.yes, .yes) := by decide +kernel

end Lean4Terms.Analysis.Alibaba.DingControls
