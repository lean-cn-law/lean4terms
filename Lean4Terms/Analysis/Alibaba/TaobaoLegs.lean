import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.US.Overseas.Effective20250902Hef28ba99.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.OverseasReference.Effective20250902Hb506b247.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.US.OverseasShopping.Effective20250902H6706bb0e.Agreement

namespace Lean4Terms.Analysis.Alibaba.TaobaoLegs
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e
  (paragraph_12460 paragraph_2671 paragraph_8993 paragraph_12110)
open Lean4Terms.Corporations.Alibaba.Taobao.US.Overseas.Effective20250902Hef28ba99
  (paragraph_2104 paragraph_9767 paragraph_28178 paragraph_41883 paragraph_40419
   paragraph_41381)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.OverseasReference.Effective20250902Hb506b247
  (paragraph_760 paragraph_2639 paragraph_7516 paragraph_11074 paragraph_10708)
open Lean4Terms.Corporations.Alibaba.Taobao.US.OverseasShopping.Effective20250902H6706bb0e
  (paragraph_11917 paragraph_9618 paragraph_1438 paragraph_12463)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Separate the phone currently linked from the phone used at sign-up.
    Other indicators and mainland authentication are controlled. -/
def phone (linked registered : Truth) : Evidence
  | .«其他合理推断» | .«依注册登录等合理推断境外» => .yes
  | .«实名境内» => .no
  | .«绑定境内手机号且未认证境外身份» => linked
  | .«注册用境内手机号且未认证境外身份» => registered
  | _ => .unknown

def domestic (s : Evidence) := paragraph_12460.scope .provider .power .«按所列线索识别为境外用户» s
def english (s : Evidence) := paragraph_2104.scope .provider .effect .«符合列举的境外识别条件» s

theorem selectors (linked registered : Truth) :
    let s := phone linked registered
    (domestic s ≠ english s ↔ linked ≠ registered) ∧
    paragraph_760.scope .provider .effect .«落入中文境外用户定义» s = .yes ∧
    paragraph_12460.scope .provider .priority .«境外版取代大陆版» s = .unknown := by
  cases linked <;> cases registered <;> decide +kernel

theorem boundLater :
    let s := phone .yes .no
    domestic s = .no ∧ english s = .yes ∧
    paragraph_760.scope .provider .effect .«落入中文境外用户定义» s = .yes ∧
    domestic (phone .no .yes) = .yes ∧ english (phone .no .yes) = .no := by decide +kernel

theorem realNameControl :
    let s := observe [.«连续六个月未登录任一阿里平台», .«连续六个月未登录淘宝及约定关联平台»,
      .«无未到期有效业务», .«无活跃业务»] [.«未绑定实名支付宝»]
    paragraph_2671.scope .provider .power .«回收账户» s = .no ∧
    paragraph_2639.scope .provider .power .«回收账户» s = .yes ∧
    paragraph_9767.scope .provider .power .«停用账户» s = .yes ∧
    paragraph_9767.scope .provider .effect .«相应服务终止» s = .unknown := by decide +kernel

def response (proof explanation : Truth) : Evidence
  | .«用户数据异常» => .yes
  | .«充分举证» => proof
  | .«合理解释» => explanation
  | _ => .unknown

def chineseGround (s : Evidence) (r : Reading) :=
  paragraph_7516.scope .user .effect .«被认定违约» s r
def englishGround (s : Evidence) := paragraph_28178.scope .user .effect .«被认定违约» s

theorem whenItMatters (proof explanation : Truth) :
    let s := response proof explanation
    (chineseGround s .eitherResponseMissing ≠ englishGround s ↔ proof ≠ explanation) ∧
    chineseGround s .eitherResponseMissing =
      paragraph_8993.scope .user .effect .«被认定违约» s .eitherResponseMissing ∧
    paragraph_7516.scope .user .duty .«充分举证» s = .yes ∧
    paragraph_28178.scope .user .duty .«充分举证» s = .unknown := by
  cases proof <;> cases explanation <;> decide +kernel

theorem permissiveReading (s : Evidence) :
    chineseGround s .bothResponsesMissing = englishGround s := rfl

def precedence (s : Evidence) (v : Truth) (r : Reading) :=
  (paragraph_11074.preference .«境外协议中文优先» s
      ⟨11074, "境外协议英文@ATO", "alibaba-taobao-overseas-us-ef28ba9996f91c65", v⟩,
   paragraph_41883.preference .«境外协议中文优先» s
      ⟨41883, "境外协议中文@ATC", "alibaba-taobao-overseasreference-cn-b506b2477f6a6108", v⟩ r)

theorem noSilentCorrection :
    let conflict := observe [.«境外协议语言冲突»] []
    let s := response .no .yes
    chineseGround s .eitherResponseMissing = .yes ∧ englishGround s = .no ∧
    precedence conflict .yes .literalPolicy = (.yes, .unknown) ∧
    precedence conflict .yes .agreementSelfReference = (.yes, .yes) ∧
    precedence conflict .unknown .agreementSelfReference = (.unknown, .unknown) ∧
    precedence (observe [] [.«境外协议语言冲突»]) .yes .agreementSelfReference = (.no, .no) := by
  decide +kernel

/-- A proposed referral when two readings do not coincide. Unknown
    evidence never turns into a positive adverse determination. -/
def commonOutcome (a b : Truth) : Truth := if a == b then a else .unknown

theorem sameAnswerOnly (s : Evidence) :
    let a := chineseGround s .eitherResponseMissing
    let b := englishGround s
    (commonOutcome a b = .yes ↔ a = .yes ∧ b = .yes) ∧
    (commonOutcome a b = .no ↔ a = .no ∧ b = .no) := by
  cases chineseGround s .eitherResponseMissing <;> cases englishGround s <;> decide +kernel

theorem holdMixed :
    let joint := fun s => commonOutcome (chineseGround s .eitherResponseMissing) (englishGround s)
    joint (response .no .yes) = .unknown ∧ joint (response .yes .unknown) = .unknown ∧
    joint (response .no .no) = .yes ∧ joint (response .yes .yes) = .no := by decide +kernel

theorem sameSurvivingDuty (s : Evidence) :
    paragraph_12110.scope .user .duty .«继续履行协议及订单» s =
    paragraph_10708.scope .user .duty .«继续履行协议及订单» s ∧
    paragraph_10708.scope .user .duty .«继续履行协议及订单» s =
    paragraph_40419.scope .user .duty .«继续履行协议及订单» s := ⟨rfl, rfl⟩

theorem survivalWithoutRenewal :
    let s := observe [.«协议终止», .«存续期间订单», .«相对方要求继续履行»,
      .«与淘宝网协议到期终止», .«购物协议期限届满», .«购物协议终止», .«持有回寄信息»] []
    paragraph_40419.scope .user .duty .«继续履行协议及订单» s = .yes ∧
    paragraph_11917.scope .parties .effect .«自动续约三年» s = .no ∧
    paragraph_11917.scope .user .effect .«数据处理安全义务延续» s = .yes ∧
    paragraph_9618.scope .user .duty .«七个自然日内删除含所有备份» s = .yes := by decide +kernel

theorem limitedPriority :
    let s := observe [.«与平台服务有关争议», .«协商不成», .«购物协议争议»,
      .«任一方请求仲裁», .«本项购物服务适用», .«购物协议有对应规定»] [.«通知另一方»]
    let b : Binding := ⟨1438, "淘宝境外服务英文@ATO", "alibaba-taobao-overseas-us-ef28ba9996f91c65", .yes⟩
    paragraph_41381.scope .parties .permission .«向香港国际仲裁中心提请仲裁» s = .yes ∧
    paragraph_1438.preference .«购物特别约定优先» s b = .yes ∧
    paragraph_1438.preference .«购物特别约定优先» s { b with verifiedScope := .unknown } = .unknown ∧
    paragraph_1438.preference .«购物特别约定优先» (observe [] [.«购物协议有对应规定»]) b = .no ∧
    paragraph_12463.scope .parties .duty .«提交香港国际仲裁中心依通知时规则仲裁» s = .no := by decide +kernel

end Lean4Terms.Analysis.Alibaba.TaobaoLegs
