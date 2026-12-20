import Lean4Terms.Corporations.Alibaba.AliHealth.CN.Prepaid.Effective20261029Hdc65fcd4.Agreement

namespace Lean4Terms.Analysis.Alibaba.HealthPrepaid
open Lean4Terms.Agreements Lean4Terms.Corporations.Alibaba.AliHealth.CN.Prepaid.Effective20261029Hdc65fcd4

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem principalAndGifts :
    let s0 := observe
      [.«本版生效前充值», .«原三年期», .«届满仍有本金», .«使用活动赠金购物», .«商品退货退款», .«用充值赠金兑付»]
      [.«触发赠金的订单退款»]
    let s1 := observe [.«触发赠金的订单退款», .«活动赠金已核销»] []
    paragraph_967.scope .provider .effect .«三年到期次日自动转长期» s0 = .yes ∧
    paragraph_1477.scope .user .effect .«充值赠金到账起365自然日有效且无息» s0 = .yes ∧
    paragraph_1580.scope .provider .duty .«充值赠金退资产账户且沿原有效期» s0 = .yes ∧
    paragraph_2075.scope .provider .duty .«应退活动赠金回账户且沿原有效期» s0 = .yes ∧
    paragraph_2134.scope .provider .effect .«从原订单退款扣已用活动赠金» s0 = .no ∧
    paragraph_2134.scope .provider .effect .«从原订单退款扣已用活动赠金» s1 = .yes := by
  decide +kernel

theorem notACashout :
    let s0 := observe [.«原拟全赠金», .«商品额超过一元», .«本金至少一元», .«九元订单赠金十元本金百元»] []
    let s1 := observe [.«原拟全赠金», .«商品额超过一元»] [.«本金至少一元»]
    let s2 := observe [.«原拟全赠金»] [.«商品额超过一元»]
    paragraph_2862.scope .provider .effect .«本金与充值赠金累计入账» s0 = .yes ∧
    paragraph_3094.scope .user .effect .«示例赠金八元本金一元» s0 = .yes ∧
    paragraph_3094.scope .user .duty .«至少支付一元本金» s0 = .yes ∧
    paragraph_3094.scope .user .duty .«支付一元现金» s0 = .no ∧
    paragraph_3094.scope .user .duty .«支付一元现金» s1 = .yes ∧
    paragraph_3094.scope .user .duty .«由本金或现金支付» s2 = .yes ∧
    paragraph_3094.scope .provider .effect .«无法全用赠金» s2 = .yes ∧
    paragraph_3094.scope .user .duty .«支付一元现金» s2 = .no := by
  decide +kernel

theorem familyGrant :
    let s0 := observe [.«全家卡额外赠金到账», .«到账后实耗任意赠金», .«获全家卡额外赠金»] [.«依全家卡协议实际退款退卡»]
    let s1 := observe [.«获全家卡额外赠金», .«依全家卡协议实际退款退卡»] []
    paragraph_1654.scope .user .effect .«视为使用全家卡权益» s0 = .yes ∧
    paragraph_1654.scope .provider .power .«收回全家卡额外赠金» s0 = .no ∧
    paragraph_1654.scope .provider .power .«收回全家卡额外赠金» s1 = .yes ∧
    paragraph_1654.scope .user .effect .«视为使用全家卡权益» s1 = .unknown := by
  decide +kernel

theorem channelsAndLimits :
    let s0 := observe [.«手机天猫APP», .«个人跨境年度交易超过两万六千元», .«微信支付»] []
    paragraph_2805.scope .provider .effect .«当前支持充值金支付» s0 = .yes ∧
    paragraph_3306.scope .provider .effect .«无法用充值金购跨境商品» s0 = .yes ∧
    paragraph_2555.scope .user .permission .«两家自营店抵扣商品价款» s0 = .no ∧
    paragraph_2555.scope .provider .effect .«暂不支持账户支付» s0 = .yes := by
  decide +kernel

theorem applicationBeforeCheck :
    let s0 := observe
      [.«申请退充值卡», .«购卡已开票», .«纸质发票», .«充值金被限制使用», .«账户仍有余额», .«剩余本金不高于已用充值赠金»]
      [.«存在应退款»]
    let s1 := observe [.«申请退充值卡», .«存在应退款»] [.«购卡已开票»]
    let s2 := observe [.«存在应退款», .«退卡材料核查无误»] []
    paragraph_3657.scope .user .duty .«出示并交还原始发票» s0 = .yes ∧
    paragraph_3657.scope .user .liability .«自付发票退运费» s0 = .yes ∧
    paragraph_4654.scope .user .permission .«联系客服申请退本金» s0 = .yes ∧
    paragraph_4654.scope .provider .effect .«两类赠金不退且本金扣已用充值赠金» s0 = .yes ∧
    paragraph_3505.scope .provider .effect .«充值赠金和活动赠金均不兑现金» s0 = .yes ∧
    paragraph_3567.scope .provider .effect .«无可退现金» s0 = .yes ∧
    paragraph_3728.scope .provider .duty .«三十个工作日内退至购卡支付账户» s0 = .no ∧
    paragraph_3657.scope .user .duty .«出示并交还原始发票» s1 = .no ∧
    paragraph_3657.scope .user .duty .«提交订单购买凭证» s1 = .yes ∧
    paragraph_3728.scope .provider .duty .«三十个工作日内退至购卡支付账户» s1 = .unknown ∧
    paragraph_3728.scope .provider .duty .«三十个工作日内退至购卡支付账户» s2 = .yes := by
  decide +kernel

theorem differentRemedies :
    let s0 := observe [.«拒绝依法核实身份或交易», .«充值金被限制使用», .«账户仍有余额»] [.«购买或使用充值金违规»]
    let s1 := observe [.«购买或使用充值金违规»] []
    paragraph_3828.scope .provider .power .«暂停或终止充值金使用» s0 = .yes ∧
    paragraph_4654.scope .provider .effect .«取消购买及继续使用和获充值赠金资格» s0 = .no ∧
    paragraph_4654.scope .user .permission .«联系客服申请退本金» s0 = .yes ∧
    paragraph_4654.scope .provider .power .«撤销违规交易» s1 = .yes ∧
    paragraph_4654.scope .provider .effect .«追究法律责任» s1 = .unknown := by
  decide +kernel

theorem sameUser :
    let s0 := observe [.«账户收件人地址联系方式或网络地址等至少一项符合», .«身份信息相似»] [.«次数规则已调整»]
    let s1 := observe [.«次数规则已调整»] []
    paragraph_4384.scope .provider .effect .«认定为同一用户» s0 = .yes ∧
    paragraph_719.scope .user .ban .«同一用户首充专享超过一次» s0 = .yes ∧
    paragraph_719.scope .user .ban .«同一用户首充专享超过一次» s1 = .no ∧
    paragraph_719.scope .provider .priority .«以充值页新限制为准» s1 = .yes := by
  decide +kernel


/-- In fen. The two amounts are observed at the refund cut-off.
    Absence of the application or a missing ledger is not a zero balance. -/
def returnQuote (s : Evidence) (balance spent : Option Nat) : Option Nat :=
  match paragraph_3567.scope .provider .effect .«退额取剩余本金扣已用充值赠金的非负部分» s,
      balance, spent with
  | .yes, some b, some g => some (b - g)
  | _, _, _ => none

def application (covered : Truth) : Evidence
  | .«申请退充值卡» => .yes
  | .«剩余本金不高于已用充值赠金» => covered
  | _ => .unknown

def request (b g : Nat) := application (if b ≤ g then .yes else .no)

theorem noCashIff (b g : Nat) :
    (returnQuote (request b g) (some b) (some g) = some 0 ↔ b ≤ g) ∧
    (paragraph_3567.scope .provider .effect .«无可退现金» (request b g) = .yes ↔ b ≤ g) := by
  constructor
  · change (some (b - g) : Option Nat) = some 0 ↔ b ≤ g
    simp only [Option.some.injEq]
    omega
  · have h (v : Truth) : paragraph_3567.scope .provider .effect .«无可退现金» (application v) = v := by
      cases v <;> decide +kernel
    simp only [request, h]
    split <;> simp_all

/-- A single covered purchase using only top-up bonuses and principal.
    No reversals, additional credits or previous purchases. -/
theorem singlePurchase (initial cost used : Nat) (hg : used ≤ cost) (hp : cost - used ≤ initial) :
    initial - (cost - used) + (cost - used) = initial ∧
    returnQuote (request (initial - (cost - used)) used)
      (some (initial - (cost - used))) (some used) = some (initial - cost) := by
  refine ⟨Nat.sub_add_cancel hp, ?_⟩
  change some (initial - (cost - used) - used) = some (initial - cost)
  congr 1
  omega

theorem publishedExample :
    let s := observe [.«九元订单赠金十元本金百元», .«原拟全赠金», .«商品额超过一元»,
      .«本金至少一元», .«申请退充值卡»] []
    paragraph_2862.scope .provider .effect .«等额抵人民币且先赠金后本金同类短期优先» s = .yes ∧
    paragraph_3094.scope .user .duty .«至少支付一元本金» s = .yes ∧
    paragraph_3094.scope .user .effect .«示例赠金八元本金一元» s = .yes ∧
    returnQuote s (some 9900) (some 800) = some 9100 ∧
    returnQuote s (some 9900) none = none ∧
    returnQuote (observe [] []) (some 9900) (some 800) = none := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Alibaba.HealthPrepaid
