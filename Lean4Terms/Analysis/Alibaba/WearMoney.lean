import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Developer.Effective20260715H4a6592ea.Agreement
import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Agreement
import Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6.Agreement

namespace Lean4Terms.Analysis.Alibaba.WearMoney
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Developer.Effective20260715H4a6592ea
  (paragraph_15591 paragraph_15605 paragraph_15623 paragraph_15639 paragraph_15648
   paragraph_15102 paragraph_11378 paragraph_15729 paragraph_15773 paragraph_10748
   paragraph_10953 paragraph_10970 paragraph_11114)
open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e
  (paragraph_9929 paragraph_9816)
open Lean4Terms.Corporations.Alibaba.QwenWear.CN.Services.Effective20251212H70702af6
  (paragraph_21595)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Seven positions on the integer-yuan line. At a shared endpoint a
    two-row match is kept as evidence, never summed as two sanctions. -/
inductive Position where
  | first | atThree | second | atTwenty | third | atHundred | fourth

def locate (n : Nat) :=
  if n < 30000 then Position.first else if n = 30000 then .atThree
  else if n < 200000 then .second else if n = 200000 then .atTwenty
  else if n < 1000000 then .third else if n = 1000000 then .atHundred else .fourth

def amountFacts (x : Position) : Evidence :=
  let hit := match x with
    | .first => Fact.«不足三万元»
    | .atThree => .«等于三万元»
    | .second => .«三万与二十万之间»
    | .atTwenty => .«等于二十万元»
    | .third => .«二十万与百万之间»
    | .atHundred => .«等于一百万元»
    | .fourth => .«超过一百万元»
  fun k => if k == hit then .yes else .no

def grades (x : Position) (r : Reading) :=
  let s := amountFacts x
  [paragraph_15591.scope .provider .effect .«低档» s r,
   paragraph_15605.scope .provider .effect .«较大档» s r,
   paragraph_15623.scope .provider .effect .«巨大档» s r,
   paragraph_15639.scope .provider .effect .«特别巨大档» s r]

def size (x : Position) (r : Reading) :=
  ((grades x r).filter (· == .yes)).length

def boundary : Position → Bool
  | .atThree | .atTwenty | .atHundred => true
  | _ => false

theorem bands (n : Nat) :
    (size (locate n) .closedBands = 2 ↔ n = 30000 ∨ n = 200000 ∨ n = 1000000) ∧
    size (locate n) .upperBand = 1 ∧ size (locate n) .lowerBand = 1 ∧
    (grades (locate n) .upperBand = grades (locate n) .lowerBand ↔
      boundary (locate n) = false) ∧
    size (locate 200000) .closedBands = 2 ∧
    paragraph_15648.scope .provider .power .«结合严重程度配合态度按级处置并主张赔偿»
      (observe [.«伙伴或人员违反廉洁附则»] []) = .yes ∧
    paragraph_9929.scope .provider .power .«认定商业贿赂»
      (observe [.«伙伴或人员违反廉洁附则»] []) = .unknown := by
  have h (x : Position) :
      (size x .closedBands = 2 ↔ boundary x = true) ∧
      size x .upperBand = 1 ∧ size x .lowerBand = 1 ∧
      (grades x .upperBand = grades x .lowerBand ↔ boundary x = false) := by
    cases x <;> decide +kernel
  obtain ⟨closed, upper, lower, agree⟩ := h (locate n)
  refine ⟨closed.trans ?_, upper, lower, agree, by decide +kernel⟩
  unfold locate
  repeat' split
  all_goals simp [boundary] <;> omega

theorem offset :
    let s := observe [.«遇员工索贿», .«开发者违约», .«有尚未支付款», .«合作变更或解除»]
      [.«满足要求», .«有附则赔偿», .«支付宝款项不足», .«向平台或关联方雇员顾问等提供明显超出正常洽谈利益»]
    let payment := observe [.«有尚未支付款», .«有附则赔偿»] []
    paragraph_15102.scope .user .duty .«拒绝并立即向内部主管部门投诉» s = .yes ∧
    paragraph_15102.scope .user .liability .«视作贿赂并担责» s = .no ∧
    paragraph_11378.scope .provider .power .«扣减冻结或不付相关分成费用» s = .yes ∧
    paragraph_15729.scope .provider .power .«从未付费用分成代收等优先直扣赔偿» s = .no ∧
    paragraph_15729.scope .provider .power .«从未付费用分成代收等优先直扣赔偿» payment = .yes ∧
    paragraph_15773.scope .provider .effect .«追责索赔权不受影响» s = .yes ∧
    paragraph_9816.scope .provider .power .«抵减本方或关联方其他协议权益» s = .no ∧
    paragraph_9929.scope .provider .power .«立即终止全部合作» s = .no := by decide +kernel

/-- Currency unit: one yuan. Only the ordinary monetary ceiling;
    no inference on liability or on legally protected heads of damage. -/
def ceiling (paid loss : Nat) : Option Nat :=
  let s := observe [.«适用法允许范围», .«使用或无法使用平台或第三方服务致损»] []
  if paragraph_10748.scope .group .effect .«仅以实际损失为基础且不超两者较高额» s == .yes &&
      paragraph_10953.scope .provider .effect .«固定比较项为四千元» s == .yes &&
      paragraph_10970.scope .provider .effect .«另一比较项为事发前十二个月对应服务付费» s == .yes
    then some (min loss (max 4000 paid)) else none

theorem actualLoss (paid loss : Nat) :
    (ceiling paid loss = some loss ↔ loss ≤ 4000 ∨ loss ≤ paid) ∧
    ceiling 0 6000 = some 4000 ∧ ceiling 5800 6000 = some 5800 ∧
    ceiling 5800 1700 = some 1700 ∧
    paragraph_11114.scope .parties .ban .«限制排除依法不得排限责任» (observe [] []) = .yes ∧
    paragraph_21595.scope .provider .disclaimer .«因协议或使用所致数据丢失泄露及各类赔偿责任»
      (observe [.«因协议或使用致损», .«生效司法裁判»] []) = .no := by
  refine ⟨?_, by decide +kernel⟩
  change some (min loss (max 4000 paid)) = some loss ↔ _
  rw [Option.some.injEq]
  omega

end Lean4Terms.Analysis.Alibaba.WearMoney
